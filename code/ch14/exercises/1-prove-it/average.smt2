; Exercise 1: (x + y) / 2 can overflow. Many programs use x + (y - x) / 2 instead.
; Is there another way for unsigned numbers, without a condition on x and y?
; Replace the body of average, so that Z3 finds no difference from the true
; average, which is computed with 33 bits below. Use only 32-bit operations.
(declare-const x (_ BitVec 32))
(declare-const y (_ BitVec 32))
(define-fun average () (_ BitVec 32)
  (bvlshr (bvadd x y) #x00000001))
; --- keep the rest ---
