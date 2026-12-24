# One call, five forms

## Question

Five functions call `area()` on a rectangle. For which of them can the compiler
know the target?

## Hint

For each parameter type, ask whether another file could contain a class that
fits as well.

## Explanation

`through_object` creates the object, so its type is known. `through_name` names
the class, and the language says that this is not a virtual call. `through_final`
takes a class that nothing can derive from. In all three, GCC 16.2 and Clang
23.1.8 inline the product.

`through_open` takes a `Rect`, and another file may derive from `Rect`.
`through_base` takes any `Shape`. Clang calls through the table in both cases.

GCC guesses. It sees one function that fits, loads the address from the table,
and compares. If the guess is right, the inlined product runs. If not, the code
jumps to the address. The result is right for classes that GCC has not seen.

## Answer

For three of the five. Write `final` where no class derives from yours, and
`through_open` becomes the fourth.
