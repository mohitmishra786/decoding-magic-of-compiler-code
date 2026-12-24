package main

import "fmt"

//go:noinline
// ANCHOR: unused
func sumUnused(a []int32) {
	sum := int32(0)
	for _, x := range a {
		sum += x
	}
	_ = sum
}

// ANCHOR_END: unused

func main() {
	sumUnused([]int32{1, 2, 3})
	fmt.Println("ok")
}
