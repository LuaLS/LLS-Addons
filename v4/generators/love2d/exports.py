"""Index LÖVE 11.5 registrations from love2d/love 6eb8d546736d5915a8b5af30b2cf33456dfdcb1a.

Usage: python exports.py <unpacked-love-root> <output.json>
Includes all build configurations, private functions and directly registered methods.
The base chain models C++ types. Stream and Threadable have no registration table.
Lua wrapper definitions are separate because they may override C++ methods conditionally.
Excludes boot scripts, callbacks, dynamic aliases, constants and runtime metamethods.
"""

import argparse
import json
from pathlib import Path
import re


REGISTRY = re.compile(r"luaL_Reg (\w+)\[\]\s*=\s*\{(.*?)\};", re.S)
ENTRY = re.compile(r'\{\s*"([\w.]+)",\s*(\w+)\s*\},?')
TYPE = re.compile(r'Type (\w+)::type\("(\w+)", &(\w+)::type\)')
REGISTER = re.compile(r"luax_register_type\(L, &(?:\w+::)*(\w+)::type, (.*?)nullptr\)")
DIRECT = re.compile(
    r'lua_pushc(?:function|closure)\(L, (\w+)(?:, \d+)?\);\s*'
    r'lua_setfield\(L, -2, "(\w+)"\);'
)
WRAPPER = re.compile(r'^[ \t]*function (([\w.]+)[.:](\w+))\(([^)]*)\)', re.M)


def record(file, line, impl):
    return {"file": file, "line": line, "impl": impl}


def read_table(file, text, match):
    methods = {}
    start = text.count("\n", 0, match.start(2)) + 1
    for number, line in enumerate(match[2].splitlines(), start):
        entry = line.partition("//")[0].strip()
        if not entry or entry.startswith("#") or re.fullmatch(r"\{\s*0,\s*0\s*\},?", entry):
            continue
        pair = ENTRY.fullmatch(entry)
        if not pair or pair[1] in methods:
            raise ValueError(f"{file}:{number}: unsupported or duplicate entry {entry}")
        methods[pair[1]] = record(file, number, pair[2])
    return methods


def direct_methods(file, text):
    return {
        match[2]: record(file, text.count("\n", 0, match.start()) + 1, match[1])
        for match in DIRECT.finditer(text) if not match[2].startswith("__")
    }


def lua_wrappers(root):
    owners = {}
    for path in sorted((root / "src/modules").rglob("wrap_*.lua")):
        text = path.read_text(encoding="utf-8")
        for match in WRAPPER.finditer(text):
            impl, owner, name, args = match.groups()
            methods = owners.setdefault(owner.replace("love_", "love."), {})
            item = record(path.relative_to(root).as_posix(), text.count("\n", 0, match.start()) + 1, impl)
            item["args"] = args
            if name in methods:
                methods[name].setdefault("alternatives", []).append(item)
            else:
                methods[name] = item
    return owners


def extract(root: Path) -> dict:
    """从官方源码根目录提取模块、类型、注册位置和 Lua 包装函数。"""
    root = Path(root)
    sources = {
        path.relative_to(root).as_posix(): path.read_text(encoding="utf-8")
        for folder in ("src/modules", "src/common")
        for path in sorted((root / folder).rglob("*.cpp"))
    }
    types = {
        cpp: (name, base, file)
        for file, text in sources.items()
        for cpp, name, base in TYPE.findall(text) if base != "Module"
    }
    runtime = "src/common/runtime.cpp"
    love = "src/modules/love/love.cpp"
    modules = {"love": {"file": love, "methods": direct_methods(love, sources[love])}}
    classes = {"Object": {"module": "love", "file": runtime, "base": None,
                          "methods": direct_methods(runtime, sources[runtime])}}
    loaders = {}
    for file, text in sources.items():
        tables = {m[1]: read_table(file, text, m) for m in REGISTRY.finditer(text)}
        if file == love:
            loaders = tables.pop("modules")
        module_name = re.search(r'w\.name = "(\w+)";', text)
        if module_name:
            module = "love." + module_name[1]
            table = re.search(r"w\.functions = (\w+);", text)[1]
            modules[module] = {"file": file, "methods": tables.pop(table)}
        for cpp, args in REGISTER.findall(text):
            name, base, _ = types[cpp]
            methods = {}
            for arg in args.split(","):
                table = arg.strip().split("::")[-1]
                if table in tables:
                    methods.update(tables.pop(table))
            classes[name] = {"module": "love." + file.split("/")[2], "file": file,
                             "base": base, "methods": methods}
        if tables:
            raise ValueError(f"{file}: unassigned registration tables {list(tables)}")

    for name, info in list(classes.items()):
        base = info["base"]
        if base and base not in classes:
            _, parent, file = types[base]
            classes[base] = {"module": info["module"] if file.startswith("src/modules/") else "love",
                             "file": file, "base": parent, "methods": {}}
    if set(modules) - {"love"} - loaders.keys():
        raise ValueError("Module has no loader")
    wrappers = lua_wrappers(root)
    unknown = wrappers.keys() - classes.keys() - modules.keys()
    if unknown:
        raise ValueError(f"Unknown Lua wrapper owners: {sorted(unknown)}")
    return {"modules": modules, "classes": classes, "loaders": loaders, "lua": wrappers}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("root", type=Path)
    parser.add_argument("output", type=Path)
    args = parser.parse_args()
    data = extract(args.root)
    payload = json.dumps(data, ensure_ascii=False, sort_keys=True, indent=2)
    args.output.write_bytes((payload + "\n").replace("\n", "\r\n").encode("utf-8"))
    for group in ("modules", "classes"):
        print(group, len(data[group]), "methods", sum(len(o["methods"]) for o in data[group].values()))
    print("Lua wrappers", sum(map(len, data["lua"].values())))


if __name__ == "__main__":
    main()
