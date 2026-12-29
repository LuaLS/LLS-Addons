# DarkRP

LuaLS maintains these declarations under the license in [LICENSE.registry](LICENSE.registry). The API reference for this snapshot is the [DarkRP gamemode](https://github.com/FPtje/DarkRP/tree/b73f60e9fae982ce11c18e7cb27dc560f76b4c5b/gamemode) at `b73f60e9fae982ce11c18e7cb27dc560f76b4c5b`. The upstream license is in [LICENSE-DarkRP](LICENSE-DarkRP).

Enable `darkrp` in a Garry's Mod project. Its direct dependency supplies the engine types and base hooks. This package models the shared, client and server interfaces together. Optional gamemode modules can be disabled at runtime. Third-party administration plugins and server-defined jobs, commands and variables are outside this snapshot.

Job registration accepts both a settings table and legacy positional arguments. With LuaLS 4.0.8, annotating the settings table as `DarkRP.Job` before registration gives its callbacks typed player parameters. An inline table passed to the overloaded function can lose this context.

The positional shipment API requires a unit price when individual sales are enabled. The table form supports both `separate` and the old spelling `seperate`. Category registration uses a record to check required fields as well as callback arguments. Runtime validation still checks field relationships and permissible prices.
