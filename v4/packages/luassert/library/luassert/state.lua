---@meta luassert.state

---@alias(local) Formatter fun(value: any, options?: table): string?

---@class(local) Snapshot
---@overload fun()
---@field previous? Snapshot
---@field next? Snapshot
---@field formatters Formatter[]
---@field parameters table
---@field spies table
---@field revert fun(self: Snapshot)

---@class(local) Settings
---@field revert fun(snapshot?: Snapshot)
---@field snapshot fun(): Snapshot
---@field add_formatter fun(formatter: Formatter)
---@field remove_formatter fun(formatter: Formatter, snapshot?: Snapshot)
---@field format_argument fun(value: any, snapshot?: Snapshot, options?: table): string?
---@field set_parameter fun(name: string, value: any)
---@field get_parameter fun(name: string, snapshot?: Snapshot): any
---@field add_spy fun(spy: luassert.spy)
local settings = {}

return settings
