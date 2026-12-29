# LuaLS V4 declaration packages

The [catalog](index.json) contains 44 API declaration packages. [Batch 2](https://github.com/LuaLS/LLS-Addons/releases/tag/v4-addons-2) adds 22 packages for LuaLS 4.0.8 or later. The [first 22 archives](https://github.com/LuaLS/LLS-Addons/releases/tag/v4-addons-1) keep their original download locations and digests. The editable [sources](packages) contain declarations for editor tooling. Install runtime modules separately.

## Install from the catalog

On LuaLS 4.0.8, refresh the catalog before installing a package from this batch. For example, to enable Penlight in the current project, run

```sh
luals addon refresh
luals addon install penlight
```

The CLI enables Penlight and installs LuaFileSystem as a direct dependency. Refreshing the catalog alone does not upgrade installed packages. The original 4.0.8 offline build still includes the first batch only.

## LuaLS-maintained packages and credits

The independently authored packages describe the APIs of the pinned runtimes below. FiveM, Garry’s Mod, DarkRP, LÖVE, LÖVR and StarfallEx have offline generators for selected bindings. Penlight carries forward the licensed declarations with LuaLS changes and additional upstream notices. Follow the package links for license texts, source versions and limitations.

| Package and notices | Upstream reference | Declaration dependency | Terms |
| --- | --- | --- | --- |
| [busted](packages/busted/NOTICE.md) | [Busted 2.3.0](https://github.com/lunarmodules/busted/tree/56e6d68204d1456afa77f1346bf4e050df65b629) | luassert | MIT |
| [cc-tweaked](packages/cc-tweaked/NOTICE.md) | [CC:Tweaked 1.123.1](https://github.com/cc-tweaked/CC-Tweaked/tree/d0e1f094584c846165eb144b070f3a90b27fe9c2) | — | MIT |
| [darkrp](packages/darkrp/NOTICE.md) | [DarkRP](https://github.com/FPtje/DarkRP/tree/b73f60e9fae982ce11c18e7cb27dc560f76b4c5b), [hook generator](generators/garrysmod) | garrysmod | MIT |
| [fivem](packages/fivem/NOTICE.md) | [CitizenFX](https://github.com/citizenfx/fivem), [native generator](generators/fivem) | — | MIT and ISC |
| [garrysmod](packages/garrysmod/NOTICE.md) | [Garry's Mod](https://github.com/Facepunch/garrysmod), [hook generator](generators/garrysmod) | — | MIT |
| [love2d](packages/love2d/NOTICE.md) | [LÖVE 11.5](https://github.com/love2d/love/tree/6eb8d546736d5915a8b5af30b2cf33456dfdcb1a), [binding generator](generators/love2d) | — | MIT and zlib notice |
| [lovr](packages/lovr/NOTICE.md) | [LÖVR 0.19.1](https://github.com/bjornbytes/lovr/tree/4cf53619225a20ae8007ecf5f5528e624887e82d), [binding generator](generators/lovr) | — | MIT |
| [lsqlite3](packages/lsqlite3/NOTICE.md) | [LuaSQLite3 0.9.5-1](https://luarocks.org/modules/dougcurrie/lsqlite3/0.9.5-1) | — | MIT |
| [lua-cjson](packages/lua-cjson/NOTICE.md) | [OpenResty Lua CJSON 2.1.0.20](https://github.com/openresty/lua-cjson/tree/5f53e878d0441e1555f53060178c61d161079e06) | — | MIT |
| [luafilesystem](packages/luafilesystem/NOTICE.md) | [LuaFileSystem 1.9.0](https://github.com/lunarmodules/luafilesystem/tree/a186cca5833691e830ed255e38ace8ff6b870dbf) | — | MIT |
| [lua-enet](packages/lua-enet/NOTICE.md) | [lua-enet](https://github.com/leafo/lua-enet/tree/97d91e8c4337555425fa751f02f552bbb553f17b) | — | MIT |
| [luanti](packages/luanti/NOTICE.md) | [Luanti 5.18.1](https://github.com/luanti-org/luanti/tree/d4692a50d06084b2ad422a8c6b050693563225af) | — | MIT |
| [luasql](packages/luasql/NOTICE.md) | [LuaSQL 2.8.1](https://github.com/lunarmodules/luasql/tree/550d8244ac5362c8e8bf18e5b0e89000d1d20574) | — | MIT |
| [luassert](packages/luassert/NOTICE.md) | [luassert 1.9.0](https://github.com/lunarmodules/luassert/tree/8d8dc8a54cc468048a128a867f6449a6c3fdd11a) | — | MIT |
| [luvit](packages/luvit/NOTICE.md) | [Luvit 2.18.1](https://github.com/luvit/luvit/tree/8e5a6aca15b1e5bec2398a4dadc622aea4ead7ec) | — | MIT |
| [openresty](packages/openresty/NOTICE.md) | [lua-nginx-module 0.10.29](https://github.com/openresty/lua-nginx-module/tree/a1ec138e98801400832fee6030120777bf9bb435) and [lua-resty-core 0.1.32](https://github.com/openresty/lua-resty-core/tree/768ce9631dd91f864ba454af9615a81847c3230c) | lua-cjson | BSD-2-Clause |
| [penlight](packages/penlight/NOTICE.md) | [pl-definitions](https://github.com/goldenstein64/pl-definitions/tree/ef73834d7b54b989a4decf9f4598b83b3c9ef621) and [Penlight 1.15.0](https://github.com/lunarmodules/Penlight/tree/e0bc8f7fce3b6a4fdef3660066f5006bf8456b32) | luafilesystem | MIT |
| [pico8](packages/pico8/NOTICE.md) | [PICO-8 0.2.7](https://www.lexaloffle.com/dl/docs/pico-8_manual.html) | — | MIT |
| [rapidjson](packages/rapidjson/NOTICE.md) | [lua-rapidjson 0.7.2](https://github.com/xpol/lua-rapidjson/tree/ac827bd5531589e374ab499b58d0ff17e6532e64) | — | MIT |
| [skynet](packages/skynet/NOTICE.md) | [Skynet 1.8.0](https://github.com/cloudwu/skynet/tree/ba64be6f9fa044933c77de1317f466afbade8eaa) | — | MIT and BSD notices |
| [starfallex](packages/starfallex/NOTICE.md) | [StarfallEx](https://github.com/thegrb93/StarfallEx/tree/e0113c2c7ed3d557e196f43c292b1701c2f1d8e5), [binding generator](generators/starfallex) | — | MIT, BSD-3-Clause and [vON notice](packages/starfallex/LICENSE-vON) |
| [xmake](packages/xmake/NOTICE.md) | [Xmake 3.1.3](https://github.com/xmake-io/xmake/tree/e844abc404293aeb0b5d16ef81c5c224ade35333) | — | MIT |

Use a separate project or workspace scope for each host. CC:Tweaked supplies its own io and os declarations in a Lua 5.2 profile. Luvit uses LuaJIT. Xmake exposes project and script APIs together. DarkRP uses Garry's Mod as its engine layer. StarfallEx has its own sandbox and should be used separately. Luanti targets server mods. PICO-8 supports Lua scripts with a subset of the console dialect. LÖVR includes the legacy math globals by default. Set `globals` to `false` for LÖVR projects that disable `t.math.globals`.

## Using a checkout

For a package without dependencies, run `luals addon install luafilesystem --from ./v4/packages/luafilesystem` from the repository root with `--project` pointing at your project. This records a reference to the working directory. To try local copies of a package and its dependencies, set a path for each in your project's `.luarc.json`. For example, if the checkout is next to the project folder, use the following configuration.

```json
{
  "workspace.addons": ["penlight"],
  "workspace.addonOptions": {
    "penlight": { "path": "../LLS-Addons/v4/packages/penlight" },
    "luafilesystem": { "path": "../LLS-Addons/v4/packages/luafilesystem" }
  }
}
```

Penlight globals are off by default. Add `"features": { "globals": true }` to the `penlight` options to enable the 36 separate global names. Busted loads luassert, OpenResty loads lua-cjson and DarkRP loads garrysmod through the same direct-dependency mechanism.

## Updating and checking a package

1. Compare the pinned upstream release with its successor. Review module registration, fields written during initialization, error returns and platform differences. Record the exact source and any separate third-party notices in the package.
2. Edit the text files here. For generated bindings use the inputs under [generators](generators) and the corresponding `--check` command. Each generator runs offline with local inputs. The V4 packages can be rebuilt without a checkout of the old submodules. Keep tests and build inputs outside the shipped declaration folders.
3. From a built LuaLS 4.0.8 or later checkout, run the tests below. They check declaration diagnostics and load consumer projects through `workspace.addons` with isolated caches. Coverage includes return types, expected diagnostics, signatures, navigation, host entry points and both the Penlight and LÖVR globals options. Supply a package name to run one group, or `--source` to test extracted packages.
4. Stage only the changed package directories, then build against the last published index. Use a new immutable release tag. Recheck dependency selection, archive contents, notices and offline installation before publishing. Update the published catalog only when the attachments are available.

```sh
python /path/to/LLS-Addons/v4/tests/check.py
python /path/to/LLS-Addons/v4/tests/check.py luafilesystem penlight
python tools/package-addons.py --source /path/to/changed-packages --previous /path/to/LLS-Addons/v4/index.json --output tmp/addon-candidate --release v4-addons-N --minimum 4.0.8
```

The regression cases in [tests](tests) include LuaLS-authored consumer checks adapted from the V4 migration suite. The source archive for each package includes the upstream permissions and a copy of the repository license for LuaLS changes.

## First published batch

Each package retains its own terms. Follow its name for source credits, the files changed by LuaLS on 2026-12-29 and additional notices. The repository's MIT license applies to the registry contributions. In particular, `devilspie2` includes GPLv3 documentation and is distributed in source form under GPLv3. Its original MIT notice and the full GPL are included.

| Package and notices | Declaration source | Terms |
| --- | --- | --- |
| [argparse](packages/argparse/NOTICE.md) | [goldenstein64/argparse-definitions](https://github.com/goldenstein64/argparse-definitions/tree/d1290fcce2a9ca6127779b71b2d3bb67516bf656) | MIT |
| [bee](packages/bee/NOTICE.md) | [LuaCATS/bee](https://github.com/LuaCATS/bee/tree/c8ce19fd5536a7e98ef186d1d75825f0bb8c9216) | MIT |
| [devilspie2](packages/devilspie2/NOTICE.md) | [sparr/LuaLS-Addon-devilspie2](https://github.com/sparr/LuaLS-Addon-devilspie2/tree/4883f4ceab9b7da38693cdf92ef38244e0f2551f) | GPL-3.0-only (combined), MIT (original declarations) |
| [dkjson](packages/dkjson/NOTICE.md) | [goldenstein64/dkjson-definitions](https://github.com/goldenstein64/dkjson-definitions/tree/d60898da82f56bccee67fcf5a60900ee04198203) | MIT |
| [fenster](packages/fenster/NOTICE.md) | [jonasgeiler/lua-fenster-type-definitions](https://github.com/jonasgeiler/lua-fenster-type-definitions/tree/df755ddb26ace8829bcb918f9bfecb12589c88af) | MIT |
| [lapis](packages/lapis/NOTICE.md) | [Sylviettee/lapis-annotations](https://github.com/Sylviettee/lapis-annotations/tree/1b14281a16c0f9ca4b7d55ba6a24ad56d4bfc7e4) | MIT |
| [lmathx](packages/lmathx/NOTICE.md) | [LuaCATS/lmathx](https://github.com/LuaCATS/lmathx/tree/81552938df621c7deeafa1ba492fca72186b9c57) | MIT |
| [lpeg](packages/lpeg/NOTICE.md) | [LuaCATS/lpeg](https://github.com/LuaCATS/lpeg/tree/6b14986eef93e162fe26441bc0f075d7fa621f78) | MIT |
| [lua-bint](packages/lua-bint/NOTICE.md) | [Yue-bin/lua-bint-type](https://github.com/Yue-bin/lua-bint-type/tree/b740d6b2843c9170e929779629fce7da18defca1) | MIT |
| [luaharfbuzz](packages/luaharfbuzz/NOTICE.md) | [LuaCATS/luaharfbuzz](https://github.com/LuaCATS/luaharfbuzz/tree/367727ebf464723eb62b3deebb5369e0128991e5) | MIT |
| [lualogging](packages/lualogging/NOTICE.md) | [goldenstein64/lualogging-definitions](https://github.com/goldenstein64/lualogging-definitions/tree/13aabcde86b98c3bd3d2cacc0121f288496db045) | MIT |
| [luaposix](packages/luaposix/NOTICE.md) | [kayibea/luaposix-annotations](https://github.com/kayibea/luaposix-annotations/tree/83af5c70b9e4c0142bb8638a10e955410f6c7fe0) | MIT |
| [luasocket](packages/luasocket/NOTICE.md) | [LuaCATS/luasocket](https://github.com/LuaCATS/luasocket/tree/89f73a8593da0c424e1022ca5223a5464e68079d) | MIT |
| [luaunit](packages/luaunit/NOTICE.md) | [serg3295/luaunit](https://github.com/serg3295/luaunit/tree/4f1f07f05c1864adec00ee434f4fbdb60a457b83) | MIT and BSD-2-Clause |
| [luazip](packages/luazip/NOTICE.md) | [LuaCATS/luazip](https://github.com/LuaCATS/luazip/tree/f792059f60b712eead0756aa7093f9f33fba0fe1) | MIT |
| [lzlib](packages/lzlib/NOTICE.md) | [LuaCATS/lzlib](https://github.com/LuaCATS/lzlib/tree/59f32d09b91795f164350e405c19dd704289c469) | MIT |
| [md5](packages/md5/NOTICE.md) | [LuaCATS/md5](https://github.com/LuaCATS/md5/tree/125e9e81dce1ed1d32b40f3350da5f04f8389dae) | MIT |
| [ncine](packages/ncine/NOTICE.md) | [nCine/nCine-LuaCATS](https://github.com/nCine/nCine-LuaCATS/tree/7c2081b5339a274a44806a279c9a8b5d90dfd6f5) | MIT |
| [nodemcu-esp32](packages/nodemcu-esp32/NOTICE.md) | [serg3295/nodeMCU-emmylua](https://github.com/serg3295/nodeMCU-emmylua/tree/232b42845e2f7a32ef8837417b409f5db666ecdf) | MIT |
| [nodemcu-esp8266](packages/nodemcu-esp8266/NOTICE.md) | [serg3295/nodeMCU-emmylua](https://github.com/serg3295/nodeMCU-emmylua/tree/950d0656ab5e509713764db9538c0c4f6ca4c59b) | MIT |
| [osm2pgsql](packages/osm2pgsql/NOTICE.md) | [FreemapSlovakia/osm2pgsql-lua-definitions](https://github.com/FreemapSlovakia/osm2pgsql-lua-definitions/tree/a8549fcfba2a56df3dd070fa9b25d7d836dd6a5d) | MIT |
| [scribunto](packages/scribunto/NOTICE.md) | [Dianliang233/scribunto-addon](https://github.com/Dianliang233/scribunto-addon/tree/a9a4229772a1795181bf555c9dac4ad66b40ab9c) | MIT |

## Rebuilding the second batch

Use the `v4-addons-2` sources with the [LuaLS 4.0.8 packaging script](https://github.com/LuaLS/lua-language-server/blob/827170bf58f0c35b12c724f535286407e81523d2/tools/package-addons.py). From the `v4` directory, create a staging directory containing just the 22 additions. The test manifest lists exactly those package names at this tag.

```python
from pathlib import Path
import json
import shutil
import subprocess

for name in json.loads(Path('tests/usage.json').read_text(encoding='utf-8')):
    shutil.copytree(Path('packages') / name, Path('batch2') / name)
previous = subprocess.check_output(['git', 'show', 'v4-addons-1:v4/index.json'])
Path('previous.json').write_bytes(previous)
```

```sh
python /path/to/lua-language-server/tools/package-addons.py --source batch2 --previous previous.json --output out --release v4-addons-2 --minimum 4.0.8
```

Check `out/index.json` against the catalog at this tag. Publish only the 22 new ZIP files and the cumulative index. The original build used Python 3.14 on Windows. ZIP digests can depend on the compressor.

## Rebuilding the first published batch

Use a checkout of [LuaLS](https://github.com/LuaLS/lua-language-server) with `tools/package-addons.py`. Use the `v4` directory from the `v4-addons-1` tag and a fresh output directory.

```sh
python /path/to/lua-language-server/tools/package-addons.py --source packages --output out --release v4-addons-1 --minimum 4.0.7
```

The original build used Python 3.14.0 and zlib 1.3.1.zlib-ng on Windows. Compare the `content` digests in `out/index.json` with the checked-in index to verify the extracted files. Different compressors can produce different ZIP bytes. Only the exact published archives match the download digests.

The first release has no external declaration dependencies. Lua runtime modules are installed separately.
