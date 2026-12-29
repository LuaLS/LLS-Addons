---@meta

---@class Panel
local Panel = {}

---@return Panel?
function Panel:GetParent() end

---@param parent Panel
function Panel:SetParent(parent) end

---@return Panel[]
function Panel:GetChildren() end

---@param index number
---@return Panel?
function Panel:GetChild(index) end

---@return number
function Panel:ChildCount() end

---@return string
function Panel:GetName() end

---@return string
function Panel:GetClassName() end

---@param name string
function Panel:SetName(name) end

---@return table
function Panel:GetTable() end

---@param data table
function Panel:SetTable(data) end

---@param name string
---@return Panel?
function Panel:Find(name) end

---@overload fun(self: Panel, class: 'DPanel'): DPanel
---@overload fun(self: Panel, class: 'DButton'): DButton
---@overload fun(self: Panel, class: 'DLabel'): DLabel
---@overload fun(self: Panel, class: 'DTextEntry'): DTextEntry
---@overload fun(self: Panel, class: 'DScrollPanel'): DScrollPanel
---@param class string|Panel
---@return Panel
function Panel:Add(class) end

function Panel:Clear() end

function Panel:Remove() end

function Panel:MoveToFront() end

function Panel:MoveToBack() end

function Panel:MakePopup() end

function Panel:RequestFocus() end

function Panel:KillFocus() end

---@param panel Panel
---@return false|nil
function Panel:MoveToAfter(panel) end

---@param panel Panel
---@return false|nil
function Panel:MoveToBefore(panel) end

---@return boolean
function Panel:IsValid() end

---@return boolean
function Panel:IsVisible() end

---@return boolean
function Panel:IsHovered() end

---@return boolean
function Panel:IsChildHovered() end

---@return boolean
function Panel:IsHoveredOrChild() end

---@return boolean
function Panel:HasFocus() end

---@return boolean
function Panel:HasHierarchicalFocus() end

---@return boolean
function Panel:IsEnabled() end

---@return boolean
function Panel:IsMouseInputEnabled() end

---@return boolean
function Panel:IsKeyboardInputEnabled() end

---@return boolean
function Panel:IsPopup() end

---@return boolean
function Panel:IsMarkedForDeletion() end

---@param enabled boolean
function Panel:SetVisible(enabled) end

---@param enabled boolean
function Panel:SetEnabled(enabled) end

---@param enabled boolean
function Panel:SetMouseInputEnabled(enabled) end

---@param enabled boolean
function Panel:SetKeyboardInputEnabled(enabled) end

---@param enabled boolean
function Panel:SetPaintedManually(enabled) end

---@param enabled boolean
function Panel:SetDrawOnTop(enabled) end

---@param enabled boolean
function Panel:SetWorldClicker(enabled) end

---@param enabled boolean
function Panel:SetPaintBackgroundEnabled(enabled) end

---@param enabled boolean
function Panel:SetPaintBorderEnabled(enabled) end

---@param enabled boolean
function Panel:MouseCapture(enabled) end

function Panel:Show() end

function Panel:Hide() end

function Panel:ToggleVisible() end

---@param x number
---@param y number
function Panel:SetPos(x, y) end

---@param width number
---@param height number
function Panel:SetSize(width, height) end

---@param width number
function Panel:SetWide(width) end

---@param height number
function Panel:SetTall(height) end

---@return number
---@return number
function Panel:GetPos() end

---@return number
---@return number
function Panel:GetSize() end

---@return number
---@return number
function Panel:CursorPos() end

---@return number
function Panel:GetWide() end

---@return number
function Panel:GetTall() end

---@return number
function Panel:GetX() end

---@return number
function Panel:GetY() end

---@return number
function Panel:GetZPos() end

---@return number
function Panel:GetAlpha() end

---@param x number
function Panel:SetX(x) end

---@param y number
function Panel:SetY(y) end

---@param index number
function Panel:SetZPos(index) end

---@param alpha number
function Panel:SetAlpha(alpha) end

---@param x number
---@param y number
---@return number
---@return number
function Panel:LocalToScreen(x, y) end

---@param x number
---@param y number
---@return number
---@return number
function Panel:ScreenToLocal(x, y) end

function Panel:Center() end

---@param fraction? number
function Panel:CenterHorizontal(fraction) end

---@param fraction? number
function Panel:CenterVertical(fraction) end

---@param distance? number
function Panel:AlignTop(distance) end

---@param distance? number
function Panel:AlignBottom(distance) end

---@param distance? number
function Panel:AlignLeft(distance) end

---@param distance? number
function Panel:AlignRight(distance) end

---@param side number
function Panel:Dock(side) end

---@param left number
---@param top number
---@param right number
---@param bottom number
function Panel:DockMargin(left, top, right, bottom) end

