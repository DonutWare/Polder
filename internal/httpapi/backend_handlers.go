package httpapi

import (
	"context"
	"crypto/hmac"
	"crypto/sha256"
	"encoding/hex"
	"net/netip"
	"strings"

	"github.com/danielgtaylor/huma/v2"

	"polder-server/internal/version"
)

type ServerInfo struct {
	Version       string `json:"version"`
	BuildNumber   string `json:"buildNumber"`
	InstanceProof string `json:"instanceProof,omitempty" doc:"Answer to the challenge: proves to a signed-in app that this is its server, at the address it asked; only given on the local network"`
}

type serverInfoInput struct {
	Challenge        string `query:"challenge" maxLength:"128" doc:"Random text from an app checking whether its server answers at a local address"`
	host             string
	fromLocalNetwork bool
}

func (i *serverInfoInput) Resolve(ctx huma.Context) []error {
	i.host = ctx.Host()
	i.fromLocalNetwork = onLocalNetwork(clientAddress(ctx.RemoteAddr()))
	return nil
}

type ServerInstance struct {
	InstanceID string `json:"instanceId" doc:"Stays the same for this server at every address; the key for the proof GET /server/info gives on the local network"`
}

func (a *API) getServerInfo(_ context.Context, input *serverInfoInput) (*jsonBody[ServerInfo], error) {
	info := ServerInfo{Version: version.Current, BuildNumber: version.BuildNumber}
	if input.Challenge != "" && input.fromLocalNetwork && a.instanceID != "" {
		info.InstanceProof = InstanceProof(a.instanceID, input.Challenge, input.host)
	}
	return respond(info), nil
}

func (a *API) getServerInstance(context.Context, *struct{}) (*jsonBody[ServerInstance], error) {
	return respond(ServerInstance{InstanceID: a.instanceID}), nil
}

// InstanceProof binds the answer to the address the app asked at, so a device elsewhere cannot pass
// the challenge on to the server's public address and hand back its answer.
func InstanceProof(instanceID, challenge, host string) string {
	mac := hmac.New(sha256.New, []byte(instanceID))
	mac.Write([]byte(challenge + "\n" + strings.ToLower(host)))
	return hex.EncodeToString(mac.Sum(nil))
}

var sharedAddressSpace = netip.MustParsePrefix("100.64.0.0/10")

func onLocalNetwork(address string) bool {
	parsed, err := parseHop(address)
	if err != nil {
		return false
	}
	return parsed.IsLoopback() || parsed.IsPrivate() || parsed.IsLinkLocalUnicast() || sharedAddressSpace.Contains(parsed)
}
