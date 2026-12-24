extern "C" {
    fn step(x: i32) -> i32;
}

/// # Safety
/// `step` must be a function that takes and returns an int.
#[no_mangle]
pub unsafe extern "C" fn call_last_rs(x: i32) -> i32 {
    unsafe { step(x + 1) }
}
