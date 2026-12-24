"""Test the examples and exercises of one chapter.

Usage: python3 tools/run_tests.py 04               test every example
       python3 tools/run_tests.py 04 --exercise 2  test your answer
       python3 tools/run_tests.py 04 --exercises   starters fail, solutions pass

An example is built from its sources in c/, cpp/ and rust/. C and C++ sources
are built twice: with the flags under test, and at -O0 with every function
renamed to ref_<name>. test/test.c calls both and compares. Go sources carry
their own test in main. Uses the compilers it finds: gcc, clang, rustc, go.
"""
import argparse
import concurrent.futures as futures
import os
import pathlib
import platform
import re
import shutil
import subprocess
import sys
import tempfile
import tomllib

CODE = pathlib.Path(__file__).resolve().parent.parent / "code"
STRICT = ["-Wall", "-Wextra", "-Werror"]
WARN = ["-std=c17", "-D_POSIX_C_SOURCE=200809L", *STRICT]
CPP = {"gcc": "g++", "clang": "clang++"}
SANITIZE = ["-O1", "-g", "-fsanitize=address,undefined", "-fno-sanitize-recover=all"]
MODES = {"-O0": ["-O0"], "-O2": ["-O2"], "-O3": ["-O3"], "sanitizers": SANITIZE}
if platform.machine() in ("x86_64", "AMD64"):
    MODES["-O2 -march=x86-64-v3"] = ["-O2", "-march=x86-64-v3"]


class Failed(Exception):
    pass


COMPILE = 600  # seconds. Clang with sanitizers needs over a minute for ch15/sites.


def sh(cmd, limit=120):
    env = {**os.environ, "GO111MODULE": "off"}
    try:
        p = subprocess.run([str(c) for c in cmd], capture_output=True, text=True, timeout=limit, env=env)
    except subprocess.TimeoutExpired:
        raise Failed(f"{' '.join(map(str, cmd))}: no result after {limit} s") from None
    if p.returncode:
        raise Failed(f"{' '.join(map(str, cmd))}\n{p.stdout}{p.stderr}".rstrip())
    return p.stdout


def functions(obj):
    """Names of the functions that an object file defines."""
    under = "_" if platform.system() == "Darwin" else ""
    names = re.findall(rf" T {under}(\w+)$", sh(["nm", obj]), re.M)
    return [n for n in names if not n.startswith("_Z")]  # C++ names stay


def rust_library(source, tmp):
    lib = tmp / f"lib{source.stem}_rs.a"
    sh(["rustc", "-D", "warnings", "-O", "--crate-type=staticlib", "-C", "panic=abort", "-o", lib, source])
    return lib


def test_c(example, cc, flags, more=(), plain_too=True):
    """Build the sources with one compiler and one set of flags, and run the test."""
    with tempfile.TemporaryDirectory() as name:
        tmp, objects = pathlib.Path(name), []
        cpp = sorted(example.glob("cpp/*.cc"))
        for source in sorted(example.glob("c/*.c")) + cpp:
            build = [CPP[cc], "-std=c++20", *STRICT] if source in cpp else [cc, *WARN]
            build += more
            tested, plain = tmp / f"{source.name}.o", tmp / f"ref_{source.name}.o"
            sh([*build, *flags, "-c", source, "-o", tested], COMPILE)
            if not plain_too:
                objects.append(tested)
                continue
            renames = [f"-D{f}=ref_{f}" for f in functions(tested)]
            sh([*build, "-O0", *renames, "-c", source, "-o", plain], COMPILE)
            objects += [tested, plain]
        rust = sorted(example.glob("rust/*.rs"))
        if rust and not shutil.which("rustc"):
            return "skipped, rustc not found"
        objects += [rust_library(r, tmp) for r in rust]
        exe = tmp / "test"
        extra = ["-lm"] + (["-lpthread", "-ldl"] if rust else [])
        main = tmp / "main.o"
        sh([cc, *WARN, *flags, "-I", CODE / "common", "-c", example / "test/test.c", "-o", main])
        sh([CPP[cc] if cpp else cc, *flags, *more, main, *objects, "-o", exe, *extra])
        return sh([exe]).strip()


def test_go(source):
    sh(["go", "vet", source])
    return sh(["go", "run", source]).strip().splitlines()[-1]


def compilers(wanted=None):
    found = [c for c in wanted or ("gcc", "clang") if shutil.which(c)]
    return found or sys.exit("no C compiler found")


