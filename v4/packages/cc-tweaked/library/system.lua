---@meta

---@alias ccTweaked.os.Locale 'ingame'|'utc'|'local'

---@class ccTweaked.os.Date
---@field year integer
---@field month integer
---@field day integer
---@field hour integer
---@field min integer
---@field sec integer
---@field wday integer
---@field yday integer
---@field isdst boolean

---@class ccTweaked.fs.TransferredFile: ccTweaked.fs.ReadHandle
local TransferredFile = {}

---@return string
function TransferredFile.getName() end

---@class ccTweaked.fs.Transfer
local Transfer = {}

---@return ccTweaked.fs.TransferredFile[]
function Transfer.getFiles() end

os = {}

---@overload fun(filter: 'alarm'): ('alarm',integer)
---@overload fun(filter: 'char'): ('char',string)
---@overload fun(filter: 'computer_command'): ('computer_command',string)
---@overload fun(filter: 'disk'): ('disk',string)
---@overload fun(filter: 'disk_eject'): ('disk_eject',string)
---@overload fun(filter: 'file_transfer'): ('file_transfer',ccTweaked.fs.Transfer)
---@overload fun(filter: 'http_check'): ('http_check',string,boolean,string?)
---@overload fun(filter: 'http_failure'): ('http_failure',string,string,ccTweaked.http.Response?)
---@overload fun(filter: 'http_success'): ('http_success',string,ccTweaked.http.Response)
---@overload fun(filter: 'key'): ('key',integer,boolean)
---@overload fun(filter: 'key_up'): ('key_up',integer)
---@overload fun(filter: 'modem_message'): ('modem_message',string,integer,integer,any,number?)
---@overload fun(filter: 'monitor_resize'): ('monitor_resize',string)
---@overload fun(filter: 'monitor_touch'): ('monitor_touch',string,integer,integer)
---@overload fun(filter: 'mouse_click'): ('mouse_click',integer,integer,integer)
---@overload fun(filter: 'mouse_drag'): ('mouse_drag',integer,integer,integer)
---@overload fun(filter: 'mouse_scroll'): ('mouse_scroll',integer,integer,integer)
---@overload fun(filter: 'mouse_up'): ('mouse_up',integer,integer,integer)
---@overload fun(filter: 'paste'): ('paste',string)
---@overload fun(filter: 'peripheral'): ('peripheral',string)
---@overload fun(filter: 'peripheral_detach'): ('peripheral_detach',string)
---@overload fun(filter: 'rednet_message'): ('rednet_message',integer,any,string?)
---@overload fun(filter: 'redstone'): 'redstone'
---@overload fun(filter: 'speaker_audio_empty'): ('speaker_audio_empty',string)
---@overload fun(filter: 'task_complete'): ('task_complete',integer,boolean, ...any)
---@overload fun(filter: 'term_resize'): 'term_resize'
---@overload fun(filter: 'timer'): ('timer',integer)
---@overload fun(filter: 'turtle_inventory'): 'turtle_inventory'
---@overload fun(filter: 'turtle_response'): ('turtle_response',integer,boolean, ...any)
---@overload fun(filter: 'websocket_closed'): ('websocket_closed',string,string?,integer?)
---@overload fun(filter: 'websocket_failure'): ('websocket_failure',string,string)
---@overload fun(filter: 'websocket_message'): ('websocket_message',string,string,boolean)
---@overload fun(filter: 'websocket_success'): ('websocket_success',string,ccTweaked.http.WebSocket)
---@param filter? string
---@return string,...any
function os.pullEvent(filter) end

