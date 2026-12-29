---@meta

---@type Entity
NULL = nil

---@return Player
function LocalPlayer() end

---@param index number
---@return Entity
function Entity(index) end

---@param userID number
---@return Player
function Player(userID) end

---@param path string
---@param parameters? string
---@return IMaterial,number
function Material(path, parameters) end

---@param path string
---@return string
function Model(path) end

---@param path string
---@return string
function Sound(path) end

---@param name string
---@return string
function Particle(name) end

---@overload fun(value: nil): false
---@overload fun(value: Entity): true
---@overload fun(value: Entity): false
---@overload fun(value: Panel): true
---@overload fun(value: Panel): false
---@overload fun(value: PhysObj): true
---@overload fun(value: PhysObj): false
---@overload fun(value: CNavArea): true
---@overload fun(value: CNavArea): false
---@overload fun(value: IGModAudioChannel): true
---@overload fun(value: IGModAudioChannel): false
---@overload fun(value: PathFollower): true
---@overload fun(value: PathFollower): false
---@overload fun(value: ProjectedTexture): true
---@overload fun(value: ProjectedTexture): false
---@overload fun(value: table): true
---@overload fun(value: table): false
---@overload fun(value: userdata): true
---@overload fun(value: userdata): false
---@overload fun(value: boolean): false
---@overload fun(value: number): false
---@overload fun(value: string): false
---@overload fun(value: thread): false
---@overload fun(value: function): false
function IsValid(value) end

---@param game string|number
---@return boolean
function IsMounted(game) end

---@param entities table|nil
---@return boolean
function IsTableOfEntitiesValid(entities) end

---@param model string
---@return boolean
function IsUselessModel(model) end

---@param className string
---@return boolean
function IsEnemyEntityName(className) end

---@param className string
---@return boolean
function IsFriendEntityName(className) end

---@generic T, U
---@param condition any
---@param whenTrue T
---@param whenFalse U
---@return T|U
function Either(condition, whenTrue, whenFalse) end

---@param value number
---@return string
function STNDRD(value) end

---@param name string
function Add_NPC_Class(name) end

function RememberCursorPosition() end

function RestoreCursorPosition() end

---@param phrase string
---@param ... any
---@return string
function language.FormatPhrase(phrase, ...) end

---@return boolean
function IsFirstTimePredicted() end

---@return boolean
function IsSinglePlayer() end

---@return boolean
function IsDedicatedServer() end

---@param value any
---@return boolean
function IsColor(value) end

---@param value any
---@return boolean
function IsEntity(value) end

---@param name string
---@return boolean
function IsConCommandBlocked(name) end

---@param value any
---@return boolean
function isangle(value) end

---@param value any
---@return boolean
function isbool(value) end

---@param value any
---@return boolean
function isentity(value) end

---@param value any
---@return boolean
function isfunction(value) end

---@param value any
---@return boolean
function ismatrix(value) end

---@param value any
---@return boolean
function isnumber(value) end

---@param value any
---@return boolean
function ispanel(value) end

---@param value any
---@return boolean
function isstring(value) end

---@param value any
---@return boolean
function istable(value) end

---@param value any
---@return boolean
function isvector(value) end

---@param value any
---@return boolean
function tobool(value) end

---@param value any
---@return number
function TypeID(value) end

---@param id number
---@return string
function TypeIDToString(id) end

---@param name string
---@return table?
function FindMetaTable(name) end

---@param target table
---@param key string
---@param name string
---@param force? number
function AccessorFunc(target, key, name, force) end

---@param target table
---@param key string
---@param name string
---@param default? any
---@param force? number
function AccessorFuncNW(target, key, name, default, force) end

---@param name string
function DEFINE_BASECLASS(name) end

---@param name string
function DeriveGamemode(name) end

---@param path? string
function AddCSLuaFile(path) end

---@param path string
---@return any ...
function include(path) end

---@param path string
---@return any ...
function IncludeCS(path) end

---@param path string
---@return function?
function CompileFile(path) end

---@param code string
---@param identifier string
---@param handleError? boolean
---@return function|string
function CompileString(code, identifier, handleError) end

---@param code string
---@param identifier? string
---@param handleError? boolean
---@return string?
function RunString(code, identifier, handleError) end

