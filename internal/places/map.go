package places

import (
	"bytes"
	"context"
	"fmt"
	"image"
	"image/draw"
	"image/jpeg"
	_ "image/png"
	"math"
	"strconv"
	"strings"
	"time"

	"golang.org/x/sync/errgroup"

	"polder-server/internal/apperr"
)

const (
	tileSize        = 256
	maxMapWidth     = 640
	maxMapHeight    = 320
	minMapSide      = 32
	maxCachedMaps   = 256
	concurrentTiles = 4
	mapJPEGQuality  = 85
	mapTTL          = 7 * 24 * time.Hour
)

type MapRequest struct {
	// Location is an address or place to look up; without one the map centres on At.
	Location string
	At       Point
	Width    int
	Height   int
	// Scale is 2 for screens with dense pixels, which get a map twice the size showing the same area.
	Scale int
}

type Point struct {
	Latitude  float64
	Longitude float64
}

// Map draws the area around a location with the location at its centre, as a JPEG.
func (s *Service) Map(ctx context.Context, request MapRequest) ([]byte, error) {
	if !s.canDrawMaps() {
		return nil, apperr.Unavailable("this server does not draw maps")
	}
	if request.Width < minMapSide || request.Width > maxMapWidth || request.Height < minMapSide || request.Height > maxMapHeight {
		return nil, apperr.Invalid("maps are %d to %d pixels wide and %d to %d high", minMapSide, maxMapWidth, minMapSide, maxMapHeight)
	}
	place, err := s.centreOf(ctx, request)
	if err != nil {
		return nil, err
	}
	zoom, scale := place.zoom, 1
	if request.Scale >= 2 {
		zoom, scale = zoom+1, 2
	}
	width, height := request.Width*scale, request.Height*scale
	key := fmt.Sprintf("%.5f,%.5f,%d,%d,%d", place.Latitude, place.Longitude, zoom, width, height)
	if picture, ok := s.maps.Get(key, s.now()); ok {
		return picture, nil
	}
	drawn, err, _ := s.flights.Do("map\x00"+key, func() (any, error) {
		picture, err := s.draw(ctx, place, zoom, width, height)
		if err != nil {
			return nil, err
		}
		s.maps.Put(key, picture, s.now().Add(mapTTL))
		return picture, nil
	})
	if err != nil {
		return nil, apperr.Unavailable("the map could not be drawn right now")
	}
	return drawn.([]byte), nil
}

func (s *Service) centreOf(ctx context.Context, request MapRequest) (Place, error) {
	if request.Location != "" {
		return s.locate(ctx, request.Location)
	}
	if math.Abs(request.At.Latitude) > 90 || math.Abs(request.At.Longitude) > 180 {
		return Place{}, apperr.Invalid("the coordinates are not on earth")
	}
	return Place{Latitude: request.At.Latitude, Longitude: request.At.Longitude, zoom: zoomFor("")}, nil
}

func (s *Service) draw(ctx context.Context, place Place, zoom, width, height int) ([]byte, error) {
	centerX, centerY := project(place.Latitude, place.Longitude, zoom)
	left, top := int(math.Round(centerX))-width/2, int(math.Round(centerY))-height/2
	canvas := image.NewRGBA(image.Rect(0, 0, width, height))
	tiles := 1 << zoom

	group, groupCtx := errgroup.WithContext(ctx)
	group.SetLimit(concurrentTiles)
	for tileY := floorDiv(top, tileSize); tileY <= floorDiv(top+height-1, tileSize); tileY++ {
		if tileY < 0 || tileY >= tiles {
			continue
		}
		for tileX := floorDiv(left, tileSize); tileX <= floorDiv(left+width-1, tileSize); tileX++ {
			at := image.Pt(tileX*tileSize-left, tileY*tileSize-top)
			address := s.tileURL(zoom, ((tileX%tiles)+tiles)%tiles, tileY)
			group.Go(func() error {
				tile, err := s.tile(groupCtx, address)
				if err != nil {
					return err
				}
				draw.Draw(canvas, image.Rectangle{Min: at, Max: at.Add(image.Pt(tileSize, tileSize))}, tile, tile.Bounds().Min, draw.Src)
				return nil
			})
		}
	}
	if err := group.Wait(); err != nil {
		return nil, err
	}
	var encoded bytes.Buffer
	if err := jpeg.Encode(&encoded, canvas, &jpeg.Options{Quality: mapJPEGQuality}); err != nil {
		return nil, err
	}
	return encoded.Bytes(), nil
}

func (s *Service) tile(ctx context.Context, address string) (image.Image, error) {
	response, err := s.get(ctx, address)
	if err != nil {
		return nil, err
	}
	defer response.Body.Close()
	tile, _, err := image.Decode(response.Body)
	return tile, err
}

func (s *Service) tileURL(zoom, x, y int) string {
	return strings.NewReplacer("{z}", strconv.Itoa(zoom), "{x}", strconv.Itoa(x), "{y}", strconv.Itoa(y)).Replace(s.options.TileURL)
}

// project gives a point's pixel position on the Web Mercator world map at a zoom level.
func project(latitude, longitude float64, zoom int) (x, y float64) {
	world := float64(int(tileSize) << zoom)
	latitude = math.Max(-85.05112878, math.Min(85.05112878, latitude))
	x = (longitude + 180) / 360 * world
	y = (1 - math.Asinh(math.Tan(latitude*math.Pi/180))/math.Pi) / 2 * world
	return x, y
}

func floorDiv(value, divisor int) int {
	quotient := value / divisor
	if value%divisor != 0 && (value < 0) != (divisor < 0) {
		quotient--
	}
	return quotient
}
