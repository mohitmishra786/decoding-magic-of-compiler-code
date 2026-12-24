package main

import "fmt"

// ANCHOR: clear
//
//go:noinline
func clearRange(a []int32) {
	for i := range a {
		a[i] = 0
	}
}

//go:noinline
func clearCount(a []int32) {
	for i := 0; i < len(a); i++ {
		a[i] = 0
	}
}

// ANCHOR_END: clear

func main() {
	for n := 0; n < 100; n++ {
		a, b := make([]int32, n), make([]int32, n)
		for i := range a {
			a[i], b[i] = int32(i+1), int32(i+1)
		}
		clearRange(a)
		clearCount(b)
		for i := range a {
			if a[i] != 0 || b[i] != 0 {
				panic(fmt.Sprint(n, i))
			}
		}
	}
	fmt.Println("ok")
}
