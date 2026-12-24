// Go 1.26.12, arm64
// go build go/poly.go
polynomial:
        fmov    s1, #3.000000000000000000e+00
        fmul    s1, s1, s0
        fadd    s2, s0, s0
        fmadd   s1, s1, s0, s2
        fmov    s2, #1.000000000000000000e+00
        fadd    s0, s2, s1
        ret