---@param left number
---@param top number
---@param right number
---@param bottom number
function Panel:DockPadding(left, top, right, bottom) end

---@return number
---@return number
---@return number
---@return number
function Panel:GetDockMargin() end

---@return number
---@return number
---@return number
---@return number
function Panel:GetDockPadding() end

---@param immediate? boolean
function Panel:InvalidateLayout(immediate) end

---@param immediate? boolean
function Panel:InvalidateParent(immediate) end

function Panel:SizeToContents() end

---@param width boolean
---@param height boolean
function Panel:SizeToChildren(width, height) end

---@param extra? number
function Panel:SizeToContentsX(extra) end

---@param extra? number
function Panel:SizeToContentsY(extra) end

---@param left number
---@param top number
---@param right number
---@param bottom number
function Panel:StretchToParent(left, top, right, bottom) end

---@param cursor string
function Panel:SetCursor(cursor) end

---@param text? string
function Panel:SetTooltip(text) end

---@param panel Panel
function Panel:SetTooltipPanel(panel) end

---@param class string
function Panel:SetTooltipPanelOverride(class) end

---@param text string
function Panel:SetText(text) end

---@return string
function Panel:GetText() end

---@param font string
function Panel:SetFont(font) end

---@param color Color
function Panel:SetTextColor(color) end

---@param color Color
function Panel:SetFGColor(color) end

---@param color Color
function Panel:SetBGColor(color) end

---@return Color
function Panel:GetTextColor() end

---@param alignment number
function Panel:SetContentAlignment(alignment) end

---@param x number
---@param y number
function Panel:SetTextInset(x, y) end

---@return number
---@return number
function Panel:GetContentSize() end

---@param name string
function Panel:SetSkin(name) end

---@return table
function Panel:GetSkin() end

---@param enabled boolean
function Panel:SetPaintBackground(enabled) end

---@param unclamp? boolean
function Panel:PaintManual(unclamp) end

---@param x number
---@param y number
---@param duration number
---@param delay? number
---@param ease? number
---@param callback? function
function Panel:MoveTo(x, y, duration, delay, ease, callback) end

---@param width number
---@param height number
---@param duration number
---@param delay? number
---@param ease? number
---@param callback? function
function Panel:SizeTo(width, height, duration, delay, ease, callback) end

---@param alpha number
---@param duration number
---@param delay? number
---@param callback? function
function Panel:AlphaTo(alpha, duration, delay, callback) end

---@param duration number
---@param delay? number
---@param ease? number
---@param callback? function
---@return table
function Panel:NewAnimation(duration, delay, ease, callback) end

function Panel:Stop() end

---@return boolean
function Panel:IsAnimating() end

---@param enabled boolean
function Panel:SetAnimationEnabled(enabled) end

---@param name string
function Panel:SetCookieName(name) end

---@param key string
---@param default? string
---@return string?
function Panel:GetCookie(key, default) end

---@param key string
---@param default? number
---@return number?
function Panel:GetCookieNumber(key, default) end

---@param key string
---@param value string|number
function Panel:SetCookie(key, value) end

---@param name string
function Panel:SetConVar(name) end

---@param enabled boolean
function Panel:SetAllowNonAsciiCharacters(enabled) end

---@param enabled boolean
function Panel:SetIsMenu(enabled) end

---@param parent Panel
---@return boolean
function Panel:IsChildOf(parent) end

---@param child Panel
---@return boolean
function Panel:IsOurChild(child) end

function Panel:Think() end

function Panel:Init() end

function Panel:OnRemove() end

function Panel:OnCursorEntered() end

function Panel:OnCursorExited() end

function Panel:OnGetFocus() end

function Panel:OnLoseFocus() end

---@param w number
---@param h number
---@return boolean?
function Panel:Paint(w, h) end

---@param w number
---@param h number
---@return boolean?
function Panel:PaintOver(w, h) end

---@param w number
---@param h number
function Panel:PerformLayout(w, h) end

---@param w number
---@param h number
function Panel:OnSizeChanged(w, h) end

---@param child Panel
function Panel:OnChildAdded(child) end

---@param child Panel
function Panel:OnChildRemoved(child) end

---@param x number
---@param y number
function Panel:OnCursorMoved(x, y) end

---@param button number
function Panel:OnMousePressed(button) end

---@param button number
function Panel:OnMouseReleased(button) end

---@param button number
function Panel:OnMouseDoublePressed(button) end

---@param delta number
---@return boolean?
function Panel:OnMouseWheeled(delta) end

---@param key number
function Panel:OnKeyCodePressed(key) end

---@param key number
function Panel:OnKeyCodeReleased(key) end

---@param key number
function Panel:OnKeyCodeTyped(key) end

function Panel:OnTextChanged() end
