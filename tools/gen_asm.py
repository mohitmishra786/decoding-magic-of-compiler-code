"""Generate every assembly listing and compiler report in the book.

Usage: python3 tools/gen_asm.py [--table code/examples.toml] [--check]
                                [--only DIR] [--loose]

Run it inside the pinned compiler image (see `make listings`). The machine
decides the target: the amd64 image writes the x86-64 files and the arm64
image writes the Arm64 files. --check compares with the committed files and
fails on any difference. --loose reports differences without failing, for
the job that uses newer compilers. Both modes also test the property that
each listing is meant to show.
"""
import argparse
import concurrent.futures as futures
import difflib
import os
import pathlib
import platform
import re
import shlex
import subprocess
import sys
import tempfile
import tomllib

HOST = {"x86_64": "x86-64", "aarch64": "arm64"}[platform.machine()]
MARCH = {"x86-64": "", "x86-64-v3": "x86-64-v3", "x86-64-v4": "x86-64-v4",
         "arm64": "", "arm64-sve2": "armv9-a", "x86-64-windows": ""}
RUST_CPU = {"x86-64-v3": "x86-64-v3", "x86-64-v4": "x86-64-v4"}
LANG = {".c": "c", ".cc": "c++", ".rs": "rust", ".go": "go"}
WIDTH = 72


def sh(cmd, cwd, env=None):
    p = subprocess.run(cmd, cwd=cwd, capture_output=True, text=True,
                       env={**os.environ, **(env or {})})
    if p.returncode:
        raise RuntimeError(f"{shlex.join(cmd)}\n{p.stderr}")
    return p.stdout, p.stderr


def version(tool):
    text = {"gcc": ["gcc", "-dumpfullversion"], "clang": ["clang", "--version"],
            "rustc": ["rustc", "--version"], "go": ["go", "version"]}[tool]
    out = sh(text, ".")[0]
    number = re.search(r"\d+\.\d+(\.\d+)?", out)[0]
    return {"gcc": "GCC", "clang": "Clang", "rustc": "rustc", "go": "Go"}[tool] + " " + number


def command(tool, lang, target, flags, source):
    """The command as the reader would type it, without output options."""
    x86 = target.startswith("x86")
    if tool in ("gcc", "clang"):
        name = {"c": tool, "c++": {"gcc": "g++", "clang": "clang++"}[tool]}[lang]
        standard = [] if any(f.startswith("-std=") for f in flags) else \
            ["-std=c17" if lang == "c" else "-std=c++20"]
        cmd = [name, *standard, *flags]
        if target == "x86-64-windows":
            cmd.append("--target=x86_64-pc-windows-msvc")
        if MARCH[target]:
            cmd.append("-march=" + MARCH[target])
        return cmd + ["-S"] + (["-masm=intel"] if x86 else []) + [source]
    if tool == "rustc":
        cmd = ["rustc", "--crate-type=lib", "--emit=asm", *flags]
        if target in RUST_CPU:
            cmd += ["-C", "target-cpu=" + RUST_CPU[target]]
        return cmd + (["-C", "llvm-args=-x86-asm-syntax=intel"] if x86 else []) + [source]
    return ["go", "build", *flags, source]


def shorten(line):
    """Replace a mangled Rust name by its last part, and drop hash values."""
    def last(m):
        path, names = re.sub(r"Cs[0-9A-Za-z]+_", "C", m[0]), []
        while found := re.search(r"(\d+)_?", path):
            end = found.end() + int(found[1])
            names.append(path[found.end():end].lstrip("_"))
            path = path[end:]
        return names[-1] if names else m[0]
    line = re.sub(r"(\.Lanon)\.[0-9a-f]{32}", r"\1", line)
    return re.sub(r"\b_R[A-Z]\w+", last, line)


