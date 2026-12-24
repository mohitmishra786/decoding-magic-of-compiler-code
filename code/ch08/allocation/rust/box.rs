// ANCHOR: box
#[no_mangle]
pub extern "C" fn through_heap_rs(x: i32) -> i32 {
    let b = Box::new(x.wrapping_add(1));
    *b
}
// ANCHOR_END: box
