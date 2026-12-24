package main

import "fmt"

// ANCHOR: shape
type Shape interface {
	Area() int
	Edges() int
}

type Rect struct{ w, h int }

func (r *Rect) Area() int  { return r.w * r.h }
func (r *Rect) Edges() int { return 4 }

//go:noinline
func areaOf(s Shape) int {
	return s.Area()
}

// ANCHOR_END: shape

func main() {
	if areaOf(&Rect{6, 7}) != 42 {
		panic("wrong")
	}
	fmt.Println("ok")
}
