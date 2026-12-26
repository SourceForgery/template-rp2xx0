package main

import "testing"

func TestIdentity(t *testing.T) {
	if got := identity("v1.0.0", "abcdef0"); got != "v1.0.0 (abcdef0)" {
		t.Fatal(got)
	}
}
