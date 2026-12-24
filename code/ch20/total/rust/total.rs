// ANCHOR: rust
fn total(text: &[u8]) -> Option<i64> {
    let mut total = 0;
    for line in text.split_inclusive(|&b| b == b'\n') {
        let field = line.split(|&b| b == b',').nth(2)?;
        total += std::str::from_utf8(field).ok()?.parse::<i64>().ok()?;
    }
    Some(total)
}
// ANCHOR_END: rust

/// Returns -1 if a line has no number in the third column.
///
/// # Safety
/// `text` must point to `size` readable bytes.
#[no_mangle]
pub unsafe extern "C" fn total_rust(text: *const u8, size: usize) -> i64 {
    total(std::slice::from_raw_parts(text, size)).unwrap_or(-1)
}
