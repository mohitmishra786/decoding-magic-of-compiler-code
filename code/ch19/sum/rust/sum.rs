use std::slice;

// ANCHOR: algebraic
fn sum_algebraic(a: &[f32]) -> f32 {
    let mut sum = 0.0f32;
    for &x in a {
        sum = sum.algebraic_add(x);
    }
    sum
}
// ANCHOR_END: algebraic

/// # Safety
/// `a` must lead to n numbers.
#[no_mangle]
pub unsafe extern "C" fn sum_algebraic_rs(a: *const f32, n: usize) -> f32 {
    sum_algebraic(unsafe { slice::from_raw_parts(a, n) })
}

/// # Safety
/// `a` must lead to n numbers.
#[no_mangle]
pub unsafe extern "C" fn sum_simple_rs(a: *const f32, n: usize) -> f32 {
    unsafe { slice::from_raw_parts(a, n) }.iter().sum()
}
