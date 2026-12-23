package main

import (
	"fmt"
	"os"
	"strings"
)

func greeting(name string) string {
	return fmt.Sprintf("Hello, %s!", name)
}

// nameFromArgs joins all arguments into one name, so `hello-go Ada Lovelace`
// greets the whole name. Blank input falls back to "world".
func nameFromArgs(args []string) string {
	name := strings.Join(strings.Fields(strings.Join(args, " ")), " ")
	if name == "" {
		return "world"
	}
	return name
}

func main() {
	fmt.Println(greeting(nameFromArgs(os.Args[1:])))
}
