// ANCHOR: pair
#[no_mangle]
pub extern "C" fn twice_half_rs(x: i32) -> i32 {
    x * 2 / 2
}

/// # Safety
/// `x * 2` must not overflow.
#[no_mangle]
pub unsafe extern "C" fn twice_half_unchecked_rs(x: i32) -> i32 {
    unsafe { x.unchecked_mul(2) / 2 }
}
// ANCHOR_END: pair
