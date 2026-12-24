package main

import "fmt"

//go:noinline
// ANCHOR: index
func dotIndex(a, b []uint32, n int) uint32 {
	sum := uint32(0)
	for i := 0; i < n; i++ {
		sum += a[i] * b[i]
	}
	return sum
}

// ANCHOR_END: index

//go:noinline
// ANCHOR: slice
func dotSlice(a, b []uint32, n int) uint32 {
	a, b = a[:n], b[:n]
	sum := uint32(0)
	for i := range a {
		sum += a[i] * b[i]
	}
	return sum
}

// ANCHOR_END: slice

func main() {
	a, b := make([]uint32, 100), make([]uint32, 100)
	want := uint32(0)
	for i := range a {
		a[i], b[i] = uint32(i*7919), uint32(i*104729)
		want += a[i] * b[i]
	}
	if x, y := dotIndex(a, b, 100), dotSlice(a, b, 100); x != want || y != want {
		panic(fmt.Sprint(x, y, want))
	}
	fmt.Println("ok")
}
