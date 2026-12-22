package app_test

import (
	"encoding/json"
	"net/http"
	"net/url"
	"testing"

	"polder-server/internal/config"
	"polder-server/internal/httpapi"
)

type serverInfoResponse struct {
	InstanceID    string `json:"instanceId"`
	InstanceProof string `json:"instanceProof"`
}

func TestOnlySignedInAppsLearnTheInstanceID(t *testing.T) {
	server := startServer(t, config.DriverSQLite, "")
	admin := server.setupAdmin()

	var anonymous, instance serverInfoResponse
	server.anonymous().mustJSON(http.MethodGet, "/server/info", nil, http.StatusOK, &anonymous)
	if anonymous.InstanceID != "" || anonymous.InstanceProof != "" {
		t.Fatalf("anonymous info gave away %+v", anonymous)
	}
	server.anonymous().mustJSON(http.MethodGet, "/server/instance", nil, http.StatusUnauthorized, nil)
	admin.mustJSON(http.MethodGet, "/server/instance", nil, http.StatusOK, &instance)
	if len(instance.InstanceID) != 32 {
		t.Fatalf("instance id %q", instance.InstanceID)
	}
}

func TestTheServerProvesItselfAtTheAddressItWasAskedAt(t *testing.T) {
	server := startServer(t, config.DriverSQLite, "")
	admin := server.setupAdmin()
	var instance, answer serverInfoResponse
	admin.mustJSON(http.MethodGet, "/server/instance", nil, http.StatusOK, &instance)

	server.anonymous().mustJSON(http.MethodGet, "/server/info?challenge=f00d", nil, http.StatusOK, &answer)

	host := mustParse(t, server.server.URL).Host
	if answer.InstanceProof != httpapi.InstanceProof(instance.InstanceID, "f00d", host) {
		t.Fatalf("proof %q does not match the instance at %s", answer.InstanceProof, host)
	}
	if answer.InstanceProof == httpapi.InstanceProof(instance.InstanceID, "f00d", "cloud.example.com") {
		t.Fatal("proof does not depend on the address")
	}
}

func TestChallengesFromOutsideTheLocalNetworkAreNotAnswered(t *testing.T) {
	server := startServer(t, config.DriverSQLite, "", func(cfg *config.Config) { cfg.TrustedProxies = []string{"127.0.0.1", "::1"} })

	request, err := http.NewRequest(http.MethodGet, server.server.URL+"/api/v1/server/info?challenge=f00d", nil)
	if err != nil {
		t.Fatal(err)
	}
	request.Header.Set("X-Forwarded-For", "203.0.113.9")
	response, err := http.DefaultClient.Do(request)
	if err != nil {
		t.Fatal(err)
	}
	defer response.Body.Close()
	var answer serverInfoResponse
	if err := json.NewDecoder(response.Body).Decode(&answer); err != nil {
		t.Fatal(err)
	}
	if response.StatusCode != http.StatusOK || answer.InstanceProof != "" {
		t.Fatalf("status %d, proof %q", response.StatusCode, answer.InstanceProof)
	}
}

func mustParse(t *testing.T, raw string) *url.URL {
	t.Helper()
	parsed, err := url.Parse(raw)
	if err != nil {
		t.Fatal(err)
	}
	return parsed
}
