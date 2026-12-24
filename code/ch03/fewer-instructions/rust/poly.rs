/// # Safety
/// `c` must point to 8 coefficients.
#[no_mangle]
pub unsafe extern "C" fn horner_rs(x: f64, c: *const f64) -> f64 {
    let c = unsafe { &*(c as *const [f64; 8]) };
    // ANCHOR: horner
    c.iter().rev().fold(0.0, |sum, k| sum * x + k)
    // ANCHOR_END: horner
}