---@param code string
---@param identifier string
---@param handleError? boolean
---@return string?
function RunStringEx(code, identifier, handleError) end

---@param ... any
function ErrorNoHalt(...) end

---@param ... any
function ErrorNoHaltWithStack(...) end

---@param ... any
function Msg(...) end

---@param ... any
function MsgN(...) end

---@param ... any
function MsgC(...) end

---@param ... any
function MsgAll(...) end

---@param kind number
---@param message string
function PrintMessage(kind, message) end

---@param value table
---@param indent? number
---@param seen? table
function PrintTable(value, indent, seen) end

---@param message string
function ServerLog(message) end

---@param key string
---@param value boolean
function SetGlobalBool(key, value) end

---@param key string
---@param default? boolean
---@return boolean
function GetGlobalBool(key, default) end

---@param key string
---@param value number
function SetGlobalInt(key, value) end

---@param key string
---@param default? number
---@return number
function GetGlobalInt(key, default) end

---@param key string
---@param value number
function SetGlobalFloat(key, value) end

---@param key string
---@param default? number
---@return number
function GetGlobalFloat(key, default) end

---@param key string
---@param value string
function SetGlobalString(key, value) end

---@param key string
---@param default? string
---@return string
function GetGlobalString(key, default) end

---@param key string
---@param value Entity
function SetGlobalEntity(key, value) end

---@param key string
---@param default? Entity
---@return Entity
function GetGlobalEntity(key, default) end

---@param key string
---@param value Vector
function SetGlobalVector(key, value) end

---@param key string
---@param default? Vector
---@return Vector
function GetGlobalVector(key, default) end

---@param key string
---@param value Angle
function SetGlobalAngle(key, value) end

---@param key string
---@param default? Angle
---@return Angle
function GetGlobalAngle(key, default) end

---@param key string
---@param value any
function SetGlobalVar(key, value) end

---@param key string
---@param default? any
---@return any
function GetGlobalVar(key, default) end

---@param entity Entity?
function SafeRemoveEntity(entity) end

---@param entity Entity
---@param delay number
function SafeRemoveEntityDelayed(entity, delay) end

---@param entity Entity
function DropEntityIfHeld(entity) end

---@param player Player|nil
function SuppressHostEvents(player) end

---@param name string
---@param default string
---@param save? boolean
---@param userData? boolean
---@param help? string
---@param min? number
---@param max? number
---@return ConVar
function CreateClientConVar(name, default, save, userData, help, min, max) end

---@param name string
---@param default string
---@param flags? number|number[]
---@param help? string
---@param min? number
---@param max? number
---@return ConVar
function CreateConVar(name, default, flags, help, min, max) end

---@param name string
---@return ConVar?
function GetConVar(name) end

---@param name string
---@return number
function GetConVarNumber(name) end

---@param name string
---@return string
function GetConVarString(name) end

---@param name string
---@return boolean
function ConVarExists(name) end

---@param command string
---@param ... string
function RunConsoleCommand(command, ...) end

---@return string
function GetHostName() end

---@return number
function GetHostIP() end

---@return number
function GetHostPort() end

---@return number
function CurTime() end

---@return number
function RealTime() end

---@return number
function SysTime() end

---@return number
function FrameTime() end

---@return number
function RealFrameTime() end

---@return number
function FrameNumber() end

---@return number
function UnPredictedCurTime() end

---@param frequency number
---@param min number
---@param max number
---@param offset number
---@return number
function TimedSin(frequency, min, max, offset) end

---@param frequency number
---@param min number
---@param max number
---@param offset number
---@return number
function TimedCos(frequency, min, max, offset) end

---@return boolean,number
function GetTimeoutInfo() end

---@return Player?
function GetPredictionPlayer() end

---@return Entity
function GetViewEntity() end

---@param size number
---@return number
function ScreenScaleH(size) end

---@param key string
---@param value any
function SetGlobal2Var(key, value) end

---@param key string
---@param default? any
---@return any
function GetGlobal2Var(key, default) end

---@param key string
---@param value boolean
function SetGlobal2Bool(key, value) end

