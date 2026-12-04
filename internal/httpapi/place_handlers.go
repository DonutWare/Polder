package httpapi

import (
	"context"

	"polder-server/internal/places"
)

type placeSuggestionsQuery struct {
	Query string `query:"q" required:"true" maxLength:"200" doc:"What has been typed of an address or place so far"`
}

type placeSuggestion struct {
	Name    string `json:"name" doc:"The place's own name, or its street when it has none"`
	Address string `json:"address" doc:"The rest of its address, empty for countries and the like"`
	Label   string `json:"label" doc:"The place written out in full, for an event's location"`
}

type placeSuggestions struct {
	Places []placeSuggestion `json:"places" nullable:"false"`
}

type placeMapQuery struct {
	Location string `query:"location" required:"true" maxLength:"200" doc:"An address or place, looked up to centre the map on"`
	Width    int    `query:"width" minimum:"32" maximum:"640" doc:"Width in logical pixels"`
	Height   int    `query:"height" minimum:"32" maximum:"320" doc:"Height in logical pixels"`
	Scale    int    `query:"scale" minimum:"1" maximum:"3" default:"1" doc:"Pixel density; 2 and up get a map twice the size showing the same area"`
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
	suggestions := make([]placeSuggestion, len(found))
	for i, place := range found {
		suggestions[i] = placeSuggestion{
			Name:    place.Name,
			Address: place.Address,
			Label:   place.Label(),
		}
	}
	return respond(placeSuggestions{Places: suggestions}), nil
}

func (a *API) placeMap(ctx context.Context, input *placeMapQuery) (*placeMapOutput, error) {
	picture, err := a.places.Map(ctx, places.MapRequest{
		Location: input.Location,
		Width:    input.Width,
		Height:   input.Height,
		Scale:    input.Scale,
	})
	if err != nil {
		return nil, err
	}
	return &placeMapOutput{CacheControl: "private, max-age=604800", ContentType: "image/jpeg", Body: picture}, nil
}
