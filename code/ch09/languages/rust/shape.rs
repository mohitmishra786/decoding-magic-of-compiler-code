// ANCHOR: trait
pub trait Shape {
    fn area(&self) -> i32;
}

pub struct Rect {
    pub w: i32,
    pub h: i32,
}

impl Shape for Rect {
    fn area(&self) -> i32 {
        self.w.wrapping_mul(self.h)
    }
}
// ANCHOR_END: trait

// ANCHOR: pair
#[no_mangle]
pub fn area_dyn(s: &dyn Shape) -> i32 {
    s.area()
}

pub fn area_generic<S: Shape>(s: &S) -> i32 {
    s.area()
}

#[no_mangle]
pub fn area_of_rect(r: &Rect) -> i32 {
    area_generic(r)
}
// ANCHOR_END: pair

#[no_mangle]
pub extern "C" fn area_rs(w: i32, h: i32) -> i32 {
    let r = Rect { w, h };
    let (a, b) = (area_dyn(&r), area_of_rect(&r));
    if a == b {
        a
    } else {
        -1
    }
}