def cut_function(asm, name):
    """The instructions of one function, with the constants it refers to.

    GCC 16 prints symbol names in quotes in Intel syntax. They are removed.
    When two functions are identical a compiler may emit one of them and make
    the other name an alias. The alias is then the first line."""
    lines = re.sub(r'(?m)^((?!\s*\.(?:ascii|string|asciz)).*)$',
                   lambda m: re.sub(r'"([\w.$]+)"', r"\1", m[1]), asm).splitlines()
    start = next((i for i, s in enumerate(lines) if re.match(rf'"?{re.escape(name)}"?:', s)), None)
    if start is None:
        alias = re.search(rf"^\s*(?:\.set\s+)?{re.escape(name)}\s*[,=]\s*([\w.$]+)\s*$", "\n".join(lines), re.M)
        if alias and alias[1] != name:
            return [f"        .set    {name}, {alias[1]}", *cut_function(asm, alias[1])]
        raise RuntimeError(f"function {name} is not in the output")
    body = []
    for s in lines[start:]:
        if re.match(r"\s*\.(size|cfi_endproc|seh_endproc|def|globl)\b", s):
            break
        s = re.sub(r"\s+(#|//|@)\s.*$", "", s).rstrip()
        if not s.strip() or (re.match(r"\s*(\.(?!L)[\w.]+|#.*|//.*)(\s|$)", s)
                             and not re.match(r"\s*\.(long|quad|word|xword|byte|hword)\s+\(?\.L(?!tmp)", s)):
            continue  # a table of addresses stays, other directives go
        body.append(s)

    def labels(rows):
        return set(re.findall(r"\.L[\w.$]+", "\n".join(s for s in rows if not s.endswith(":"))))

    used = labels(body)
    tables = {}
    for label in sorted(used):
        at = next((i for i, s in enumerate(lines) if s.startswith(label + ":")), None)
        if at is None or any(s.startswith(label + ":") for s in body):
            continue
        rows = []
        for s in lines[at + 1:at + 33]:
            m = re.match(r"\s*\.(long|quad|word|xword|byte|zero|short|2byte|4byte|8byte)\s+([^#/]*)", s)
            if not m:
                break
            rows.append(f"        .{m[1]:<7}{m[2].strip()}")
        if rows:
            tables[label] = rows
        used |= labels(rows)
    body = [s for s in body if not (s.startswith(".L") and s.endswith(":") and s[:-1] not in used)]
    out = []
    for s in body:
        m = re.match(r"\s+(\S+)\s*(.*)$", s)
        out.append(f"        {m[1]:<7} {re.sub(r',(?=\S)', ', ', m[2])}".rstrip() if m else s)
    for label, rows in tables.items():
        out += [label + ":", *rows]
    return [shorten(s) for s in out]


def cut_go(dump, name):
    """Turn the disassembly of one Go function into a labelled listing."""
    rows = re.findall(r"^[ \t]*([0-9a-f]+):[ \t]+(\S+)[ \t]*(.*?)[ \t]*$", dump, re.M)
    if not rows:
        raise RuntimeError(f"function {name} is not in the binary")
    while rows and rows[-1][1] in ("int3", "nop", "udf", ".word", "xchg"):
        rows.pop()
    addresses = {r[0] for r in rows}
    found = [re.search(r"\b(?:0x)?([0-9a-f]+) <", r[2]) for r in rows]
    targets = {m[1] for m in found if m and m[1] in addresses}
    labels = {t: f".L{i}" for i, t in enumerate(sorted(targets, key=lambda t: int(t, 16)), 1)}
    out = [f"{name}:"]
    for addr, op, args in rows:
        if addr in labels:
            out.append(labels[addr] + ":")
        constant = re.search(r"[ \t]+# [0-9a-f]+ <([^>+]+)(?:\+0x[0-9a-f]+)?>$", args)
        if constant:  # name the constant, its distance changes with every build
            args = re.sub(r"\[rip\+0x[0-9a-f]+\]", lambda _: f"[rip+{constant[1]}]", args[:constant.start()])
        args = re.sub(r"[ \t]+//.*$", "", args)
        m = re.search(r"\b(?:0x)?([0-9a-f]+) <([^>+]+)(\+0x[0-9a-f]+)?>", args)
        if m:
            args = args[:m.start()] + (labels.get(m[1]) or m[2])
        out.append(f"        {op:<7} {re.sub(r',(?=\S)', ', ', args)}".rstrip())
    return out


def wrap(cmd, mark):
    lines, line = [], mark
    words = []
    for word in cmd:  # an option and its value stay together
        if words and words[-1] == "-C":
            words[-1] += " " + word
        else:
            words.append(word)
    for word in words:
        if len(line) + 1 + len(word) > WIDTH - 2:
            lines.append(line + " \\")
            line = mark + "  "
        line += " " + word
    return lines + [line]


