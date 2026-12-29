# LuaSQL

LuaLS independently maintains these declarations under the [registry MIT license](LICENSE.registry).
The API reference is [lunarmodules/luasql 2.8.1](https://github.com/lunarmodules/luasql/tree/550d8244ac5362c8e8bf18e5b0e89000d1d20574).
The package contains declarations only. It does not redistribute the implementation, documentation or previous third-party declarations.

This package covers the eight native driver modules registered by LuaSQL 2.8.1. Install the runtime driver for each database separately. The common cursor supports positional results and indexed or named row tables. Column names and the number and types of scalar results depend on the query and database.

SQLite3 and ODBC accept bound parameters in execute. Only ODBC registers prepare. MySQL cursors also support seeking and additional result sets. Driver methods and metadata vary with the database client. The declarations do not analyze SQL text or track cursor lifetime.
