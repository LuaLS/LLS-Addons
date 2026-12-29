---@meta

resource = {}

---@param path string
function resource.AddFile(path) end

---@param path string
function resource.AddSingleFile(path) end

---@param workshopId string
function resource.AddWorkshop(workshopId) end

---@class GModWorkshopFile
---@field id string
---@field title string
---@field description string
---@field owner string
---@field created number
---@field updated number
---@field size number
---@field previewid string
---@field fileid string
---@field tags string

---@alias GModWorkshopInfoCallback fun(info: GModWorkshopFile?)
---@alias GModWorkshopDownloadCallback fun(path: string?, file: File?)

steamworks = {}

---@param id string
---@param callback GModWorkshopInfoCallback
function steamworks.FileInfo(id, callback) end

---@param id string
---@param callback GModWorkshopDownloadCallback
function steamworks.DownloadUGC(id, callback) end

---@param id string
---@param uncompress boolean
---@param callback fun(path:string?)
function steamworks.Download(id, uncompress, callback) end

---@param steamId64 string
---@param callback fun(name:string)
function steamworks.RequestPlayerInfo(steamId64, callback) end

---@param id string
---@return boolean
function steamworks.IsSubscribed(id) end

---@param id string
function steamworks.Subscribe(id) end

---@param id string
function steamworks.Unsubscribe(id) end

function steamworks.OpenWorkshop() end

---@param id string
function steamworks.ViewFile(id) end

---@param id string
---@param upvote boolean
function steamworks.Vote(id, upvote) end

---@class GModAddon
---@field title string
---@field file string
---@field wsid string
---@field mounted boolean
---@field downloaded boolean
---@field size number
---@field updated number
---@field tags string

---@class GModMountedGame
---@field title string
---@field depot number
---@field folder string
---@field mounted boolean
---@field installed boolean

---@class GModGamemodeInfo
---@field title string
---@field name string
---@field menusystem boolean
---@field maps string
---@field workshopid? string

engine = {}

---@return string
function engine.ActiveGamemode() end

---@return GModAddon[]
function engine.GetAddons() end

---@return GModMountedGame[]
function engine.GetGames() end

---@return GModGamemodeInfo[]
function engine.GetGamemodes() end

---@return number
function engine.GetDemoPlaybackTimeScale() end

---@return number
function engine.GetDemoPlaybackTick() end

---@return number
function engine.GetDemoPlaybackStartTick() end

---@return number
function engine.GetDemoPlaybackTotalTicks() end

---@return boolean
function engine.IsPlayingDemo() end

---@return boolean
function engine.IsRecordingDemo() end

---@return boolean
function engine.IsPlayingTimeDemo() end

---@return number
function engine.TickCount() end

---@return number
function engine.TickInterval() end

---@return number
---@return number
function engine.ServerFrameTime() end

gmod = {}

---@return GM
function gmod.GetGamemode() end

system = {}

---@return number
function system.AppTime() end

---@return number
function system.BatteryPower() end

---@return string
function system.Country() end

function system.FlashWindow() end

---@return boolean
function system.HasFocus() end

---@return boolean
function system.IsLinux() end

---@return boolean
function system.IsOSX() end

---@return boolean
function system.IsWindows() end

---@return number
function system.SteamTime() end

---@return number
function system.UpTime() end

language = {}

---@param key string
---@param value string
function language.Add(key, value) end

---@param key string
---@return string
function language.GetPhrase(key) end
