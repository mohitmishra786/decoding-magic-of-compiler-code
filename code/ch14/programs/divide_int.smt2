; The same question with whole numbers in place of bits.
(declare-const q Int)     ; x / 13
(declare-const r Int)     ; x % 13
(declare-const fast Int)  ; what the shift returns
(declare-const lost Int)  ; the 34 bits that it throws away
(define-fun x () Int (+ (* 13 q) r))
(assert (and (<= 0 x) (< x 4294967296)))
(assert (and (<= 0 r) (< r 13)))
(assert (= (* 1321528399 x) (+ (* 17179869184 fast) lost)))
(assert (and (<= 0 lost) (< lost 17179869184)))
(assert (distinct fast q))
(check-sat)
