# A call at the end

## Question

Two functions call `step`. One returns the result as it is, the other adds 1
to it. Why does only one of them contain a `call`?

## Hint

What does the function still have to do when `step` returns?

## Explanation

`call_last` has nothing left to do. GCC 16.2, Clang 23.1.8 and rustc 1.100.1
end it with `jmp step`. When `step` returns, it returns to the caller of
`call_last`. This is called a tail call.

`call_then_add` has to add 1 afterwards, so it needs to come back. It uses
`call`, which puts a return address on the stack.

Go 1.26.12 uses `CALL` in both cases. Its compiler does not turn calls at the
end into jumps.

## Answer

A call becomes a jump when nothing follows it. To get the jump, pass the
remaining work to the called function as an argument.
