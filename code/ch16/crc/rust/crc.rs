// ANCHOR: crc
#[no_mangle]
pub fn crc_rs(mut crc: u32, data: &[u8]) -> u32 {
    for &byte in data {
        crc ^= byte as u32;
        for _ in 0..8 {
            crc = if crc & 1 != 0 { crc >> 1 ^ 0xEDB88320 } else { crc >> 1 };
        }
    }
    crc
}
// ANCHOR_END: crc

/// # Safety
/// The pointer must lead to n bytes.
#[no_mangle]
pub unsafe extern "C" fn crc_rs_c(crc: u32, p: *const u8, n: usize) -> u32 {
    crc_rs(crc, unsafe { std::slice::from_raw_parts(p, n) })
}
