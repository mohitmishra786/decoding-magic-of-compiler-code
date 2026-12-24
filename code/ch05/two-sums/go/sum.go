package main

import "fmt"

//go:noinline
// ANCHOR: int
func sumInt(a []int32) int32 {
	sum := int32(0)
	for _, x := range a {
		sum += x
	}
	return sum
}

// ANCHOR_END: int

func main() {
	a := make([]int32, 1000)
	want := int32(0)
	for i := range a {
		a[i] = int32(i * i)
		want += int32(i * i)
	}
	if got := sumInt(a); got != want {
		panic(fmt.Sprint(got, " and not ", want))
	}
	fmt.Println("ok")
}
