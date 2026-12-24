use std::hint::black_box;

fn sum(a: &[i32]) -> i32 {
    a.iter().fold(0, |s, x| s.wrapping_add(*x))
}

/// # Safety
/// `p` must point to `n` numbers.
#[no_mangle]
pub unsafe extern "C" fn sum_unused_rs(p: *const i32, n: usize) {
    let a = unsafe { std::slice::from_raw_parts(p, n) };
    // ANCHOR: unused
    let _ = sum(a);
    // ANCHOR_END: unused
}

/// # Safety
/// `p` must point to `n` numbers.
#[no_mangle]
pub unsafe extern "C" fn sum_kept_rs(p: *const i32, n: usize) {
    let a = unsafe { std::slice::from_raw_parts(p, n) };
    // ANCHOR: kept
    black_box(sum(a));
    // ANCHOR_END: kept
}
