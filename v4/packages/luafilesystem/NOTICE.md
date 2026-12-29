# luafilesystem for LuaLS V4

LuaLS independently authored these declarations using the [runtime source and tests at v1_9_0](https://github.com/lunarmodules/luafilesystem/tree/a186cca5833691e830ed255e38ace8ff6b870dbf). See [LICENSE](LICENSE) for the upstream copyright and permission notice.

The lfs module covers directory iteration and locking, attribute and symlink queries, filesystem changes and file locks. The definitions distinguish platform-specific fields and output tables. This package contains declarations only. Install the runtime separately.

In LuaFileSystem 1.9.0 the module exports _VERSION and _DESCRIPTION. The earlier _COPYRIGHT field is absent. Directory iteration on Lua 5.4 and newer supplies a closing value.

LuaLS maintains its contributions under the [registry MIT license](LICENSE.registry). The separate upstream notices above remain applicable.
