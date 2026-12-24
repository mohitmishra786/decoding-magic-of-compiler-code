// ANCHOR: element
fn element(a: &[i32], i: usize) -> i32 {
    a[i]
}
// ANCHOR_END: element

/// # Safety
/// `p` must point to `n` numbers.
#[no_mangle]
pub unsafe extern "C" fn element_rs(p: *const i32, n: usize, i: usize) -> i32 {
    element(unsafe { std::slice::from_raw_parts(p, n) }, i)
}
