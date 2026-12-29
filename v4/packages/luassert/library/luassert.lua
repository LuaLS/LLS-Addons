---@meta luassert

---@import 'luassert.state' { Snapshot, Formatter }
---@import 'luassert.util' { Arguments }

---@class(local) Level
---@field level integer

---@class(local) State
---@field mod boolean
---@field tokens string[]
---@field payload? any
---@field failure_message? any

---@overload fun<T: truly, ...R>((readonly) value: T, (readonly) ...R): (T, ...R)
---@overload fun(value: falsy, (readonly) message?: any, (readonly) ...): never
---@narrow value
local function check(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (true, ...R)
---@narrow value true
local function checkTrue(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (false, ...R)
---@narrow value false
local function checkFalse(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (nil, ...R)
---@narrow value nil
local function checkNil(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (boolean, ...R)
---@narrow value boolean
local function checkBoolean(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (number, ...R)
---@narrow value number
local function checkNumber(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (string, ...R)
---@narrow value string
local function checkString(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (table, ...R)
---@narrow value table
local function checkTable(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (function, ...R)
---@narrow value function
local function checkFunction(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (thread, ...R)
---@narrow value thread
local function checkThread(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (userdata, ...R)
---@narrow value userdata
local function checkUserdata(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (truly, ...R)
---@narrow value truly
local function checkTruthy(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (falsy, ...R)
---@narrow value falsy
local function checkFalsy(value, ...) end

---@overload fun<...R>((readonly) value: any, (readonly) ...R): (truly|false, ...R)
---@narrow value truly|false
local function checkPresent(value, ...) end

---@alias(local) Test fun<T, ...R>((readonly) value: T, (readonly) ...R): (T, ...R)
---@class(local) Compare
---@overload fun<T, U, ...R>((readonly) expected: T, (readonly) actual: U, (readonly) ...R): (T, U, ...R)
---@field Not Compare


---@alias(local) Near fun<E: number|string, A: number|string, D: number|string, ...R>(expected: E, actual: A, tolerance: D, (readonly) ...R): (E, A, D, ...R)
---@alias(local) Unique fun<T: table, ...R>((readonly) values: T, (readonly) ...R): (T, ...R)

---@class(local) Raises
---@overload fun<...R>(callback: function|table, (readonly) ...R): (any, ...R)
---@field match ErrorPattern
---@field matches ErrorPattern

---@class(local) Pattern
---@overload fun(pattern: string, actual: any, initOrMessage?: any, plainOrInit?: any, messageOrPlain?: any): (...any)
---@field error ErrorPattern

---@alias(local) ErrorPattern fun(callback: function|table, pattern: string?, initOrMessage?: any, plainOrInit?: any, messageOrPlain?: any): (...any)
---@alias(local) Arity fun<N: integer, ...R>(expected: N, (readonly) ...R): (N, ...R)

---@class(local) CallTests
---@field called fun(times?: integer): integer?
---@field called_at_least fun(times: integer): integer
---@field called_at_most fun(times: integer): integer
---@field called_more_than fun(times: integer): integer
---@field called_less_than fun(times: integer): integer
---@field called_with fun<...T>(...T): (...T)
---@field returned_with fun<...T>(...T): (...T)
---@field was_called fun(times?: integer): integer?
---@field was_called_at_least fun(times: integer): integer
---@field was_called_at_most fun(times: integer): integer
---@field was_called_more_than fun(times: integer): integer
---@field was_called_less_than fun(times: integer): integer
---@field was_called_with fun<...T>(...T): (...T)
---@field was_returned_with fun<...T>(...T): (...T)
---@field was_not_called fun(times?: integer): integer?
---@field was_not_called_at_least fun(times: integer): integer
---@field was_not_called_at_most fun(times: integer): integer
---@field was_not_called_more_than fun(times: integer): integer
---@field was_not_called_less_than fun(times: integer): integer
---@field was_not_called_with fun<...T>(...T): (...T)
---@field was_not_returned_with fun<...T>(...T): (...T)
---@field not_called fun(times?: integer): integer?
---@field not_called_at_least fun(times: integer): integer
---@field not_called_at_most fun(times: integer): integer
---@field not_called_more_than fun(times: integer): integer
---@field not_called_less_than fun(times: integer): integer
---@field not_called_with fun<...T>(...T): (...T)
---@field not_returned_with fun<...T>(...T): (...T)

---@class(local) Calls: CallTests
---@field is Calls
---@field are Calls
---@field has Calls
---@field was Calls
---@field does Calls
---@field Not NegativeCalls
---@field no NegativeCalls
---@field is_not NegativeCalls
---@field are_not NegativeCalls
---@field has_no NegativeCalls
---@field has_not NegativeCalls
---@field was_not NegativeCalls
---@field does_not NegativeCalls

---@class(local) NegativeCalls: CallTests
---@field is NegativeCalls
---@field are NegativeCalls
---@field has NegativeCalls
---@field was NegativeCalls
---@field does NegativeCalls
---@field Not Calls
---@field no Calls
---@field is_not Calls
---@field are_not Calls
---@field has_no Calls
---@field has_not Calls
---@field was_not Calls
---@field does_not Calls

---@class(local) ArrayTests
---@field has ArrayTests
---@field has_no NegativeArrayTests
---@field no NegativeArrayTests
---@field Not NegativeArrayTests
---@field holes fun(length?: integer): integer
---@field has_holes fun(length?: integer): integer
---@field has_no_holes fun(length?: integer)
---@field no_holes fun(length?: integer)

---@class(local) NegativeArrayTests
---@field has NegativeArrayTests
---@field has_no ArrayTests
---@field no ArrayTests
---@field Not ArrayTests
---@field holes fun(length?: integer)
---@field has_holes fun(length?: integer)
---@field has_no_holes fun(length?: integer): integer
---@field no_holes fun(length?: integer): integer

---@class(local) Tests
---@field equal Compare
---@field equals Compare
---@field same Compare
---@field near Near
---@field unique Unique
---@field is_equal Compare
---@field is_equals Compare
---@field is_same Compare
---@field is_near Near
---@field is_unique Unique
---@field is_not_equal Compare
---@field is_not_equals Compare
---@field is_not_same Compare
---@field is_not_near Near
---@field is_not_unique Unique
---@field not_equal Compare
---@field not_equals Compare
---@field not_same Compare
---@field not_near Near
---@field not_unique Unique
---@field are_equal Compare
---@field are_equals Compare
---@field are_same Compare
---@field are_near Near
---@field are_unique Unique
---@field are_not_equal Compare
---@field are_not_equals Compare
---@field are_not_same Compare
---@field are_not_near Near
---@field are_not_unique Unique
---@field error Raises
---@field errors Raises
---@field error_match ErrorPattern
---@field error_matches ErrorPattern
---@field match_error ErrorPattern
---@field matches_error ErrorPattern
---@field match Pattern
---@field matches Pattern
---@field has_error Raises
---@field has_errors Raises
---@field has_error_match ErrorPattern
---@field has_error_matches ErrorPattern
---@field has_match_error ErrorPattern
---@field has_matches_error ErrorPattern
---@field has_match Pattern
---@field has_matches Pattern
---@field has_no_error Raises
---@field has_no_errors Raises
---@field has_no_error_match ErrorPattern
---@field has_no_error_matches ErrorPattern
---@field has_no_match_error ErrorPattern
---@field has_no_matches_error ErrorPattern
---@field has_no_match Pattern
---@field has_no_matches Pattern
---@field no_error Raises
---@field no_errors Raises
---@field no_error_match ErrorPattern
---@field no_error_matches ErrorPattern
---@field no_match_error ErrorPattern
---@field no_matches_error ErrorPattern
---@field no_match Pattern
---@field no_matches Pattern
---@field not_error Raises
---@field not_errors Raises
---@field not_error_match ErrorPattern
---@field not_error_matches ErrorPattern
---@field not_match_error ErrorPattern
---@field not_matches_error ErrorPattern
---@field not_match Pattern
---@field not_matches Pattern
---@field does_error Raises
---@field does_errors Raises
---@field does_error_match ErrorPattern
---@field does_error_matches ErrorPattern
---@field does_match_error ErrorPattern
---@field does_matches_error ErrorPattern
---@field does_match Pattern
---@field does_matches Pattern
---@field does_not_error Raises
---@field does_not_errors Raises
---@field does_not_error_match ErrorPattern
---@field does_not_error_matches ErrorPattern
---@field does_not_match_error ErrorPattern
---@field does_not_matches_error ErrorPattern
---@field does_not_match Pattern
---@field does_not_matches Pattern
---@field is_error Raises
---@field is_errors Raises
---@field is_error_match ErrorPattern
---@field is_error_matches ErrorPattern
---@field is_match_error ErrorPattern
---@field is_matches_error ErrorPattern
---@field is_match Pattern
---@field is_matches Pattern
---@field is_not_error Raises
---@field is_not_errors Raises
---@field is_not_error_match ErrorPattern
---@field is_not_error_matches ErrorPattern
---@field is_not_match_error ErrorPattern
---@field is_not_matches_error ErrorPattern
---@field is_not_match Pattern
---@field is_not_matches Pattern
---@field returned_arguments Arity
---@field not_returned_arguments Arity
---@field has_returned_arguments Arity

---@class(local) Chain: Tests
---@field array fun(values: table): ArrayTests
---@field is Chain
---@field are Chain
---@field has Chain
---@field was Chain
---@field does Chain
---@field Not Negative
---@field no Negative
---@field is_not Negative
---@field are_not Negative
---@field has_no Negative
---@field has_not Negative
---@field was_not Negative
---@field does_not Negative
---@field message fun(message: any): Chain
---@field spy fun(target: table|function, message?: any): Calls
---@field stub fun(target: table|function, message?: any): Calls
---@field True $checkTrue
---@field is_true $checkTrue
---@field is_not_true Test
---@field not_true Test
---@field False $checkFalse
---@field is_false $checkFalse
---@field is_not_false Test
---@field not_false Test
---@field Nil $checkNil
---@field is_nil $checkNil
---@field is_not_nil $checkPresent
---@field not_nil $checkPresent
---@field boolean $checkBoolean
---@field is_boolean $checkBoolean
---@field is_not_boolean Test
---@field not_boolean Test
---@field number $checkNumber
---@field is_number $checkNumber
---@field is_not_number Test
---@field not_number Test
---@field string $checkString
---@field is_string $checkString
---@field is_not_string Test
---@field not_string Test
---@field table $checkTable
---@field is_table $checkTable
---@field is_not_table Test
---@field not_table Test
---@field Function $checkFunction
---@field is_function $checkFunction
---@field is_not_function Test
---@field not_function Test
---@field thread $checkThread
---@field is_thread $checkThread
---@field is_not_thread Test
---@field not_thread Test
---@field userdata $checkUserdata
---@field is_userdata $checkUserdata
---@field is_not_userdata Test
---@field not_userdata Test
---@field truthy $checkTruthy
---@field is_truthy $checkTruthy
---@field is_not_truthy $checkFalsy
---@field not_truthy $checkFalsy
---@field falsy $checkFalsy
---@field is_falsy $checkFalsy
---@field is_not_falsy $checkTruthy
---@field not_falsy $checkTruthy

---@class(local) Negative: Tests
---@field array fun(values: table): NegativeArrayTests
---@field is Negative
---@field are Negative
---@field has Negative
---@field was Negative
---@field does Negative
---@field Not Chain
---@field no Chain
---@field is_not Chain
---@field are_not Chain
---@field has_no Chain
---@field has_not Chain
---@field was_not Chain
---@field does_not Chain
---@field message fun(message: any): Negative
---@field spy fun(target: table|function, message?: any): NegativeCalls
---@field stub fun(target: table|function, message?: any): NegativeCalls
---@field True Test
---@field is_true Test
---@field is_not_true $checkTrue
---@field not_true $checkTrue
---@field False Test
---@field is_false Test
---@field is_not_false $checkFalse
---@field not_false $checkFalse
---@field Nil $checkPresent
---@field is_nil $checkPresent
---@field is_not_nil $checkNil
---@field not_nil $checkNil
---@field boolean Test
---@field is_boolean Test
---@field is_not_boolean $checkBoolean
---@field not_boolean $checkBoolean
---@field number Test
---@field is_number Test
---@field is_not_number $checkNumber
---@field not_number $checkNumber
---@field string Test
---@field is_string Test
---@field is_not_string $checkString
---@field not_string $checkString
---@field table Test
---@field is_table Test
---@field is_not_table $checkTable
---@field not_table $checkTable
---@field Function Test
---@field is_function Test
---@field is_not_function $checkFunction
---@field not_function $checkFunction
---@field thread Test
---@field is_thread Test
---@field is_not_thread $checkThread
---@field not_thread $checkThread
---@field userdata Test
---@field is_userdata Test
---@field is_not_userdata $checkUserdata
---@field not_userdata $checkUserdata
---@field truthy $checkFalsy
---@field is_truthy $checkFalsy
---@field is_not_truthy $checkTruthy
---@field not_truthy $checkTruthy
---@field falsy $checkTruthy
---@field is_falsy $checkTruthy
---@field is_not_falsy $checkFalsy
---@field not_falsy $checkFalsy

---@class(local) InitialState: State, Chain

---@class(local) Luassert: Chain
---@overload $check
---@field _VERSION string
---@field _DESCRIPTION string
---@field _COPYRIGHT string
---@field state fun(): InitialState
---@field register fun(self: Luassert, namespace: string, name: string, callback: fun(state: State, arguments: Arguments, level: integer): (...any), positive?: string, negative?: string)
---@field unregister fun(self: Luassert, namespace: string, name: string)
---@field add_formatter fun(self: Luassert, formatter: Formatter)
---@field remove_formatter fun(self: Luassert, formatter: Formatter)
---@field format fun(self: Luassert, arguments: table): table
---@field set_parameter fun(self: Luassert, name: string, value: any)
---@field get_parameter fun(self: Luassert, name: string): any
---@field add_spy fun(self: Luassert, spy: luassert.spy)
---@field snapshot fun(self: Luassert): Snapshot
---@field level fun(self: Luassert, level: integer): Level
---@field get_level fun(self: Luassert, value: any): integer?
local luassert = {}

return luassert
