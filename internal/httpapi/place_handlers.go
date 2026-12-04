package httpapi

import (
	"context"

	"polder-server/internal/places"
)

type placeSuggestionsQuery struct {
	Query string `query:"q" required:"true" maxLength:"200" doc:"What has been typed of an address or place so far"`
}

type placeAtQuery struct {
	Latitude  float64 `query:"latitude" required:"true" minimum:"-90" maximum:"90"`
	Longitude float64 `query:"longitude" required:"true" minimum:"-180" maximum:"180"`
}

type place struct {
	Name    string `json:"name" doc:"The place's own name, or its street when it has none"`
	Address string `json:"address" doc:"The rest of its address, empty for countries and the like"`
	Label   string `json:"label" doc:"The place written out in full, such as for an event's location"`
}

type placeSuggestions struct {
	Places []place `json:"places" nullable:"false"`
}

type placeMapQuery struct {
	Location  string  `query:"location" maxLength:"200" doc:"An address or place, looked up to centre the map on; without one the map centres on latitude and longitude"`
	Latitude  float64 `query:"latitude" minimum:"-90" maximum:"90"`
	Longitude float64 `query:"longitude" minimum:"-180" maximum:"180"`
	Width     int     `query:"width" minimum:"32" maximum:"640" doc:"Width in logical pixels"`
	Height    int     `query:"height" minimum:"32" maximum:"320" doc:"Height in logical pixels"`
	Scale     int     `query:"scale" minimum:"1" maximum:"3" default:"1" doc:"Pixel density; 2 and up get a map twice the size showing the same area"`
}

type placeMapOutput struct {
	CacheControl string `header:"Cache-Control"`
	ContentType  string `header:"Content-Type"`
	Body         []byte
}

func (a *API) suggestPlaces(ctx context.Context, input *placeSuggestionsQuery) (*jsonBody[placeSuggestions], error) {
	found, err := a.places.Suggest(ctx, input.Query)
	if err != nil {
		return nil, err
	}
	suggestions := make([]place, len(found))
	for i, suggestion := range found {
		suggestions[i] = placeOf(suggestion)
	}
	return respond(placeSuggestions{Places: suggestions}), nil
}

func (a *API) placeAt(ctx context.Context, input *placeAtQuery) (*jsonBody[place], error) {
	found, err := a.places.AddressAt(ctx, input.Latitude, input.Longitude)
	if err != nil {
		return nil, err
	}
	return respond(placeOf(found)), nil
}

func placeOf(found places.Place) place {
	return place{Name: found.Name, Address: found.Address, Label: found.Label()}
}

func (a *API) placeMap(ctx context.Context, input *placeMapQuery) (*placeMapOutput, error) {
	picture, err := a.places.Map(ctx, places.MapRequest{
		Location: input.Location,
		At:       places.Point{Latitude: input.Latitude, Longitude: input.Longitude},
		Width:    input.Width,
		Height:   input.Height,
		Scale:    input.Scale,
	})
	if err != nil {
		return nil, err
	}
	return &placeMapOutput{CacheControl: "private, max-age=604800", ContentType: "image/jpeg", Body: picture}, nil
}
