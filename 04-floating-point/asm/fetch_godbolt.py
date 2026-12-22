"""Запрос листинга на Godbolt Compiler Explorer API.

Использование:
  python fetch_godbolt.py <compiler-id> <source.c> <out.s> <userArguments> [intel|att]

Локальные #include "..." разворачиваются в текст (Godbolt компилирует один файл).
"""
import json
import os
import re
import sys
import urllib.request


def read_with_local_includes(path, seen=None):
    if seen is None:
        seen = set()
    path = os.path.abspath(path)
    if path in seen:
        return ""
    seen = seen | {path}
    text = open(path, encoding="utf-8").read()
    base = os.path.dirname(path)

    def repl(m):
        inc = os.path.join(base, m.group(1))
        if os.path.exists(inc):
            return read_with_local_includes(inc, seen)
        return m.group(0)

    return re.sub(r'^[ \t]*#[ \t]*include[ \t]*"([^"]+)"[ \t]*$', repl, text,
                  flags=re.M)


def main():
    compiler = sys.argv[1]
    src_path = sys.argv[2]
    out_path = sys.argv[3]
    user_args = sys.argv[4] if len(sys.argv) > 4 else "-O2"
    intel = (sys.argv[5] if len(sys.argv) > 5 else "att") == "intel"

    source = read_with_local_includes(src_path)
    payload = {
        "source": source,
        "options": {
            "userArguments": user_args,
            "filters": {
                "binary": False,
                "binaryObject": False,
                "commentOnly": True,
                "demangle": True,
                "directives": True,
                "execute": False,
                "intel": intel,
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
    with urllib.request.urlopen(req, timeout=90) as resp:
        data = json.load(resp)

    lines = []
    for item in data.get("asm", []):
        lines.append(item.get("text", "") if isinstance(item, dict) else str(item))
    text = "\n".join(lines) + "\n"
    for err in data.get("stderr", []) or []:
        msg = err.get("text", "") if isinstance(err, dict) else str(err)
        if msg.strip():
            text += f"; stderr: {msg}\n"
    with open(out_path, "w", encoding="utf-8", newline="\n") as f:
        f.write(text)
    print(f"{compiler} [{user_args}] ({src_path}) -> {out_path}: "
          f"code={data.get('code')}, lines={len(lines)}")
    if data.get("code", 0) != 0 or data.get("stderr"):
        print("STDERR:", data.get("stderr"))


if __name__ == "__main__":
    main()
