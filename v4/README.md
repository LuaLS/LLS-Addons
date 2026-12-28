# LuaLS V4 declaration migration

[中文说明](README.zh-CN.md) · [Package manifest](manifest.json) · [Verification results](verification.json)

This branch tracks V4 changes to the 91 packages pinned by [LLS-Addons at 6f4e7e0](https://github.com/LuaLS/LLS-Addons/tree/6f4e7e08ffc9df8408a057b3a53e56c4716497ff). It contains 65 patches. The other 26 packages passed verification unchanged. The original submodule pointers stay in place for comparison. The existing Addon Manager does not apply these patches automatically.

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

Run from the root of a built LuaLS V4 server checkout matching the revision in the verification report with the paths adjusted for your machine. Omit the package names to check all packages.

```sh
python ../LLS-Addons/v4/check.py ../v4-addons bee
```

The script checks content hashes, starts an isolated LSP client for each package and verifies the samples in [samples.json](samples.json). A slash separates a module from a member. A leading `#` selects an annotated receiver. The full run checks completion, hover, signature help and go-to-definition for 103 entries, plus signatures and matching definitions for 1,938 X4 FFI functions.

The recorded diagnostics came from separate project scans of 6,839 Lua files. These checks cover declarations only. They do not execute host applications or legacy plugins. Some host types still lack member information, including 657 Don't Starve components and 263 external classes in stable Umbrella.

The following ten packages include legacy plugin code outside the declaration set. V4 does not run these plugins. Host-specific source transformations and module lookup may therefore differ from V3.

- nodemcu-esp32, nodemcu-esp8266, penlight, lualogging, starfallex and smbx2-lunalua
- garrysmod, fivem, RavenscriptIDEA and dontstarve

Each upstream retains its own authorship and license. The manifest links the source and revision of each package. Preserve upstream notices and review the applicable terms before redistributing a built package.
