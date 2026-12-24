package main

import "fmt"

// ANCHOR: bit
//
//go:noinline
func bit(n uint32) uint32 {
	return 1 << n
}

// ANCHOR_END: bit

func main() {
	for n := uint32(0); n < 32; n++ {
		if bit(n) != uint32(uint64(1)<<n) {
			panic(n)
		}
	}
	if bit(32) != 0 || bit(4000000000) != 0 {
		panic("a large shift")
	}
	fmt.Println("ok")
}
