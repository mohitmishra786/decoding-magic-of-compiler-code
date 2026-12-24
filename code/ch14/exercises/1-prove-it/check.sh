# Usage: sh check.sh DIRECTORY, where the directory holds average.smt2.
set -e
work=$(mktemp -d); trap 'rm -rf "$work"' EXIT
sed '/^; --- keep the rest ---/,$d' "$1/average.smt2" > "$work/q.smt2"
if sed 's/;.*//' "$work/q.smt2" | grep -Eq 'extend|concat|BitVec (3[3-9]|[4-9])|assert'; then
    echo "average must use 32-bit operations and no assert" >&2; exit 1
fi
cat >> "$work/q.smt2" <<'END'
(define-fun exact () (_ BitVec 33)
  (bvlshr (bvadd ((_ zero_extend 1) x) ((_ zero_extend 1) y)) (_ bv1 33)))
(assert (distinct average ((_ extract 31 0) exact)))
(check-sat)
(get-value (x y average))
END
z3 "$work/q.smt2" > "$work/out" || true
grep -q '^unsat' "$work/out" || { echo "Z3 found a difference:"; cat "$work/out"; exit 1; } >&2
