package main

import (
	"fmt"
	"unsafe"
)

// ANCHOR: types
type Loose struct {
	A uint8
	B uint32
	C uint8
}

type Tight struct {
	B uint32
	A uint8
	C uint8
}

// ANCHOR_END: types

func main() {
	var loose Loose
	var tight Tight
	if unsafe.Sizeof(loose) != 12 || unsafe.Sizeof(tight) != 8 {
		panic(fmt.Sprint(unsafe.Sizeof(loose), unsafe.Sizeof(tight)))
	}
	fmt.Println("ok")
}
