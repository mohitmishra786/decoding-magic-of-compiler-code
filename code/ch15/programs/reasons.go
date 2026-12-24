package main

func mix(x uint32) uint32 {
	x ^= x << 13; x ^= x >> 17; x ^= x << 5
	x ^= x << 13; x ^= x >> 17; x ^= x << 5
	x ^= x << 13; x ^= x >> 17; x ^= x << 5
	x ^= x << 13; x ^= x >> 17; x ^= x << 5
	x ^= x << 13; x ^= x >> 17; x ^= x << 5
	x ^= x << 13; x ^= x >> 17; x ^= x << 5
	x ^= x << 13; x ^= x >> 17; x ^= x << 5
	x ^= x << 13; x ^= x >> 17; x ^= x << 5
	return x
}

func main() { println(mix(1) + mix(2)) }
