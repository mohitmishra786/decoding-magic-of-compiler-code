// ANCHOR: last
#[no_mangle]
pub extern "C" fn is_last_rs(x: i32) -> bool {
    x + 1 < x
}
// ANCHOR_END: last

// ANCHOR: fits
#[no_mangle]
pub extern "C" fn fits_rs(used: i32, more: i32, size: i32) -> bool {
    match used.checked_add(more) {
        Some(total) => total <= size,
        None => false,
    }
}
// ANCHOR_END: fits
