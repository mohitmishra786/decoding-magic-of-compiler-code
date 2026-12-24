// ANCHOR: search
#[no_mangle]
pub fn search_rs(a: &[i32], x: i32) -> usize {
    a.partition_point(|&y| y < x)
}
// ANCHOR_END: search

/// # Safety
/// `a` must point to `n` numbers.
#[no_mangle]
pub unsafe extern "C" fn search_from_c(a: *const i32, n: usize, x: i32) -> usize {
    unsafe { search_rs(std::slice::from_raw_parts(a, n), x) }
}
