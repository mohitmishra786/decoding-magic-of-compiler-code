// ANCHOR: clear
#[no_mangle]
pub fn clear_rs(a: &mut [i32]) {
    for x in a.iter_mut() {
        *x = 0;
    }
}
// ANCHOR_END: clear

/// # Safety
/// The pointer must lead to n elements.
#[no_mangle]
pub unsafe extern "C" fn clear_rs_c(a: *mut i32, n: usize) {
    clear_rs(unsafe { std::slice::from_raw_parts_mut(a, n) })
}
