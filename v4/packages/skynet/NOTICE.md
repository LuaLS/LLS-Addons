# Skynet declarations

LuaLS maintains these independent declarations for Skynet v1.8.0. The API contracts were checked against the [upstream Lua and C sources](https://github.com/cloudwu/skynet/tree/ba64be6f9fa044933c77de1317f466afbade8eaa) at commit `ba64be6f9fa044933c77de1317f466afbade8eaa`.

Skynet is copyright (c) 2012-2025 codingnow.com and distributed under the [MIT License](LICENSE). These files describe the API for static analysis. They do not include the runtime or its bundled third-party libraries.

The Skynet DNS module refers to [xjdrew/levent](https://github.com/xjdrew/levent/blob/master/levent/dns.lua). The DNS declarations describe the public interface in Skynet. No levent code is included.

## Module sources and notices

The declarations follow the interfaces shipped with Skynet at the revision above. The following links identify the upstream license texts. Skynet does not specify the exact ancestor commit for each adaptation.

- [Skynet MySQL](https://github.com/cloudwu/skynet/blob/ba64be6f9fa044933c77de1317f466afbade8eaa/lualib/skynet/db/mysql.lua) identifies itself as version 0.14 and credits [lua-resty-mysql v0.14](https://github.com/openresty/lua-resty-mysql/blob/51200f73cf4e1bd20c8d0bfd9e49a77bd07c6add/README.markdown#copyright-and-license). Copyright (C) 2012 Yichun Zhang (agentzh). Copyright (C) 2014 Chang Feng. Modified by Cloud Wu. See the [BSD license](LICENSE-lua-resty-mysql).
- [Skynet Redis Cluster](https://github.com/cloudwu/skynet/blob/ba64be6f9fa044933c77de1317f466afbade8eaa/lualib/skynet/db/redis/cluster.lua) credits [redis-rb-cluster](https://github.com/antirez/redis-rb-cluster/blob/9a5b39fec03fb16ebb9b1796334dd95fc034ac14/cluster.rb#L1-L20). Copyright (C) 2013 Salvatore Sanfilippo. See the [MIT license](LICENSE-redis-rb-cluster).
- [Skynet's bundled Sproto](https://github.com/cloudwu/skynet/tree/ba64be6f9fa044933c77de1317f466afbade8eaa/lualib-src/sproto) references [cloudwu/sproto](https://github.com/cloudwu/sproto/blob/f14fbf78afcf45b49ec06422843511aa511054e2/LICENSE). Copyright (c) 2014 codingnow.com. See the [MIT license](LICENSE-sproto).

The manager methods are visible on the skynet module for type checking. At runtime, load skynet.manager before using those extensions. The declarations cover the main service, networking, data and serialization APIs. Platform-specific low-level modules and the full set of database commands are outside this snapshot.

LuaLS maintains its contributions under the [registry MIT license](LICENSE.registry). The separate upstream notices above remain applicable.
