# Dependences at two distances

## Question

`add_1_back` adds to each element the one before it. `add_8_back` adds the one
eight places before it. Which loop can work on eight elements at once?

## Hint

Write down which elements a block of eight needs, and when they are finished.

## Explanation

In `add_1_back`, element 2 needs the finished element 1. All results form one
chain, and lanes cannot help. GCC 16.2 and Clang 23.1.8 keep the loop scalar.
The Clang report names the line and the access.

In `add_8_back`, the elements 8 to 15 need the elements 0 to 7, and those are
finished before the block starts. Eight lanes fit exactly. Sixteen would not.

`add_next` reads the element after the current one. The vector loop loads the
old values before it stores anything, and the scalar loop reads the old values
too. So both compilers vectorize it.

## Answer

`add_8_back`. The distance between a store and the load that needs it is the
largest number of lanes that a loop can use.
