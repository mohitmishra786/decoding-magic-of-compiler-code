// ANCHOR: contains
pub static CODES: [i32; 4] = [10, 20, 30, 40];

#[no_mangle]
pub extern "C" fn contains_rs(code: i32) -> bool {
    for i in 0..=4 {
        if CODES[i] == code {
            return true;
        }
    }
    false
}
// ANCHOR_END: contains
