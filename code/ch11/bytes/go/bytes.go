package main

import "fmt"

//go:noinline
// ANCHOR: bytes
func readLittle(p []byte) uint32 {
	_ = p[3]
	return uint32(p[0]) | uint32(p[1])<<8 | uint32(p[2])<<16 | uint32(p[3])<<24
}

// ANCHOR_END: bytes

func main() {
	if readLittle([]byte{4, 3, 2, 1}) != 0x01020304 {
		panic("wrong")
	}
	fmt.Println("ok")
}
