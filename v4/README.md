# LuaLS V4 declaration migration

[中文说明](README.zh-CN.md) · [Package manifest](manifest.json) · [Verification results](verification.json)

This branch tracks V4 changes to the 91 packages pinned by [LLS-Addons at 6f4e7e0](https://github.com/LuaLS/LLS-Addons/tree/6f4e7e08ffc9df8408a057b3a53e56c4716497ff). It contains 65 patches. The other 26 packages passed verification unchanged. The original submodule pointers stay in place for comparison. The existing Addon Manager does not apply these patches automatically.

The FiveM patch enables optional fields, subscripts, methods and calls in `falsy` mode. It also enables unpacking table fields by name with `in`. The FiveM check verifies short-circuiting, ordinary indexing diagnostics, unpacked values, completion and navigation. It also checks the signatures of both thread functions unpacked from `Citizen`.

The patch also declares `FiveM.ManifestEnv` for `fxmanifest.lua` and `__resource.lua` at any depth. To enable it manually, add the patched FiveM `library` directory to `workspace.library` and copy both path rules from the patched `config.json` settings into the project’s `.luarc.json`. Other Lua files keep their normal environment.

```json
{
  "[**/fxmanifest.lua]": { "runtime.environment": "FiveM.ManifestEnv" },
  "[**/__resource.lua]": { "runtime.environment": "FiveM.ManifestEnv" }
}
```

The [manifest reference](https://docs.fivem.net/docs/scripting-reference/resource-manifest/) lists the standard entries. Custom names accept a string or string list and can take an extra table. Only named fields appear in completion. The check opens both manifest formats and an ordinary client script.

## NodeMCU modules

Use one firmware package at a time. These declarations describe optional modules. Installing the declarations does not install the modules on the device.

- [ESP8266](https://github.com/nodemcu/nodemcu-firmware/tree/c8faff28e7e1676c7d14ece13e2cbb293860337e/lua_modules) covers all 22 names from the old plugin, including 21 Lua modules and the native [ads1115](https://github.com/nodemcu/nodemcu-firmware/blob/c8faff28e7e1676c7d14ece13e2cbb293860337e/app/modules/ads1115.c). The Lua version of `bme280` and the native global have separate signatures. Check the optional FTP and Telnet loaders in `node.LFS` before calling them.
- [ESP32](https://github.com/nodemcu/nodemcu-firmware/tree/69cdca306002c1ea413badf08c22c07bb534bd35/lua_modules) supplies eight of the 20 names. They are `bh1750`, `ds18b20`, `ds3231`, `HDC1000`, `imap`, `lm92`, `mcp23008` and `yeelink_lib`. The firmware has a separate `http.lua` and a Telnet example. The remaining 12 names are listed in [verification.json](verification.json).

Use the result of `require` for module tables and constructors. The old plugin's helper globals such as `FIFO` and `lc_meta` are gone. [IMAP](https://github.com/nodemcu/nodemcu-firmware/blob/c8faff28e7e1676c7d14ece13e2cbb293860337e/lua_modules/email/imap.lua) sets the global `imap` and the [loader](https://github.com/nodemcu/nodemcu-firmware/blob/c8faff28e7e1676c7d14ece13e2cbb293860337e/app/lua53/loadlib.c) returns `true`. The thermometer uses `read_temp` on ESP8266 and `readTemp` on ESP32. The NodeMCU checks exercise all 30 module loads across two separate projects.

### Display drivers

Use the model name directly on `u8g2` or `ucg`. The old `u8g2DisplayTypeI2C`, `u8g2DisplayTypeSPI` and `ucgDisplayType` placeholders have been removed. The declarations cover all selectable drivers. Your firmware only exposes the drivers enabled at build time.

- ESP8266 supports [123 U8G2](https://github.com/nodemcu/nodemcu-firmware/blob/c8faff28e7e1676c7d14ece13e2cbb293860337e/app/include/u8g2_displays.h) and [10 UCG](https://github.com/nodemcu/nodemcu-firmware/blob/c8faff28e7e1676c7d14ece13e2cbb293860337e/app/include/ucg_config.h) constructors. Pass the SPI bus number.
- ESP32 supports [122 U8G2](https://github.com/nodemcu/nodemcu-firmware/blob/69cdca306002c1ea413badf08c22c07bb534bd35/components/u8g2/Kconfig.u8g2) and [10 UCG](https://github.com/nodemcu/nodemcu-firmware/blob/69cdca306002c1ea413badf08c22c07bb534bd35/components/ucg/Kconfig.ucg) constructors. Pass the object returned by `spi.master`. The [UCG generator](https://github.com/nodemcu/nodemcu-firmware/blob/69cdca306002c1ea413badf08c22c07bb534bd35/tools/ucg_config.pl) exports `seps225_16x128x128_univision_hw_spi`, `ssd1331_18x96x64_univision_hw_spi` and `ssd1351_18x128x128_ilsoft_hw_spi`. The U8G2 driver `sh1122_i2c_256x64` is specific to ESP8266 in these revisions.

U8G2 also accepts a framebuffer callback as its only argument. The callback receives `nil` at the start of a frame and a run-length encoded string for each line.

## Penlight

Mounting the declarations makes the 36 module names in the [Penlight loader](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/import_into.lua) visible as globals throughout the project. LuaLS does not check whether your program has loaded [the global entry point](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/init.lua). To use those names at runtime, load `pl` once in that Lua environment before using them.

For local access, load a submodule or create a separate environment. Both examples work without loading `pl` globally.

```lua
local List = require 'pl.List'
local items = List():append(1)
```

```lua
local pl = require 'pl.import_into'()
local count = pl.tablex.size({})
```

When given a table, the loader preserves its existing fields except for `utils`. Use the returned environment for completion. Passing `true` yields a separate second table that collects new assignments.

The map and date constructors now return their specific types, including `MultiMap`, `OrderedMap`, `Date.Interval` and `Date.Format`. [Penlight sets](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/Set.lua) disable instance method lookup so that elements can have the same names as operations. Call set functions on the module.

```lua
local Set = require 'pl.Set'
local values = Set({'len', 'map'})
local count = Set.len(values)
```

[tablex.new](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/tablex.lua#L782-L809) accepts a constant or a generator. LuaLS infers an integer index for the generator and uses its return type for the array elements. Both range functions return `pl.List<integer>` for integer arguments and `pl.List<number>` for fractional steps.

[tablex.sub](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/tablex.lua#L757-L781), [List.slice and List.chop](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/List.lua#L221-L273) accept omitted bounds. After `tablex.clear` or `tablex.removevalues`, reads from an inferred local array may include `nil`. LuaLS does not track which positions were removed. Passing a `pl.List` to `tablex.removevalues` preserves list methods.

[Lists](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/List.lua#L49-L87) carry their element type through copying, slicing and filtering. An empty list or a bare `pl.List` annotation defaults to `pl.List<any>`. Use an explicit element type on an empty list to check subsequent writes.

```lua
local List = require 'pl.List'
local ids = List{1, 2, 3}:slice(-2)
local labels = ids:map(function(id) return tostring(id) end)
```

Here `ids` is a `pl.List<integer>` and `labels` is a `pl.List<string>`. [Mapping](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/tablex.lua#L326-L333) with `List.map` or `tablex.imap` stores `false` for a `nil` result. Concatenating lists with different element types gives `pl.List<any>`. When [transform](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/List.lua#L406-L413) changes the element type in place, use its return value for the new type. Existing references retain their previous static type.

[Maps](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/Map.lua#L39-L102) carry key and value types through copies, iteration and the lists returned by `keys`, `values` and `items`. A missing key can yield `nil` on lookup. Passing `nil` to `set` removes the key. An empty map or a bare `pl.Map` annotation defaults to `pl.Map<any, any>`. Use an explicit type to check writes to a new empty map.

```lua
local Map = require 'pl.Map'
local scores = Map{alice = 1}
local copy = Map(scores)
local value = copy:get('bob')
```

Here `copy` is a `pl.Map<string, integer>` and `value` is `integer | nil`. Inferring both types from a map argument requires LuaLS with the class index fix from `fee6d1828`.

[MultiMap](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/MultiMap.lua#L17-L50) stores a `pl.List<V>` at each key of a `pl.MultiMap<K, V>`. A plain table supplies lists of values. A `Map` or one of its subclasses supplies one value per key, so passing an existing multimap adds a level of nesting. [List.partition](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/List.lua#L475-L486) keeps the list element type and groups a `nil` callback result under the string `"<nil>"`.

```lua
local MultiMap = require 'pl.MultiMap'
local groups = MultiMap{red = {1, 2}, blue = {3}}
local group = groups:get('red')
local nested = MultiMap(groups)
```

Here `group` is `pl.List<integer> | nil` and `nested` is `pl.MultiMap<string, pl.List<integer>>`.

[OrderedMap](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/OrderedMap.lua#L23-L62) accepts a dictionary or an array of single-entry tables. Its keys, values and iterator preserve both type arguments. Inference from nested table constructors requires the LuaLS change in `beb367ce6`.

[Set](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/Set.lua#L39-L70) takes elements from a list and keys from a `Map` or another set. Use `Set.values` and `Set.map` on the module. Looking up an element in a set yields `true` or `nil`. Empty collections default to `any` for missing type arguments.

When constructing a set from an explicitly typed array, `Set` preserves the element type and excludes `nil`. An empty table with no element type still produces `pl.Set<any>`. LuaLS `2af784b98` preserves the key and value types when an `OrderedMap` constructor call is passed directly to `OrderedMap` or `MultiMap`.

With LuaLS `2d645f11a` or later, `MultiMap:update` checks lists of values in ordinary tables and individual values in a `Map`. `OrderedMap:update` checks dictionary values, arrays of single-entry tables, and typed maps against the receiver.

## LuaLogging

LuaLS offers all eight [appenders](https://github.com/lunarmodules/lualogging/tree/828c906a97ef6157bbd377ef97e8a5b52bbe63a1/src/logging) as fields of the `logging` module. At runtime, load the corresponding submodule before accessing its field. You can also call the returned module directly or use its `new` function. All three forms create a logger.

```lua
local logging = require 'logging'
require 'logging.console'
local logger = logging.console({})
logger:info('ok')
```

## Garry’s Mod

The two forms of `table.insert` both return the insertion index. The declaration uses `@writes` to infer the element type for an initially empty list. This requires LuaLS V4 server commit `304ae6667` or later.

## Standard library names in five hosts

These patches use bracket syntax for `@reads` and require LuaLS V4 server commit `985364a9b` or later. Apply them to the pinned originals. The existing runtime versions and library switches stay in effect.

| Package | Paths checked | Host behavior |
| --- | ---: | --- |
| Garry’s Mod | 139 | Uses 109 built-in declarations directly. Keeps the [insertion index](https://wiki.facepunch.com/gmod/table.insert), [debug extension](https://wiki.facepunch.com/gmod/debug.getinfo), host type names, `DateData`, global `jit.util` and warnings on disabled functions. |
| [PICO-8](https://www.lexaloffle.com/dl/docs/pico-8_manual.html) | 15 | Combines both drawing forms of `print`, keeps cartridge loading and types the existing iterators, raw access, selection and unpacking functions. |
| [Picotron](https://www.lexaloffle.com/dl/docs/picotron_manual.html) | 10 | Combines both drawing forms and types the existing table functions within Picotron’s API surface. |
| [StarfallEx](https://github.com/thegrb93/StarfallEx/tree/e0113c2c7ed3d557e196f43c292b1701c2f1d8e5/lua/starfall/libs_sh) | 93 | Retains sandbox file access, limited debug results, coroutine behavior and the insertion index. `rawset` declares a write only. The `xpcall` error handler also receives a traceback string. |
| [TTSLua](https://api.tabletopsimulator.com/base/) | 38 | Consolidates color conversion, uses the existing `unpack` alias and preserves MoonSharp date types and string extensions. |

[The inventory](stdlib.json) groups names by built-in reuse, adapted declarations, host-specific declarations and consolidation. The last group can overlap the others. Counts use distinct paths per package, including two file functions checked for name collisions. The four hosts with the basic library disabled keep their own declarations.

`check.py` checks signature help, hover and navigation for each path, then checks inferred types with separate calls. The original comparison missed 26 signatures. All 295 paths now resolve. Separate diagnostics covered 435 Lua files. These tests do not run games, firmware or legacy plugins.

### Credits

Some signatures are adapted from the [LuaLS standard library templates](https://github.com/LuaLS/lua-language-server/tree/985364a9b897d18be66b17a95663884fd4b1d00d/meta/template). Retain the [LuaLS MIT notice](LuaLS-LICENSE.md) and the original package licenses when redistributing the adaptations.

## PICO-8 and Picotron arrays

Both [PICO-8](https://www.lexaloffle.com/dl/docs/pico-8_manual.html#ADD) and [Picotron](https://www.lexaloffle.com/dl/docs/picotron_manual.html#add) support appending and inserting at a given position. When a local array starts empty, LuaLS infers its element type from the values passed to `add`. The type carries through `all` loops, `foreach` callbacks, `del`, `deli` and the array overload of `rnd`. Deletion and random selection can yield no element. The value to count is optional in `count`.

The [PICO-8 usage example](https://www.lexaloffle.com/bbs/?pid=125142) also shows that `add` returns the inserted value. The Picotron declaration leaves this return type unspecified.

## Bulk array operations

Use LuaLS V4 commit `5aa55644c` or later. When the source has no elements to write, `tablex.insertvalues`, `tablex.move`, `table.append`, `table.prepend` and `table.Add` preserve the destination type, including the returned table. The declarations do not track exact lengths, insertion positions or the range overwritten. Penlight’s `icopy` can still clear the tail with an empty source.

- [Penlight](https://github.com/lunarmodules/Penlight/blob/edd8e20557d220dcd6b6fe18d2529150a010073b/lua/pl/tablex.lua#L708-L843) accepts both forms of `tablex.insertvalues`. Omit the position to append. `icopy` clears the remaining tail and `move` keeps it. `set` accepts a constant or a function that receives an index and returns a value.
- [LuaTeX lualibs](https://github.com/latex3/lualibs/blob/a86c5cdf063692ff7d31da439bddd88c1a3ec0c9/lualibs-table.lua#L305-L325) copies the sequential elements with `table.append` and `table.prepend`.
- [Garry’s Mod](https://github.com/Facepunch/garrysmod/blob/48bccb31365af42b231b329ad0a53e94a6846790/garrysmod/lua/includes/extensions/table.lua#L113-L126) uses `pairs` in `table.Add`, so values under named keys can also become array elements.

## Build a local copy

Use Python 3.11 or newer and Git. Start from a checkout of the `v4` branch without recursive submodule initialization. For example, to prepare the bee declarations, run these commands from the repository root.

```sh
git -c core.autocrlf=false submodule update --init -- addons/bee/module
python v4/apply.py addons ../v4-addons bee
```

The input directory can also contain standalone snapshots at `<package>/library/` and `<package>/config.json`. Preserve the original bytes, including line endings. For packages with dependencies, prepare all listed sources first. Omit the package names to build the entire set. The output path must be new.

The tool checks each snapshot against the manifest, verifies the patch, runs Git's application checks and compares the result with the tested tree. It copies Lua declarations, configuration and available top-level credits. It works offline and leaves the original files and installed addons alone. Mount the selected libraries in a project and use their runtime settings. Mutually exclusive versions and game environments should be tested separately.

## Two source exceptions

- [lapis](lapis.md) was recovered from Software Heritage at the original revision. The linked file inventory includes the license, configuration and 22 Lua files.
- For `LuaPlayerYT`, use [LuaPlayerYTDocs 0.5_beta_4](https://github.com/antim0118/LuaPlayerYTDocs/tree/a694120c4aede342fda4691ce5d3d04101a91a81/public/LLS/0.5_beta_4). Place the checkout at `<sources>/LuaPlayerYT/` or its 11 declarations under `<sources>/LuaPlayerYT/library/`. The patch supplies a Lua 5.1 configuration and gives six userdata handles distinct types. The original revision is recorded under `previous`. Its contents could not be compared.

## Replay the checks

Run from the root of a built LuaLS V4 server checkout. The verification report lists the original server revision and any package-specific revisions. Use `48fd618c6` or later to include the updated FiveM check. Adjust the paths for your machine. Omit the package names to check all packages.

```sh
python ../LLS-Addons/v4/check.py ../v4-addons bee
```

The script checks content hashes, starts an isolated LSP client for each package and verifies the samples in [samples.json](samples.json). A slash separates a module from a member. A leading `#` selects an annotated receiver. The full run checks completion, hover, signature help and go-to-definition for 103 entries, plus signatures and matching definitions for 1,938 X4 FFI functions.

The recorded diagnostics came from separate project scans of 6,851 Lua files. These checks cover declarations only. They do not execute host applications or legacy plugins. Some host types still lack member information, including 657 Don't Starve components and 263 external classes in stable Umbrella.

The following ten packages include legacy plugin code outside the declaration set. V4 does not run these plugins. Host-specific source transformations and module lookup may therefore differ from V3.

- nodemcu-esp32, nodemcu-esp8266, penlight, lualogging, starfallex and smbx2-lunalua
- garrysmod, fivem, RavenscriptIDEA and dontstarve

Each upstream retains its own authorship and license. The manifest links the source and revision of each package. Preserve upstream notices and review the applicable terms before redistributing a built package.
