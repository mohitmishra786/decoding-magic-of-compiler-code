use std::mem::size_of;

// ANCHOR: types
pub struct Free {
    pub a: u8,
    pub b: u32,
    pub c: u8,
}

#[repr(C)]
pub struct LikeC {
    pub a: u8,
    pub b: u32,
    pub c: u8,
}
// ANCHOR_END: types

#[no_mangle]
pub extern "C" fn size_free_rs() -> usize {
    size_of::<Free>()
}

#[no_mangle]
pub extern "C" fn size_like_c_rs() -> usize {
    size_of::<LikeC>()
}

#[no_mangle]
pub extern "C" fn size_option_rs() -> usize {
    size_of::<Option<Box<u32>>>()
}
