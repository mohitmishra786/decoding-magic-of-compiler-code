# Machines

What the GitHub runners were on 2026-12-24, from three jobs per label. The
processor behind an x86 label changes from job to job, so every result file in
this repository records its own.

| Label | Processors seen | Vector extensions | Hardware counters |
|---|---|---|---|
| `ubuntu-24.04` | AMD EPYC 9V74, AMD EPYC 9V45, Intel Xeon 6975P-C | AVX2 and AVX-512 on all three | On the Intel machine only |
| `ubuntu-24.04-arm` | Neoverse N2, three times | NEON and SVE2 | Yes |
| `macos-15` | Apple M1, virtual, three times | NEON | Not tested |
| `macos-15-intel` | Intel Core i7-8700B, three times | AVX2, no AVX-512 | Not tested |

Other runs found two more x86 processors, AMD EPYC 7763 and Intel Xeon
Platinum 8573C. The EPYC 7763 has no AVX-512, so a program that needs AVX-512
has to test for it at run time.

The four processors of an x86 runner are two cores with two threads each, so
a program with four threads shares each core. The Arm runner has four cores
with one thread each.

On both AMD machines `perf stat` reported that the cycle counter is not
supported. The Arm machines counted user-mode cycles and instructions after
`kernel.perf_event_paranoid` was set to -1. The book therefore takes hardware
counts from the Arm runners, and instruction and cache counts for x86 from
Cachegrind.

Caches of the Arm runner, from `lscpu`: 64 KiB of L1 data and 1 MiB of L2 for
each of its 4 cores, and 128 MiB of L3.
