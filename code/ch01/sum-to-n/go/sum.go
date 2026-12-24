package main

import (
	"fmt"
	"os"
)

//go:noinline
// ANCHOR: sum
func sumTo(n int32) int32 {
	sum := int32(0)
	for i := int32(1); i <= n; i++ {
		sum += i
	}
	return sum
}

// ANCHOR_END: sum

func main() {
	for n := int32(-3); n < 60000; n += 7 {
		want := int32(0)
		if n > 0 {
			want = int32(int64(n) * int64(n+1) / 2)
		}
		if sumTo(n) != want {
			fmt.Println("wrong sum for", n)
			os.Exit(1)
		}
	}
	fmt.Println("ok")
}
