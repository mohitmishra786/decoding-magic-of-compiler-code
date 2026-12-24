// ANCHOR: fibonacci
#[no_mangle]
pub extern "C" fn fibonacci_rs(n: u32) -> u32 {
    if n < 2 {
        return n;
    }
    fibonacci_rs(n - 1).wrapping_add(fibonacci_rs(n - 2))
}
// ANCHOR_END: fibonacci
