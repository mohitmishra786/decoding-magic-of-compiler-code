; The same question for C, where a signed overflow may not happen.
(declare-const x (_ BitVec 32))
(define-fun twice () (_ BitVec 32) (bvmul x #x00000002))
(assert (= ((_ sign_extend 32) twice)
           (bvmul ((_ sign_extend 32) x) #x0000000000000002)))
(assert (distinct (bvsdiv twice #x00000002) x))
(check-sat)
