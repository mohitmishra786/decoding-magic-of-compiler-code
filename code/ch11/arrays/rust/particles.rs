// ANCHOR: move
#[no_mangle]
pub fn move_arrays_rs(x: &mut [f32], vx: &[f32], dt: f32) {
    for (x, vx) in x.iter_mut().zip(vx) {
        *x += vx * dt;
    }
}
// ANCHOR_END: move

/// # Safety
/// `x` and `vx` must point to `n` numbers each and must not overlap.
#[no_mangle]
pub unsafe extern "C" fn move_from_c(x: *mut f32, vx: *const f32, dt: f32, n: usize) {
    unsafe {
        move_arrays_rs(
            std::slice::from_raw_parts_mut(x, n),
            std::slice::from_raw_parts(vx, n),
            dt,
        )
    }
}
