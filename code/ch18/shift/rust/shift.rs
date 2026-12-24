// ANCHOR: bit
#[no_mangle]
pub extern "C" fn bit_rs(n: u32) -> u32 {
    1u32.checked_shl(n).unwrap_or(0)
}
// ANCHOR_END: bit
