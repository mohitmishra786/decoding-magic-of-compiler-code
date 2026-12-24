// ANCHOR: bytes
#[no_mangle]
pub extern "C" fn read_little_rs(p: &[u8; 4]) -> u32 {
    u32::from_le_bytes(*p)
}
// ANCHOR_END: bytes
