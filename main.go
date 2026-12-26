package main

import (
	"fmt"
	"time"
)

var version = "dev"
var revision = "unknown"

func identity(v, r string) string { return v + " (" + r + ")" }

func main() {
	for {
		fmt.Println(identity(version, revision))
		time.Sleep(time.Second)
	}
}
