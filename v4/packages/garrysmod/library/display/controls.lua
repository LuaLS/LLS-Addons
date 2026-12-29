---@meta

---@class DPanel: Panel
local DPanel = {}

---@param color Color
function DPanel:SetBackgroundColor(color) end

---@return Color?
function DPanel:GetBackgroundColor() end

---@param enabled boolean
function DPanel:SetDrawBackground(enabled) end

---@param enabled boolean
function DPanel:SetPaintBackground(enabled) end

---@param enabled boolean
function DPanel:SetDisabled(enabled) end

---@return boolean
function DPanel:GetDrawBackground() end

---@return boolean
function DPanel:GetDisabled() end

---@class DFrame: DPanel
local DFrame = {}

---@param title string
function DFrame:SetTitle(title) end

---@return string
function DFrame:GetTitle() end

---@param path string
function DFrame:SetIcon(path) end

---@param enabled boolean
function DFrame:ShowCloseButton(enabled) end

---@param enabled boolean
function DFrame:SetDraggable(enabled) end

---@param enabled boolean
function DFrame:SetSizable(enabled) end

---@param enabled boolean
function DFrame:SetScreenLock(enabled) end

---@param enabled boolean
function DFrame:SetDeleteOnClose(enabled) end

---@param enabled boolean
function DFrame:SetBackgroundBlur(enabled) end

---@param enabled boolean
function DFrame:SetPaintShadow(enabled) end

---@return boolean
function DFrame:GetDraggable() end

---@return boolean
function DFrame:GetSizable() end

---@return boolean
function DFrame:GetScreenLock() end

---@return boolean
function DFrame:GetDeleteOnClose() end

---@return boolean
function DFrame:GetBackgroundBlur() end

---@return boolean
function DFrame:GetPaintShadow() end

---@return boolean
function DFrame:IsActive() end

---@param width number
function DFrame:SetMinWidth(width) end

---@param height number
function DFrame:SetMinHeight(height) end

---@return number
function DFrame:GetMinWidth() end

---@return number
function DFrame:GetMinHeight() end

function DFrame:Close() end

function DFrame:OnClose() end

function DFrame:OnScreenSizeChanged() end

---@class DLabel: Panel
local DLabel = {}

---@param enabled boolean
function DLabel:SetWrap(enabled) end

---@param enabled boolean
function DLabel:SetAutoStretchVertical(enabled) end

---@param enabled boolean
function DLabel:SetBright(enabled) end

---@param enabled boolean
function DLabel:SetDark(enabled) end

---@param enabled boolean
function DLabel:SetHighlight(enabled) end

---@return boolean
function DLabel:GetWrap() end

---@return boolean
function DLabel:GetAutoStretchVertical() end

---@return boolean
function DLabel:GetBright() end

---@return boolean
function DLabel:GetDark() end

---@return boolean
function DLabel:GetHighlight() end

---@param color Color
function DLabel:SetColor(color) end

---@return Color
function DLabel:GetColor() end

---@param value string
function DLabel:SetValue(value) end

---@return string
function DLabel:GetValue() end

---@param distance number
---@param color Color
function DLabel:SetExpensiveShadow(distance, color) end

---@param enabled boolean
function DLabel:SetDoubleClickingEnabled(enabled) end

function DLabel:DoClick() end

function DLabel:DoRightClick() end

function DLabel:DoDoubleClick() end

function DLabel:OnDepressed() end

function DLabel:OnReleased() end

---@class DButton: DLabel
local DButton = {}

---@param path string
function DButton:SetImage(path) end

---@param path string
function DButton:SetIcon(path) end

---@param command string
---@param ... any
function DButton:SetConsoleCommand(command, ...) end

---@param enabled boolean
function DButton:SetDisabled(enabled) end

---@param enabled boolean
function DButton:SetDrawBorder(enabled) end

---@param enabled boolean
function DButton:SetDrawBackground(enabled) end

---@return boolean
function DButton:GetDisabled() end

---@return boolean
function DButton:IsDown() end

---@return boolean
function DButton:IsDepressed() end

---@class DTextEntry: Panel
local DTextEntry = {}

---@param text string
function DTextEntry:SetValue(text) end

---@param text string
function DTextEntry:SetPlaceholderText(text) end

---@param text string
function DTextEntry:AppendText(text) end

---@return string
function DTextEntry:GetValue() end

---@return string
function DTextEntry:GetPlaceholderText() end

---@return number
function DTextEntry:GetInt() end

---@return number
function DTextEntry:GetFloat() end

---@return number
function DTextEntry:GetCaretPos() end

---@param position number
function DTextEntry:SetCaretPos(position) end

---@param enabled boolean
function DTextEntry:SetNumeric(enabled) end

---@param enabled boolean
function DTextEntry:SetMultiline(enabled) end

---@param enabled boolean
function DTextEntry:SetEditable(enabled) end

---@param enabled boolean
function DTextEntry:SetHistoryEnabled(enabled) end

