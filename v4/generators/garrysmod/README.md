# Garry's Mod hooks

The local list in `hooks.txt` is a manually authored selection of common hooks.
It contains signatures only. The generator uses Python 3.9+ and its standard
library offline. It embeds a SHA-256 digest of the UTF-8 input lines normalized
to LF with one final newline. Output is UTF-8 without BOM, with CRLF endings.

Run from this directory to rebuild or verify the packaged declaration.

```sh
python generate.py
python generate.py --check
```

Each row starts with an event name, then zero or more space-separated
`parameter:Type` pairs, then an optional ` -> ` and space-separated return types.
Append `?` to a parameter name for an optional argument or to a return type for a
nullable result. The generator emits GM methods and hook.Add, Run and Call
overloads. For object identifiers the callback receives the identifier first.
Its exact type is left open. Arbitrary event names use fallback signatures.

For private hooks, provide a JSON array of additional signature strings.

```json
["PrivateHook player:Player rank?:number -> boolean?"]
```

```sh
python generate.py --extra private.json --output local/hooks.lua
```

Use this merged file in place of the packaged hooks file in a local copy.
Duplicate events are rejected. Keep private data outside release artifacts.

## DarkRP extension

`darkrp.txt` records the DarkRP-specific events. The extension adds methods and overloads to the same base contracts. Its list is checked for collisions with the base list. Build and verify it separately.

```sh
python generate.py --darkrp
python generate.py --darkrp --check
```

The extension accepts qualified record names and unions in parameter types. Enable `darkrp` in a project to load both packages through the declared dependency.
