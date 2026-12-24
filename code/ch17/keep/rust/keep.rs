// ANCHOR: keep
pub fn keep(out: &mut Vec<i32>, a: &[i32]) {
    out.clear();
    out.extend(a.iter().copied().filter(|&x| x > 0));
}
// ANCHOR_END: keep

/// # Safety
/// `a` must lead to n elements, and `out` to room for as many.
#[no_mangle]
pub unsafe extern "C" fn keep_rs(out: *mut i32, a: *const i32, n: usize) -> usize {
    let mut kept = Vec::new();
    unsafe {
        keep(&mut kept, std::slice::from_raw_parts(a, n));
        std::ptr::copy_nonoverlapping(kept.as_ptr(), out, kept.len());
    }
    kept.len()
}
