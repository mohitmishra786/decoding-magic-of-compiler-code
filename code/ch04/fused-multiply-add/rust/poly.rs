// ANCHOR: pair
#[no_mangle]
pub extern "C" fn polynomial_rs(x: f32) -> f32 {
    3.0 * x * x + 2.0 * x + 1.0
}

#[no_mangle]
pub extern "C" fn polynomial_fused_rs(x: f32) -> f32 {
    (3.0 * x).mul_add(x, 2.0f32.mul_add(x, 1.0))
}
// ANCHOR_END: pair
