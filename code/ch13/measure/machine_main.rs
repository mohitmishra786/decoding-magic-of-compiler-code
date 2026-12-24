#[path = "../machine/rust/machine.rs"]
mod machine;

use std::time::Instant;

fn main() {
    let name = std::env::args().nth(1).unwrap_or_default();
    let mut times: Vec<f64> = (0..31)
        .map(|_| {
            let start = Instant::now();
            std::hint::black_box(machine::collatz_rs(std::hint::black_box(30000)));
            start.elapsed().as_secs_f64() * 1e3
        })
        .collect();
    times.sort_by(f64::total_cmp);
    println!("{name}: median {:.2} ms, from {:.2} to {:.2}", times[15], times[0], times[30]);
}
