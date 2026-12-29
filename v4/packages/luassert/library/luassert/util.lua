---@meta luassert.util

---@class(local) Arguments
---@field [integer] any
---@field n integer
---@field nofmt? boolean[]
---@field fmtargs? table[]

---@class(local) Invocation
---@field vals Arguments
---@field refs Arguments

---@class(local) Utilities
---@field pack fun(...: any): Arguments
---@field unpack fun(values: table, first?: integer, last?: integer): (...any)
---@field deepcompare fun(left: any, right: any, ignoreMeta?: boolean, cycles?: table, leftDepth?: integer, rightDepth?: integer): (boolean, table?)
---@field shallowcopy fun<T: table>(source: T): T
---@field deepcopy fun<T>(value: T, copyMeta?: boolean, cache?: table): T
---@field copyargs fun(args: Arguments): Invocation
---@field cleararglist fun(args: Arguments)
---@field matchargs fun(history: Invocation[], expected: table): Invocation?
---@field matchoncalls fun(patterns: Invocation[], args: Arguments): Invocation?
---@field tinsert fun(values: table, ...: any)
---@field tremove fun(values: table, index?: integer): any
---@field callable fun(value: any): boolean
---@field hastostring fun(value: any): boolean
---@field errorlevel fun(level?: integer): integer
---@field extract_keys fun(namespace: string, tokens: string[]): string[]
---@field make_arglist fun(...: any): Arguments
---@field is_arglist fun(value: any): boolean
local utilities = {}

return utilities
