// ANCHOR: pair
#[no_mangle]
pub extern "C" fn count_by_clear_rs(mut x: u32) -> u32 {
    let mut count = 0;
    while x != 0 {
        x &= x - 1;
        count += 1;
    }
    count
}

#[no_mangle]
pub extern "C" fn count_ones_rs(x: u32) -> u32 {
    x.count_ones()
}
// ANCHOR_END: pair
