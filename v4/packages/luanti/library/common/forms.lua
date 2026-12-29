---@meta

---@alias core.TableEvent {type:'CHG'|'DCL'|'INV',row:number,column:number}
---@alias core.TextListEvent {type:'CHG'|'DCL'|'INV',index:number}
---@alias core.ScrollEvent {type:'CHG'|'VAL'|'INV',value:number}

---@param player string
---@param name string
---@param formspec string
---@return boolean
function core.show_formspec(player, name, formspec) end

---@param player string
---@param name string
function core.close_formspec(player, name) end

---@param text string
---@return string
function core.formspec_escape(text) end

---@param text string
---@return string
function core.hypertext_escape(text) end

---@param text string
---@return core.TableEvent
function core.explode_table_event(text) end

---@param text string
---@return core.TextListEvent
function core.explode_textlist_event(text) end

---@param text string
---@return core.ScrollEvent
function core.explode_scrollbar_event(text) end

---@param player Player
---@param reason core.HPChangeReason
function core.show_death_screen(player, reason) end

---@param name string
---@param definition core.HudDef
function core.hud_replace_builtin(name, definition) end

---@overload fun(text:string,limit:number,asTable:true):string[]
---@param text string
---@param limit number
---@param asTable? false
---@return string
function core.wrap_text(text, limit, asTable) end
