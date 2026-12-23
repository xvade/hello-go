package main

import "testing"

func TestGreeting(t *testing.T) {
	if got, want := greeting("Mac"), "Hello, Mac!"; got != want {
		t.Fatalf("greeting() = %q, want %q", got, want)
	}
}

func TestNameFromArgs(t *testing.T) {
	tests := []struct {
		args []string
		want string
	}{
		{nil, "world"},
		{[]string{""}, "world"},
		{[]string{"   "}, "world"},
		{[]string{"Mac"}, "Mac"},
		{[]string{"Ada", "Lovelace"}, "Ada Lovelace"},
		{[]string{"  Ada  ", " Lovelace "}, "Ada Lovelace"},
	}
	for _, tt := range tests {
		if got := nameFromArgs(tt.args); got != tt.want {
			t.Errorf("nameFromArgs(%q) = %q, want %q", tt.args, got, tt.want)
		}
	}
}
