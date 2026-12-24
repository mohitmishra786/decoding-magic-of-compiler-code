# What a virtual call loads

## Question

`call_area` and `call_edges` call two virtual functions of the same object. How
do their listings differ, and what lies in front of the first slot of the table?

## Hint

Ask Clang 23.1.8, which writes only the call. GCC 16.2 adds a guess.

## Explanation

The object starts with a pointer to the table of its class. Both functions load
it from offset 0 of the object. `call_area` then calls the address at offset 0 of
the table, `call_edges` the one at offset 8.

The pointer leads to the first function and not to the start of the table. In
front of it lie the pointer to the type information, at -8, and the offset to the
top of the object, at -16. `results/ch09/table.txt` shows the whole table. The
functions follow the order of the declaration, and the destructor takes two
slots.

GCC compares the address with a function that it can see and has inlined. Both
functions of this file return 0, so GCC keeps one copy of the code, and the
listing of `call_edges` names `area`.

## Answer

They differ in one offset. A virtual call is two loads and an indirect call.
