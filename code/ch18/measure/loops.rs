#[no_mangle]
pub unsafe extern "C" fn sum_range(a: *const i32, from: i32, n: i32) -> i64 {
    let a = unsafe { std::slice::from_raw_parts(a, (from + n) as usize) };
    let mut sum = 0i64;
    let mut i = from;
    while i < from + n {
        sum += a[i as usize] as i64;
        i += 1;
    }
    sum
}

#[no_mangle]
pub unsafe extern "C" fn smooth(out: *mut i32, input: *const i32, width: i32, height: i32) {
    let size = (width * height) as usize;
    let a = unsafe { std::slice::from_raw_parts(input, size) };
    let out = unsafe { std::slice::from_raw_parts_mut(out, size) };
    for y in 1..height - 1 {
        for x in 1..width - 1 {
            let at = y * width + x;
            let sum = 4 * a[at as usize] + a[(at - 1) as usize] + a[(at + 1) as usize]
                + a[(at - width) as usize] + a[(at + width) as usize];
            out[at as usize] = sum / 8;
        }
    }
}

#[no_mangle]
pub unsafe extern "C" fn shell_sort(a: *mut i32, n: i32) {
    let a = unsafe { std::slice::from_raw_parts_mut(a, n as usize) };
    for gap in [701, 301, 132, 57, 23, 10, 4, 1] {
        for i in gap..n {
            let value = a[i as usize];
            let mut j = i;
            while j >= gap && a[(j - gap) as usize] > value {
                a[j as usize] = a[(j - gap) as usize];
                j -= gap;
            }
            a[j as usize] = value;
        }
    }
}
