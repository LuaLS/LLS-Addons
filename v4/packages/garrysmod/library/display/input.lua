---@meta

gui = {}

---@param enabled boolean
function gui.EnableScreenClicker(enabled) end

---@return number
---@return number
function gui.MousePos() end

---@return number
function gui.MouseX() end

---@return number
function gui.MouseY() end

---@param x number
---@param y number
function gui.SetMousePos(x, y) end

---@return Vector
function gui.MouseToVector() end

---@param x number
---@param y number
---@return Vector
function gui.ScreenToVector(x, y) end

---@return boolean
function gui.IsGameUIVisible() end

---@return boolean
function gui.IsConsoleVisible() end

---@param url string
function gui.OpenURL(url) end

function gui.HideGameUI() end

function gui.ShowGameUI() end

---@param button number
function gui.InternalMousePressed(button) end

---@param button number
function gui.InternalMouseReleased(button) end

---@param button number
function gui.InternalMouseDoublePressed(button) end

---@param key number
function gui.InternalKeyCodePressed(key) end

---@param key number
function gui.InternalKeyCodeReleased(key) end

---@param key number
function gui.InternalKeyCodeTyped(key) end

---@param delta number
function gui.InternalMouseWheeled(delta) end

input = {}

---@param code number
---@return boolean
function input.IsKeyDown(code) end

---@param code number
---@return boolean
function input.IsButtonDown(code) end

---@param code number
---@return boolean
function input.IsMouseDown(code) end

---@param code number
---@return boolean
function input.WasKeyPressed(code) end

---@param code number
---@return boolean
function input.WasKeyReleased(code) end

---@param code number
---@return boolean
function input.WasKeyTyped(code) end

---@param code number
---@return boolean
function input.WasMousePressed(code) end

---@param code number
---@return boolean
function input.WasMouseReleased(code) end

---@param code number
---@return boolean
function input.WasMouseDoublePressed(code) end

---@return boolean
function input.IsControlDown() end

---@return boolean
function input.IsShiftDown() end

---@param name string
---@return number
function input.GetKeyCode(name) end

---@param code number
---@return string?
function input.GetKeyName(code) end

---@param code number
---@return string?
function input.LookupKeyBinding(code) end

---@param command string
---@param exact? boolean
---@return string?
function input.LookupBinding(command, exact) end

---@return number
---@return number
function input.GetCursorPos() end

---@param x number
---@param y number
function input.SetCursorPos(x, y) end

---@param command string
---@return string?
function input.TranslateAlias(command) end

---@param weapon Entity
function input.SelectWeapon(weapon) end

notification = {}

---@param text string
---@param icon number
---@param duration number
function notification.AddLegacy(text, icon, duration) end

---@param id string
---@param text string
---@param fraction? number
function notification.AddProgress(id, text, fraction) end

---@param id string
function notification.Kill(id) end

chat = {}

---@param ... string|Color|Player
function chat.AddText(...) end

---@param teamChat boolean
function chat.Open(teamChat) end

function chat.Close() end

function chat.PlaySound() end

---@return number
---@return number
function chat.GetChatBoxPos() end

---@return number
---@return number
function chat.GetChatBoxSize() end

---@param text string
function SetClipboardText(text) end
