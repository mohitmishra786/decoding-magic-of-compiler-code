// The interpreter in Rust. The test
// compares its result with the other versions.
#[derive(Clone, Copy)]
pub enum Step {
    Set(usize, i64),
    Add(usize, usize, usize),
    Triple(usize, usize),
    Odd(usize, usize),
    Half(usize, usize),
    Less(usize, usize, usize),
    JumpIf(usize, usize),
    Jump(usize),
    Halt(usize),
}

// ANCHOR: run
pub fn run(program: &[Step], limit: i64) -> Option<i64> {
    let mut r = [limit, 0, 0, 0, 0, 0, 0, 0];
    let mut at = 0;
    loop {
        let step = program[at];
        at += 1;
        match step {
            Step::Set(a, number) => r[a] = number,
            Step::Add(a, b, c) => r[a] = r[b].checked_add(r[c])?,
            Step::Triple(a, b) => r[a] = r[b].checked_mul(3)?.checked_add(1)?,
            Step::Odd(a, b) => r[a] = r[b] & 1,
            Step::Half(a, b) => r[a] = r[b] >> 1,
            Step::Less(a, b, c) => r[a] = (r[b] < r[c]) as i64,
            Step::JumpIf(a, to) => if r[a] != 0 { at = to },
            Step::Jump(to) => at = to,
            Step::Halt(a) => return Some(r[a]),
        }
    }
}
// ANCHOR_END: run

/// Runs the program for the numbers below `limit`.
#[no_mangle]
pub extern "C" fn collatz_rs(limit: i64) -> i64 {
    let program = [
        Step::Set(1, 1),
        Step::Set(2, 0),
        Step::Set(3, 1),
        Step::Less(4, 1, 0),
        Step::JumpIf(4, 6),
        Step::Halt(2),
        Step::Add(5, 1, 7),
        Step::Less(4, 3, 5),
        Step::JumpIf(4, 11),
        Step::Add(1, 1, 3),
        Step::Jump(3),
        Step::Add(2, 2, 3),
        Step::Odd(6, 5),
        Step::JumpIf(6, 16),
        Step::Half(5, 5),
        Step::Jump(7),
        Step::Triple(5, 5),
        Step::Jump(7),
    ];
    run(std::hint::black_box(&program), limit).unwrap_or(-1)
}