---@param key string
---@param default? boolean
---@return boolean
function GetGlobal2Bool(key, default) end

---@param key string
---@param value string
function SetGlobal2String(key, value) end

---@param key string
---@param default? string
---@return string
function GetGlobal2String(key, default) end

---@param key string
---@param value number
function SetGlobal2Int(key, value) end

---@param key string
---@param default? number
---@return number
function GetGlobal2Int(key, default) end

---@param key string
---@param value number
function SetGlobal2Float(key, value) end

---@param key string
---@param default? number
---@return number
function GetGlobal2Float(key, default) end

---@param key string
---@param value Angle
function SetGlobal2Angle(key, value) end

---@param key string
---@param default? Angle
---@return Angle
function GetGlobal2Angle(key, default) end

---@param key string
---@param value Vector
function SetGlobal2Vector(key, value) end

---@param key string
---@param default? Vector
---@return Vector
function GetGlobal2Vector(key, default) end

---@param key string
---@param value Entity
function SetGlobal2Entity(key, value) end

---@param key string
---@param default? Entity
---@return Entity
function GetGlobal2Entity(key, default) end

---@class ConVar
local ConVar = {}

---@return boolean
function ConVar:GetBool() end

---@return string
function ConVar:GetDefault() end

---@return number
function ConVar:GetFlags() end

---@return number
function ConVar:GetFloat() end

---@return string
function ConVar:GetHelpText() end

---@return number
function ConVar:GetInt() end

---@return number?
function ConVar:GetMax() end

---@return number?
function ConVar:GetMin() end

---@return string
function ConVar:GetName() end

---@return string
function ConVar:GetString() end

---@param flag number
---@return boolean
function ConVar:IsFlagSet(flag) end

function ConVar:Revert() end

---@param value boolean
function ConVar:SetBool(value) end

---@param value number
function ConVar:SetFloat(value) end

---@param value number
function ConVar:SetInt(value) end

---@param value string
function ConVar:SetString(value) end

cvars = {}

---@param name string
---@param callback fun(name:string,old:string,new:string)
---@param identifier? string
function cvars.AddChangeCallback(name, callback, identifier) end

---@param name string
---@param identifier string
function cvars.RemoveChangeCallback(name, identifier) end

---@param name string
---@param create? boolean
---@return table?
function cvars.GetConVarCallbacks(name, create) end

---@param name string
---@param default? number
---@return number
function cvars.Number(name, default) end

---@param name string
---@param default? string
---@return string
function cvars.String(name, default) end

---@param name string
---@param default? boolean
---@return boolean
function cvars.Bool(name, default) end

concommand = {}

---@param name string
---@param callback fun(ply:Player,command:string,args:string[],raw:string)
---@param autoComplete? function
---@param help? string
---@param flags? number
function concommand.Add(name, callback, autoComplete, help, flags) end

---@param command string
---@param args string
---@return string[]?
function concommand.AutoComplete(command, args) end

---@return table
function concommand.GetTable() end

---@param name string
function concommand.Remove(name) end

---@param player Player
---@param command string
---@param args string[]
---@param argString string
---@return boolean
function concommand.Run(player, command, args, argString) end

timer = {}

---@param name string
---@param delay number
---@param repetitions number
---@param callback fun()
function timer.Create(name, delay, repetitions, callback) end

---@param delay number
---@param callback fun()
function timer.Simple(delay, callback) end

---@param name string
---@param delay number
---@param repetitions? number
---@param callback? fun()
---@return boolean
function timer.Adjust(name, delay, repetitions, callback) end

---@param name string
function timer.Destroy(name) end

---@param name string
---@return boolean
function timer.Exists(name) end

---@param name string
---@return boolean?
function timer.IsPaused(name) end

---@param name string
---@return boolean
function timer.Pause(name) end

---@param name string
function timer.Remove(name) end

---@param name string
---@return number?
function timer.RepsLeft(name) end

---@param name string
---@return boolean
function timer.Start(name) end

---@param name string
---@return boolean
function timer.Stop(name) end

---@param name string
---@return number?
function timer.TimeLeft(name) end

---@param name string
---@return boolean
function timer.Toggle(name) end

---@param name string
---@return boolean
function timer.UnPause(name) end
