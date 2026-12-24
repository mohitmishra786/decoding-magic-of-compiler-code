"""Run the measurements of the book on this machine.

Usage: python3 tools/measure.py OUT [chapter ...]

Each [[measure]] in code/examples.toml names a directory and the commands to
run there. OUT/chNN/<name>.txt gets what is needed to repeat the run, the
commands, and what they printed. An entry may list `machines`, for a
measurement that makes sense on one architecture only.
"""
import datetime
import os
import pathlib
import platform
import re
import shutil
import subprocess
import sys
import tempfile
import tomllib

ROOT = pathlib.Path(__file__).resolve().parent.parent
TOOLS = {"gcc": ("GCC", ["gcc", "-dumpfullversion"]), "g++": ("GCC", ["gcc", "-dumpfullversion"]),
         "clang": ("Clang", ["clang", "--version"]), "clang++": ("Clang", ["clang", "--version"]),
         "rustc": ("rustc", ["rustc", "--version"]), "go": ("Go", ["go", "version"])}


def compilers(commands, base):
    """The versions of all compilers that the commands and their scripts run."""
    names, text = {}, " ".join(commands)
    for script in re.findall(r"\S+\.sh\b", text):
        text += "".join(f.read_text() for f in [base / script, *base.glob("*/" + script)] if f.exists())
    for word in re.findall(r"[\w+]+", text):
        if word in TOOLS:
            label, command = TOOLS[word]
            names[label] = re.search(r"\d+\.\d+(\.\d+)?", subprocess.check_output(command, text=True))[0]
    return ", ".join(f"{k} {v}" for k, v in names.items())


def header(commands, base):
    cpu = os.environ.get("CPU_NAME", "").strip() or "unknown"
    return "\n".join([
        f"CPU:      {cpu}, {os.cpu_count()} CPUs",
        f"System:   {platform.system()} {platform.release()}, {platform.machine()}",
        f"Compiler: {compilers(commands, base)}",
        f"Commit:   {os.environ.get('GITHUB_SHA', 'unknown')}",
        f"Date:     {datetime.datetime.now(datetime.UTC):%Y-%m-%d}", ""])


out, chapters = pathlib.Path(sys.argv[1]).resolve(), {f"{int(a):02d}" for a in sys.argv[2:]}
bad = 0
for m in tomllib.loads((ROOT / "code/examples.toml").read_text()).get("measure", []):
    chapter, name = m["output"].split("/")
    if chapters and chapter[2:] not in chapters or platform.machine() not in m.get("machines", [platform.machine()]):
        continue
    lines = [header(m["commands"], ROOT / "code" / m["dir"])]
    with tempfile.TemporaryDirectory() as tmp:
        work = pathlib.Path(tmp, "work")
        shutil.copytree(ROOT / "code" / m["dir"], work)
        shutil.copytree(ROOT / "code/common", pathlib.Path(tmp, "common"))
        for command in m["commands"]:
            r = subprocess.run(command, shell=True, cwd=work, stdout=subprocess.PIPE,
                               stderr=subprocess.STDOUT, text=True, timeout=600)
            lines += [f"$ {command}", r.stdout.rstrip("\n")] if r.stdout else [f"$ {command}"]
            if r.returncode:
                bad += 1
                lines.append(f"exit {r.returncode}")
                break
    text = "\n".join(lines) + "\n"
    print(f"== {m['output']}\n{text}", flush=True)
    (out / chapter).mkdir(parents=True, exist_ok=True)
    (out / chapter / name).write_text(text)
sys.exit(bool(bad))
