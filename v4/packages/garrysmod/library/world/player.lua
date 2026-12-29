---@meta

---@class Player: Entity
local Player = {}

---@return string
function Player:Nick() end

---@return string
function Player:Name() end

---@return string
function Player:SteamID() end

---@return string
function Player:SteamID64() end

---@return number
function Player:AccountID() end

---@return string
function Player:UniqueID() end

---@return number
function Player:UserID() end

---@return string
function Player:IPAddress() end

---@return boolean
function Player:IsBot() end

---@return boolean
function Player:IsAdmin() end

---@return boolean
function Player:IsSuperAdmin() end

---@return boolean
function Player:IsListenServerHost() end

---@return string
function Player:GetUserGroup() end

---@param group string
function Player:SetUserGroup(group) end

---@param group string
---@return boolean
function Player:IsUserGroup(group) end

---@return boolean
function Player:IsFullyAuthenticated() end

---@return number
function Player:TimeConnected() end

---@return number
function Player:Ping() end

---@return number
function Player:PacketLoss() end

---@param name string
---@return string
function Player:GetInfo(name) end

---@param name string
---@param default number
---@return number
function Player:GetInfoNum(name, default) end

---@return string
function Player:GetFriendStatus() end

---@return Vector
function Player:GetPlayerColor() end

---@param color Vector
function Player:SetPlayerColor(color) end

---@return Vector
function Player:GetWeaponColor() end

---@param color Vector
function Player:SetWeaponColor(color) end

---@return Entity
function Player:GetHands() end

---@param player? Player
function Player:SetupHands(player) end

---@param index? number
---@return Entity
function Player:GetViewModel(index) end

---@param visible boolean
---@param index? number
function Player:DrawViewModel(visible, index) end

---@param visible boolean
function Player:DrawWorldModel(visible) end

---@return Entity
function Player:GetViewEntity() end

---@param entity Entity
function Player:SetViewEntity(entity) end

---@return number
function Player:GetFOV() end

---@param fov number
---@param duration? number
---@param requester? Entity
function Player:SetFOV(fov, duration, requester) end

---@param angles Angle
function Player:SetEyeAngles(angles) end

---@return table
function Player:GetEyeTrace() end

---@return table
function Player:GetEyeTraceNoCursor() end

---@return Vector
function Player:GetAimVector() end

---@return Vector
function Player:GetShootPos() end

---@return Vector
function Player:GetViewOffset() end

---@param offset Vector
function Player:SetViewOffset(offset) end

---@return Vector
function Player:GetViewOffsetDucked() end

---@param offset Vector
function Player:SetViewOffsetDucked(offset) end

---@param angles Angle
function Player:ViewPunch(angles) end

---@param tolerance? number
function Player:ViewPunchReset(tolerance) end

---@return Angle
function Player:GetViewPunchAngles() end

---@param angles Angle
function Player:SetViewPunchAngles(angles) end

---@param mode number
---@param color Color
---@param fadeTime number
---@param holdTime number
function Player:ScreenFade(mode, color, fadeTime, holdTime) end

---@return number
function Player:GetObserverMode() end

---@return Entity
function Player:GetObserverTarget() end

---@param mode number
function Player:Spectate(mode) end

---@param target Entity
function Player:SpectateEntity(target) end

function Player:UnSpectate() end

---@param mode number
function Player:SetObserverMode(mode) end

---@return boolean
function Player:ShouldDrawLocalPlayer() end

---@return boolean
function Player:Alive() end

function Player:Kill() end

function Player:KillSilent() end

---@return number
function Player:DeathTime() end

---@return Entity
function Player:GetRagdollEntity() end

function Player:CreateRagdoll() end

---@return number
function Player:Armor() end

---@param amount number
function Player:SetArmor(amount) end

---@return number
function Player:GetMaxArmor() end

---@param amount number
function Player:SetMaxArmor(amount) end

function Player:GodEnable() end

function Player:GodDisable() end

---@return boolean
function Player:HasGodMode() end

---@param frozen boolean
function Player:Freeze(frozen) end

---@return boolean
function Player:IsFrozen() end

