package places

import (
	"bytes"
	"context"
	"image"
	"image/color"
	"image/jpeg"
	"image/png"
	"net/http"
	"net/http/httptest"
	"sync/atomic"
	"testing"

	"polder-server/internal/apperr"
)

const museum = `{"features":[
	{"geometry":{"coordinates":[4.8842791,52.3596632]},"properties":{"type":"house","name":"Rijksmuseum","street":"Museumstraat","housenumber":"1","postcode":"1071 XX","city":"Amsterdam","country":"Nederland"}},
	{"geometry":{"coordinates":[4.886064,52.3606138]},"properties":{"type":"street","name":"Museumstraat","postcode":"1017 RX","city":"Amsterdam","country":"Nederland"}},
	{"geometry":{"coordinates":[4.886064,52.3606138]},"properties":{"type":"street","name":"Museumstraat","postcode":"1017 RX","city":"Amsterdam","country":"Nederland"}}
]}`

func fakeServers(t *testing.T, searches, tiles *atomic.Int32) Options {
	t.Helper()
	geocoder := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		searches.Add(1)
		if r.URL.Path == "/reverse" {
			if r.URL.Query().Get("lat") == "0" {
				w.Write([]byte(`{"features":[]}`))
				return
			}
			w.Write([]byte(museum))
			return
		}
		if r.URL.Query().Get("q") == "nowhere" {
			w.Write([]byte(`{"features":[]}`))
			return
		}
		w.Write([]byte(museum))
	}))
	t.Cleanup(geocoder.Close)
	tileServer := httptest.NewServer(http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		tiles.Add(1)
		tile := image.NewRGBA(image.Rect(0, 0, tileSize, tileSize))
		for i := range tile.Pix {
			tile.Pix[i] = 200
		}
		png.Encode(w, tile)
	}))
	t.Cleanup(tileServer.Close)
	return Options{GeocoderURL: geocoder.URL, TileURL: tileServer.URL + "/{z}/{x}/{y}.png", UserAgent: "test"}
}

func TestSuggestFormatsAndDeduplicatesPlaces(t *testing.T) {
	var searches, tiles atomic.Int32
	service := New(fakeServers(t, &searches, &tiles))
	places, err := service.Suggest(context.Background(), "  museumstraat   1 ")
	if err != nil {
		t.Fatal(err)
	}
	if len(places) != 2 {
		t.Fatalf("got %d places, want 2: %+v", len(places), places)
	}
	if got := places[0].Label(); got != "Rijksmuseum, Museumstraat 1, 1071 XX Amsterdam, Nederland" {
		t.Fatalf("label = %q", got)
	}
	if got := places[1].Label(); got != "Museumstraat, 1017 RX Amsterdam, Nederland" {
		t.Fatalf("label = %q", got)
	}
	if _, err := service.Suggest(context.Background(), "Museumstraat 1"); err != nil {
		t.Fatal(err)
	}
	if searches.Load() != 1 {
		t.Fatalf("searched %d times, want the second answered from the cache", searches.Load())
	}
}

func TestAddressAtFindsTheNearestPlace(t *testing.T) {
	var searches, tiles atomic.Int32
	service := New(fakeServers(t, &searches, &tiles))
	place, err := service.AddressAt(context.Background(), 52.35966, 4.88427)
	if err != nil {
		t.Fatal(err)
	}
	if got := place.Label(); got != "Rijksmuseum, Museumstraat 1, 1071 XX Amsterdam, Nederland" {
		t.Fatalf("label = %q", got)
	}
	if _, err := service.AddressAt(context.Background(), 52.359661, 4.884271); err != nil {
		t.Fatal(err)
	}
	if searches.Load() != 1 {
		t.Fatalf("looked up %d times, want a point a few centimetres away answered from the cache", searches.Load())
	}
	if _, err := service.AddressAt(context.Background(), 0, 0); !apperr.Is(err, apperr.KindNotFound) {
		t.Fatalf("err = %v, want not found", err)
	}
}

func TestMapDrawsTheAreaAroundALocation(t *testing.T) {
	var searches, tiles atomic.Int32
	service := New(fakeServers(t, &searches, &tiles))
	picture, err := service.Map(context.Background(), MapRequest{Location: "Rijksmuseum", Width: 300, Height: 140, Scale: 2})
	if err != nil {
		t.Fatal(err)
	}
	decoded, err := jpeg.Decode(bytes.NewReader(picture))
	if err != nil {
		t.Fatal(err)
	}
	if size := decoded.Bounds().Size(); size != image.Pt(600, 280) {
		t.Fatalf("map is %v, want 600x280", size)
	}
	if r, _, _, _ := color.GrayModel.Convert(decoded.At(0, 0)).RGBA(); r>>8 < 190 {
		t.Fatalf("the map's corner was not covered by a tile")
	}
	drawnWith := tiles.Load()
	if _, err := service.Map(context.Background(), MapRequest{Location: "Rijksmuseum", Width: 300, Height: 140, Scale: 2}); err != nil {
		t.Fatal(err)
	}
	if tiles.Load() != drawnWith {
		t.Fatal("drew the same map twice")
	}
}

func TestMapCentresOnCoordinatesWithoutLookingThemUp(t *testing.T) {
	var searches, tiles atomic.Int32
	service := New(fakeServers(t, &searches, &tiles))
	picture, err := service.Map(context.Background(), MapRequest{At: Point{Latitude: 52.35966, Longitude: 4.88427}, Width: 200, Height: 100})
	if err != nil {
		t.Fatal(err)
	}
	if _, err := jpeg.Decode(bytes.NewReader(picture)); err != nil {
		t.Fatal(err)
	}
	if searches.Load() != 0 {
		t.Fatal("looked up coordinates that were already known")
	}
}

func TestMapOfAnUnknownLocationIsNotFound(t *testing.T) {
	var searches, tiles atomic.Int32
	service := New(fakeServers(t, &searches, &tiles))
	_, err := service.Map(context.Background(), MapRequest{Location: "nowhere", Width: 100, Height: 100})
	if !apperr.Is(err, apperr.KindNotFound) {
		t.Fatalf("err = %v, want not found", err)
	}
}

func TestWithoutAGeocoderNothingIsLookedUp(t *testing.T) {
	service := New(Options{})
	if _, err := service.Suggest(context.Background(), "Amsterdam"); !apperr.Is(err, apperr.KindUnavailable) {
		t.Fatalf("err = %v, want unavailable", err)
	}
}
