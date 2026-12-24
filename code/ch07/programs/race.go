package main

import (
	"fmt"
	"sync"
)

// ANCHOR: race
func main() {
	counter := 0
	var both sync.WaitGroup
	for range 2 {
		both.Go(func() {
			for range 100000 {
				counter++
			}
		})
	}
	both.Wait()
	fmt.Println("done")
}

// ANCHOR_END: race
