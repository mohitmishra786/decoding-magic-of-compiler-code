// The interpreter in Go. With -profile it writes a CPU profile.
package main

import (
	"flag"
	"fmt"
	"math/bits"
	"os"
	"runtime/pprof"
	"sort"
	"time"
)

const (
	set = iota
	add
	triple
	odd
	half
	less
	jumpIf
	jump
	halt
)

type step struct {
	op, a, b, c uint8
	number      int32
}

func checkedAdd(a, b int64) (int64, bool) {
	sum := a + b
	return sum, (sum > a) == (b > 0)
}

func checkedTriple(a int64) (int64, bool) {
	high, low := bits.Mul64(uint64(a), 3)
	return int64(low) + 1, a >= 0 && high == 0 && low < 1<<63-1
}

// ANCHOR: run
func run(program []step, limit int64) int64 {
	r := [8]int64{limit}
	for at := 0; ; {
		s := program[at]
		at++
		ok := true
		switch s.op {
		case set:
			r[s.a&7] = int64(s.number)
		case add:
			r[s.a&7], ok = checkedAdd(r[s.b&7], r[s.c&7])
		case triple:
			r[s.a&7], ok = checkedTriple(r[s.b&7])
		case odd:
			r[s.a&7] = r[s.b&7] & 1
		case half:
			r[s.a&7] = r[s.b&7] >> 1
		case less:
			r[s.a&7] = 0
			if r[s.b&7] < r[s.c&7] {
				r[s.a&7] = 1
			}
		case jumpIf:
			if r[s.a&7] != 0 {
				at = int(s.number)
			}
		case jump:
			at = int(s.number)
		case halt:
			return r[s.a&7]
		}
		if !ok {
			return -1
		}
	}
}

// ANCHOR_END: run

var collatz = []step{
	{set, 1, 0, 0, 1}, {set, 2, 0, 0, 0}, {set, 3, 0, 0, 1},
	{less, 4, 1, 0, 0}, {jumpIf, 4, 0, 0, 6}, {halt, 2, 0, 0, 0},
	{add, 5, 1, 7, 0}, {less, 4, 3, 5, 0}, {jumpIf, 4, 0, 0, 11},
	{add, 1, 1, 3, 0}, {jump, 0, 0, 0, 3}, {add, 2, 2, 3, 0},
	{odd, 6, 5, 0, 0}, {jumpIf, 6, 0, 0, 16}, {half, 5, 5, 0, 0},
	{jump, 0, 0, 0, 7}, {triple, 5, 5, 0, 0}, {jump, 0, 0, 0, 7},
}

func main() {
	profile := flag.String("profile", "", "write a CPU profile to this file")
	name := flag.String("name", "", "print times under this name")
	flag.Parse()
	total := int64(0)
	for limit := int64(1); limit < 300; limit++ {
		if got := run(collatz, limit); got != total {
			panic(fmt.Sprint(limit, got, total))
		}
		for x := limit; x > 1; total++ {
			if x&1 == 1 {
				x = 3*x + 1
			} else {
				x /= 2
			}
		}
	}
	if *profile != "" {
		f, err := os.Create(*profile)
		if err != nil {
			panic(err)
		}
		if err := pprof.StartCPUProfile(f); err != nil {
			panic(err)
		}
		defer pprof.StopCPUProfile()
	}
	if *name != "" || *profile != "" {
		var times []float64
		for i := 0; i < 31; i++ {
			start := time.Now()
			run(collatz, 30000)
			times = append(times, float64(time.Since(start).Microseconds())/1000)
		}
		sort.Float64s(times)
		fmt.Printf("%s: median %.2f ms, from %.2f to %.2f\n", *name, times[15], times[0], times[30])
		return
	}
	fmt.Println("ok")
}
