"""Write code/INDEX.md, the list of all examples and exercises.

Usage: python3 tools/gen_index.py [--check]

--check fails when the file is out of date or an example lacks a part.
"""
import pathlib
import sys
import tomllib

CODE = pathlib.Path(__file__).resolve().parent.parent / "code"
NAMES = {"c": "C", "cpp": "C++", "rust": "Rust", "go": "Go"}

table = tomllib.loads((CODE / "examples.toml").read_text())
out = ["# Examples", "", "Made by `make index` from [examples.toml](examples.toml).", "",
       "| Example | Question | What it shows | Languages | Targets |", "|---|---|---|---|---|"]
problems = []
for e in table["example"]:
    here = CODE / e["dir"]
    languages = [NAMES[d] for d in NAMES if (here / d).is_dir()]
    targets = sorted({t for item in e.get("listing", []) for t in item["targets"]}) or ["arm64", "x86-64"]
    out.append(f"| {e['id']} | [{e['title']}]({e['dir']}/README.md) | {e['idea']} | "
               f"{', '.join(languages)} | {', '.join(targets)} |")
    readme = here / "README.md"
    text = readme.read_text() if readme.is_file() else ""
    for heading in ("## Question", "## Hint", "## Explanation", "## Answer"):
        if heading not in text:
            problems.append(f"{e['dir']}/README.md: no section {heading[3:]!r}")
    if not (here / "test/test.c").is_file():
        problems.append(f"{e['dir']}: no test")
out += ["", "# Exercises", "", "| Exercise | Task | Solution |", "|---|---|---|"]
for x in table.get("exercise", []):
    out.append(f"| {x['id']} | [{x['title']}]({x['dir']}/) | [solution]({x['solution']}/) |")
text = "\n".join(out) + "\n"
index = CODE / "INDEX.md"
if "--check" in sys.argv:
    if not index.is_file() or index.read_text() != text:
        problems.append("code/INDEX.md is out of date, run make index")
else:
    index.write_text(text)
print("\n".join(problems))
print(f"{len(table['example'])} examples, {len(problems)} problems")
sys.exit(bool(problems))
