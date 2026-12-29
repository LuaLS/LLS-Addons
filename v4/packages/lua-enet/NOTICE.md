# lua-enet

LuaLS independently maintains these declarations under the [registry MIT license](LICENSE.registry).
The API reference is [leafo/lua-enet at 97d91e8](https://github.com/leafo/lua-enet/tree/97d91e8c4337555425fa751f02f552bbb553f17b).
The package contains declarations only. It does not redistribute the implementation, documentation or previous third-party declarations.

The binding inventory follows the enet.c registration tables in this revision, including the host and peer methods added after v1.2. A particular game may ship an older build or a fork. Only receive events have a channel and packet payload. Connection and disconnection events carry numeric data. Failure to create a host returns an error string. Creating a peer on a full host raises a Lua error instead.
