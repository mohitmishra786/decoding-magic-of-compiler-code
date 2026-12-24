use std::mem::size_of;
use std::sync::atomic::AtomicU64;

// ANCHOR: types
pub struct Together(pub AtomicU64);

#[repr(align(64))]
pub struct Apart(pub AtomicU64);
// ANCHOR_END: types

#[no_mangle]
pub extern "C" fn counter_size_rs(apart: bool) -> usize {
    if apart {
        size_of::<[Apart; 4]>()
    } else {
        size_of::<[Together; 4]>()
    }
}
