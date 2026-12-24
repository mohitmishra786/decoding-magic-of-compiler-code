package main

import "fmt"

//go:noinline
// ANCHOR: pair
func throughPointer(x int) int {
	box := new(int)
	*box = x + 1
	return *box
}

//go:noinline
func newBox(x int) *int {
	box := new(int)
	*box = x + 1
	return box
}

// ANCHOR_END: pair

func main() {
	if throughPointer(4) != 5 || *newBox(4) != 5 {
		panic("wrong")
	}
	fmt.Println("ok")
}
