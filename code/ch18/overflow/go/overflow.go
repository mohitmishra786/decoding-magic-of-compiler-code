package main

import (
	"fmt"
	"math"
)

// ANCHOR: last
//
//go:noinline
func isLast(x int32) bool {
	return x+1 < x
}

// ANCHOR_END: last

func main() {
	if isLast(5) || !isLast(math.MaxInt32) {
		panic("isLast")
	}
	fmt.Println("ok")
}
