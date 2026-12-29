---@meta

---@alias ccTweaked.peripherals.type string

---@class ccTweaked.Fluid
---@field name string
---@field amount integer

---@class ccTweaked.peripherals.Device
---@field [string] function

---@class ccTweaked.peripherals.Monitor: ccTweaked.term.Redirect
local Monitor = {}

---@param scale number
function Monitor.setTextScale(scale) end

---@return number
function Monitor.getTextScale() end

---@class ccTweaked.peripherals.Modem
local Modem = {}

---@param channel integer
function Modem.open(channel) end

---@param channel integer
---@return boolean
function Modem.isOpen(channel) end

---@param channel integer
function Modem.close(channel) end

function Modem.closeAll() end

---@param channel integer
---@param replyChannel integer
---@param message any
function Modem.transmit(channel, replyChannel, message) end

---@return boolean
function Modem.isWireless() end

---@class ccTweaked.peripherals.WiredModem: ccTweaked.peripherals.Modem
local WiredModem = {}

---@return string[]
function WiredModem.getNamesRemote() end

---@param name string
---@return boolean
function WiredModem.isPresentRemote(name) end

---@param name string
---@return ccTweaked.peripherals.type?,...string
function WiredModem.getTypeRemote(name) end

---@param name string
---@param kind string
---@return boolean?
function WiredModem.hasTypeRemote(name, kind) end

---@param name string
---@return string[]?
function WiredModem.getMethodsRemote(name) end

---@param name string
---@param method string
---@param ... any
---@return ...any
function WiredModem.callRemote(name, method, ...) end

---@return string?
function WiredModem.getNameLocal() end

---@class ccTweaked.peripherals.Drive
local Drive = {}

---@return boolean
function Drive.isDiskPresent() end

---@return string?
function Drive.getDiskLabel() end

---@param label? string
function Drive.setDiskLabel(label) end

---@return boolean
function Drive.hasData() end

---@return string?
function Drive.getMountPath() end

---@return boolean
function Drive.hasAudio() end

---@return string|false|nil
function Drive.getAudioTitle() end

function Drive.playAudio() end

function Drive.stopAudio() end

function Drive.ejectDisk() end

---@return integer?
function Drive.getDiskID() end

---@class ccTweaked.peripherals.Inventory
local Inventory = {}

---@return integer
function Inventory.size() end

---@return table<integer,ccTweaked.Item>
function Inventory.list() end

---@param slot integer
---@return ccTweaked.Item?
function Inventory.getItemDetail(slot) end

---@param slot integer
---@return integer
function Inventory.getItemLimit(slot) end

---@param destination string
---@param fromSlot integer
---@param limit? integer
---@param toSlot? integer
---@return integer
function Inventory.pushItems(destination, fromSlot, limit, toSlot) end

---@param source string
---@param fromSlot integer
---@param limit? integer
---@param toSlot? integer
---@return integer
function Inventory.pullItems(source, fromSlot, limit, toSlot) end

---@class ccTweaked.peripherals.Energy
local Energy = {}

---@return integer
function Energy.getEnergy() end

---@return integer
function Energy.getEnergyCapacity() end

---@class ccTweaked.peripherals.Fluid
local Fluid = {}

---@return table<integer,ccTweaked.Fluid>
function Fluid.tanks() end

---@param destination string
---@param limit? integer
---@param fluid? string
---@return integer
function Fluid.pushFluid(destination, limit, fluid) end

---@param source string
---@param limit? integer
---@param fluid? string
---@return integer
function Fluid.pullFluid(source, limit, fluid) end

---@class ccTweaked.peripherals.Computer
local Computer = {}

function Computer.turnOn() end

function Computer.shutdown() end

function Computer.reboot() end

---@return integer
function Computer.getID() end

---@return boolean
function Computer.isOn() end

---@return string?
function Computer.getLabel() end

---@class ccTweaked.peripherals.Turtle: ccTweaked.peripherals.Computer
local Turtle = {}

---@class ccTweaked.peripherals.CommandBlock
local CommandBlock = {}

---@return string
function CommandBlock.getCommand() end

---@param command string
function CommandBlock.setCommand(command) end

---@return boolean,string?
function CommandBlock.runCommand() end

---@class ccTweaked.peripherals.Speaker
local Speaker = {}

---@param instrument string
---@param volume? number
---@param pitch? integer
---@return boolean
function Speaker.playNote(instrument, volume, pitch) end

---@param sound string
---@param volume? number
---@param pitch? number
---@return boolean
function Speaker.playSound(sound, volume, pitch) end

---@param samples number[]
---@param volume? number
---@return boolean
function Speaker.playAudio(samples, volume) end

function Speaker.stop() end

---@class ccTweaked.peripherals.Printer
local Printer = {}