function Player:Lock() end

function Player:UnLock() end

---@return number
function Player:Frags() end

---@param frags number
function Player:SetFrags(frags) end

---@param amount number
function Player:AddFrags(amount) end

---@return number
function Player:Deaths() end

---@param deaths number
function Player:SetDeaths(deaths) end

---@param amount number
function Player:AddDeaths(amount) end

---@return number
function Player:Team() end

---@param teamId number
function Player:SetTeam(teamId) end

---@param minutes number
---@param kick? boolean
function Player:Ban(minutes, kick) end

---@param reason? string
function Player:Kick(reason) end

---@param command string
function Player:ConCommand(command) end

---@param source string
function Player:SendLua(source) end

---@param destination number
---@param message string
function Player:PrintMessage(destination, message) end

---@param text string
function Player:ChatPrint(text) end

---@param text string
---@param teamOnly? boolean
function Player:Say(text, teamOnly) end

---@return boolean
function Player:IsTyping() end

---@return boolean
function Player:IsSpeaking() end

---@return boolean
function Player:IsMuted() end

---@param muted boolean
function Player:SetMuted(muted) end

---@return number
function Player:VoiceVolume() end

---@return boolean
function Player:IsVoiceAudible() end

---@return number
function Player:GetVoiceVolumeScale() end

---@param scale number
function Player:SetVoiceVolumeScale(scale) end

---@return CUserCmd
function Player:GetCurrentCommand() end

---@param key number
---@return boolean
function Player:KeyDown(key) end

---@param key number
---@return boolean
function Player:KeyDownLast(key) end

---@param key number
---@return boolean
function Player:KeyPressed(key) end

---@param key number
---@return boolean
function Player:KeyReleased(key) end

---@return Vector
---@return Vector
function Player:GetHull() end

---@param mins Vector
---@param maxs Vector
function Player:SetHull(mins, maxs) end

---@return Vector
---@return Vector
function Player:GetHullDuck() end

---@param mins Vector
---@param maxs Vector
function Player:SetHullDuck(mins, maxs) end

function Player:ResetHull() end

---@return boolean
function Player:Crouching() end

---@return boolean
function Player:IsWalking() end

---@return boolean
function Player:IsSprinting() end

---@return boolean
function Player:InVehicle() end

---@return Vehicle
function Player:GetVehicle() end

---@param vehicle Vehicle
function Player:EnterVehicle(vehicle) end

function Player:ExitVehicle() end

---@return Entity
function Player:GetDrivingEntity() end

---@return Entity
function Player:GetUseEntity() end

---@return number
function Player:GetWalkSpeed() end

---@param speed number
function Player:SetWalkSpeed(speed) end

---@return number
function Player:GetRunSpeed() end

---@param speed number
function Player:SetRunSpeed(speed) end

---@return number
function Player:GetSlowWalkSpeed() end

---@param speed number
function Player:SetSlowWalkSpeed(speed) end

---@return number
function Player:GetMaxSpeed() end

---@param speed number
function Player:SetMaxSpeed(speed) end

---@return number
function Player:GetJumpPower() end

---@param power number
function Player:SetJumpPower(power) end

---@return number
function Player:GetCrouchedWalkSpeed() end

---@param multiplier number
function Player:SetCrouchedWalkSpeed(multiplier) end

---@return number
function Player:GetDuckSpeed() end

---@param duration number
function Player:SetDuckSpeed(duration) end

---@return number
function Player:GetUnDuckSpeed() end

---@param duration number
function Player:SetUnDuckSpeed(duration) end

---@return number
function Player:GetStepSize() end

---@param step number
function Player:SetStepSize(step) end

---@return number
function Player:GetLaggedMovementValue() end

---@param factor number
function Player:SetLaggedMovementValue(factor) end

---@return number
function Player:GetLadderClimbSpeed() end

---@param speed number
function Player:SetLadderClimbSpeed(speed) end

---@return boolean
function Player:GetAvoidPlayers() end

---@param avoid boolean
function Player:SetAvoidPlayers(avoid) end

function Player:EnableWalk() end

