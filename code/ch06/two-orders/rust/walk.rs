// ANCHOR: nested
#[no_mangle]
pub fn column_nested(a: &Vec<Vec<f32>>, column: usize) -> f32 {
    let mut sum = 0.0;
    for row in a {
        sum += row[column];
    }
    sum
}
// ANCHOR_END: nested

// ANCHOR: flat
#[no_mangle]
pub fn column_flat(a: &[f32], columns: usize, column: usize) -> f32 {
    let mut sum = 0.0;
    for row in a.chunks_exact(columns) {
        sum += row[column];
    }
    sum
}
// ANCHOR_END: flat

/// Lets the test in C call the functions above.
///
/// # Safety
/// `a` must point to `rows * columns` numbers.
#[no_mangle]
pub unsafe extern "C" fn column_rs(
    nested: bool,
    a: *const f32,
    rows: usize,
    columns: usize,
    column: usize,
) -> f32 {
    let a = unsafe { std::slice::from_raw_parts(a, rows * columns) };
    if nested {
        let copy: Vec<Vec<f32>> = a.chunks_exact(columns).map(|r| r.to_vec()).collect();
        column_nested(&copy, column)
    } else {
        column_flat(a, columns, column)
    }
}
