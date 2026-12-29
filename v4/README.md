# LuaLS V4 declaration packages

This snapshot contains the editable sources of the 22 packages in [v4-addons-1](https://github.com/LuaLS/LLS-Addons/releases/tag/v4-addons-1). The [index](index.json) identifies the first revision of each package, its required LuaLS version and the SHA-256 of the corresponding ZIP. Only directories under `v4/packages/` are release inputs. The registry's `addons/` submodule links are independent of this snapshot.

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

## Rebuild

Use a checkout of [LuaLS](https://github.com/LuaLS/lua-language-server) with `tools/package-addons.py`. In this directory run the following command with a fresh output directory.

```sh
python /path/to/lua-language-server/tools/package-addons.py --source packages --output out --release v4-addons-1 --minimum 4.0.7
```

The original build used Python 3.14.0 and zlib 1.3.1.zlib-ng on Windows. Compare the `content` digests in `out/index.json` with the checked-in index to verify the extracted files. Different compressors can produce different ZIP bytes. Only the exact published archives match the download digests.

The first release has no external declaration dependencies. Lua runtime modules are installed separately.
