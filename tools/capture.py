"""Run the programs of the book and keep their output.

Usage: python3 tools/capture.py [--check]

Each [[program]] in code/examples.toml names a directory and the commands to
run there. The commands and what they print go to results/. Run it in the
pinned compiler image. --check fails when an output differs from the file.
`machines` limits a program whose output depends on the processor family.
"""
import difflib
import pathlib
import platform
import shutil
import subprocess
import sys
import tempfile
import tomllib

ROOT = pathlib.Path(__file__).resolve().parent.parent
WIDTH = 72


def wrap(line, end=""):
    """Break a line that is too long for the page. The rest is indented."""
    out = []
    while len(line) > WIDTH and " " in line[8:WIDTH - len(end)]:
        cut = line.rindex(" ", 8, WIDTH - len(end))
        out.append(line[:cut] + end)
        line = "    " + line[cut + 1:]
    return out + [line]


bad = 0
programs = tomllib.loads((ROOT / "code/examples.toml").read_text()).get("program", [])
programs = [p for p in programs if platform.machine() in p.get("machines", [platform.machine()])]
for p in programs:
    with tempfile.TemporaryDirectory() as tmp:
        work = pathlib.Path(tmp, "work")
        shutil.copytree(ROOT / "code" / p["dir"], work)
        out = []
        for command in p["commands"]:
            try:
                r = subprocess.run(command, shell=True, cwd=work, stdout=subprocess.PIPE,
                                   stderr=subprocess.STDOUT, text=True, timeout=120)
            except subprocess.TimeoutExpired:
                bad += 1
                print(f"{command}: no result after 120 s")
                break
            out += wrap(f"$ {command}", " \\")
            for line in r.stdout.splitlines():
                out += wrap(line)
            if r.returncode not in (0, *p.get("exit", [])):
                bad += 1
                print(f"{command}: exit {r.returncode}\n{r.stdout}")
    text = "\n".join(out) + "\n"
    path = ROOT / "results" / p["output"]
    old = path.read_text() if path.exists() else ""
    if "--check" in sys.argv:
        if old != text:
            bad += 1
            sys.stdout.writelines(difflib.unified_diff(old.splitlines(True), text.splitlines(True),
                                                       str(path.relative_to(ROOT)), "new run"))
    else:
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(text)
print(f"{len(programs)} programs, {bad} problems")
sys.exit(bool(bad))