---@param text string|number
function Printer.write(text) end

---@return integer,integer
function Printer.getCursorPos() end

---@param x integer
---@param y integer
function Printer.setCursorPos(x, y) end

---@return integer,integer
function Printer.getPageSize() end

---@return boolean
function Printer.newPage() end

---@return boolean
function Printer.endPage() end

---@param title string
function Printer.setPageTitle(title) end

---@return integer
function Printer.getInkLevel() end

---@return integer
function Printer.getPaperLevel() end

peripheral = {}

---@return string[]
function peripheral.getNames() end

---@param name string
---@return boolean
function peripheral.isPresent(name) end

---@param target string|table
---@return ccTweaked.peripherals.type?,...string
function peripheral.getType(target) end

---@param target string|table
---@param kind string
---@return boolean?
function peripheral.hasType(target, kind) end

---@param name string
---@return string[]?
function peripheral.getMethods(name) end

---@param device table
---@return string
function peripheral.getName(device) end

---@param name string
---@param method string
---@param ... any
---@return ...any
function peripheral.call(name, method, ...) end

---@param name string
---@return ccTweaked.peripherals.Device?
function peripheral.wrap(name) end

---@overload fun(kind: 'monitor', filter?: fun(name:string,device:ccTweaked.peripherals.Monitor):boolean): (ccTweaked.peripherals.Monitor?,...ccTweaked.peripherals.Monitor)
---@overload fun(kind: 'modem', filter?: fun(name:string,device:ccTweaked.peripherals.Modem):boolean): (ccTweaked.peripherals.Modem?,...ccTweaked.peripherals.Modem)
---@overload fun(kind: 'peripheral_hub', filter?: fun(name:string,device:ccTweaked.peripherals.WiredModem):boolean): (ccTweaked.peripherals.WiredModem?,...ccTweaked.peripherals.WiredModem)
---@overload fun(kind: 'drive', filter?: fun(name:string,device:ccTweaked.peripherals.Drive):boolean): (ccTweaked.peripherals.Drive?,...ccTweaked.peripherals.Drive)
---@overload fun(kind: 'inventory', filter?: fun(name:string,device:ccTweaked.peripherals.Inventory):boolean): (ccTweaked.peripherals.Inventory?,...ccTweaked.peripherals.Inventory)
---@overload fun(kind: 'energy_storage', filter?: fun(name:string,device:ccTweaked.peripherals.Energy):boolean): (ccTweaked.peripherals.Energy?,...ccTweaked.peripherals.Energy)
---@overload fun(kind: 'fluid_storage', filter?: fun(name:string,device:ccTweaked.peripherals.Fluid):boolean): (ccTweaked.peripherals.Fluid?,...ccTweaked.peripherals.Fluid)
---@overload fun(kind: 'computer', filter?: fun(name:string,device:ccTweaked.peripherals.Computer):boolean): (ccTweaked.peripherals.Computer?,...ccTweaked.peripherals.Computer)
---@overload fun(kind: 'turtle', filter?: fun(name:string,device:ccTweaked.peripherals.Turtle):boolean): (ccTweaked.peripherals.Turtle?,...ccTweaked.peripherals.Turtle)
---@overload fun(kind: 'command', filter?: fun(name:string,device:ccTweaked.peripherals.CommandBlock):boolean): (ccTweaked.peripherals.CommandBlock?,...ccTweaked.peripherals.CommandBlock)
---@overload fun(kind: 'speaker', filter?: fun(name:string,device:ccTweaked.peripherals.Speaker):boolean): (ccTweaked.peripherals.Speaker?,...ccTweaked.peripherals.Speaker)
---@overload fun(kind: 'printer', filter?: fun(name:string,device:ccTweaked.peripherals.Printer):boolean): (ccTweaked.peripherals.Printer?,...ccTweaked.peripherals.Printer)
---@param kind string
---@param filter? fun(name:string,device:table):boolean
---@return ccTweaked.peripherals.Device?,...ccTweaked.peripherals.Device
function peripheral.find(kind, filter) end

disk = {}

---@param name string
---@return boolean
function disk.isPresent(name) end

---@param name string
---@return string?
function disk.getLabel(name) end

---@param name string
---@param label? string
function disk.setLabel(name, label) end

---@param name string
---@return boolean
function disk.hasData(name) end

---@param name string
---@return string?
function disk.getMountPath(name) end

---@param name string
---@return boolean
function disk.hasAudio(name) end

---@param name string
---@return string|false|nil
function disk.getAudioTitle(name) end

---@param name string
function disk.playAudio(name) end

---@param name? string
function disk.stopAudio(name) end

---@param name string
function disk.eject(name) end

---@param name string
---@return integer?
function disk.getID(name) end
