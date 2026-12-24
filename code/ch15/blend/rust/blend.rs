// ANCHOR: blend
fn blend(a: i32, b: i32) -> i32 {
    (3 * a + 5 * b + 4) >> 3
}

#[no_mangle]
pub fn row_rs(out: &mut [i32], a: &[i32], b: &[i32]) {
    for ((o, x), y) in out.iter_mut().zip(a).zip(b) {
        *o = blend(*x, *y);
    }
}
// ANCHOR_END: blend

/// # Safety
/// The three pointers must lead to n elements each.
#[no_mangle]
pub unsafe extern "C" fn row_rs_c(out: *mut i32, a: *const i32, b: *const i32, n: usize) {
    unsafe {
        row_rs(
            std::slice::from_raw_parts_mut(out, n),
            std::slice::from_raw_parts(a, n),
            std::slice::from_raw_parts(b, n),
        )
    }
}
