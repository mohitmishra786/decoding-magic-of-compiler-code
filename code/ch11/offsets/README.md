# Two orders of one struct

## Question

`by_topic` and `by_size` have the same members. How large are they, and which
bytes are padding? What does Rust do with the same problem?

## Hint

A `double` may only start at a multiple of 8.

## Explanation

In `by_topic`, `price` cannot follow `kind` directly, so bytes 1 to 7 stay empty.
`amount` needs a multiple of 4, so bytes 17 to 19 stay empty as well. The size is
24. In `by_size` the members are sorted by alignment, and the only gap is at the
end, where the size is rounded up to a multiple of 8. The size is 16.

The loops show the difference as the step from one price to the next, 24 or 16
bytes.

`Free` in Rust has 8 bytes, because rustc 1.100.1 sorts the members itself.
`LikeC` with `#[repr(C)]` has 12. `Option<Box<u32>>` has 8, since a `Box` is never
null and the null address can stand for `None`.

In C++, `Message` puts its `flag` into the padding of its base class. `Tagged`
gives no room to an empty member.

## Answer

24 and 16 bytes. The first has gaps of 7 and 3 bytes, the second one of 2 at the
end. Rust chooses the order itself.
