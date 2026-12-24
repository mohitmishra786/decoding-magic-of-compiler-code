// ANCHOR: index
#[no_mangle]
pub fn dot_index(a: &[u32], b: &[u32], n: usize) -> u32 {
    let mut sum = 0u32;
    for i in 0..n {
        sum = sum.wrapping_add(a[i].wrapping_mul(b[i]));
    }
    sum
}
// ANCHOR_END: index

// ANCHOR: zip
#[no_mangle]
pub fn dot_zip(a: &[u32], b: &[u32]) -> u32 {
    a.iter()
        .zip(b)
        .fold(0, |sum, (x, y)| sum.wrapping_add(x.wrapping_mul(*y)))
}
// ANCHOR_END: zip

// ANCHOR: slice
#[no_mangle]
pub fn dot_slice(a: &[u32], b: &[u32], n: usize) -> u32 {
    let (a, b) = (&a[..n], &b[..n]);
    let mut sum = 0u32;
    for i in 0..n {
        sum = sum.wrapping_add(a[i].wrapping_mul(b[i]));
    }
    sum
}
// ANCHOR_END: slice

/// Lets the test in C call the three functions above.
///
/// # Safety
/// `a` and `b` must point to `n` numbers each.
#[no_mangle]
pub unsafe extern "C" fn dot_rs(k: i32, a: *const u32, b: *const u32, n: usize) -> u32 {
    let a = unsafe { std::slice::from_raw_parts(a, n) };
    let b = unsafe { std::slice::from_raw_parts(b, n) };
    match k {
        0 => dot_index(a, b, n),
        1 => dot_zip(a, b),
        _ => dot_slice(a, b, n),
    }
}
