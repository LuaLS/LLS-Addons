# LÖVR binding generator

Use Python 3.10 or later and local source trees for [LÖVR v0.19.1](https://github.com/bjornbytes/lovr/tree/4cf53619225a20ae8007ecf5f5528e624887e82d) and [lovr-docs 0.19](https://github.com/bjornbytes/lovr-docs/tree/977c1e8076be17715e07238a3afe744cc2b898c4). From this directory run

```sh
python generate.py /path/to/lovr /path/to/lovr-docs --check
```

Omit `--check` to write the packaged declarations. Both modes are offline. The script compares normalized source digests, checks public native registrations against documented entries, records the small set of separately registered functions and builds declarations in a stable order. It reads literal signature tables without evaluating Lua. Only API facts feed the output. Review `contracts.py` and the package's `features/globals` when updating. The field types of the configuration passed to `lovr.conf` and the callbacks on the `lovr` class follow [etc/boot.lua](https://github.com/bjornbytes/lovr/blob/4cf53619225a20ae8007ecf5f5528e624887e82d/etc/boot.lua). Check those defaults against the new runtime. The LSP tests cover both named callback definitions and assignments.

Pinned inputs

- `src/api/*.c` and `src/api/l_math.lua` at `4cf53619225a20ae8007ecf5f5528e624887e82d`
- `api/lovr/**/*.lua` at `977c1e8076be17715e07238a3afe744cc2b898c4`
