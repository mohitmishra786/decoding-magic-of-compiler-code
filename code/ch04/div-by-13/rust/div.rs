// ANCHOR: pair
#[no_mangle]
pub extern "C" fn div13_rs(x: i32) -> i32 {
    x / 13
}

#[no_mangle]
pub extern "C" fn div_any_rs(x: i32, d: i32) -> i32 {
    x / d
}
// ANCHOR_END: pair