---@overload fun(filter: 'alarm'): ('alarm',integer)
---@overload fun(filter: 'char'): ('char',string)
---@overload fun(filter: 'computer_command'): ('computer_command',string)
---@overload fun(filter: 'disk'): ('disk',string)
---@overload fun(filter: 'disk_eject'): ('disk_eject',string)
---@overload fun(filter: 'file_transfer'): ('file_transfer',ccTweaked.fs.Transfer)
---@overload fun(filter: 'http_check'): ('http_check',string,boolean,string?)
---@overload fun(filter: 'http_failure'): ('http_failure',string,string,ccTweaked.http.Response?)
---@overload fun(filter: 'http_success'): ('http_success',string,ccTweaked.http.Response)
---@overload fun(filter: 'key'): ('key',integer,boolean)
---@overload fun(filter: 'key_up'): ('key_up',integer)
---@overload fun(filter: 'modem_message'): ('modem_message',string,integer,integer,any,number?)
---@overload fun(filter: 'monitor_resize'): ('monitor_resize',string)
---@overload fun(filter: 'monitor_touch'): ('monitor_touch',string,integer,integer)
---@overload fun(filter: 'mouse_click'): ('mouse_click',integer,integer,integer)
---@overload fun(filter: 'mouse_drag'): ('mouse_drag',integer,integer,integer)
---@overload fun(filter: 'mouse_scroll'): ('mouse_scroll',integer,integer,integer)
---@overload fun(filter: 'mouse_up'): ('mouse_up',integer,integer,integer)
---@overload fun(filter: 'paste'): ('paste',string)
---@overload fun(filter: 'peripheral'): ('peripheral',string)
---@overload fun(filter: 'peripheral_detach'): ('peripheral_detach',string)
---@overload fun(filter: 'rednet_message'): ('rednet_message',integer,any,string?)
---@overload fun(filter: 'redstone'): 'redstone'
---@overload fun(filter: 'speaker_audio_empty'): ('speaker_audio_empty',string)
---@overload fun(filter: 'task_complete'): ('task_complete',integer,boolean, ...any)
---@overload fun(filter: 'term_resize'): 'term_resize'
---@overload fun(filter: 'terminate'): 'terminate'
---@overload fun(filter: 'timer'): ('timer',integer)
---@overload fun(filter: 'turtle_inventory'): 'turtle_inventory'
---@overload fun(filter: 'turtle_response'): ('turtle_response',integer,boolean, ...any)
---@overload fun(filter: 'websocket_closed'): ('websocket_closed',string,string?,integer?)
---@overload fun(filter: 'websocket_failure'): ('websocket_failure',string,string)
---@overload fun(filter: 'websocket_message'): ('websocket_message',string,string,boolean)
---@overload fun(filter: 'websocket_success'): ('websocket_success',string,ccTweaked.http.WebSocket)
---@param filter? string
---@return string,...any
function os.pullEventRaw(filter) end

---@return string
function os.version() end

---@param event string
---@param ... any
function os.queueEvent(event, ...) end

---@param seconds number
---@return integer
function os.startTimer(seconds) end

---@param timer integer
function os.cancelTimer(timer) end

---@param time number
---@return integer
function os.setAlarm(time) end

---@param alarm integer
function os.cancelAlarm(alarm) end

---@return number
function os.clock() end

---@param locale? ccTweaked.os.Locale
---@return integer
function os.day(locale) end

---@param locale? ccTweaked.os.Locale
---@return integer
function os.epoch(locale) end

---@overload fun(date: table): integer
---@param locale? ccTweaked.os.Locale
---@return number
function os.time(locale) end

---@overload fun(format: '*t', timestamp?: number): ccTweaked.os.Date
---@overload fun(format: '!*t', timestamp?: number): ccTweaked.os.Date
---@param format? string
---@param timestamp? number
---@return string
function os.date(format, timestamp) end

---@return integer
function os.computerID() end

---@return integer
function os.getComputerID() end

---@return string?
function os.getComputerLabel() end

---@return string?
function os.computerLabel() end

---@param label? string
function os.setComputerLabel(label) end

---@param environment table
---@param path string
---@param ... any
---@return boolean
function os.run(environment, path, ...) end

---@param path string
---@return boolean
function os.loadAPI(path) end

---@param name string
function os.unloadAPI(name) end

---@param seconds? number
function os.sleep(seconds) end

function os.shutdown() end

function os.reboot() end

---@param seconds? number
function sleep(seconds) end

---@param text string|number
---@return integer
function write(text) end

---@param ... any
function printError(...) end

---@param mask? string
---@param history? string[]
---@param complete? fun(text:string):string[]
---@param default? string
---@return string
function read(mask, history, complete, default) end

bit = {}

---@param value integer
---@return integer
function bit.bnot(value) end

---@param ... integer
---@return integer
function bit.band(...) end

---@param ... integer
---@return integer
function bit.bor(...) end

---@param ... integer
---@return integer
function bit.bxor(...) end

---@param value integer
---@param count integer
---@return integer
function bit.brshift(value, count) end

---@param value integer
---@param count integer
---@return integer
function bit.blshift(value, count) end

---@param value integer
---@param count integer
---@return integer
function bit.blogic_rshift(value, count) end

---@type string
_HOST = nil
