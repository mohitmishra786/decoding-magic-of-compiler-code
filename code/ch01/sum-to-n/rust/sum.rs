// ANCHOR: sum
#[no_mangle]
pub extern "C" fn sum_to_rs(n: i32) -> i32 {
    (1..=n).sum()
}
// ANCHOR_END: sum
