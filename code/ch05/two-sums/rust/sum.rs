/// # Safety
/// `p` must point to `n` numbers.
#[no_mangle]
pub unsafe extern "C" fn sum_int_rs(p: *const i32, n: usize) -> i32 {
    let a = unsafe { std::slice::from_raw_parts(p, n) };
    // ANCHOR: int
    a.iter().fold(0, |sum, x| sum.wrapping_add(*x))
    // ANCHOR_END: int
}

/// # Safety
/// `p` must point to `n` numbers.
#[no_mangle]
pub unsafe extern "C" fn sum_float_rs(p: *const f32, n: usize) -> f32 {
    let a = unsafe { std::slice::from_raw_parts(p, n) };
    // ANCHOR: float
    a.iter().fold(0.0, |sum, x| sum + x)
    // ANCHOR_END: float
}

/// # Safety
/// `p` must point to `n` numbers.
#[no_mangle]
pub unsafe extern "C" fn sum_lanes_rs(p: *const f32, n: usize) -> f32 {
    let a = unsafe { std::slice::from_raw_parts(p, n) };
    // ANCHOR: lanes
    let (blocks, rest) = a.as_chunks::<8>();
    let mut lanes = [0.0f32; 8];
    for block in blocks {
        for (lane, x) in lanes.iter_mut().zip(block) {
            *lane += x;
        }
    }
    lanes.iter().sum::<f32>() + rest.iter().sum::<f32>()
    // ANCHOR_END: lanes
}
