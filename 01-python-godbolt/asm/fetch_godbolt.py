"""Запрос ассемблера на Godbolt Compiler Explorer API.

Использование: python fetch_godbolt.py <compiler-id> <source.c> <out.asm>
Например: python fetch_godbolt.py cg142 ijk_ikj.c ijk_ikj_godot_gcc14.2.asm
Опции компилятора: -O2 -masm=intel (как в задании).
"""
import json
import sys
import urllib.request

compiler = sys.argv[1] if len(sys.argv) > 1 else "cg142"
src_path = sys.argv[2] if len(sys.argv) > 2 else "ijk_ikj.c"
out_path = sys.argv[3] if len(sys.argv) > 3 else "ijk_ikj_godbolt.asm"

source = open(src_path, encoding="utf-8").read()
payload = {
    "source": source,
    "options": {
        "userArguments": "-O2 -masm=intel",
        "filters": {
            "binary": False,
            "binaryObject": False,
            "commentOnly": True,
            "demangle": True,
            "directives": True,
            "execute": False,
            "intel": True,
            "labels": True,
            "libraryCode": False,
            "trim": False,
        },
        "tools": [],
        "libraries": [],
    },
}
req = urllib.request.Request(
    f"https://godbolt.org/api/compiler/{compiler}/compile",
    data=json.dumps(payload).encode("utf-8"),
    headers={
        "Content-Type": "application/json",
        "Accept": "application/json",
        "User-Agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64)",
    },
)
with urllib.request.urlopen(req, timeout=60) as resp:
    data = json.load(resp)

with open(out_path, "w", encoding="utf-8") as f:
    lines = []
    for item in data.get("asm", []):
        if isinstance(item, dict):
            lines.append(item.get("text", ""))
        else:
            lines.append(str(item))
    f.write("\n".join(lines) + "\n")
    for err in data.get("stderr", []):
        text = err.get("text", "") if isinstance(err, dict) else str(err)
        f.write(f"; stderr: {text}\n")
print(f"compiler={compiler}, code={data.get('code')}, lines={len(data.get('asm', []))} -> {out_path}")
if data.get("code", 0) != 0 or data.get("stderr"):
    print("STDERR:", data.get("stderr"))
