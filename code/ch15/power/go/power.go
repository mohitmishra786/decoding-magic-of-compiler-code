package main

import "fmt"

// ANCHOR: power
func power(base, exponent int32) int32 {
	result := int32(1)
	for range exponent {
		result *= base
	}
	return result
}

//go:noinline
func cube(x int32) int32 {
	return power(x, 3)
}

// ANCHOR_END: power

func main() {
	for x := int32(-1000); x < 1000; x++ {
		if got := cube(x); got != x*x*x {
			panic(fmt.Sprint(x, got))
		}
	}
	fmt.Println("ok")
}
