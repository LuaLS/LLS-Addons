---@meta

---@class DMenu: DPanel
local DMenu = {}

---@param text string
---@param callback? function
---@return DMenuOption
function DMenu:AddOption(text, callback) end

---@param text string
---@param callback? function
---@return DMenu
---@return DMenuOption
function DMenu:AddSubMenu(text, callback) end

function DMenu:AddSpacer() end

---@param panel Panel
function DMenu:AddPanel(panel) end

---@param x? number
---@param y? number
---@param skipAnimation? boolean
---@param owner? Panel
function DMenu:Open(x, y, skipAnimation, owner) end

function DMenu:Hide() end

function DMenu:Close() end

---@param enabled boolean
function DMenu:SetDeleteSelf(enabled) end

---@param width number
function DMenu:SetMinimumWidth(width) end

---@param height number
function DMenu:SetMaxHeight(height) end

---@class DMenuOption: DButton
local DMenuOption = {}

---@param enabled boolean
function DMenuOption:SetIsCheckable(enabled) end

---@param enabled boolean
function DMenuOption:SetChecked(enabled) end

---@return boolean
function DMenuOption:GetChecked() end

---@param menu DMenu
function DMenuOption:SetSubMenu(menu) end

---@return DMenu?
function DMenuOption:GetSubMenu() end

---@param checked boolean
function DMenuOption:OnChecked(checked) end

---@class DListView: DPanel
local DListView = {}

---@param title string
---@param position? number
---@return DListView_Column
function DListView:AddColumn(title, position) end

---@param ... any
---@return DListView_Line
function DListView:AddLine(...) end

---@param id number
---@return DListView_Line?
function DListView:GetLine(id) end

---@return DListView_Line[]
function DListView:GetLines() end

---@return DListView_Line[]
function DListView:GetSelected() end

---@return number?
---@return DListView_Line?
function DListView:GetSelectedLine() end

---@param id number
function DListView:RemoveLine(id) end

---@param line DListView_Line
function DListView:SelectItem(line) end

---@param enabled boolean
function DListView:SetMultiSelect(enabled) end

---@param enabled boolean
function DListView:SetSortable(enabled) end

---@param height number
function DListView:SetDataHeight(height) end

---@param height number
function DListView:SetHeaderHeight(height) end

---@param column number
---@param descending? boolean
function DListView:SortByColumn(column, descending) end

function DListView:Clear() end

function DListView:ClearSelection() end

function DListView:SelectAll() end

---@param id number
---@param line DListView_Line
function DListView:OnRowSelected(id, line) end

---@param id number
---@param line DListView_Line
function DListView:DoDoubleClick(id, line) end

---@param id number
---@param line DListView_Line
function DListView:OnRowRightClick(id, line) end

---@class DListView_Line: DPanel
local DListView_Line = {}

---@param column number
---@return string
function DListView_Line:GetColumnText(column) end

---@param column number
---@param value string|number
function DListView_Line:SetColumnText(column, value) end

---@param column number
---@param value any
function DListView_Line:SetSortValue(column, value) end

---@param column number
---@return any
function DListView_Line:GetSortValue(column) end

---@return number
function DListView_Line:GetID() end

---@param selected boolean
function DListView_Line:SetSelected(selected) end

---@return boolean
function DListView_Line:IsSelected() end

---@class DListView_Column: DButton
local DListView_Column = {}

---@param width number
function DListView_Column:SetFixedWidth(width) end

---@param width number
function DListView_Column:SetMinWidth(width) end

---@param width number
function DListView_Column:SetMaxWidth(width) end

---@param name string
function DListView_Column:SetName(name) end

---@return number
function DListView_Column:GetColumnID() end

---@class DIconLayout: DPanel
local DIconLayout = {}

---@param amount number
function DIconLayout:SetSpaceX(amount) end

---@param amount number
function DIconLayout:SetSpaceY(amount) end

---@param amount number
function DIconLayout:SetBorder(amount) end

---@return number
function DIconLayout:GetSpaceX() end

---@return number
function DIconLayout:GetSpaceY() end

---@return number
function DIconLayout:GetBorder() end

---@param enabled boolean
function DIconLayout:SetStretchWidth(enabled) end

---@param enabled boolean
function DIconLayout:SetStretchHeight(enabled) end

function DIconLayout:Layout() end

---@class DPropertySheet: DPanel
local DPropertySheet = {}

---@param name string
---@param panel Panel
---@param icon? string
---@param noStretchX? boolean
---@param noStretchY? boolean
---@param tooltip? string
---@return table
function DPropertySheet:AddSheet(name, panel, icon, noStretchX, noStretchY, tooltip) end

---@param tab DTab
function DPropertySheet:SetActiveTab(tab) end

---@return DTab?
function DPropertySheet:GetActiveTab() end

---@param tab DTab
---@param remove? boolean
---@return Panel?
function DPropertySheet:CloseTab(tab, remove) end

---@param seconds number
function DPropertySheet:SetFadeTime(seconds) end

---@param old DTab
---@param new DTab
function DPropertySheet:OnActiveTabChanged(old, new) end

---@class DTab: DButton
local DTab = {}

---@return Panel
function DTab:GetPanel() end

---@param panel Panel
function DTab:SetPanel(panel) end

---@return boolean
function DTab:IsActive() end

---@class DCollapsibleCategory: DPanel
local DCollapsibleCategory = {}

---@param label string
function DCollapsibleCategory:SetLabel(label) end

---@param panel Panel
function DCollapsibleCategory:SetContents(panel) end

---@param expanded boolean
function DCollapsibleCategory:SetExpanded(expanded) end

---@return boolean
function DCollapsibleCategory:GetExpanded() end

function DCollapsibleCategory:Toggle() end

---@param expanded boolean
function DCollapsibleCategory:OnToggle(expanded) end

---@class DTree: DPanel
local DTree = {}

---@param name string
---@param icon? string
---@return DTree_Node
function DTree:AddNode(name, icon) end

---@return DTree_Node?
function DTree:GetSelectedItem() end

---@param node DTree_Node
function DTree:SetSelectedItem(node) end

function DTree:Clear() end

---@class DTree_Node: DPanel
local DTree_Node = {}

---@param name string
---@param icon? string
---@return DTree_Node
function DTree_Node:AddNode(name, icon) end

---@param label string
function DTree_Node:SetText(label) end

---@return string
function DTree_Node:GetText() end

---@param icon string
function DTree_Node:SetIcon(icon) end

---@param expanded boolean
---@param animate? boolean
function DTree_Node:SetExpanded(expanded, animate) end

---@return boolean
function DTree_Node:GetExpanded() end

---@return boolean?
function DTree_Node:DoClick() end

---@return boolean?
function DTree_Node:DoRightClick() end

---@class RichText: Panel
local RichText = {}

---@param red number
---@param green number
---@param blue number
---@param alpha number
function RichText:InsertColorChange(red, green, blue, alpha) end

---@param text string
function RichText:AppendText(text) end

---@param value string
function RichText:InsertClickableTextStart(value) end

function RichText:InsertClickableTextEnd() end

function RichText:GotoTextEnd() end

---@param enabled boolean
function RichText:SetVerticalScrollbarEnabled(enabled) end

---@param font string
function RichText:SetFontInternal(font) end
