// Package places finds addresses with a Photon geocoder and draws small maps around them from
// slippy-map tiles, such as OpenStreetMap's.
package places

import (
	"context"
	"encoding/json"
	"fmt"
	"math"
	"net/http"
	"net/url"
	"strings"
	"time"

	"golang.org/x/sync/singleflight"

	"polder-server/internal/apperr"
	"polder-server/internal/ttlcache"
)

const (
	requestTimeout  = 10 * time.Second
	maxQueryLength  = 200
	maxSuggestions  = 6
	searchTTL       = 24 * time.Hour
	maxCachedSearch = 4000
)

type Options struct {
	// GeocoderURL is the base of a Photon server, such as https://photon.komoot.io. Without it
	// there are no suggestions and no maps.
	GeocoderURL string
	// TileURL names map tiles with {z}, {x} and {y}. Without it there are no maps.
	TileURL   string
	UserAgent string
}

type Place struct {
	Name      string
	Address   string
	Latitude  float64
	Longitude float64
	zoom      int
}

// Label is the place written out in full, as it goes into an event's location.
func (p Place) Label() string {
	if p.Address == "" {
		return p.Name
	}
	return p.Name + ", " + p.Address
}

type Service struct {
	options  Options
	client   *http.Client
	now      func() time.Time
	searches *ttlcache.Cache[[]Place]
	maps     *ttlcache.Cache[[]byte]
	flights  singleflight.Group
}

func New(options Options) *Service {
	return &Service{
		options:  options,
		client:   &http.Client{Timeout: requestTimeout},
		now:      time.Now,
		searches: ttlcache.New[[]Place](maxCachedSearch),
		maps:     ttlcache.New[[]byte](maxCachedMaps),
	}
}

func (s *Service) canSuggest() bool { return s.options.GeocoderURL != "" }

func (s *Service) canDrawMaps() bool { return s.canSuggest() && s.options.TileURL != "" }

func (s *Service) Suggest(ctx context.Context, query string) ([]Place, error) {
	if !s.canSuggest() {
		return nil, apperr.Unavailable("this server does not look up addresses")
	}
	query = strings.Join(strings.Fields(query), " ")
	if query == "" {
		return []Place{}, nil
	}
	if len(query) > maxQueryLength {
		return nil, apperr.Invalid("the address is too long")
	}
	params := url.Values{"q": {query}, "limit": {fmt.Sprint(maxSuggestions)}}
	return s.lookup(ctx, "/api", params, "search\x00"+strings.ToLower(query))
}

// AddressAt finds the address nearest to a point, such as where a photo was taken.
func (s *Service) AddressAt(ctx context.Context, latitude, longitude float64) (Place, error) {
	if !s.canSuggest() {
		return Place{}, apperr.Unavailable("this server does not look up addresses")
	}
	if math.Abs(latitude) > 90 || math.Abs(longitude) > 180 {
		return Place{}, apperr.Invalid("the coordinates are not on earth")
	}
	params := url.Values{"lat": {fmt.Sprint(latitude)}, "lon": {fmt.Sprint(longitude)}, "limit": {"1"}}
	places, err := s.lookup(ctx, "/reverse", params, fmt.Sprintf("reverse\x00%.4f,%.4f", latitude, longitude))
	if err != nil {
		return Place{}, err
	}
	if len(places) == 0 {
		return Place{}, apperr.NotFound("there is no known address there")
	}
	return places[0], nil
}

func (s *Service) lookup(ctx context.Context, path string, params url.Values, key string) ([]Place, error) {
	if places, ok := s.searches.Get(key, s.now()); ok {
		return places, nil
	}
	found, err, _ := s.flights.Do(key, func() (any, error) {
		places, err := s.fetchPlaces(ctx, path, params)
		if err != nil {
			return nil, err
		}
		s.searches.Put(key, places, s.now().Add(searchTTL))
		return places, nil
	})
	if err != nil {
		return nil, apperr.Unavailable("addresses could not be looked up right now")
	}
	return found.([]Place), nil
}

func (s *Service) locate(ctx context.Context, location string) (Place, error) {
	places, err := s.Suggest(ctx, location)
	if err != nil {
		return Place{}, err
	}
	if len(places) == 0 {
		return Place{}, apperr.NotFound("the location was not found on the map")
	}
	return places[0], nil
}

type photonResponse struct {
	Features []struct {
		Geometry struct {
			Coordinates []float64 `json:"coordinates"`
		} `json:"geometry"`
		Properties photonProperties `json:"properties"`
	} `json:"features"`
}

type photonProperties struct {
	Type        string `json:"type"`
	Name        string `json:"name"`
	Street      string `json:"street"`
	HouseNumber string `json:"housenumber"`
	Postcode    string `json:"postcode"`
	City        string `json:"city"`
	Country     string `json:"country"`
}

func (s *Service) fetchPlaces(ctx context.Context, path string, params url.Values) ([]Place, error) {
	endpoint, err := url.Parse(strings.TrimRight(s.options.GeocoderURL, "/") + path)
	if err != nil {
		return nil, err
	}
	endpoint.RawQuery = params.Encode()
	var body photonResponse
	if err := s.getJSON(ctx, endpoint.String(), &body); err != nil {
		return nil, err
	}
	places := []Place{}
	seen := map[string]bool{}
	for _, feature := range body.Features {
		if len(feature.Geometry.Coordinates) != 2 {
			continue
		}
		place := feature.Properties.place()
		place.Longitude, place.Latitude = feature.Geometry.Coordinates[0], feature.Geometry.Coordinates[1]
		if place.Name == "" || seen[place.Label()] {
			continue
		}
		seen[place.Label()] = true
		places = append(places, place)
	}
	return places, nil
}

func (p photonProperties) place() Place {
	street := strings.TrimSpace(p.Street + " " + p.HouseNumber)
	town := strings.TrimSpace(p.Postcode + " " + p.City)
	name := p.Name
	if name == "" {
		name = street
	}
	var address []string
	for _, part := range []string{street, town, p.Country} {
		if part != "" && part != name {
			address = append(address, part)
		}
	}
	return Place{Name: name, Address: strings.Join(address, ", "), zoom: zoomFor(p.Type)}
}

func zoomFor(kind string) int {
	switch kind {
	case "country":
		return 5
	case "state":
		return 7
	case "county":
		return 10
	case "city":
		return 12
	case "district", "locality":
		return 14
	default:
		return 15
	}
}

func (s *Service) getJSON(ctx context.Context, address string, target any) error {
	response, err := s.get(ctx, address)
	if err != nil {
		return err
	}
	defer response.Body.Close()
	return json.NewDecoder(response.Body).Decode(target)
}

func (s *Service) get(ctx context.Context, address string) (*http.Response, error) {
	request, err := http.NewRequestWithContext(ctx, http.MethodGet, address, nil)
	if err != nil {
		return nil, err
	}
	request.Header.Set("User-Agent", s.options.UserAgent)
	response, err := s.client.Do(request)
	if err != nil {
		return nil, err
	}
	if response.StatusCode != http.StatusOK {
		response.Body.Close()
		return nil, fmt.Errorf("%s answered %s", request.URL.Host, response.Status)
	}
	return response, nil
}
