// ANCHOR: sort
#[no_mangle]
pub fn sort_closure(a: &mut [i32]) {
    a.sort_unstable_by(|x, y| x.cmp(y));
}
// ANCHOR_END: sort

/// # Safety
/// The pointer must lead to n elements.
#[no_mangle]
pub unsafe extern "C" fn sort_rs(a: *mut i32, n: usize) {
    sort_closure(unsafe { std::slice::from_raw_parts_mut(a, n) })
}
