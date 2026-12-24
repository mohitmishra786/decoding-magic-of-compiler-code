package main

import "fmt"

// ANCHOR: days
//
//go:noinline
func days(month int) int {
	switch month {
	case 2:
		return 28
	case 4, 6, 9, 11:
		return 30
	}
	return 31
}

// ANCHOR_END: days

func main() {
	want := []int{31, 31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31, 31}
	for month, n := range want {
		if got := days(month); got != n {
			panic(fmt.Sprint(month, got))
		}
	}
	fmt.Println("ok")
}
