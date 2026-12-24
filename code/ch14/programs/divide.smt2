; Is there a 32-bit x with x / 13 different from the shifted product?
; The constant is 1321528399 and the shift is 34, as in chapter 4.
(declare-const x (_ BitVec 32))
(define-fun wide () (_ BitVec 64)
  (bvmul ((_ zero_extend 32) x) #x000000004ec4ec4f))
(define-fun fast () (_ BitVec 32)
  ((_ extract 31 0) (bvlshr wide #x0000000000000022)))
(assert (distinct fast (bvudiv x #x0000000d)))
(check-sat)
