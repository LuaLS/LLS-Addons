# LÖVE 11.5 bindings

Use Python 3.9 or later and an unpacked [LÖVE source tree](https://github.com/love2d/love/tree/6eb8d546736d5915a8b5af30b2cf33456dfdcb1a). Run these commands from this directory. The checkout is used as data and no game or build script is run.

```sh
python -B build.py /path/to/love ../../packages/love2d/library
python -B build.py /path/to/love ../../packages/love2d/library --check
```

`exports.py` reads the binding registrations, Lua wrappers and parent relationships from the engine. Use `python -B exports.py /path/to/love exports.json` outside the package to inspect a new revision. Check the difference before editing the maintained signatures. Every public method in the extracted catalog needs an entry. Names starting with an underscore and the internal poll iterator are excluded. `build.py` also collects enum values from the C++ string maps.

Each `.api` section names one owner, either a module such as `[love.audio]` or a class such as `[Source]`. Write a method name, space-separated `parameter:type` pairs and an optional ` -> result`. Put a question mark after a parameter name or type for an optional argument. A second line with the same name adds an overload. Class methods receive an implicit receiver. Uppercase type names belong to the love namespace. The short names `n i s b t a f u` stand for number, integer, string, boolean, table, any, function and userdata. Use LuaCats syntax for unions, tuples and generic containers. The `.types` files and `callbacks.txt` contain literal LuaCats declarations.

Review the C++ argument checks and all return paths when changing signatures. Matching exported names alone cannot establish optional arguments, errors or platform availability. Run the consumer tests in the [registry guide](../../README.md) after regeneration.
