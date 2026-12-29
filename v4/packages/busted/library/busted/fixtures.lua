---@meta busted.fixtures

---@class(local) Fixtures
---@field path fun(relative?: string): string
---@field read fun(relative: string, binary?: boolean): string
---@field load fun(relative: string): (...any)
local fixtures = {}

return fixtures
