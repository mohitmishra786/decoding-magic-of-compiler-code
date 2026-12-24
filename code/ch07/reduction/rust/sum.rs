use std::thread;

// ANCHOR: scoped
pub fn sum_threads(a: &[u32], threads: usize) -> u32 {
    let size = a.len().div_ceil(threads).max(1);
    thread::scope(|scope| {
        let parts: Vec<_> = a
            .chunks(size)
            .map(|part| scope.spawn(move || sum(part)))
            .collect();
        parts
            .into_iter()
            .fold(0u32, |s, part| s.wrapping_add(part.join().unwrap()))
    })
}

fn sum(a: &[u32]) -> u32 {
    a.iter().fold(0, |sum, x| sum.wrapping_add(*x))
}
// ANCHOR_END: scoped

/// # Safety
/// `p` must point to `n` numbers.
#[no_mangle]
pub unsafe extern "C" fn sum_threads_rs(p: *const u32, n: usize) -> u32 {
    sum_threads(unsafe { std::slice::from_raw_parts(p, n) }, 4)
}
