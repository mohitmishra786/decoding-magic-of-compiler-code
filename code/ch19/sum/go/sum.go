package main

import (
	"fmt"
	"math"
)

// sumKahan is the C function, and Go has no option that breaks it.
//
//go:noinline
func sumKahan(a []float32) float32 {
	var sum, lost float32
	for _, x := range a {
		next := x - lost
		bigger := sum + next
		lost = (bigger - sum) - next
		sum = bigger
	}
	return sum
}

func main() {
	a := make([]float32, 1<<20)
	for i := range a {
		a[i] = 0.1
	}
	if math.Abs(float64(sumKahan(a))-104857.6015625) > 0.01 {
		panic(sumKahan(a))
	}
	fmt.Println("ok")
}