def test_examples(chapter):
    jobs = {}
    with futures.ThreadPoolExecutor(os.cpu_count()) as pool:
        for ex in tomllib.loads((CODE / "examples.toml").read_text())["example"]:
            if not ex["id"].startswith(chapter + "-"):
                continue
            here = CODE / ex["dir"]
            for cc in compilers(ex.get("test_compilers")):
                for label, flags in MODES.items():
                    jobs[f"{ex['dir']}: {cc} {label}"] = pool.submit(test_c, here, cc, flags, ex.get("test_flags", []),
                                                                           ex.get("reference", True))
            for source in here.glob("go/*.go"):
                if shutil.which("go"):
                    jobs[f"{ex['dir']}: go"] = pool.submit(test_go, source)
    if not jobs:
        sys.exit(f"no examples for chapter {chapter}")
    return report(jobs)


def report(jobs):
    bad = 0
    for label, job in jobs.items():
        try:
            print(f"pass  {label}  {job.result()}")
        except Failed as e:
            bad += 1
            print(f"FAIL  {label}\n{e}")
    print(f"{len(jobs)} tests, {bad} failed")
    return bad


def strip_comments(text):
    return re.sub(r"/\*.*?\*/|//[^\n]*", "", text, flags=re.S)


def test_exercise(entry, answer):
    """Check one answer: the words it may not use, its results, its assembly.

    An exercise without a C answer has its own script in `check`."""
    if "check" in entry:
        sh(["sh", CODE / entry["dir"] / entry["check"], answer])
        return "ok"
    source = next(p for p in sorted(answer.iterdir()) if p.suffix in (".c", ".cc") and p.name != "test.c")
    text = strip_comments(source.read_text())
    for word in entry.get("forbid", []):
        if re.search(word, text):
            raise Failed(f"{source.name} still uses {re.search(word, text)[0]!r}")
    with tempfile.TemporaryDirectory() as tmp:
        exe = pathlib.Path(tmp, "test")
        level, more = entry.get("flags", "-O2"), entry.get("test_flags", [])
        for cc in compilers(entry.get("test_compilers")):
            cpp = source.suffix == ".cc"
            build = [CPP[cc], "-std=c++20", *STRICT] if cpp else [cc, *WARN]
            for flags in ([level, *more], [*SANITIZE, *more]):
                main, answered = pathlib.Path(tmp, "main.o"), pathlib.Path(tmp, "answer.o")
                sh([cc, *WARN, *flags, "-I", CODE / "common", "-c", CODE / entry["dir"] / "test.c", "-o", main])
                sh([*build, *flags, "-c", source, "-o", answered], COMPILE)
                sh([build[0], *flags, main, answered, "-o", exe])
                sh([exe])
            asm = sh([*build, level, *more, "-S", source, "-o", "-"])
            for word in entry.get("asm_forbid", []):
                if re.search(word, asm):
                    raise Failed(f"{cc} {level}: the results are right, but the code still has "
                                 f"{re.search(word, asm)[0].strip()!r}")
            for word in entry.get("asm_require", []):
                if not re.search(word, asm):
                    raise Failed(f"{cc} {level}: the program runs, but its code has nothing like {word!r}")
    return "ok"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("chapter")
    ap.add_argument("--exercise", type=int)
    ap.add_argument("--exercises", action="store_true")
    args = ap.parse_args()
    chapter = f"{int(args.chapter):02d}"
    if args.exercise is None and not args.exercises:
        sys.exit(bool(test_examples(chapter)))
    table = tomllib.loads((CODE / "examples.toml").read_text())
    entries = [e for e in table.get("exercise", []) if e["id"].startswith(chapter + "-")]
    if args.exercise:
        entry = next((e for e in entries if e["id"] == f"{chapter}-{args.exercise}"), None)
        if not entry:
            sys.exit(f"chapter {chapter} has no exercise {args.exercise}")
        try:
            test_exercise(entry, CODE / entry["dir"])
        except Failed as e:
            sys.exit(f"exercise {entry['id']}: not yet\n{e}")
        print(f"exercise {entry['id']}: solved")
        return
    bad = 0
    for entry in entries:
        here = CODE / entry["dir"]
        for answer, should_pass in ((here, False), (CODE / entry["solution"], True)):
            try:
                test_exercise(entry, answer)
                passed, why = True, ""
            except Failed as e:
                passed, why = False, str(e)
            what = "solution passes" if should_pass else "starter fails"
            print(f"{'pass' if passed == should_pass else 'FAIL'}  {entry['id']} {what}")
            if passed != should_pass:
                bad += 1
                print(why or "the starter passes, so the test checks nothing")
    print(f"{len(entries)} exercises, {bad} problems")
    sys.exit(bool(bad or not entries))


main()
