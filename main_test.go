package main

import "testing"

func TestResolveRedisServerURL(t *testing.T) {
	env := func(vals map[string]string) func(string) string {
		return func(k string) string { return vals[k] }
	}

	tests := []struct {
		name string
		flag string
		env  map[string]string
		want string
	}{
		{"flag only", "redis://flag:6379/0", nil, "redis://flag:6379/0"},
		{"env only", "", map[string]string{redisServerURLEnv: "redis://default:pw@env:6379/0"}, "redis://default:pw@env:6379/0"},
		{"flag wins over env", "redis://flag:6379/0", map[string]string{redisServerURLEnv: "redis://env:6379/0"}, "redis://flag:6379/0"},
		{"neither", "", nil, ""},
	}

	for _, tt := range tests {
		t.Run(tt.name, func(t *testing.T) {
			if got := resolveRedisServerURL(tt.flag, env(tt.env)); got != tt.want {
				t.Errorf("resolveRedisServerURL(%q) = %q, want %q", tt.flag, got, tt.want)
			}
		})
	}
}
