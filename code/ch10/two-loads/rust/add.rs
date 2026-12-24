// ANCHOR: add
#[no_mangle]
pub fn add_twice_rs(a: &mut i32, b: &mut i32, x: &i32) {
    *a = a.wrapping_add(*x);
    *b = b.wrapping_add(*x);
}
// ANCHOR_END: add

/// # Safety
/// The pointers must be valid and must not overlap.
#[no_mangle]
pub unsafe extern "C" fn add_twice_from_c(a: *mut i32, b: *mut i32, x: *const i32) {
    unsafe { add_twice_rs(&mut *a, &mut *b, &*x) }
}
