package main

import "fmt"

//go:noinline
// ANCHOR: pair
func polynomial(x float32) float32 {
	return 3*x*x + 2*x + 1
}

//go:noinline
func polynomialRounded(x float32) float32 {
	return float32(float32(3*x)*x) + float32(2*x) + 1
}

// ANCHOR_END: pair

func main() {
	fmt.Println(polynomial(2), polynomialRounded(2))
}
