---@meta busted

---@import 'luassert' { Luassert }
---@import 'luassert.spy' { Spies }
---@import 'luassert.stub' { Stubs }
---@import 'luassert.mock' { Mocks }
---@import 'luassert.match' { Matchers }

---@alias(local) Body fun()

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
local function register(name, body) end

---@type Luassert
assert = {}

---@type Spies
spy = {}

---@type Stubs
stub = {}

---@type Mocks
mock = {}

---@type Matchers
match = {}

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function describe(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function context(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function expose(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function insulate(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function it(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function test(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function spec(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function before_each(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function after_each(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function setup(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function teardown(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function lazy_setup(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function lazy_teardown(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function strict_setup(name, body) end

---@overload fun(name: string, body: Body)
---@overload fun(body: Body)
---@overload fun(name: string): fun(body: Body)
function strict_teardown(name, body) end

---@param reason? string
---@param body? Body
function pending(reason, body) end

---@overload fun(seed: number)
---@param enabled? boolean
---@param seed? number
function randomize(enabled, seed) end

---@param cleanup Body
function finally(cleanup) end

---@class(local) Element
---@field name? string
---@field descriptor string
---@field run function
---@field env? table
---@field attributes? table
---@field trace? table
---@field starttime? number
---@field endtime? number
---@field starttick? number
---@field endtick? number

---@class(local) Subscription
---@field id any

---@class(local) Busted
---@overload fun(core: table): Busted
---@field assert Luassert
---@field spy Spies
---@field stub Stubs
---@field mock Mocks
---@field match Matchers
---@field describe $register
---@field context $register
---@field expose $register
---@field insulate $register
---@field it $register
---@field test $register
---@field spec $register
---@field before_each $register
---@field after_each $register
---@field setup $register
---@field teardown $register
---@field lazy_setup $register
---@field lazy_teardown $register
---@field strict_setup $register
---@field strict_teardown $register
---@field pending fun(reason?: string, body?: Body)
---@field publish fun(channel: string[], ...: any): (...any)
---@field subscribe fun(channel: string[], callback: function, options?: table): Subscription
---@field unsubscribe fun(id: any, channel: string[]): Subscription?
---@field bindfenv fun(callable: function|table, variable: string, value: any)
---@field fail fun(message?: any, level?: integer): never
---@field gettime fun(): number
---@field monotime fun(): number
---@field sleep fun(seconds: number)
---@field parent fun(element: Element): Element?
---@field children fun(element: Element): Element[]
---@field version string
local busted = {}

return busted
