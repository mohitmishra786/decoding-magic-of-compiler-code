// ANCHOR: power
fn power(base: i32, exponent: u32) -> i32 {
    let mut result: i32 = 1;
    for _ in 0..exponent {
        result = result.wrapping_mul(base);
    }
    result
}

#[no_mangle]
pub extern "C" fn cube_rs(x: i32) -> i32 {
    power(x, 3)
}
// ANCHOR_END: power
