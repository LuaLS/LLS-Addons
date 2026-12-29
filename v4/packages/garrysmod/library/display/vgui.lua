---@meta

vgui = {}

---@overload fun(class: 'DPanel', parent?: Panel, name?: string): DPanel
---@overload fun(class: 'DFrame', parent?: Panel, name?: string): DFrame
---@overload fun(class: 'DLabel', parent?: Panel, name?: string): DLabel
---@overload fun(class: 'DButton', parent?: Panel, name?: string): DButton
---@overload fun(class: 'DTextEntry', parent?: Panel, name?: string): DTextEntry
---@overload fun(class: 'DScrollPanel', parent?: Panel, name?: string): DScrollPanel
---@overload fun(class: 'DVScrollBar', parent?: Panel, name?: string): DVScrollBar
---@overload fun(class: 'DImage', parent?: Panel, name?: string): DImage
---@overload fun(class: 'DImageButton', parent?: Panel, name?: string): DImageButton
---@overload fun(class: 'DCheckBox', parent?: Panel, name?: string): DCheckBox
---@overload fun(class: 'DCheckBoxLabel', parent?: Panel, name?: string): DCheckBoxLabel
---@overload fun(class: 'DComboBox', parent?: Panel, name?: string): DComboBox
---@overload fun(class: 'DNumSlider', parent?: Panel, name?: string): DNumSlider
---@overload fun(class: 'DColorMixer', parent?: Panel, name?: string): DColorMixer
---@overload fun(class: 'DModelPanel', parent?: Panel, name?: string): DModelPanel
---@overload fun(class: 'DHTML', parent?: Panel, name?: string): DHTML
---@overload fun(class: 'DMenu', parent?: Panel, name?: string): DMenu
---@overload fun(class: 'DMenuOption', parent?: Panel, name?: string): DMenuOption
---@overload fun(class: 'DListView', parent?: Panel, name?: string): DListView
---@overload fun(class: 'DListView_Line', parent?: Panel, name?: string): DListView_Line
---@overload fun(class: 'DListView_Column', parent?: Panel, name?: string): DListView_Column
---@overload fun(class: 'DIconLayout', parent?: Panel, name?: string): DIconLayout
---@overload fun(class: 'DPropertySheet', parent?: Panel, name?: string): DPropertySheet
---@overload fun(class: 'DTab', parent?: Panel, name?: string): DTab
---@overload fun(class: 'DCollapsibleCategory', parent?: Panel, name?: string): DCollapsibleCategory
---@overload fun(class: 'DTree', parent?: Panel, name?: string): DTree
---@overload fun(class: 'DTree_Node', parent?: Panel, name?: string): DTree_Node
---@overload fun(class: 'RichText', parent?: Panel, name?: string): RichText
---@param class string
---@param parent? Panel
---@param name? string
---@return Panel
function vgui.Create(class, parent, name) end

---@param definition table
---@param parent? Panel
---@param name? string
---@return Panel
function vgui.CreateFromTable(definition, parent, name) end

---@param class string
---@param definition table
---@param base? string
---@return table
function vgui.Register(class, definition, base) end

---@param definition table
---@param base? string
---@return table
function vgui.RegisterTable(definition, base) end

---@param class string
---@return table?
function vgui.GetControlTable(class) end

---@return Panel
function vgui.GetWorldPanel() end

---@return Panel?
function vgui.GetHoveredPanel() end

---@return Panel?
function vgui.GetKeyboardFocus() end

---@return boolean
function vgui.CursorVisible() end

---@return boolean
function vgui.IsHoveringWorld() end

---@param open? boolean
---@param parent? Panel
---@return DMenu
function DermaMenu(open, parent) end

---@param text string
---@param title? string
---@param button? string
---@return DFrame
function Derma_Message(text, title, button) end

---@param text string
---@param title string
---@param first string
---@param callback? function
---@param ... any
---@return DFrame
function Derma_Query(text, title, first, callback, ...) end

---@param title string
---@param text string
---@param default string
---@param confirm function
---@param cancel? function
---@param confirmText? string
---@param cancelText? string
---@return DFrame
function Derma_StringRequest(title, text, default, confirm, cancel, confirmText, cancelText) end

function CloseDermaMenus() end

derma = {}

---@param name string
---@param description string
---@param definition table
---@param base? string
function derma.DefineSkin(name, description, definition, base) end

---@param name string
---@return table?
function derma.GetSkin(name) end

---@return table
function derma.GetDefaultSkin() end

---@return table
function derma.GetSkinTable() end

---@return table
function derma.GetControlList() end

---@param hook string
---@param control string
---@param panel Panel
---@param ... any
---@return any
function derma.SkinHook(hook, control, panel, ...) end

function derma.RefreshSkins() end