---@param enabled boolean
function DTextEntry:SetUpdateOnType(enabled) end

---@param enabled boolean
function DTextEntry:SetEnterAllowed(enabled) end

---@param enabled boolean
function DTextEntry:SetDrawLanguageID(enabled) end

---@param enabled boolean
function DTextEntry:SetDrawBorder(enabled) end

---@param enabled boolean
function DTextEntry:SetDrawBackground(enabled) end

---@param enabled boolean
function DTextEntry:SetTabbingDisabled(enabled) end

---@return boolean
function DTextEntry:GetNumeric() end

---@return boolean
function DTextEntry:IsMultiline() end

---@return boolean
function DTextEntry:IsEditing() end

---@return boolean
function DTextEntry:GetUpdateOnType() end

---@param color Color
function DTextEntry:SetCursorColor(color) end

---@param color Color
function DTextEntry:SetHighlightColor(color) end

---@param color Color
function DTextEntry:SetPlaceholderColor(color) end

---@return Color
function DTextEntry:GetCursorColor() end

---@return Color
function DTextEntry:GetHighlightColor() end

---@return Color
function DTextEntry:GetPlaceholderColor() end

function DTextEntry:SelectAllText() end

function DTextEntry:SelectAllOnFocus() end

function DTextEntry:Clear() end

function DTextEntry:OnEnter() end

function DTextEntry:OnChange() end

function DTextEntry:OnTextChanged() end

function DTextEntry:OnTab() end

---@param value string
function DTextEntry:OnValueChange(value) end

---@param char string
---@return boolean?
function DTextEntry:AllowInput(char) end

---@param text string
---@return string[]?
function DTextEntry:GetAutoComplete(text) end

---@param text string
function DTextEntry:AddHistory(text) end

---@param text Color
---@param highlight Color
---@param cursor Color
function DTextEntry:DrawTextEntryText(text, highlight, cursor) end

---@class DScrollPanel: DPanel
local DScrollPanel = {}

---@return DPanel
function DScrollPanel:GetCanvas() end

---@return DVScrollBar
function DScrollPanel:GetVBar() end

---@param panel Panel
function DScrollPanel:AddItem(panel) end

---@param panel Panel
function DScrollPanel:ScrollToChild(panel) end

---@param amount number
function DScrollPanel:SetPadding(amount) end

---@return number
function DScrollPanel:GetPadding() end

function DScrollPanel:Rebuild() end

---@param offset number
function DScrollPanel:OnVScroll(offset) end

---@class DVScrollBar: DPanel
local DVScrollBar = {}

---@param position number
function DVScrollBar:SetScroll(position) end

---@return number
function DVScrollBar:GetScroll() end

---@return number
function DVScrollBar:GetOffset() end

---@return number
function DVScrollBar:BarScale() end

---@param delta number
---@return boolean
function DVScrollBar:AddScroll(delta) end

---@param viewSize number
---@param canvasSize number
function DVScrollBar:SetUp(viewSize, canvasSize) end

---@param position number
---@param duration number
---@param delay? number
---@param ease? number
function DVScrollBar:AnimateTo(position, duration, delay, ease) end

---@class DImage: Panel
local DImage = {}

---@param path string
---@param backup? string
function DImage:SetImage(path, backup) end

---@param material IMaterial
function DImage:SetMaterial(material) end

---@return IMaterial
function DImage:GetMaterial() end

---@return string
function DImage:GetImage() end

---@param color Color
function DImage:SetImageColor(color) end

---@return Color
function DImage:GetImageColor() end

---@param enabled boolean
function DImage:SetKeepAspect(enabled) end

function DImage:SizeToContents() end

---@class DImageButton: DButton
local DImageButton = {}

---@param material IMaterial
function DImageButton:SetMaterial(material) end

---@param color Color
function DImageButton:SetColor(color) end

---@param enabled boolean
function DImageButton:SetStretchToFit(enabled) end

---@param enabled boolean
function DImageButton:SetKeepAspect(enabled) end

---@class DCheckBox: DButton
local DCheckBox = {}

---@param checked boolean
function DCheckBox:SetChecked(checked) end

---@param value boolean|number|string
function DCheckBox:SetValue(value) end

---@return boolean
function DCheckBox:GetChecked() end

function DCheckBox:Toggle() end

---@param checked boolean
function DCheckBox:OnChange(checked) end

---@class DCheckBoxLabel: DPanel
local DCheckBoxLabel = {}

---@param text string
function DCheckBoxLabel:SetText(text) end

---@param value boolean|number|string
function DCheckBoxLabel:SetValue(value) end

---@param checked boolean
function DCheckBoxLabel:SetChecked(checked) end

---@return boolean
function DCheckBoxLabel:GetChecked() end

---@param color Color
function DCheckBoxLabel:SetTextColor(color) end

---@param amount number
function DCheckBoxLabel:SetIndent(amount) end