def build(job, base):
    tool, target, item = job["tool"], job["target"], job["item"]
    source, name = item["source"], item["function"]
    lang = LANG[pathlib.Path(source).suffix]
    cmd = command(tool, lang, target, job["flags"], source)
    mark = "#" if target.startswith("x86") else "//"
    report = None
    with tempfile.TemporaryDirectory() as tmp:
        if tool == "go":
            exe = os.path.join(tmp, "prog")
            env = {"GOAMD64": "v3"} if target == "x86-64-v3" else {}
            err = sh(["go", "build", *job["flags"], "-o", exe, source], base,
                     {**env, "GOCACHE": os.path.join(tmp, "cache"), "GO111MODULE": "off"})[1]
            style = ["-M", "intel"] if target.startswith("x86") else []
            dump = sh(["objdump", "-d", *style, "--no-show-raw-insn", f"--disassemble=main.{name}", exe], base)[0]
            body = cut_go(dump, name)
            if env:
                cmd = ["GOAMD64=v3"] + cmd
            report = err if item.get("report") else None
        else:
            quiet = ["-fno-asynchronous-unwind-tables"] if tool in ("gcc", "clang") else []
            asm = os.path.join(tmp, "out.s")
            sh([*cmd, *quiet, "-o", asm], base)
            body = cut_function(pathlib.Path(asm).read_text(), name)
            if item.get("report") and tool != "rustc":
                options = {"gcc": ["-fopt-info-vec-optimized-missed"],
                           "clang": ["-Rpass=" + item["report"], "-Rpass-missed=" + item["report"],
                                     "-Rpass-analysis=" + item["report"]]}[tool]
                report = sh([*cmd, *options, "-o", "/dev/null"], base)[1]
    head = [f"{mark} {version(tool)}, {target}", *wrap(cmd, mark)]
    return head + body, report


def expected(job, body):
    """Check the property the example exists to show."""
    code = "\n".join(s for s in body if not s.startswith(("#", "//")))
    tags = {job["tool"], job["target"], job["target"].split("-v")[0]}
    for rule in job["item"].get("expect", []):
        if set(rule.get("only", [])) <= tags:
            for p in rule.get("has", []):
                if not re.search(p, code):
                    yield f"expected {p!r}, not found"
            for p in rule.get("hasnt", []):
                if re.search(p, code):
                    yield f"expected no {p!r}, found it"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--table", default="code/examples.toml")
    ap.add_argument("--check", action="store_true")
    ap.add_argument("--loose", action="store_true")
    ap.add_argument("--only", default="")
    args = ap.parse_args()
    table = pathlib.Path(args.table)
    jobs = []
    for ex in tomllib.loads(table.read_text())["example"]:
        base = table.parent / ex["dir"]
        if not ex["dir"].startswith(args.only):
            continue
        for item in ex.get("listing", []):
            for tool in item["compilers"]:
                for target in item["targets"]:
                    if target.startswith(HOST):
                        flags = item.get("flags_" + tool, item.get("flags", "-O2"))
                        jobs.append({"item": item, "tool": tool, "target": target, "base": base,
                                     "flags": shlex.split(flags)})
    bad = changed = 0
    with futures.ThreadPoolExecutor(os.cpu_count()) as pool:
        results = [pool.submit(build, j, j["base"]) for j in jobs]
        for job, result in zip(jobs, results):
            stem = f"{job['item']['name']}.{job['target']}.{job['tool']}"
            where = job["base"] / "listings"
            try:
                body, report = result.result()
            except RuntimeError as e:
                print(f"FAIL {where / stem}: {e}")
                bad += 1
                continue
            for problem in expected(job, body):
                print(f"PROPERTY {where / stem}: {problem}")
                bad += 1
            files = {stem + ".s": "\n".join(body) + "\n"}
            if report is not None:
                files[stem + ".txt"] = report
            for name, text in files.items():
                path = where / name
                old = path.read_text() if path.exists() else ""
                if old == text:
                    continue
                changed += 1
                if args.check or args.loose:
                    sys.stdout.writelines(difflib.unified_diff(
                        old.splitlines(True), text.splitlines(True), str(path), "regenerated"))
                else:
                    where.mkdir(parents=True, exist_ok=True)
                    path.write_text(text)
    print(f"{HOST}: {len(jobs)} listings, {changed} changed, {bad} problems")
    sys.exit(0 if args.loose else bool(bad or (args.check and changed)))


main()
