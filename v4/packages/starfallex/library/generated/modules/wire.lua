---@meta

wire = {}

---@param names table
---@param types table
---@param descriptions? table
function wire.adjustInputs(names, types, descriptions) end

---@param names table
---@param types table
---@param descriptions? table
function wire.adjustOutputs(names, types, descriptions) end

---@param inputs? table
---@param outputs? table
function wire.adjustPorts(inputs, outputs) end

---@param entI Entity
---@param entO Entity
---@param inputname string
---@param outputname string
---@param width? number
---@param color? Color
---@param materialName? string
function wire.create(entI, entO, inputname, outputname, width, color, materialName) end

---@param entI Entity
---@param inputname string
function wire.delete(entI, inputname) end

---@param ent Entity
---@param inputName string
---@return Entity?, string?
function wire.getInputSource(ent, inputName) end

---@param entI Entity
---@return table, table
function wire.getInputs(entI) end

---@param ent Entity
---@param outputName string
---@return table
function wire.getOutputTargets(ent, outputName) end

---@param entO Entity
---@return table, table
function wire.getOutputs(entO) end

---@param ent Entity
---@return Wirelink
function wire.getWirelink(ent) end

---@param ent Entity
---@param inputName string
---@return boolean
function wire.isConnected(ent, inputName) end

---@param ent Entity
---@param index number
---@return number
function wire.readCell(ent, index) end

---@param ent Entity
---@param inputname string
---@return any
function wire.readInput(ent, inputname) end

---@param ent Entity
---@param outputname string
---@return any
function wire.readOutput(ent, outputname) end

---@return Wirelink
function wire.self() end

---@return string
function wire.serverUUID() end

---@param ent Entity
---@param index number
---@param value number
function wire.triggerCell(ent, index, value) end

---@param ent Entity
---@param inputname string
---@param value any
function wire.triggerInput(ent, inputname, value) end

---@param ent Entity
---@param outputname string
---@param value any
function wire.triggerOutput(ent, outputname, value) end
