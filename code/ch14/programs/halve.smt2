; Is there a 32-bit x with x * 2 / 2 different from x?
(declare-const x (_ BitVec 32))
(assert (distinct (bvsdiv (bvmul x #x00000002) #x00000002) x))
(check-sat)
(get-value (x))
