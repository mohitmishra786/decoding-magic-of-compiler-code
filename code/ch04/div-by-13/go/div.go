package main

import (
	"fmt"
	"os"
)

//go:noinline
// ANCHOR: pair
func div13(x int32) int32 {
	return x / 13
}

//go:noinline
func divAny(x, d int32) int32 {
	return x / d
}

// ANCHOR_END: pair

func main() {
	for i := int64(-1 << 31); i < 1<<31; i += 65521 {
		x := int32(i)
		if div13(x) != divAny(x, 13) {
			fmt.Println("wrong quotient for", x)
			os.Exit(1)
		}
	}
	fmt.Println("ok")
}