function DCheckBoxLabel:Toggle() end

---@param checked boolean
function DCheckBoxLabel:OnChange(checked) end

---@class DComboBox: DButton
local DComboBox = {}

---@param value string
---@param data? any
---@param select? boolean
---@param icon? string
---@return number
function DComboBox:AddChoice(value, data, select, icon) end

---@param value string
---@param index number
function DComboBox:ChooseOption(value, index) end

---@param index number
function DComboBox:ChooseOptionID(index) end

---@return string?
---@return any
function DComboBox:GetSelected() end

---@return number?
function DComboBox:GetSelectedID() end

---@param index number
---@return any
function DComboBox:GetOptionData(index) end

---@param index number
---@return string?
function DComboBox:GetOptionText(index) end

---@param enabled boolean
function DComboBox:SetSortItems(enabled) end

---@param enabled boolean
function DComboBox:SetEnabled(enabled) end

---@return boolean
function DComboBox:IsMenuOpen() end

function DComboBox:Clear() end

function DComboBox:CloseMenu() end

---@param opener? Panel
function DComboBox:OpenMenu(opener) end

---@param index number
---@param value string
---@param data? any
function DComboBox:OnSelect(index, value, data) end

---@class DNumSlider: DPanel
local DNumSlider = {}

---@param text string
function DNumSlider:SetText(text) end

---@param value number
function DNumSlider:SetMin(value) end

---@param value number
function DNumSlider:SetMax(value) end

---@param value number
function DNumSlider:SetDecimals(value) end

---@param value number
function DNumSlider:SetValue(value) end

---@param value number
function DNumSlider:SetDefaultValue(value) end

---@return number
function DNumSlider:GetMin() end

---@return number
function DNumSlider:GetMax() end

---@return number
function DNumSlider:GetDecimals() end

---@return number
function DNumSlider:GetValue() end

---@return number
function DNumSlider:GetDefaultValue() end

---@param min number
---@param max number
function DNumSlider:SetMinMax(min, max) end

---@param dark boolean
function DNumSlider:SetDark(dark) end

---@param value number
function DNumSlider:OnValueChanged(value) end

---@class DColorMixer: DPanel
local DColorMixer = {}

---@param color Color
function DColorMixer:SetColor(color) end

---@return Color
function DColorMixer:GetColor() end

---@param enabled boolean
function DColorMixer:SetPalette(enabled) end

---@param enabled boolean
function DColorMixer:SetAlphaBar(enabled) end

---@param enabled boolean
function DColorMixer:SetWangs(enabled) end

---@param color Color
function DColorMixer:ValueChanged(color) end

---@class DModelPanel: DButton
local DModelPanel = {}

---@param model string
function DModelPanel:SetModel(model) end

---@return string
function DModelPanel:GetModel() end

---@return Entity
function DModelPanel:GetEntity() end

---@param position Vector
function DModelPanel:SetCamPos(position) end

---@param position Vector
function DModelPanel:SetLookAt(position) end

---@return Vector
function DModelPanel:GetCamPos() end

---@return Vector
function DModelPanel:GetLookAt() end

---@param angles Angle
function DModelPanel:SetLookAng(angles) end

---@param value number
function DModelPanel:SetFOV(value) end

---@param value number
function DModelPanel:SetAnimSpeed(value) end

---@return number
function DModelPanel:GetFOV() end

---@return number
function DModelPanel:GetAnimSpeed() end

---@param enabled boolean
function DModelPanel:SetAnimated(enabled) end

---@param color Color
function DModelPanel:SetAmbientLight(color) end

---@param color Color
function DModelPanel:SetColor(color) end

---@param direction number
---@param color Color
function DModelPanel:SetDirectionalLight(direction, color) end

---@param entity Entity
function DModelPanel:LayoutEntity(entity) end

function DModelPanel:RunAnimation() end

---@class DHTML: Panel
local DHTML = {}

---@param url string
function DHTML:OpenURL(url) end

---@param html string
function DHTML:SetHTML(html) end

---@param code string
function DHTML:RunJavascript(code) end

---@param code string
function DHTML:QueueJavascript(code) end

---@param code string
function DHTML:Call(code) end

---@param namespace string
---@param name string
---@param callback function
function DHTML:AddFunction(namespace, name, callback) end

---@param enabled boolean
function DHTML:SetAllowLua(enabled) end

---@param enabled boolean
function DHTML:SetScrollbars(enabled) end

---@return boolean
function DHTML:IsLoading() end

---@return string
function DHTML:GetURL() end

---@return IMaterial?
function DHTML:GetHTMLMaterial() end

function DHTML:UpdateHTMLTexture() end

---@param message string
function DHTML:ConsoleMessage(message) end

---@param url string
function DHTML:OnDocumentReady(url) end

---@param url string
function DHTML:OnBeginLoadingDocument(url) end

---@param url string
function DHTML:OnFinishLoadingDocument(url) end
