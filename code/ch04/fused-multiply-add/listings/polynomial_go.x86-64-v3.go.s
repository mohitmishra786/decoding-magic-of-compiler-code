# Go 1.26.12, x86-64-v3
# GOAMD64=v3 go build go/poly.go
polynomial:
        movss   xmm1, DWORD PTR [rip+$f32.40400000]
        mulss   xmm1, xmm0
        movups  xmm2, xmm0
        addss   xmm2, xmm0
        vfmadd231ss xmm2, xmm0, xmm1
        movss   xmm0, DWORD PTR [rip+$f32.3f800000]
        addss   xmm0, xmm2
        ret
