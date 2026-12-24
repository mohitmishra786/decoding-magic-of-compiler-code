// ANCHOR: saxpy
#[no_mangle]
pub fn saxpy_rs(y: &mut [f32], x: &[f32], a: f32) {
    for (y, x) in y.iter_mut().zip(x) {
        *y += a * x;
    }
}
// ANCHOR_END: saxpy

/// # Safety
/// `y` and `x` must point to `n` numbers each and must not overlap.
#[no_mangle]
pub unsafe extern "C" fn saxpy_from_c(y: *mut f32, x: *const f32, a: f32, n: i32) {
    let n = n as usize;
    unsafe {
        saxpy_rs(
            std::slice::from_raw_parts_mut(y, n),
            std::slice::from_raw_parts(x, n),
            a,
        )
    }
}
