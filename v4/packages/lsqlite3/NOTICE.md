# LuaSQLite3

LuaLS independently authored these declarations against LuaSQLite3 0.9.5.
The [LuaRocks release](https://luarocks.org/modules/dougcurrie/lsqlite3/0.9.5-1)
provides the [source rock](https://luarocks.org/lsqlite3-0.9.5-1.src.rock).
Its rockspec identifies [upstream revision fsl_9y](http://lua.sqlite.org/index.cgi/zip/lsqlite3_fsl09y.zip?uuid=fsl_9y).

Both build recipes use the same Lua binding. The complete variant links the
bundled SQLite engine. We checked public names and signatures against
`lsqlite3.c` and constant values against `sqlite3.h`. This package contains
only declarations and attribution. It includes neither the binding nor SQLite.

The binding is copyright (C) 2002-2016 Tiago Dionizio, Doug Currie.
[LICENSE.txt](LICENSE.txt) preserves the MIT notice from the binding.

## SHA-256

- `lsqlite3-0.9.5-1.src.rock` — `fdae3c03390ab4e4b7db3a13d09b79ffe19318739b752d17914adcdb3d2ef9ff`
- `lsqlite3_fsl09y/lsqlite3.c` — `3fa9db66fb0877f2b617b79eba83addcf10a34f98d7390edb7ba9e15e013681e`

LuaLS maintains its contributions under the [registry MIT license](LICENSE.registry). The separate upstream notices above remain applicable.
