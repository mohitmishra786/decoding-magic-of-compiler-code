// ANCHOR: days
#[no_mangle]
pub extern "C" fn days_rs(month: i32) -> i32 {
    match month {
        2 => 28,
        4 | 6 | 9 | 11 => 30,
        _ => 31,
    }
}
// ANCHOR_END: days
