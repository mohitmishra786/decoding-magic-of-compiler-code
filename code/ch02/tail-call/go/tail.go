package main

import "fmt"

//go:noinline
func step(x int32) int32 {
	return x * 2
}

//go:noinline
// ANCHOR: last
func callLast(x int32) int32 {
	return step(x + 1)
}

// ANCHOR_END: last

func main() {
	if callLast(4) != 10 {
		panic("wrong result")
	}
	fmt.Println("ok")
}
