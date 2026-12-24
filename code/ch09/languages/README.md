# The same call in four languages

## Question

In C and C++ the call needs two loads. rustc 1.100.1 compiles `area_dyn` to one
instruction. Where did the first load go?

## Hint

How large is `&dyn Shape`?

## Explanation

In C++ the object holds the pointer to the table. The C version builds the same
thing by hand, with a struct of function pointers.

In Rust, a `&dyn Shape` consists of two pointers, one to the data and one to the
table. Both arrive in registers. The function is at offset 24, behind the entries
for dropping the value, its size and its alignment. The `Rect` itself has no
hidden pointer and 8 bytes.

A Go interface value also has two words, a table and the data. Go 1.26.12 finds
the function at offset 24 of that table.

`area_generic` in Rust takes a type parameter. `area_of_rect` uses it for `Rect`,
and the product is inlined.

## Answer

The caller passes the address of the table together with the reference. An array
of such references needs twice the memory.