function Player:DisableWalk() end

function Player:EnableSprint() end

function Player:DisableSprint() end

---@param enabled boolean
function Player:SetNoCollideWithTeammates(enabled) end

---@return boolean
function Player:GetNoCollideWithTeammates() end

---@param enabled boolean
function Player:Flashlight(enabled) end

---@return boolean
function Player:FlashlightIsOn() end

---@param enabled boolean
function Player:AllowFlashlight(enabled) end

---@return boolean
function Player:CanUseFlashlight() end

---@param enabled boolean
function Player:SetCanZoom(enabled) end

---@return Weapon
function Player:GetActiveWeapon() end

---@return Weapon[]
function Player:GetWeapons() end

---@param className string
---@return Weapon
function Player:GetWeapon(className) end

---@param className string
---@return boolean
function Player:HasWeapon(className) end

---@param className string
---@param noAmmo? boolean
---@return Weapon
function Player:Give(className, noAmmo) end

---@param amount number
---@param ammoType number|string
---@param hidePopup? boolean
---@return number
function Player:GiveAmmo(amount, ammoType, hidePopup) end

---@return table
function Player:GetAmmo() end

---@param ammoType number|string
---@return number
function Player:GetAmmoCount(ammoType) end

---@param amount number
---@param ammoType number|string
function Player:SetAmmo(amount, ammoType) end

---@param amount number
---@param ammoType number|string
function Player:RemoveAmmo(amount, ammoType) end

function Player:RemoveAllAmmo() end

function Player:StripAmmo() end

---@param className string
function Player:StripWeapon(className) end

function Player:StripWeapons() end

---@param weapon Weapon
---@param target? Vector
---@param velocity? Vector
function Player:DropWeapon(weapon, target, velocity) end

---@param weapon Weapon
function Player:PickupWeapon(weapon) end

---@param className string
function Player:SelectWeapon(className) end

---@param weapon Weapon
function Player:SetActiveWeapon(weapon) end

---@param entity Entity
function Player:PickupObject(entity) end

function Player:DropObject() end

---@param category string
---@return number
function Player:GetCount(category) end

---@param category string
---@param entity Entity
function Player:AddCount(category, entity) end

---@param category string
---@return boolean
function Player:CheckLimit(category) end

---@param category string
---@param entity Entity
function Player:AddCleanup(category, entity) end

---@param category string
function Player:LimitHit(category) end

---@param key string
---@param default? any
---@return any
function Player:GetPData(key, default) end

---@param key string
---@param value any
---@return boolean
function Player:SetPData(key, value) end

---@param key string
---@return boolean
function Player:RemovePData(key) end

---@param mode? string
---@return table?
function Player:GetTool(mode) end

---@return Vector
function Player:GetCursorAimVector() end

---@param event number
---@param data? number
function Player:DoAnimationEvent(event, data) end

---@param slot number
---@param activity number
---@param autoKill? boolean
function Player:AnimRestartGesture(slot, activity, autoKill) end

---@param slot number
function Player:AnimResetGestureSlot(slot) end

---@param slot number
---@param weight number
function Player:AnimSetGestureWeight(slot, weight) end

---@param slot number
---@param sequence number
---@param cycle number
---@param autoKill boolean
function Player:AddVCDSequenceToGestureSlot(slot, sequence, cycle, autoKill) end

---@return boolean
function Player:IsPlayingTaunt() end

---@param animation number
function Player:SetAnimation(animation) end

---@param preset number
---@param fastReset? boolean
function Player:SetDSP(preset, fastReset) end

---@param suppress boolean
function Player:SetSuppressPickupNotices(suppress) end

---@return boolean
function Player:GetSuppressPickupNotices() end

---@return boolean
function Player:IsTimingOut() end

---@return boolean
function Player:IsConnected() end

---@return boolean
function Player:IsSuitEquipped() end

function Player:EquipSuit() end

function Player:RemoveSuit() end

---@return number
function Player:GetSuitPower() end

---@param power number
function Player:SetSuitPower(power) end

---@return boolean
function Player:GetCanZoom() end
