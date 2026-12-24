; The bits that x and y share count fully, and the bits that differ count half:
; x + y = 2 * (x & y) + (x ^ y). Half of that is (x & y) + ((x ^ y) >> 1), and no
; step needs a 33rd bit. In C this is (x & y) + ((x ^ y) >> 1).
;
; Common wrong answer: x / 2 + y / 2. It is one too small when both are odd, and Z3
; prints such a pair.
(declare-const x (_ BitVec 32))
(declare-const y (_ BitVec 32))
(define-fun average () (_ BitVec 32)
  (bvadd (bvand x y) (bvlshr (bvxor x y) #x00000001)))
; --- keep the rest ---
