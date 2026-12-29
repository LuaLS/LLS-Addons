---@meta

-- Generated from local hook signatures (SHA-256 30089b5588f46f383c37958f73ae7dcdc5c3175f6da7112e02c59d72022f692a).

---@class GM
GM = {}

---@type GM
GAMEMODE = GM

---@param entity Entity
---@param input string
---@param activator Entity
---@param caller Entity
---@param value string
---@return boolean?
function GM:AcceptInput(entity, input, activator, caller, value) end

function GM:AddToolMenuCategories() end

function GM:AddToolMenuTabs() end

---@param sensitivity number
---@return number?
function GM:AdjustMouseSensitivity(sensitivity) end

---@param player Player
---@param entity Entity
---@return boolean?
function GM:AllowPlayerPickup(player, entity) end

---@param player Player
---@param velocity Vector
---@return number?
---@return number?
function GM:CalcMainActivity(player, velocity) end

---@param player Player
---@param origin Vector
---@param angles Angle
---@param fov number
---@param nearPlane number
---@param farPlane number
---@return table?
function GM:CalcView(player, origin, angles, fov, nearPlane, farPlane) end

---@param weapon Weapon
---@param viewModel Entity
---@param oldPosition Vector
---@param oldAngles Angle
---@param position Vector
---@param angles Angle
---@return Vector?
---@return Angle?
function GM:CalcViewModelView(weapon, viewModel, oldPosition, oldAngles, position, angles) end

---@param player Player
---@param entity Entity
---@return boolean?
function GM:CanDrive(player, entity) end

---@param entity Entity
---@param player Player
---@param key string
---@param value string
---@param editor table
---@return boolean?
function GM:CanEditVariable(entity, player, key, value, editor) end

---@param vehicle Vehicle
---@param player Player
---@return boolean?
function GM:CanExitVehicle(vehicle, player) end

---@param player Player
---@param vehicle Vehicle
---@param role number
---@return boolean?
function GM:CanPlayerEnterVehicle(player, vehicle, role) end

---@param player Player
---@param entity Entity
---@param physics PhysObj
---@return boolean?
function GM:CanPlayerUnfreeze(player, entity, physics) end

---@param player Player
---@param property string
---@param entity Entity
---@return boolean?
function GM:CanProperty(player, property, entity) end

---@param player Player
---@param trace table
---@param toolName string
---@param tool? table
---@param button? number
---@return boolean?
function GM:CanTool(player, trace, toolName, tool, button) end

---@param playerIndex number
---@param name string
---@param text string
---@param kind string
---@return boolean?
function GM:ChatText(playerIndex, name, text, kind) end

---@param text string
function GM:ChatTextChanged(text) end

---@param steamId64 string
---@param address string
---@param serverPassword string
---@param password string
---@param name string
---@return boolean?
---@return string?
function GM:CheckPassword(steamId64, address, serverPassword, password, name) end

---@return boolean?
function GM:ContextMenuOpen() end

---@param owner Entity
---@param ragdoll Entity
function GM:CreateClientsideRagdoll(owner, ragdoll) end

---@param owner Entity
---@param ragdoll Entity
function GM:CreateEntityRagdoll(owner, ragdoll) end

---@param command CUserCmd
---@return boolean?
function GM:CreateMove(command) end

---@param player Player
---@param event number
---@param data number
---@return number?
function GM:DoAnimationEvent(player, event, data) end

---@param victim Player
---@param attacker Entity
---@param damage DamageInfo
function GM:DoPlayerDeath(victim, attacker, damage) end

---@param x number
---@param y number
function GM:DrawDeathNotice(x, y) end

function GM:DrawOverlay() end

---@param player Player
---@param weapon Weapon
---@param enabled boolean
---@param target Entity
---@param bone number
---@param position Vector
---@return boolean?
function GM:DrawPhysgunBeam(player, weapon, enabled, target, bone, position) end

---@param sound table
---@return boolean?
function GM:EntityEmitSound(sound) end

---@param source Entity
---@param bullet table
---@return boolean?
function GM:EntityFireBullets(source, bullet) end

---@param entity Entity
---@param key string
---@param value string
---@return string?
function GM:EntityKeyValue(entity, key, value) end

---@param entity Entity
---@param key string
---@param oldValue any
---@param newValue any
function GM:EntityNetworkedVarChanged(entity, key, oldValue, newValue) end

---@param entity Entity
---@param fullUpdate? boolean
function GM:EntityRemoved(entity, fullUpdate) end

---@param target Entity
---@param damage DamageInfo
---@return boolean?
function GM:EntityTakeDamage(target, damage) end

---@param player Player
---@param entity Entity
---@return Entity?
function GM:FindUseEntity(player, entity) end

function GM:FinishChat() end

---@param player Player
---@param move MoveData
---@return boolean?
function GM:FinishMove(player, move) end

---@param button number
---@param mouse Vector
function GM:GUIMousePressed(button, mouse) end

---@param button number
---@param mouse Vector
function GM:GUIMouseReleased(button, mouse) end

---@param player Player
---@param speed number
---@return number?
function GM:GetFallDamage(player, speed) end

---@param horizontal number
---@param vertical number
---@param forward number
---@param rotation number
---@return number?
---@return number?
---@return number?
---@return number?
function GM:GetMotionBlurValues(horizontal, vertical, forward, rotation) end

---@param player Player
---@param entity Entity
function GM:GravGunOnDropped(player, entity) end

---@param player Player
---@param entity Entity
function GM:GravGunOnPickedUp(player, entity) end

---@param player Player
---@param entity Entity
---@return boolean?
function GM:GravGunPickupAllowed(player, entity) end

---@param player Player
---@param entity Entity
---@return boolean?
function GM:GravGunPunt(player, entity) end

---@param ammo string
---@param amount number
function GM:HUDAmmoPickedUp(ammo, amount) end

function GM:HUDDrawPickupHistory() end

function GM:HUDDrawScoreBoard() end

---@return boolean?
function GM:HUDDrawTargetID() end

---@param item string
function GM:HUDItemPickedUp(item) end

function GM:HUDPaint() end

function GM:HUDPaintBackground() end

---@param element string
---@return boolean?
function GM:HUDShouldDraw(element) end

---@param weapon Weapon
function GM:HUDWeaponPickedUp(weapon) end

---@param player Player
---@param velocity Vector
---@return boolean?
function GM:HandlePlayerDucking(player, velocity) end

---@param player Player
---@param velocity Vector
---@return boolean?
function GM:HandlePlayerJumping(player, velocity) end

---@param player Player
---@param velocity Vector
---@return boolean?
function GM:HandlePlayerSwimming(player, velocity) end

function GM:InitPostEntity() end

function GM:Initialize() end

---@param command CUserCmd
---@param x number
---@param y number
---@param angles Angle
---@return boolean?
function GM:InputMouseApply(command, x, y, angles) end

---@param player Player
---@param key number
function GM:KeyPress(player, key) end

---@param player Player
---@param key number
function GM:KeyRelease(player, key) end

---@param player Player
---@param move MoveData
---@return boolean?
function GM:Move(player, move) end

---@return boolean?
function GM:NeedsDepthPass() end

---@param entity Entity
function GM:NetworkEntityCreated(entity) end

---@param name string
---@param steamId string
function GM:NetworkIDValidated(name, steamId) end

---@param entity Entity
---@param transmit boolean
function GM:NotifyShouldTransmit(entity, transmit) end

---@param player Player
---@param achievement number
function GM:OnAchievementAchieved(player, achievement) end

---@param text string
---@return string?
function GM:OnChatTab(text) end

function GM:OnContextMenuClose() end

function GM:OnContextMenuOpen() end

---@param player Player
---@param damage DamageInfo
function GM:OnDamagedByExplosion(player, damage) end

---@param entity Entity
function GM:OnEntityCreated(entity) end

function GM:OnGamemodeLoaded() end

---@param npc NPC
---@param attacker Entity
---@param inflictor Entity
function GM:OnNPCKilled(npc, attacker, inflictor) end

---@return boolean?
function GM:OnPauseMenuShow() end

---@param weapon Weapon
---@param physics PhysObj
---@param entity Entity
---@param player Player
---@return boolean?
function GM:OnPhysgunFreeze(weapon, physics, entity, player) end

---@param weapon Weapon
---@param player Player
---@return boolean?
function GM:OnPhysgunReload(weapon, player) end

---@param player Player
---@param oldTeam number
---@param newTeam number
function GM:OnPlayerChangedTeam(player, oldTeam, newTeam) end

---@param player Player
---@param text string
---@param teamOnly boolean
---@param dead boolean
---@return boolean?
function GM:OnPlayerChat(player, text, teamOnly, dead) end

---@param player Player
---@param inWater boolean
---@param onFloater boolean
---@param speed number
---@return boolean?
function GM:OnPlayerHitGround(player, inWater, onFloater, speed) end

---@param player Player
---@param entity Entity
---@param thrown boolean
function GM:OnPlayerPhysicsDrop(player, entity, thrown) end

---@param player Player
---@param entity Entity
function GM:OnPlayerPhysicsPickup(player, entity) end

function GM:OnReloaded() end

---@param oldWidth number
---@param oldHeight number
function GM:OnScreenSizeChanged(oldWidth, oldHeight) end

function GM:OnSpawnMenuClose() end

function GM:OnSpawnMenuOpen() end

---@param panel Panel
function GM:OnTextEntryGetFocus(panel) end

---@param panel Panel
function GM:OnTextEntryLoseFocus(panel) end

---@param player Player
---@param entity Entity
function GM:PhysgunDrop(player, entity) end

---@param player Player
---@param entity Entity
---@return boolean?
function GM:PhysgunPickup(player, entity) end

---@param player Player
---@param ammoId number
---@param oldAmount number
---@param newAmount number
function GM:PlayerAmmoChanged(player, ammoId, oldAmount, newAmount) end

---@param player Player
---@param steamId string
---@param uniqueId string
function GM:PlayerAuthed(player, steamId, uniqueId) end

---@param player Player
---@param bind string
---@param pressed boolean
---@param code? number
---@return boolean?
function GM:PlayerBindPress(player, bind, pressed, code) end

---@param player Player
---@param button number
function GM:PlayerButtonDown(player, button) end

---@param player Player
---@param button number
function GM:PlayerButtonUp(player, button) end

---@param listener Player
---@param speaker Player
---@return boolean?
---@return boolean?
function GM:PlayerCanHearPlayersVoice(listener, speaker) end

---@param player Player
---@param teamId number
---@return boolean?
function GM:PlayerCanJoinTeam(player, teamId) end

---@param player Player
---@param item Entity
---@return boolean?
function GM:PlayerCanPickupItem(player, item) end

---@param player Player
---@param weapon Weapon
---@return boolean?
function GM:PlayerCanPickupWeapon(player, weapon) end

---@param text string
---@param teamOnly boolean
---@param listener Player
---@param speaker Player
---@return boolean?
function GM:PlayerCanSeePlayersChat(text, teamOnly, listener, speaker) end

---@param name string
---@param address string
function GM:PlayerConnect(name, address) end

---@param victim Player
---@param inflictor Entity
---@param attacker Entity
function GM:PlayerDeath(victim, inflictor, attacker) end

---@param player Player
---@return boolean?
function GM:PlayerDeathSound(player) end

---@param player Player
---@return boolean?
function GM:PlayerDeathThink(player) end

---@param player Player
function GM:PlayerDisconnected(player) end

---@param player Player
function GM:PlayerEndVoice(player) end

---@param player Player
---@param vehicle Vehicle
---@param role number
function GM:PlayerEnteredVehicle(player, vehicle, role) end

---@param player Player
---@param position Vector
---@param foot number
---@param sound string
---@param volume number
---@param filter? any
---@return boolean?
function GM:PlayerFootstep(player, position, foot, sound, volume, filter) end

---@param player Player
---@param className string
---@param data table
---@return boolean?
function GM:PlayerGiveSWEP(player, className, data) end

---@param victim Player
---@param attacker Entity
---@param health number
---@param amount number
function GM:PlayerHurt(victim, attacker, health, amount) end

---@param player Player
---@param transition? boolean
function GM:PlayerInitialSpawn(player, transition) end

---@param player Player
---@param vehicle Vehicle
function GM:PlayerLeaveVehicle(player, vehicle) end

---@param player Player
---@return boolean?
function GM:PlayerLoadout(player) end

---@param player Player
---@param enabled boolean
---@return boolean?
function GM:PlayerNoClip(player, enabled) end

---@param player Player
function GM:PlayerPostThink(player) end

---@param player Player
---@param teamId number
function GM:PlayerRequestTeam(player, teamId) end

---@param player Player
---@param text string
---@param teamOnly boolean
---@return string?
function GM:PlayerSay(player, text, teamOnly) end

---@param player Player
---@param transition? boolean
---@return Entity?
function GM:PlayerSelectSpawn(player, transition) end

---@param player Player
function GM:PlayerSetModel(player) end

---@param player Player
---@param attacker Entity
---@return boolean?
function GM:PlayerShouldTakeDamage(player, attacker) end

---@param player Player
function GM:PlayerSilentDeath(player) end

---@param player Player
---@param transition? boolean
function GM:PlayerSpawn(player, transition) end

---@param player Player
function GM:PlayerSpawnAsSpectator(player) end

---@param player Player
---@param model string
---@return boolean?
function GM:PlayerSpawnEffect(player, model) end

---@param player Player
---@param npcType string
---@param weapon string
---@return boolean?
function GM:PlayerSpawnNPC(player, npcType, weapon) end

---@param player Player
---@param model string
---@return boolean?
function GM:PlayerSpawnProp(player, model) end

---@param player Player
---@param model string
---@return boolean?
function GM:PlayerSpawnRagdoll(player, model) end

---@param player Player
---@param className string
---@return boolean?
function GM:PlayerSpawnSENT(player, className) end

---@param player Player
---@param className string
---@param data table
---@return boolean?
function GM:PlayerSpawnSWEP(player, className, data) end

---@param player Player
---@param model string
---@param name string
---@param data table
---@return boolean?
function GM:PlayerSpawnVehicle(player, model, name, data) end

---@param player Player
---@param model string
---@param effect Entity
function GM:PlayerSpawnedEffect(player, model, effect) end

---@param player Player
---@param npc NPC
function GM:PlayerSpawnedNPC(player, npc) end

---@param player Player
---@param model string
---@param prop Entity
function GM:PlayerSpawnedProp(player, model, prop) end

---@param player Player
---@param model string
---@param ragdoll Entity
function GM:PlayerSpawnedRagdoll(player, model, ragdoll) end

---@param player Player
---@param entity Entity
function GM:PlayerSpawnedSENT(player, entity) end

---@param player Player
---@param weapon Weapon
function GM:PlayerSpawnedSWEP(player, weapon) end

---@param player Player
---@param vehicle Vehicle
function GM:PlayerSpawnedVehicle(player, vehicle) end

---@param player Player
---@return boolean?
function GM:PlayerSpray(player) end

---@param player Player
---@return boolean?
function GM:PlayerStartVoice(player) end

---@param player Player
---@param stepType number
---@param walking boolean
---@return number?
function GM:PlayerStepSoundTime(player, stepType, walking) end

---@param player Player
---@param enabled boolean
---@return boolean?
function GM:PlayerSwitchFlashlight(player, enabled) end

---@param player Player
---@param previous Weapon
---@param nextWeapon Weapon
---@return boolean?
function GM:PlayerSwitchWeapon(player, previous, nextWeapon) end

---@param player Player
---@param move MoveData
function GM:PlayerTick(player, move) end

---@param player Player
---@param entity Entity
---@return boolean?
function GM:PlayerUse(player, entity) end

---@param panel Panel
---@param tree Panel
---@param node Panel
function GM:PopulateContent(panel, tree, node) end

---@param panel Panel
---@param tree Panel
---@param node Panel
function GM:PopulateNPCs(panel, tree, node) end

---@param panel Panel
---@param tree Panel
---@param node Panel
function GM:PopulatePostProcess(panel, tree, node) end

---@param panel Panel
---@param tree Panel
---@param node Panel
function GM:PopulateSENTs(panel, tree, node) end

---@param panel Panel
---@param tree Panel
---@param node Panel
function GM:PopulateSWEPs(panel, tree, node) end

function GM:PopulateToolMenu() end

---@param panel Panel
---@param tree Panel
---@param node Panel
function GM:PopulateVehicles(panel, tree, node) end

function GM:PostCleanupMap() end

function GM:PostDraw2DSkyBox() end

function GM:PostDrawEffects() end

function GM:PostDrawHUD() end

---@param depth boolean
---@param skybox boolean
---@param skybox3D boolean
function GM:PostDrawOpaqueRenderables(depth, skybox, skybox3D) end

---@param hands Entity
---@param viewModel Entity
---@param player Player
---@param weapon Weapon
function GM:PostDrawPlayerHands(hands, viewModel, player, weapon) end

function GM:PostDrawSkyBox() end

---@param depth boolean
---@param skybox boolean
---@param skybox3D boolean
function GM:PostDrawTranslucentRenderables(depth, skybox, skybox3D) end

---@param viewModel Entity
---@param player Player
---@param weapon Weapon
function GM:PostDrawViewModel(viewModel, player, weapon) end

---@param source Entity
---@param bullet table
function GM:PostEntityFireBullets(source, bullet) end

---@param target Entity
---@param damage DamageInfo
---@param applied boolean
function GM:PostEntityTakeDamage(target, damage, applied) end

function GM:PostGamemodeLoaded() end

---@param player Player
---@param flags number
function GM:PostPlayerDraw(player, flags) end

function GM:PostRender() end

function GM:PreCleanupMap() end

function GM:PreDrawEffects() end

function GM:PreDrawHUD() end

function GM:PreDrawHalos() end

---@param depth boolean
---@param skybox boolean
---@param skybox3D boolean
---@return boolean?
function GM:PreDrawOpaqueRenderables(depth, skybox, skybox3D) end

---@param hands Entity
---@param viewModel Entity
---@param player Player
---@param weapon Weapon
---@return boolean?
function GM:PreDrawPlayerHands(hands, viewModel, player, weapon) end

---@return boolean?
function GM:PreDrawSkyBox() end

---@param depth boolean
---@param skybox boolean
---@param skybox3D boolean
---@return boolean?
function GM:PreDrawTranslucentRenderables(depth, skybox, skybox3D) end

---@param viewModel Entity
---@param player Player
---@param weapon Weapon
---@return boolean?
function GM:PreDrawViewModel(viewModel, player, weapon) end

---@param player Player
---@param flags number
---@return boolean?
function GM:PrePlayerDraw(player, flags) end

---@return boolean?
function GM:PreRender() end

---@param mouse Vector
---@param button number
---@param pressed boolean
---@return boolean?
function GM:PreventScreenClicks(mouse, button, pressed) end

---@param origin Vector
---@param angles Angle
---@param fov number
---@return boolean?
function GM:RenderScene(origin, angles, fov) end

function GM:RenderScreenspaceEffects() end

---@param npc NPC
---@param hitGroup number
---@param damage DamageInfo
function GM:ScaleNPCDamage(npc, hitGroup, damage) end

---@param player Player
---@param hitGroup number
---@param damage DamageInfo
function GM:ScalePlayerDamage(player, hitGroup, damage) end

function GM:ScoreboardHide() end

---@return boolean?
function GM:ScoreboardShow() end

---@param player Player
---@param move MoveData
---@param command CUserCmd
function GM:SetupMove(player, move, command) end

---@param player Player
---@param viewEntity Entity
function GM:SetupPlayerVisibility(player, viewEntity) end

---@param scale number
---@return boolean?
function GM:SetupSkyboxFog(scale) end

---@return boolean?
function GM:SetupWorldFog() end

---@param first Entity
---@param second Entity
---@return boolean?
function GM:ShouldCollide(first, second) end

---@param player Player
---@return boolean?
function GM:ShouldDrawLocalPlayer(player) end

---@param player Player
function GM:ShowHelp(player) end

---@param player Player
function GM:ShowSpare1(player) end

---@param player Player
function GM:ShowSpare2(player) end

---@param player Player
function GM:ShowTeam(player) end

function GM:ShutDown() end

---@return boolean?
function GM:SpawnMenuEnabled() end

---@return boolean?
function GM:SpawnMenuOpen() end

---@param teamOnly boolean
---@return boolean?
function GM:StartChat(teamOnly) end

---@param player Player
---@param command CUserCmd
function GM:StartCommand(player, command) end

function GM:Think() end

function GM:Tick() end

---@param player Player
---@param activity number
---@return number?
function GM:TranslateActivity(player, activity) end

---@param player Player
---@param velocity Vector
---@param maxSpeed number
---@return boolean?
function GM:UpdateAnimation(player, velocity, maxSpeed) end

---@param panel Panel
---@param button number
function GM:VGUIMousePressed(panel, button) end

---@param weapon Weapon
---@param owner Entity
function GM:WeaponEquip(weapon, owner) end

hook = {}

---@overload fun(eventName: 'AcceptInput', identifier: string, callback: fun(entity: Entity, input: string, activator: Entity, caller: Entity, value: string))
---@overload fun(eventName: 'AcceptInput', identifier: Entity|Panel|table, callback: fun(self: any, entity: Entity, input: string, activator: Entity, caller: Entity, value: string))
---@overload fun(eventName: 'AddToolMenuCategories', identifier: string, callback: fun())
---@overload fun(eventName: 'AddToolMenuCategories', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'AddToolMenuTabs', identifier: string, callback: fun())
---@overload fun(eventName: 'AddToolMenuTabs', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'AdjustMouseSensitivity', identifier: string, callback: fun(sensitivity: number))
---@overload fun(eventName: 'AdjustMouseSensitivity', identifier: Entity|Panel|table, callback: fun(self: any, sensitivity: number))
---@overload fun(eventName: 'AllowPlayerPickup', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'AllowPlayerPickup', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'CalcMainActivity', identifier: string, callback: fun(player: Player, velocity: Vector))
---@overload fun(eventName: 'CalcMainActivity', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, velocity: Vector))
---@overload fun(eventName: 'CalcView', identifier: string, callback: fun(player: Player, origin: Vector, angles: Angle, fov: number, nearPlane: number, farPlane: number))
---@overload fun(eventName: 'CalcView', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, origin: Vector, angles: Angle, fov: number, nearPlane: number, farPlane: number))
---@overload fun(eventName: 'CalcViewModelView', identifier: string, callback: fun(weapon: Weapon, viewModel: Entity, oldPosition: Vector, oldAngles: Angle, position: Vector, angles: Angle))
---@overload fun(eventName: 'CalcViewModelView', identifier: Entity|Panel|table, callback: fun(self: any, weapon: Weapon, viewModel: Entity, oldPosition: Vector, oldAngles: Angle, position: Vector, angles: Angle))
---@overload fun(eventName: 'CanDrive', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'CanDrive', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'CanEditVariable', identifier: string, callback: fun(entity: Entity, player: Player, key: string, value: string, editor: table))
---@overload fun(eventName: 'CanEditVariable', identifier: Entity|Panel|table, callback: fun(self: any, entity: Entity, player: Player, key: string, value: string, editor: table))
---@overload fun(eventName: 'CanExitVehicle', identifier: string, callback: fun(vehicle: Vehicle, player: Player))
---@overload fun(eventName: 'CanExitVehicle', identifier: Entity|Panel|table, callback: fun(self: any, vehicle: Vehicle, player: Player))
---@overload fun(eventName: 'CanPlayerEnterVehicle', identifier: string, callback: fun(player: Player, vehicle: Vehicle, role: number))
---@overload fun(eventName: 'CanPlayerEnterVehicle', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, vehicle: Vehicle, role: number))
---@overload fun(eventName: 'CanPlayerUnfreeze', identifier: string, callback: fun(player: Player, entity: Entity, physics: PhysObj))
---@overload fun(eventName: 'CanPlayerUnfreeze', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity, physics: PhysObj))
---@overload fun(eventName: 'CanProperty', identifier: string, callback: fun(player: Player, property: string, entity: Entity))
---@overload fun(eventName: 'CanProperty', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, property: string, entity: Entity))
---@overload fun(eventName: 'CanTool', identifier: string, callback: fun(player: Player, trace: table, toolName: string, tool?: table, button?: number))
---@overload fun(eventName: 'CanTool', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, trace: table, toolName: string, tool?: table, button?: number))
---@overload fun(eventName: 'ChatText', identifier: string, callback: fun(playerIndex: number, name: string, text: string, kind: string))
---@overload fun(eventName: 'ChatText', identifier: Entity|Panel|table, callback: fun(self: any, playerIndex: number, name: string, text: string, kind: string))
---@overload fun(eventName: 'ChatTextChanged', identifier: string, callback: fun(text: string))
---@overload fun(eventName: 'ChatTextChanged', identifier: Entity|Panel|table, callback: fun(self: any, text: string))
---@overload fun(eventName: 'CheckPassword', identifier: string, callback: fun(steamId64: string, address: string, serverPassword: string, password: string, name: string))
---@overload fun(eventName: 'CheckPassword', identifier: Entity|Panel|table, callback: fun(self: any, steamId64: string, address: string, serverPassword: string, password: string, name: string))
---@overload fun(eventName: 'ContextMenuOpen', identifier: string, callback: fun())
---@overload fun(eventName: 'ContextMenuOpen', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'CreateClientsideRagdoll', identifier: string, callback: fun(owner: Entity, ragdoll: Entity))
---@overload fun(eventName: 'CreateClientsideRagdoll', identifier: Entity|Panel|table, callback: fun(self: any, owner: Entity, ragdoll: Entity))
---@overload fun(eventName: 'CreateEntityRagdoll', identifier: string, callback: fun(owner: Entity, ragdoll: Entity))
---@overload fun(eventName: 'CreateEntityRagdoll', identifier: Entity|Panel|table, callback: fun(self: any, owner: Entity, ragdoll: Entity))
---@overload fun(eventName: 'CreateMove', identifier: string, callback: fun(command: CUserCmd))
---@overload fun(eventName: 'CreateMove', identifier: Entity|Panel|table, callback: fun(self: any, command: CUserCmd))
---@overload fun(eventName: 'DoAnimationEvent', identifier: string, callback: fun(player: Player, event: number, data: number))
---@overload fun(eventName: 'DoAnimationEvent', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, event: number, data: number))
---@overload fun(eventName: 'DoPlayerDeath', identifier: string, callback: fun(victim: Player, attacker: Entity, damage: DamageInfo))
---@overload fun(eventName: 'DoPlayerDeath', identifier: Entity|Panel|table, callback: fun(self: any, victim: Player, attacker: Entity, damage: DamageInfo))
---@overload fun(eventName: 'DrawDeathNotice', identifier: string, callback: fun(x: number, y: number))
---@overload fun(eventName: 'DrawDeathNotice', identifier: Entity|Panel|table, callback: fun(self: any, x: number, y: number))
---@overload fun(eventName: 'DrawOverlay', identifier: string, callback: fun())
---@overload fun(eventName: 'DrawOverlay', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'DrawPhysgunBeam', identifier: string, callback: fun(player: Player, weapon: Weapon, enabled: boolean, target: Entity, bone: number, position: Vector))
---@overload fun(eventName: 'DrawPhysgunBeam', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, weapon: Weapon, enabled: boolean, target: Entity, bone: number, position: Vector))
---@overload fun(eventName: 'EntityEmitSound', identifier: string, callback: fun(sound: table))
---@overload fun(eventName: 'EntityEmitSound', identifier: Entity|Panel|table, callback: fun(self: any, sound: table))
---@overload fun(eventName: 'EntityFireBullets', identifier: string, callback: fun(source: Entity, bullet: table))
---@overload fun(eventName: 'EntityFireBullets', identifier: Entity|Panel|table, callback: fun(self: any, source: Entity, bullet: table))
---@overload fun(eventName: 'EntityKeyValue', identifier: string, callback: fun(entity: Entity, key: string, value: string))
---@overload fun(eventName: 'EntityKeyValue', identifier: Entity|Panel|table, callback: fun(self: any, entity: Entity, key: string, value: string))
---@overload fun(eventName: 'EntityNetworkedVarChanged', identifier: string, callback: fun(entity: Entity, key: string, oldValue: any, newValue: any))
---@overload fun(eventName: 'EntityNetworkedVarChanged', identifier: Entity|Panel|table, callback: fun(self: any, entity: Entity, key: string, oldValue: any, newValue: any))
---@overload fun(eventName: 'EntityRemoved', identifier: string, callback: fun(entity: Entity, fullUpdate?: boolean))
---@overload fun(eventName: 'EntityRemoved', identifier: Entity|Panel|table, callback: fun(self: any, entity: Entity, fullUpdate?: boolean))
---@overload fun(eventName: 'EntityTakeDamage', identifier: string, callback: fun(target: Entity, damage: DamageInfo))
---@overload fun(eventName: 'EntityTakeDamage', identifier: Entity|Panel|table, callback: fun(self: any, target: Entity, damage: DamageInfo))
---@overload fun(eventName: 'FindUseEntity', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'FindUseEntity', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'FinishChat', identifier: string, callback: fun())
---@overload fun(eventName: 'FinishChat', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'FinishMove', identifier: string, callback: fun(player: Player, move: MoveData))
---@overload fun(eventName: 'FinishMove', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, move: MoveData))
---@overload fun(eventName: 'GUIMousePressed', identifier: string, callback: fun(button: number, mouse: Vector))
---@overload fun(eventName: 'GUIMousePressed', identifier: Entity|Panel|table, callback: fun(self: any, button: number, mouse: Vector))
---@overload fun(eventName: 'GUIMouseReleased', identifier: string, callback: fun(button: number, mouse: Vector))
---@overload fun(eventName: 'GUIMouseReleased', identifier: Entity|Panel|table, callback: fun(self: any, button: number, mouse: Vector))
---@overload fun(eventName: 'GetFallDamage', identifier: string, callback: fun(player: Player, speed: number))
---@overload fun(eventName: 'GetFallDamage', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, speed: number))
---@overload fun(eventName: 'GetMotionBlurValues', identifier: string, callback: fun(horizontal: number, vertical: number, forward: number, rotation: number))
---@overload fun(eventName: 'GetMotionBlurValues', identifier: Entity|Panel|table, callback: fun(self: any, horizontal: number, vertical: number, forward: number, rotation: number))
---@overload fun(eventName: 'GravGunOnDropped', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'GravGunOnDropped', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'GravGunOnPickedUp', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'GravGunOnPickedUp', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'GravGunPickupAllowed', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'GravGunPickupAllowed', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'GravGunPunt', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'GravGunPunt', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'HUDAmmoPickedUp', identifier: string, callback: fun(ammo: string, amount: number))
---@overload fun(eventName: 'HUDAmmoPickedUp', identifier: Entity|Panel|table, callback: fun(self: any, ammo: string, amount: number))
---@overload fun(eventName: 'HUDDrawPickupHistory', identifier: string, callback: fun())
---@overload fun(eventName: 'HUDDrawPickupHistory', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'HUDDrawScoreBoard', identifier: string, callback: fun())
---@overload fun(eventName: 'HUDDrawScoreBoard', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'HUDDrawTargetID', identifier: string, callback: fun())
---@overload fun(eventName: 'HUDDrawTargetID', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'HUDItemPickedUp', identifier: string, callback: fun(item: string))
---@overload fun(eventName: 'HUDItemPickedUp', identifier: Entity|Panel|table, callback: fun(self: any, item: string))
---@overload fun(eventName: 'HUDPaint', identifier: string, callback: fun())
---@overload fun(eventName: 'HUDPaint', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'HUDPaintBackground', identifier: string, callback: fun())
---@overload fun(eventName: 'HUDPaintBackground', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'HUDShouldDraw', identifier: string, callback: fun(element: string))
---@overload fun(eventName: 'HUDShouldDraw', identifier: Entity|Panel|table, callback: fun(self: any, element: string))
---@overload fun(eventName: 'HUDWeaponPickedUp', identifier: string, callback: fun(weapon: Weapon))
---@overload fun(eventName: 'HUDWeaponPickedUp', identifier: Entity|Panel|table, callback: fun(self: any, weapon: Weapon))
---@overload fun(eventName: 'HandlePlayerDucking', identifier: string, callback: fun(player: Player, velocity: Vector))
---@overload fun(eventName: 'HandlePlayerDucking', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, velocity: Vector))
---@overload fun(eventName: 'HandlePlayerJumping', identifier: string, callback: fun(player: Player, velocity: Vector))
---@overload fun(eventName: 'HandlePlayerJumping', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, velocity: Vector))
---@overload fun(eventName: 'HandlePlayerSwimming', identifier: string, callback: fun(player: Player, velocity: Vector))
---@overload fun(eventName: 'HandlePlayerSwimming', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, velocity: Vector))
---@overload fun(eventName: 'InitPostEntity', identifier: string, callback: fun())
---@overload fun(eventName: 'InitPostEntity', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'Initialize', identifier: string, callback: fun())
---@overload fun(eventName: 'Initialize', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'InputMouseApply', identifier: string, callback: fun(command: CUserCmd, x: number, y: number, angles: Angle))
---@overload fun(eventName: 'InputMouseApply', identifier: Entity|Panel|table, callback: fun(self: any, command: CUserCmd, x: number, y: number, angles: Angle))
---@overload fun(eventName: 'KeyPress', identifier: string, callback: fun(player: Player, key: number))
---@overload fun(eventName: 'KeyPress', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, key: number))
---@overload fun(eventName: 'KeyRelease', identifier: string, callback: fun(player: Player, key: number))
---@overload fun(eventName: 'KeyRelease', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, key: number))
---@overload fun(eventName: 'Move', identifier: string, callback: fun(player: Player, move: MoveData))
---@overload fun(eventName: 'Move', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, move: MoveData))
---@overload fun(eventName: 'NeedsDepthPass', identifier: string, callback: fun())
---@overload fun(eventName: 'NeedsDepthPass', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'NetworkEntityCreated', identifier: string, callback: fun(entity: Entity))
---@overload fun(eventName: 'NetworkEntityCreated', identifier: Entity|Panel|table, callback: fun(self: any, entity: Entity))
---@overload fun(eventName: 'NetworkIDValidated', identifier: string, callback: fun(name: string, steamId: string))
---@overload fun(eventName: 'NetworkIDValidated', identifier: Entity|Panel|table, callback: fun(self: any, name: string, steamId: string))
---@overload fun(eventName: 'NotifyShouldTransmit', identifier: string, callback: fun(entity: Entity, transmit: boolean))
---@overload fun(eventName: 'NotifyShouldTransmit', identifier: Entity|Panel|table, callback: fun(self: any, entity: Entity, transmit: boolean))
---@overload fun(eventName: 'OnAchievementAchieved', identifier: string, callback: fun(player: Player, achievement: number))
---@overload fun(eventName: 'OnAchievementAchieved', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, achievement: number))
---@overload fun(eventName: 'OnChatTab', identifier: string, callback: fun(text: string))
---@overload fun(eventName: 'OnChatTab', identifier: Entity|Panel|table, callback: fun(self: any, text: string))
---@overload fun(eventName: 'OnContextMenuClose', identifier: string, callback: fun())
---@overload fun(eventName: 'OnContextMenuClose', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'OnContextMenuOpen', identifier: string, callback: fun())
---@overload fun(eventName: 'OnContextMenuOpen', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'OnDamagedByExplosion', identifier: string, callback: fun(player: Player, damage: DamageInfo))
---@overload fun(eventName: 'OnDamagedByExplosion', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, damage: DamageInfo))
---@overload fun(eventName: 'OnEntityCreated', identifier: string, callback: fun(entity: Entity))
---@overload fun(eventName: 'OnEntityCreated', identifier: Entity|Panel|table, callback: fun(self: any, entity: Entity))
---@overload fun(eventName: 'OnGamemodeLoaded', identifier: string, callback: fun())
---@overload fun(eventName: 'OnGamemodeLoaded', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'OnNPCKilled', identifier: string, callback: fun(npc: NPC, attacker: Entity, inflictor: Entity))
---@overload fun(eventName: 'OnNPCKilled', identifier: Entity|Panel|table, callback: fun(self: any, npc: NPC, attacker: Entity, inflictor: Entity))
---@overload fun(eventName: 'OnPauseMenuShow', identifier: string, callback: fun())
---@overload fun(eventName: 'OnPauseMenuShow', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'OnPhysgunFreeze', identifier: string, callback: fun(weapon: Weapon, physics: PhysObj, entity: Entity, player: Player))
---@overload fun(eventName: 'OnPhysgunFreeze', identifier: Entity|Panel|table, callback: fun(self: any, weapon: Weapon, physics: PhysObj, entity: Entity, player: Player))
---@overload fun(eventName: 'OnPhysgunReload', identifier: string, callback: fun(weapon: Weapon, player: Player))
---@overload fun(eventName: 'OnPhysgunReload', identifier: Entity|Panel|table, callback: fun(self: any, weapon: Weapon, player: Player))
---@overload fun(eventName: 'OnPlayerChangedTeam', identifier: string, callback: fun(player: Player, oldTeam: number, newTeam: number))
---@overload fun(eventName: 'OnPlayerChangedTeam', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, oldTeam: number, newTeam: number))
---@overload fun(eventName: 'OnPlayerChat', identifier: string, callback: fun(player: Player, text: string, teamOnly: boolean, dead: boolean))
---@overload fun(eventName: 'OnPlayerChat', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, text: string, teamOnly: boolean, dead: boolean))
---@overload fun(eventName: 'OnPlayerHitGround', identifier: string, callback: fun(player: Player, inWater: boolean, onFloater: boolean, speed: number))
---@overload fun(eventName: 'OnPlayerHitGround', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, inWater: boolean, onFloater: boolean, speed: number))
---@overload fun(eventName: 'OnPlayerPhysicsDrop', identifier: string, callback: fun(player: Player, entity: Entity, thrown: boolean))
---@overload fun(eventName: 'OnPlayerPhysicsDrop', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity, thrown: boolean))
---@overload fun(eventName: 'OnPlayerPhysicsPickup', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'OnPlayerPhysicsPickup', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'OnReloaded', identifier: string, callback: fun())
---@overload fun(eventName: 'OnReloaded', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'OnScreenSizeChanged', identifier: string, callback: fun(oldWidth: number, oldHeight: number))
---@overload fun(eventName: 'OnScreenSizeChanged', identifier: Entity|Panel|table, callback: fun(self: any, oldWidth: number, oldHeight: number))
---@overload fun(eventName: 'OnSpawnMenuClose', identifier: string, callback: fun())
---@overload fun(eventName: 'OnSpawnMenuClose', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'OnSpawnMenuOpen', identifier: string, callback: fun())
---@overload fun(eventName: 'OnSpawnMenuOpen', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'OnTextEntryGetFocus', identifier: string, callback: fun(panel: Panel))
---@overload fun(eventName: 'OnTextEntryGetFocus', identifier: Entity|Panel|table, callback: fun(self: any, panel: Panel))
---@overload fun(eventName: 'OnTextEntryLoseFocus', identifier: string, callback: fun(panel: Panel))
---@overload fun(eventName: 'OnTextEntryLoseFocus', identifier: Entity|Panel|table, callback: fun(self: any, panel: Panel))
---@overload fun(eventName: 'PhysgunDrop', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'PhysgunDrop', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'PhysgunPickup', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'PhysgunPickup', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'PlayerAmmoChanged', identifier: string, callback: fun(player: Player, ammoId: number, oldAmount: number, newAmount: number))
---@overload fun(eventName: 'PlayerAmmoChanged', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, ammoId: number, oldAmount: number, newAmount: number))
---@overload fun(eventName: 'PlayerAuthed', identifier: string, callback: fun(player: Player, steamId: string, uniqueId: string))
---@overload fun(eventName: 'PlayerAuthed', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, steamId: string, uniqueId: string))
---@overload fun(eventName: 'PlayerBindPress', identifier: string, callback: fun(player: Player, bind: string, pressed: boolean, code?: number))
---@overload fun(eventName: 'PlayerBindPress', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, bind: string, pressed: boolean, code?: number))
---@overload fun(eventName: 'PlayerButtonDown', identifier: string, callback: fun(player: Player, button: number))
---@overload fun(eventName: 'PlayerButtonDown', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, button: number))
---@overload fun(eventName: 'PlayerButtonUp', identifier: string, callback: fun(player: Player, button: number))
---@overload fun(eventName: 'PlayerButtonUp', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, button: number))
---@overload fun(eventName: 'PlayerCanHearPlayersVoice', identifier: string, callback: fun(listener: Player, speaker: Player))
---@overload fun(eventName: 'PlayerCanHearPlayersVoice', identifier: Entity|Panel|table, callback: fun(self: any, listener: Player, speaker: Player))
---@overload fun(eventName: 'PlayerCanJoinTeam', identifier: string, callback: fun(player: Player, teamId: number))
---@overload fun(eventName: 'PlayerCanJoinTeam', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, teamId: number))
---@overload fun(eventName: 'PlayerCanPickupItem', identifier: string, callback: fun(player: Player, item: Entity))
---@overload fun(eventName: 'PlayerCanPickupItem', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, item: Entity))
---@overload fun(eventName: 'PlayerCanPickupWeapon', identifier: string, callback: fun(player: Player, weapon: Weapon))
---@overload fun(eventName: 'PlayerCanPickupWeapon', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, weapon: Weapon))
---@overload fun(eventName: 'PlayerCanSeePlayersChat', identifier: string, callback: fun(text: string, teamOnly: boolean, listener: Player, speaker: Player))
---@overload fun(eventName: 'PlayerCanSeePlayersChat', identifier: Entity|Panel|table, callback: fun(self: any, text: string, teamOnly: boolean, listener: Player, speaker: Player))
---@overload fun(eventName: 'PlayerConnect', identifier: string, callback: fun(name: string, address: string))
---@overload fun(eventName: 'PlayerConnect', identifier: Entity|Panel|table, callback: fun(self: any, name: string, address: string))
---@overload fun(eventName: 'PlayerDeath', identifier: string, callback: fun(victim: Player, inflictor: Entity, attacker: Entity))
---@overload fun(eventName: 'PlayerDeath', identifier: Entity|Panel|table, callback: fun(self: any, victim: Player, inflictor: Entity, attacker: Entity))
---@overload fun(eventName: 'PlayerDeathSound', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'PlayerDeathSound', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'PlayerDeathThink', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'PlayerDeathThink', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'PlayerDisconnected', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'PlayerDisconnected', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'PlayerEndVoice', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'PlayerEndVoice', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'PlayerEnteredVehicle', identifier: string, callback: fun(player: Player, vehicle: Vehicle, role: number))
---@overload fun(eventName: 'PlayerEnteredVehicle', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, vehicle: Vehicle, role: number))
---@overload fun(eventName: 'PlayerFootstep', identifier: string, callback: fun(player: Player, position: Vector, foot: number, sound: string, volume: number, filter?: any))
---@overload fun(eventName: 'PlayerFootstep', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, position: Vector, foot: number, sound: string, volume: number, filter?: any))
---@overload fun(eventName: 'PlayerGiveSWEP', identifier: string, callback: fun(player: Player, className: string, data: table))
---@overload fun(eventName: 'PlayerGiveSWEP', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, className: string, data: table))
---@overload fun(eventName: 'PlayerHurt', identifier: string, callback: fun(victim: Player, attacker: Entity, health: number, amount: number))
---@overload fun(eventName: 'PlayerHurt', identifier: Entity|Panel|table, callback: fun(self: any, victim: Player, attacker: Entity, health: number, amount: number))
---@overload fun(eventName: 'PlayerInitialSpawn', identifier: string, callback: fun(player: Player, transition?: boolean))
---@overload fun(eventName: 'PlayerInitialSpawn', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, transition?: boolean))
---@overload fun(eventName: 'PlayerLeaveVehicle', identifier: string, callback: fun(player: Player, vehicle: Vehicle))
---@overload fun(eventName: 'PlayerLeaveVehicle', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, vehicle: Vehicle))
---@overload fun(eventName: 'PlayerLoadout', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'PlayerLoadout', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'PlayerNoClip', identifier: string, callback: fun(player: Player, enabled: boolean))
---@overload fun(eventName: 'PlayerNoClip', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, enabled: boolean))
---@overload fun(eventName: 'PlayerPostThink', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'PlayerPostThink', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'PlayerRequestTeam', identifier: string, callback: fun(player: Player, teamId: number))
---@overload fun(eventName: 'PlayerRequestTeam', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, teamId: number))
---@overload fun(eventName: 'PlayerSay', identifier: string, callback: fun(player: Player, text: string, teamOnly: boolean))
---@overload fun(eventName: 'PlayerSay', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, text: string, teamOnly: boolean))
---@overload fun(eventName: 'PlayerSelectSpawn', identifier: string, callback: fun(player: Player, transition?: boolean))
---@overload fun(eventName: 'PlayerSelectSpawn', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, transition?: boolean))
---@overload fun(eventName: 'PlayerSetModel', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'PlayerSetModel', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'PlayerShouldTakeDamage', identifier: string, callback: fun(player: Player, attacker: Entity))
---@overload fun(eventName: 'PlayerShouldTakeDamage', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, attacker: Entity))
---@overload fun(eventName: 'PlayerSilentDeath', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'PlayerSilentDeath', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'PlayerSpawn', identifier: string, callback: fun(player: Player, transition?: boolean))
---@overload fun(eventName: 'PlayerSpawn', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, transition?: boolean))
---@overload fun(eventName: 'PlayerSpawnAsSpectator', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'PlayerSpawnAsSpectator', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'PlayerSpawnEffect', identifier: string, callback: fun(player: Player, model: string))
---@overload fun(eventName: 'PlayerSpawnEffect', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, model: string))
---@overload fun(eventName: 'PlayerSpawnNPC', identifier: string, callback: fun(player: Player, npcType: string, weapon: string))
---@overload fun(eventName: 'PlayerSpawnNPC', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, npcType: string, weapon: string))
---@overload fun(eventName: 'PlayerSpawnProp', identifier: string, callback: fun(player: Player, model: string))
---@overload fun(eventName: 'PlayerSpawnProp', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, model: string))
---@overload fun(eventName: 'PlayerSpawnRagdoll', identifier: string, callback: fun(player: Player, model: string))
---@overload fun(eventName: 'PlayerSpawnRagdoll', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, model: string))
---@overload fun(eventName: 'PlayerSpawnSENT', identifier: string, callback: fun(player: Player, className: string))
---@overload fun(eventName: 'PlayerSpawnSENT', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, className: string))
---@overload fun(eventName: 'PlayerSpawnSWEP', identifier: string, callback: fun(player: Player, className: string, data: table))
---@overload fun(eventName: 'PlayerSpawnSWEP', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, className: string, data: table))
---@overload fun(eventName: 'PlayerSpawnVehicle', identifier: string, callback: fun(player: Player, model: string, name: string, data: table))
---@overload fun(eventName: 'PlayerSpawnVehicle', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, model: string, name: string, data: table))
---@overload fun(eventName: 'PlayerSpawnedEffect', identifier: string, callback: fun(player: Player, model: string, effect: Entity))
---@overload fun(eventName: 'PlayerSpawnedEffect', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, model: string, effect: Entity))
---@overload fun(eventName: 'PlayerSpawnedNPC', identifier: string, callback: fun(player: Player, npc: NPC))
---@overload fun(eventName: 'PlayerSpawnedNPC', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, npc: NPC))
---@overload fun(eventName: 'PlayerSpawnedProp', identifier: string, callback: fun(player: Player, model: string, prop: Entity))
---@overload fun(eventName: 'PlayerSpawnedProp', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, model: string, prop: Entity))
---@overload fun(eventName: 'PlayerSpawnedRagdoll', identifier: string, callback: fun(player: Player, model: string, ragdoll: Entity))
---@overload fun(eventName: 'PlayerSpawnedRagdoll', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, model: string, ragdoll: Entity))
---@overload fun(eventName: 'PlayerSpawnedSENT', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'PlayerSpawnedSENT', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'PlayerSpawnedSWEP', identifier: string, callback: fun(player: Player, weapon: Weapon))
---@overload fun(eventName: 'PlayerSpawnedSWEP', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, weapon: Weapon))
---@overload fun(eventName: 'PlayerSpawnedVehicle', identifier: string, callback: fun(player: Player, vehicle: Vehicle))
---@overload fun(eventName: 'PlayerSpawnedVehicle', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, vehicle: Vehicle))
---@overload fun(eventName: 'PlayerSpray', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'PlayerSpray', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'PlayerStartVoice', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'PlayerStartVoice', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'PlayerStepSoundTime', identifier: string, callback: fun(player: Player, stepType: number, walking: boolean))
---@overload fun(eventName: 'PlayerStepSoundTime', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, stepType: number, walking: boolean))
---@overload fun(eventName: 'PlayerSwitchFlashlight', identifier: string, callback: fun(player: Player, enabled: boolean))
---@overload fun(eventName: 'PlayerSwitchFlashlight', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, enabled: boolean))
---@overload fun(eventName: 'PlayerSwitchWeapon', identifier: string, callback: fun(player: Player, previous: Weapon, nextWeapon: Weapon))
---@overload fun(eventName: 'PlayerSwitchWeapon', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, previous: Weapon, nextWeapon: Weapon))
---@overload fun(eventName: 'PlayerTick', identifier: string, callback: fun(player: Player, move: MoveData))
---@overload fun(eventName: 'PlayerTick', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, move: MoveData))
---@overload fun(eventName: 'PlayerUse', identifier: string, callback: fun(player: Player, entity: Entity))
---@overload fun(eventName: 'PlayerUse', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, entity: Entity))
---@overload fun(eventName: 'PopulateContent', identifier: string, callback: fun(panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PopulateContent', identifier: Entity|Panel|table, callback: fun(self: any, panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PopulateNPCs', identifier: string, callback: fun(panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PopulateNPCs', identifier: Entity|Panel|table, callback: fun(self: any, panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PopulatePostProcess', identifier: string, callback: fun(panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PopulatePostProcess', identifier: Entity|Panel|table, callback: fun(self: any, panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PopulateSENTs', identifier: string, callback: fun(panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PopulateSENTs', identifier: Entity|Panel|table, callback: fun(self: any, panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PopulateSWEPs', identifier: string, callback: fun(panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PopulateSWEPs', identifier: Entity|Panel|table, callback: fun(self: any, panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PopulateToolMenu', identifier: string, callback: fun())
---@overload fun(eventName: 'PopulateToolMenu', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PopulateVehicles', identifier: string, callback: fun(panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PopulateVehicles', identifier: Entity|Panel|table, callback: fun(self: any, panel: Panel, tree: Panel, node: Panel))
---@overload fun(eventName: 'PostCleanupMap', identifier: string, callback: fun())
---@overload fun(eventName: 'PostCleanupMap', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PostDraw2DSkyBox', identifier: string, callback: fun())
---@overload fun(eventName: 'PostDraw2DSkyBox', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PostDrawEffects', identifier: string, callback: fun())
---@overload fun(eventName: 'PostDrawEffects', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PostDrawHUD', identifier: string, callback: fun())
---@overload fun(eventName: 'PostDrawHUD', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PostDrawOpaqueRenderables', identifier: string, callback: fun(depth: boolean, skybox: boolean, skybox3D: boolean))
---@overload fun(eventName: 'PostDrawOpaqueRenderables', identifier: Entity|Panel|table, callback: fun(self: any, depth: boolean, skybox: boolean, skybox3D: boolean))
---@overload fun(eventName: 'PostDrawPlayerHands', identifier: string, callback: fun(hands: Entity, viewModel: Entity, player: Player, weapon: Weapon))
---@overload fun(eventName: 'PostDrawPlayerHands', identifier: Entity|Panel|table, callback: fun(self: any, hands: Entity, viewModel: Entity, player: Player, weapon: Weapon))
---@overload fun(eventName: 'PostDrawSkyBox', identifier: string, callback: fun())
---@overload fun(eventName: 'PostDrawSkyBox', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PostDrawTranslucentRenderables', identifier: string, callback: fun(depth: boolean, skybox: boolean, skybox3D: boolean))
---@overload fun(eventName: 'PostDrawTranslucentRenderables', identifier: Entity|Panel|table, callback: fun(self: any, depth: boolean, skybox: boolean, skybox3D: boolean))
---@overload fun(eventName: 'PostDrawViewModel', identifier: string, callback: fun(viewModel: Entity, player: Player, weapon: Weapon))
---@overload fun(eventName: 'PostDrawViewModel', identifier: Entity|Panel|table, callback: fun(self: any, viewModel: Entity, player: Player, weapon: Weapon))
---@overload fun(eventName: 'PostEntityFireBullets', identifier: string, callback: fun(source: Entity, bullet: table))
---@overload fun(eventName: 'PostEntityFireBullets', identifier: Entity|Panel|table, callback: fun(self: any, source: Entity, bullet: table))
---@overload fun(eventName: 'PostEntityTakeDamage', identifier: string, callback: fun(target: Entity, damage: DamageInfo, applied: boolean))
---@overload fun(eventName: 'PostEntityTakeDamage', identifier: Entity|Panel|table, callback: fun(self: any, target: Entity, damage: DamageInfo, applied: boolean))
---@overload fun(eventName: 'PostGamemodeLoaded', identifier: string, callback: fun())
---@overload fun(eventName: 'PostGamemodeLoaded', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PostPlayerDraw', identifier: string, callback: fun(player: Player, flags: number))
---@overload fun(eventName: 'PostPlayerDraw', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, flags: number))
---@overload fun(eventName: 'PostRender', identifier: string, callback: fun())
---@overload fun(eventName: 'PostRender', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PreCleanupMap', identifier: string, callback: fun())
---@overload fun(eventName: 'PreCleanupMap', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PreDrawEffects', identifier: string, callback: fun())
---@overload fun(eventName: 'PreDrawEffects', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PreDrawHUD', identifier: string, callback: fun())
---@overload fun(eventName: 'PreDrawHUD', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PreDrawHalos', identifier: string, callback: fun())
---@overload fun(eventName: 'PreDrawHalos', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PreDrawOpaqueRenderables', identifier: string, callback: fun(depth: boolean, skybox: boolean, skybox3D: boolean))
---@overload fun(eventName: 'PreDrawOpaqueRenderables', identifier: Entity|Panel|table, callback: fun(self: any, depth: boolean, skybox: boolean, skybox3D: boolean))
---@overload fun(eventName: 'PreDrawPlayerHands', identifier: string, callback: fun(hands: Entity, viewModel: Entity, player: Player, weapon: Weapon))
---@overload fun(eventName: 'PreDrawPlayerHands', identifier: Entity|Panel|table, callback: fun(self: any, hands: Entity, viewModel: Entity, player: Player, weapon: Weapon))
---@overload fun(eventName: 'PreDrawSkyBox', identifier: string, callback: fun())
---@overload fun(eventName: 'PreDrawSkyBox', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PreDrawTranslucentRenderables', identifier: string, callback: fun(depth: boolean, skybox: boolean, skybox3D: boolean))
---@overload fun(eventName: 'PreDrawTranslucentRenderables', identifier: Entity|Panel|table, callback: fun(self: any, depth: boolean, skybox: boolean, skybox3D: boolean))
---@overload fun(eventName: 'PreDrawViewModel', identifier: string, callback: fun(viewModel: Entity, player: Player, weapon: Weapon))
---@overload fun(eventName: 'PreDrawViewModel', identifier: Entity|Panel|table, callback: fun(self: any, viewModel: Entity, player: Player, weapon: Weapon))
---@overload fun(eventName: 'PrePlayerDraw', identifier: string, callback: fun(player: Player, flags: number))
---@overload fun(eventName: 'PrePlayerDraw', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, flags: number))
---@overload fun(eventName: 'PreRender', identifier: string, callback: fun())
---@overload fun(eventName: 'PreRender', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'PreventScreenClicks', identifier: string, callback: fun(mouse: Vector, button: number, pressed: boolean))
---@overload fun(eventName: 'PreventScreenClicks', identifier: Entity|Panel|table, callback: fun(self: any, mouse: Vector, button: number, pressed: boolean))
---@overload fun(eventName: 'RenderScene', identifier: string, callback: fun(origin: Vector, angles: Angle, fov: number))
---@overload fun(eventName: 'RenderScene', identifier: Entity|Panel|table, callback: fun(self: any, origin: Vector, angles: Angle, fov: number))
---@overload fun(eventName: 'RenderScreenspaceEffects', identifier: string, callback: fun())
---@overload fun(eventName: 'RenderScreenspaceEffects', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'ScaleNPCDamage', identifier: string, callback: fun(npc: NPC, hitGroup: number, damage: DamageInfo))
---@overload fun(eventName: 'ScaleNPCDamage', identifier: Entity|Panel|table, callback: fun(self: any, npc: NPC, hitGroup: number, damage: DamageInfo))
---@overload fun(eventName: 'ScalePlayerDamage', identifier: string, callback: fun(player: Player, hitGroup: number, damage: DamageInfo))
---@overload fun(eventName: 'ScalePlayerDamage', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, hitGroup: number, damage: DamageInfo))
---@overload fun(eventName: 'ScoreboardHide', identifier: string, callback: fun())
---@overload fun(eventName: 'ScoreboardHide', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'ScoreboardShow', identifier: string, callback: fun())
---@overload fun(eventName: 'ScoreboardShow', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'SetupMove', identifier: string, callback: fun(player: Player, move: MoveData, command: CUserCmd))
---@overload fun(eventName: 'SetupMove', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, move: MoveData, command: CUserCmd))
---@overload fun(eventName: 'SetupPlayerVisibility', identifier: string, callback: fun(player: Player, viewEntity: Entity))
---@overload fun(eventName: 'SetupPlayerVisibility', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, viewEntity: Entity))
---@overload fun(eventName: 'SetupSkyboxFog', identifier: string, callback: fun(scale: number))
---@overload fun(eventName: 'SetupSkyboxFog', identifier: Entity|Panel|table, callback: fun(self: any, scale: number))
---@overload fun(eventName: 'SetupWorldFog', identifier: string, callback: fun())
---@overload fun(eventName: 'SetupWorldFog', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'ShouldCollide', identifier: string, callback: fun(first: Entity, second: Entity))
---@overload fun(eventName: 'ShouldCollide', identifier: Entity|Panel|table, callback: fun(self: any, first: Entity, second: Entity))
---@overload fun(eventName: 'ShouldDrawLocalPlayer', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'ShouldDrawLocalPlayer', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'ShowHelp', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'ShowHelp', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'ShowSpare1', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'ShowSpare1', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'ShowSpare2', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'ShowSpare2', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'ShowTeam', identifier: string, callback: fun(player: Player))
---@overload fun(eventName: 'ShowTeam', identifier: Entity|Panel|table, callback: fun(self: any, player: Player))
---@overload fun(eventName: 'ShutDown', identifier: string, callback: fun())
---@overload fun(eventName: 'ShutDown', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'SpawnMenuEnabled', identifier: string, callback: fun())
---@overload fun(eventName: 'SpawnMenuEnabled', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'SpawnMenuOpen', identifier: string, callback: fun())
---@overload fun(eventName: 'SpawnMenuOpen', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'StartChat', identifier: string, callback: fun(teamOnly: boolean))
---@overload fun(eventName: 'StartChat', identifier: Entity|Panel|table, callback: fun(self: any, teamOnly: boolean))
---@overload fun(eventName: 'StartCommand', identifier: string, callback: fun(player: Player, command: CUserCmd))
---@overload fun(eventName: 'StartCommand', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, command: CUserCmd))
---@overload fun(eventName: 'Think', identifier: string, callback: fun())
---@overload fun(eventName: 'Think', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'Tick', identifier: string, callback: fun())
---@overload fun(eventName: 'Tick', identifier: Entity|Panel|table, callback: fun(self: any))
---@overload fun(eventName: 'TranslateActivity', identifier: string, callback: fun(player: Player, activity: number))
---@overload fun(eventName: 'TranslateActivity', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, activity: number))
---@overload fun(eventName: 'UpdateAnimation', identifier: string, callback: fun(player: Player, velocity: Vector, maxSpeed: number))
---@overload fun(eventName: 'UpdateAnimation', identifier: Entity|Panel|table, callback: fun(self: any, player: Player, velocity: Vector, maxSpeed: number))
---@overload fun(eventName: 'VGUIMousePressed', identifier: string, callback: fun(panel: Panel, button: number))
---@overload fun(eventName: 'VGUIMousePressed', identifier: Entity|Panel|table, callback: fun(self: any, panel: Panel, button: number))
---@overload fun(eventName: 'WeaponEquip', identifier: string, callback: fun(weapon: Weapon, owner: Entity))
---@overload fun(eventName: 'WeaponEquip', identifier: Entity|Panel|table, callback: fun(self: any, weapon: Weapon, owner: Entity))
---@param eventName string
---@param identifier any
---@param callback function
function hook.Add(eventName, identifier, callback) end

---@param eventName string
---@param identifier any
function hook.Remove(eventName, identifier) end

---@return table<string, table<any, function>>
function hook.GetTable() end

---@overload fun(eventName: 'AcceptInput', entity: Entity, input: string, activator: Entity, caller: Entity, value: string): boolean?
---@overload fun(eventName: 'AddToolMenuCategories')
---@overload fun(eventName: 'AddToolMenuTabs')
---@overload fun(eventName: 'AdjustMouseSensitivity', sensitivity: number): number?
---@overload fun(eventName: 'AllowPlayerPickup', player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'CalcMainActivity', player: Player, velocity: Vector): (number?, number?)
---@overload fun(eventName: 'CalcView', player: Player, origin: Vector, angles: Angle, fov: number, nearPlane: number, farPlane: number): table?
---@overload fun(eventName: 'CalcViewModelView', weapon: Weapon, viewModel: Entity, oldPosition: Vector, oldAngles: Angle, position: Vector, angles: Angle): (Vector?, Angle?)
---@overload fun(eventName: 'CanDrive', player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'CanEditVariable', entity: Entity, player: Player, key: string, value: string, editor: table): boolean?
---@overload fun(eventName: 'CanExitVehicle', vehicle: Vehicle, player: Player): boolean?
---@overload fun(eventName: 'CanPlayerEnterVehicle', player: Player, vehicle: Vehicle, role: number): boolean?
---@overload fun(eventName: 'CanPlayerUnfreeze', player: Player, entity: Entity, physics: PhysObj): boolean?
---@overload fun(eventName: 'CanProperty', player: Player, property: string, entity: Entity): boolean?
---@overload fun(eventName: 'CanTool', player: Player, trace: table, toolName: string, tool?: table, button?: number): boolean?
---@overload fun(eventName: 'ChatText', playerIndex: number, name: string, text: string, kind: string): boolean?
---@overload fun(eventName: 'ChatTextChanged', text: string)
---@overload fun(eventName: 'CheckPassword', steamId64: string, address: string, serverPassword: string, password: string, name: string): (boolean?, string?)
---@overload fun(eventName: 'ContextMenuOpen'): boolean?
---@overload fun(eventName: 'CreateClientsideRagdoll', owner: Entity, ragdoll: Entity)
---@overload fun(eventName: 'CreateEntityRagdoll', owner: Entity, ragdoll: Entity)
---@overload fun(eventName: 'CreateMove', command: CUserCmd): boolean?
---@overload fun(eventName: 'DoAnimationEvent', player: Player, event: number, data: number): number?
---@overload fun(eventName: 'DoPlayerDeath', victim: Player, attacker: Entity, damage: DamageInfo)
---@overload fun(eventName: 'DrawDeathNotice', x: number, y: number)
---@overload fun(eventName: 'DrawOverlay')
---@overload fun(eventName: 'DrawPhysgunBeam', player: Player, weapon: Weapon, enabled: boolean, target: Entity, bone: number, position: Vector): boolean?
---@overload fun(eventName: 'EntityEmitSound', sound: table): boolean?
---@overload fun(eventName: 'EntityFireBullets', source: Entity, bullet: table): boolean?
---@overload fun(eventName: 'EntityKeyValue', entity: Entity, key: string, value: string): string?
---@overload fun(eventName: 'EntityNetworkedVarChanged', entity: Entity, key: string, oldValue: any, newValue: any)
---@overload fun(eventName: 'EntityRemoved', entity: Entity, fullUpdate?: boolean)
---@overload fun(eventName: 'EntityTakeDamage', target: Entity, damage: DamageInfo): boolean?
---@overload fun(eventName: 'FindUseEntity', player: Player, entity: Entity): Entity?
---@overload fun(eventName: 'FinishChat')
---@overload fun(eventName: 'FinishMove', player: Player, move: MoveData): boolean?
---@overload fun(eventName: 'GUIMousePressed', button: number, mouse: Vector)
---@overload fun(eventName: 'GUIMouseReleased', button: number, mouse: Vector)
---@overload fun(eventName: 'GetFallDamage', player: Player, speed: number): number?
---@overload fun(eventName: 'GetMotionBlurValues', horizontal: number, vertical: number, forward: number, rotation: number): (number?, number?, number?, number?)
---@overload fun(eventName: 'GravGunOnDropped', player: Player, entity: Entity)
---@overload fun(eventName: 'GravGunOnPickedUp', player: Player, entity: Entity)
---@overload fun(eventName: 'GravGunPickupAllowed', player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'GravGunPunt', player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'HUDAmmoPickedUp', ammo: string, amount: number)
---@overload fun(eventName: 'HUDDrawPickupHistory')
---@overload fun(eventName: 'HUDDrawScoreBoard')
---@overload fun(eventName: 'HUDDrawTargetID'): boolean?
---@overload fun(eventName: 'HUDItemPickedUp', item: string)
---@overload fun(eventName: 'HUDPaint')
---@overload fun(eventName: 'HUDPaintBackground')
---@overload fun(eventName: 'HUDShouldDraw', element: string): boolean?
---@overload fun(eventName: 'HUDWeaponPickedUp', weapon: Weapon)
---@overload fun(eventName: 'HandlePlayerDucking', player: Player, velocity: Vector): boolean?
---@overload fun(eventName: 'HandlePlayerJumping', player: Player, velocity: Vector): boolean?
---@overload fun(eventName: 'HandlePlayerSwimming', player: Player, velocity: Vector): boolean?
---@overload fun(eventName: 'InitPostEntity')
---@overload fun(eventName: 'Initialize')
---@overload fun(eventName: 'InputMouseApply', command: CUserCmd, x: number, y: number, angles: Angle): boolean?
---@overload fun(eventName: 'KeyPress', player: Player, key: number)
---@overload fun(eventName: 'KeyRelease', player: Player, key: number)
---@overload fun(eventName: 'Move', player: Player, move: MoveData): boolean?
---@overload fun(eventName: 'NeedsDepthPass'): boolean?
---@overload fun(eventName: 'NetworkEntityCreated', entity: Entity)
---@overload fun(eventName: 'NetworkIDValidated', name: string, steamId: string)
---@overload fun(eventName: 'NotifyShouldTransmit', entity: Entity, transmit: boolean)
---@overload fun(eventName: 'OnAchievementAchieved', player: Player, achievement: number)
---@overload fun(eventName: 'OnChatTab', text: string): string?
---@overload fun(eventName: 'OnContextMenuClose')
---@overload fun(eventName: 'OnContextMenuOpen')
---@overload fun(eventName: 'OnDamagedByExplosion', player: Player, damage: DamageInfo)
---@overload fun(eventName: 'OnEntityCreated', entity: Entity)
---@overload fun(eventName: 'OnGamemodeLoaded')
---@overload fun(eventName: 'OnNPCKilled', npc: NPC, attacker: Entity, inflictor: Entity)
---@overload fun(eventName: 'OnPauseMenuShow'): boolean?
---@overload fun(eventName: 'OnPhysgunFreeze', weapon: Weapon, physics: PhysObj, entity: Entity, player: Player): boolean?
---@overload fun(eventName: 'OnPhysgunReload', weapon: Weapon, player: Player): boolean?
---@overload fun(eventName: 'OnPlayerChangedTeam', player: Player, oldTeam: number, newTeam: number)
---@overload fun(eventName: 'OnPlayerChat', player: Player, text: string, teamOnly: boolean, dead: boolean): boolean?
---@overload fun(eventName: 'OnPlayerHitGround', player: Player, inWater: boolean, onFloater: boolean, speed: number): boolean?
---@overload fun(eventName: 'OnPlayerPhysicsDrop', player: Player, entity: Entity, thrown: boolean)
---@overload fun(eventName: 'OnPlayerPhysicsPickup', player: Player, entity: Entity)
---@overload fun(eventName: 'OnReloaded')
---@overload fun(eventName: 'OnScreenSizeChanged', oldWidth: number, oldHeight: number)
---@overload fun(eventName: 'OnSpawnMenuClose')
---@overload fun(eventName: 'OnSpawnMenuOpen')
---@overload fun(eventName: 'OnTextEntryGetFocus', panel: Panel)
---@overload fun(eventName: 'OnTextEntryLoseFocus', panel: Panel)
---@overload fun(eventName: 'PhysgunDrop', player: Player, entity: Entity)
---@overload fun(eventName: 'PhysgunPickup', player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'PlayerAmmoChanged', player: Player, ammoId: number, oldAmount: number, newAmount: number)
---@overload fun(eventName: 'PlayerAuthed', player: Player, steamId: string, uniqueId: string)
---@overload fun(eventName: 'PlayerBindPress', player: Player, bind: string, pressed: boolean, code?: number): boolean?
---@overload fun(eventName: 'PlayerButtonDown', player: Player, button: number)
---@overload fun(eventName: 'PlayerButtonUp', player: Player, button: number)
---@overload fun(eventName: 'PlayerCanHearPlayersVoice', listener: Player, speaker: Player): (boolean?, boolean?)
---@overload fun(eventName: 'PlayerCanJoinTeam', player: Player, teamId: number): boolean?
---@overload fun(eventName: 'PlayerCanPickupItem', player: Player, item: Entity): boolean?
---@overload fun(eventName: 'PlayerCanPickupWeapon', player: Player, weapon: Weapon): boolean?
---@overload fun(eventName: 'PlayerCanSeePlayersChat', text: string, teamOnly: boolean, listener: Player, speaker: Player): boolean?
---@overload fun(eventName: 'PlayerConnect', name: string, address: string)
---@overload fun(eventName: 'PlayerDeath', victim: Player, inflictor: Entity, attacker: Entity)
---@overload fun(eventName: 'PlayerDeathSound', player: Player): boolean?
---@overload fun(eventName: 'PlayerDeathThink', player: Player): boolean?
---@overload fun(eventName: 'PlayerDisconnected', player: Player)
---@overload fun(eventName: 'PlayerEndVoice', player: Player)
---@overload fun(eventName: 'PlayerEnteredVehicle', player: Player, vehicle: Vehicle, role: number)
---@overload fun(eventName: 'PlayerFootstep', player: Player, position: Vector, foot: number, sound: string, volume: number, filter?: any): boolean?
---@overload fun(eventName: 'PlayerGiveSWEP', player: Player, className: string, data: table): boolean?
---@overload fun(eventName: 'PlayerHurt', victim: Player, attacker: Entity, health: number, amount: number)
---@overload fun(eventName: 'PlayerInitialSpawn', player: Player, transition?: boolean)
---@overload fun(eventName: 'PlayerLeaveVehicle', player: Player, vehicle: Vehicle)
---@overload fun(eventName: 'PlayerLoadout', player: Player): boolean?
---@overload fun(eventName: 'PlayerNoClip', player: Player, enabled: boolean): boolean?
---@overload fun(eventName: 'PlayerPostThink', player: Player)
---@overload fun(eventName: 'PlayerRequestTeam', player: Player, teamId: number)
---@overload fun(eventName: 'PlayerSay', player: Player, text: string, teamOnly: boolean): string?
---@overload fun(eventName: 'PlayerSelectSpawn', player: Player, transition?: boolean): Entity?
---@overload fun(eventName: 'PlayerSetModel', player: Player)
---@overload fun(eventName: 'PlayerShouldTakeDamage', player: Player, attacker: Entity): boolean?
---@overload fun(eventName: 'PlayerSilentDeath', player: Player)
---@overload fun(eventName: 'PlayerSpawn', player: Player, transition?: boolean)
---@overload fun(eventName: 'PlayerSpawnAsSpectator', player: Player)
---@overload fun(eventName: 'PlayerSpawnEffect', player: Player, model: string): boolean?
---@overload fun(eventName: 'PlayerSpawnNPC', player: Player, npcType: string, weapon: string): boolean?
---@overload fun(eventName: 'PlayerSpawnProp', player: Player, model: string): boolean?
---@overload fun(eventName: 'PlayerSpawnRagdoll', player: Player, model: string): boolean?
---@overload fun(eventName: 'PlayerSpawnSENT', player: Player, className: string): boolean?
---@overload fun(eventName: 'PlayerSpawnSWEP', player: Player, className: string, data: table): boolean?
---@overload fun(eventName: 'PlayerSpawnVehicle', player: Player, model: string, name: string, data: table): boolean?
---@overload fun(eventName: 'PlayerSpawnedEffect', player: Player, model: string, effect: Entity)
---@overload fun(eventName: 'PlayerSpawnedNPC', player: Player, npc: NPC)
---@overload fun(eventName: 'PlayerSpawnedProp', player: Player, model: string, prop: Entity)
---@overload fun(eventName: 'PlayerSpawnedRagdoll', player: Player, model: string, ragdoll: Entity)
---@overload fun(eventName: 'PlayerSpawnedSENT', player: Player, entity: Entity)
---@overload fun(eventName: 'PlayerSpawnedSWEP', player: Player, weapon: Weapon)
---@overload fun(eventName: 'PlayerSpawnedVehicle', player: Player, vehicle: Vehicle)
---@overload fun(eventName: 'PlayerSpray', player: Player): boolean?
---@overload fun(eventName: 'PlayerStartVoice', player: Player): boolean?
---@overload fun(eventName: 'PlayerStepSoundTime', player: Player, stepType: number, walking: boolean): number?
---@overload fun(eventName: 'PlayerSwitchFlashlight', player: Player, enabled: boolean): boolean?
---@overload fun(eventName: 'PlayerSwitchWeapon', player: Player, previous: Weapon, nextWeapon: Weapon): boolean?
---@overload fun(eventName: 'PlayerTick', player: Player, move: MoveData)
---@overload fun(eventName: 'PlayerUse', player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'PopulateContent', panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PopulateNPCs', panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PopulatePostProcess', panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PopulateSENTs', panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PopulateSWEPs', panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PopulateToolMenu')
---@overload fun(eventName: 'PopulateVehicles', panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PostCleanupMap')
---@overload fun(eventName: 'PostDraw2DSkyBox')
---@overload fun(eventName: 'PostDrawEffects')
---@overload fun(eventName: 'PostDrawHUD')
---@overload fun(eventName: 'PostDrawOpaqueRenderables', depth: boolean, skybox: boolean, skybox3D: boolean)
---@overload fun(eventName: 'PostDrawPlayerHands', hands: Entity, viewModel: Entity, player: Player, weapon: Weapon)
---@overload fun(eventName: 'PostDrawSkyBox')
---@overload fun(eventName: 'PostDrawTranslucentRenderables', depth: boolean, skybox: boolean, skybox3D: boolean)
---@overload fun(eventName: 'PostDrawViewModel', viewModel: Entity, player: Player, weapon: Weapon)
---@overload fun(eventName: 'PostEntityFireBullets', source: Entity, bullet: table)
---@overload fun(eventName: 'PostEntityTakeDamage', target: Entity, damage: DamageInfo, applied: boolean)
---@overload fun(eventName: 'PostGamemodeLoaded')
---@overload fun(eventName: 'PostPlayerDraw', player: Player, flags: number)
---@overload fun(eventName: 'PostRender')
---@overload fun(eventName: 'PreCleanupMap')
---@overload fun(eventName: 'PreDrawEffects')
---@overload fun(eventName: 'PreDrawHUD')
---@overload fun(eventName: 'PreDrawHalos')
---@overload fun(eventName: 'PreDrawOpaqueRenderables', depth: boolean, skybox: boolean, skybox3D: boolean): boolean?
---@overload fun(eventName: 'PreDrawPlayerHands', hands: Entity, viewModel: Entity, player: Player, weapon: Weapon): boolean?
---@overload fun(eventName: 'PreDrawSkyBox'): boolean?
---@overload fun(eventName: 'PreDrawTranslucentRenderables', depth: boolean, skybox: boolean, skybox3D: boolean): boolean?
---@overload fun(eventName: 'PreDrawViewModel', viewModel: Entity, player: Player, weapon: Weapon): boolean?
---@overload fun(eventName: 'PrePlayerDraw', player: Player, flags: number): boolean?
---@overload fun(eventName: 'PreRender'): boolean?
---@overload fun(eventName: 'PreventScreenClicks', mouse: Vector, button: number, pressed: boolean): boolean?
---@overload fun(eventName: 'RenderScene', origin: Vector, angles: Angle, fov: number): boolean?
---@overload fun(eventName: 'RenderScreenspaceEffects')
---@overload fun(eventName: 'ScaleNPCDamage', npc: NPC, hitGroup: number, damage: DamageInfo)
---@overload fun(eventName: 'ScalePlayerDamage', player: Player, hitGroup: number, damage: DamageInfo)
---@overload fun(eventName: 'ScoreboardHide')
---@overload fun(eventName: 'ScoreboardShow'): boolean?
---@overload fun(eventName: 'SetupMove', player: Player, move: MoveData, command: CUserCmd)
---@overload fun(eventName: 'SetupPlayerVisibility', player: Player, viewEntity: Entity)
---@overload fun(eventName: 'SetupSkyboxFog', scale: number): boolean?
---@overload fun(eventName: 'SetupWorldFog'): boolean?
---@overload fun(eventName: 'ShouldCollide', first: Entity, second: Entity): boolean?
---@overload fun(eventName: 'ShouldDrawLocalPlayer', player: Player): boolean?
---@overload fun(eventName: 'ShowHelp', player: Player)
---@overload fun(eventName: 'ShowSpare1', player: Player)
---@overload fun(eventName: 'ShowSpare2', player: Player)
---@overload fun(eventName: 'ShowTeam', player: Player)
---@overload fun(eventName: 'ShutDown')
---@overload fun(eventName: 'SpawnMenuEnabled'): boolean?
---@overload fun(eventName: 'SpawnMenuOpen'): boolean?
---@overload fun(eventName: 'StartChat', teamOnly: boolean): boolean?
---@overload fun(eventName: 'StartCommand', player: Player, command: CUserCmd)
---@overload fun(eventName: 'Think')
---@overload fun(eventName: 'Tick')
---@overload fun(eventName: 'TranslateActivity', player: Player, activity: number): number?
---@overload fun(eventName: 'UpdateAnimation', player: Player, velocity: Vector, maxSpeed: number): boolean?
---@overload fun(eventName: 'VGUIMousePressed', panel: Panel, button: number)
---@overload fun(eventName: 'WeaponEquip', weapon: Weapon, owner: Entity)
---@param eventName string
---@param ... any
---@return any ...
function hook.Run(eventName, ...) end

---@overload fun(eventName: 'AcceptInput', gamemode: GM|table|nil, entity: Entity, input: string, activator: Entity, caller: Entity, value: string): boolean?
---@overload fun(eventName: 'AddToolMenuCategories', gamemode: GM|table|nil)
---@overload fun(eventName: 'AddToolMenuTabs', gamemode: GM|table|nil)
---@overload fun(eventName: 'AdjustMouseSensitivity', gamemode: GM|table|nil, sensitivity: number): number?
---@overload fun(eventName: 'AllowPlayerPickup', gamemode: GM|table|nil, player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'CalcMainActivity', gamemode: GM|table|nil, player: Player, velocity: Vector): (number?, number?)
---@overload fun(eventName: 'CalcView', gamemode: GM|table|nil, player: Player, origin: Vector, angles: Angle, fov: number, nearPlane: number, farPlane: number): table?
---@overload fun(eventName: 'CalcViewModelView', gamemode: GM|table|nil, weapon: Weapon, viewModel: Entity, oldPosition: Vector, oldAngles: Angle, position: Vector, angles: Angle): (Vector?, Angle?)
---@overload fun(eventName: 'CanDrive', gamemode: GM|table|nil, player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'CanEditVariable', gamemode: GM|table|nil, entity: Entity, player: Player, key: string, value: string, editor: table): boolean?
---@overload fun(eventName: 'CanExitVehicle', gamemode: GM|table|nil, vehicle: Vehicle, player: Player): boolean?
---@overload fun(eventName: 'CanPlayerEnterVehicle', gamemode: GM|table|nil, player: Player, vehicle: Vehicle, role: number): boolean?
---@overload fun(eventName: 'CanPlayerUnfreeze', gamemode: GM|table|nil, player: Player, entity: Entity, physics: PhysObj): boolean?
---@overload fun(eventName: 'CanProperty', gamemode: GM|table|nil, player: Player, property: string, entity: Entity): boolean?
---@overload fun(eventName: 'CanTool', gamemode: GM|table|nil, player: Player, trace: table, toolName: string, tool?: table, button?: number): boolean?
---@overload fun(eventName: 'ChatText', gamemode: GM|table|nil, playerIndex: number, name: string, text: string, kind: string): boolean?
---@overload fun(eventName: 'ChatTextChanged', gamemode: GM|table|nil, text: string)
---@overload fun(eventName: 'CheckPassword', gamemode: GM|table|nil, steamId64: string, address: string, serverPassword: string, password: string, name: string): (boolean?, string?)
---@overload fun(eventName: 'ContextMenuOpen', gamemode: GM|table|nil): boolean?
---@overload fun(eventName: 'CreateClientsideRagdoll', gamemode: GM|table|nil, owner: Entity, ragdoll: Entity)
---@overload fun(eventName: 'CreateEntityRagdoll', gamemode: GM|table|nil, owner: Entity, ragdoll: Entity)
---@overload fun(eventName: 'CreateMove', gamemode: GM|table|nil, command: CUserCmd): boolean?
---@overload fun(eventName: 'DoAnimationEvent', gamemode: GM|table|nil, player: Player, event: number, data: number): number?
---@overload fun(eventName: 'DoPlayerDeath', gamemode: GM|table|nil, victim: Player, attacker: Entity, damage: DamageInfo)
---@overload fun(eventName: 'DrawDeathNotice', gamemode: GM|table|nil, x: number, y: number)
---@overload fun(eventName: 'DrawOverlay', gamemode: GM|table|nil)
---@overload fun(eventName: 'DrawPhysgunBeam', gamemode: GM|table|nil, player: Player, weapon: Weapon, enabled: boolean, target: Entity, bone: number, position: Vector): boolean?
---@overload fun(eventName: 'EntityEmitSound', gamemode: GM|table|nil, sound: table): boolean?
---@overload fun(eventName: 'EntityFireBullets', gamemode: GM|table|nil, source: Entity, bullet: table): boolean?
---@overload fun(eventName: 'EntityKeyValue', gamemode: GM|table|nil, entity: Entity, key: string, value: string): string?
---@overload fun(eventName: 'EntityNetworkedVarChanged', gamemode: GM|table|nil, entity: Entity, key: string, oldValue: any, newValue: any)
---@overload fun(eventName: 'EntityRemoved', gamemode: GM|table|nil, entity: Entity, fullUpdate?: boolean)
---@overload fun(eventName: 'EntityTakeDamage', gamemode: GM|table|nil, target: Entity, damage: DamageInfo): boolean?
---@overload fun(eventName: 'FindUseEntity', gamemode: GM|table|nil, player: Player, entity: Entity): Entity?
---@overload fun(eventName: 'FinishChat', gamemode: GM|table|nil)
---@overload fun(eventName: 'FinishMove', gamemode: GM|table|nil, player: Player, move: MoveData): boolean?
---@overload fun(eventName: 'GUIMousePressed', gamemode: GM|table|nil, button: number, mouse: Vector)
---@overload fun(eventName: 'GUIMouseReleased', gamemode: GM|table|nil, button: number, mouse: Vector)
---@overload fun(eventName: 'GetFallDamage', gamemode: GM|table|nil, player: Player, speed: number): number?
---@overload fun(eventName: 'GetMotionBlurValues', gamemode: GM|table|nil, horizontal: number, vertical: number, forward: number, rotation: number): (number?, number?, number?, number?)
---@overload fun(eventName: 'GravGunOnDropped', gamemode: GM|table|nil, player: Player, entity: Entity)
---@overload fun(eventName: 'GravGunOnPickedUp', gamemode: GM|table|nil, player: Player, entity: Entity)
---@overload fun(eventName: 'GravGunPickupAllowed', gamemode: GM|table|nil, player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'GravGunPunt', gamemode: GM|table|nil, player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'HUDAmmoPickedUp', gamemode: GM|table|nil, ammo: string, amount: number)
---@overload fun(eventName: 'HUDDrawPickupHistory', gamemode: GM|table|nil)
---@overload fun(eventName: 'HUDDrawScoreBoard', gamemode: GM|table|nil)
---@overload fun(eventName: 'HUDDrawTargetID', gamemode: GM|table|nil): boolean?
---@overload fun(eventName: 'HUDItemPickedUp', gamemode: GM|table|nil, item: string)
---@overload fun(eventName: 'HUDPaint', gamemode: GM|table|nil)
---@overload fun(eventName: 'HUDPaintBackground', gamemode: GM|table|nil)
---@overload fun(eventName: 'HUDShouldDraw', gamemode: GM|table|nil, element: string): boolean?
---@overload fun(eventName: 'HUDWeaponPickedUp', gamemode: GM|table|nil, weapon: Weapon)
---@overload fun(eventName: 'HandlePlayerDucking', gamemode: GM|table|nil, player: Player, velocity: Vector): boolean?
---@overload fun(eventName: 'HandlePlayerJumping', gamemode: GM|table|nil, player: Player, velocity: Vector): boolean?
---@overload fun(eventName: 'HandlePlayerSwimming', gamemode: GM|table|nil, player: Player, velocity: Vector): boolean?
---@overload fun(eventName: 'InitPostEntity', gamemode: GM|table|nil)
---@overload fun(eventName: 'Initialize', gamemode: GM|table|nil)
---@overload fun(eventName: 'InputMouseApply', gamemode: GM|table|nil, command: CUserCmd, x: number, y: number, angles: Angle): boolean?
---@overload fun(eventName: 'KeyPress', gamemode: GM|table|nil, player: Player, key: number)
---@overload fun(eventName: 'KeyRelease', gamemode: GM|table|nil, player: Player, key: number)
---@overload fun(eventName: 'Move', gamemode: GM|table|nil, player: Player, move: MoveData): boolean?
---@overload fun(eventName: 'NeedsDepthPass', gamemode: GM|table|nil): boolean?
---@overload fun(eventName: 'NetworkEntityCreated', gamemode: GM|table|nil, entity: Entity)
---@overload fun(eventName: 'NetworkIDValidated', gamemode: GM|table|nil, name: string, steamId: string)
---@overload fun(eventName: 'NotifyShouldTransmit', gamemode: GM|table|nil, entity: Entity, transmit: boolean)
---@overload fun(eventName: 'OnAchievementAchieved', gamemode: GM|table|nil, player: Player, achievement: number)
---@overload fun(eventName: 'OnChatTab', gamemode: GM|table|nil, text: string): string?
---@overload fun(eventName: 'OnContextMenuClose', gamemode: GM|table|nil)
---@overload fun(eventName: 'OnContextMenuOpen', gamemode: GM|table|nil)
---@overload fun(eventName: 'OnDamagedByExplosion', gamemode: GM|table|nil, player: Player, damage: DamageInfo)
---@overload fun(eventName: 'OnEntityCreated', gamemode: GM|table|nil, entity: Entity)
---@overload fun(eventName: 'OnGamemodeLoaded', gamemode: GM|table|nil)
---@overload fun(eventName: 'OnNPCKilled', gamemode: GM|table|nil, npc: NPC, attacker: Entity, inflictor: Entity)
---@overload fun(eventName: 'OnPauseMenuShow', gamemode: GM|table|nil): boolean?
---@overload fun(eventName: 'OnPhysgunFreeze', gamemode: GM|table|nil, weapon: Weapon, physics: PhysObj, entity: Entity, player: Player): boolean?
---@overload fun(eventName: 'OnPhysgunReload', gamemode: GM|table|nil, weapon: Weapon, player: Player): boolean?
---@overload fun(eventName: 'OnPlayerChangedTeam', gamemode: GM|table|nil, player: Player, oldTeam: number, newTeam: number)
---@overload fun(eventName: 'OnPlayerChat', gamemode: GM|table|nil, player: Player, text: string, teamOnly: boolean, dead: boolean): boolean?
---@overload fun(eventName: 'OnPlayerHitGround', gamemode: GM|table|nil, player: Player, inWater: boolean, onFloater: boolean, speed: number): boolean?
---@overload fun(eventName: 'OnPlayerPhysicsDrop', gamemode: GM|table|nil, player: Player, entity: Entity, thrown: boolean)
---@overload fun(eventName: 'OnPlayerPhysicsPickup', gamemode: GM|table|nil, player: Player, entity: Entity)
---@overload fun(eventName: 'OnReloaded', gamemode: GM|table|nil)
---@overload fun(eventName: 'OnScreenSizeChanged', gamemode: GM|table|nil, oldWidth: number, oldHeight: number)
---@overload fun(eventName: 'OnSpawnMenuClose', gamemode: GM|table|nil)
---@overload fun(eventName: 'OnSpawnMenuOpen', gamemode: GM|table|nil)
---@overload fun(eventName: 'OnTextEntryGetFocus', gamemode: GM|table|nil, panel: Panel)
---@overload fun(eventName: 'OnTextEntryLoseFocus', gamemode: GM|table|nil, panel: Panel)
---@overload fun(eventName: 'PhysgunDrop', gamemode: GM|table|nil, player: Player, entity: Entity)
---@overload fun(eventName: 'PhysgunPickup', gamemode: GM|table|nil, player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'PlayerAmmoChanged', gamemode: GM|table|nil, player: Player, ammoId: number, oldAmount: number, newAmount: number)
---@overload fun(eventName: 'PlayerAuthed', gamemode: GM|table|nil, player: Player, steamId: string, uniqueId: string)
---@overload fun(eventName: 'PlayerBindPress', gamemode: GM|table|nil, player: Player, bind: string, pressed: boolean, code?: number): boolean?
---@overload fun(eventName: 'PlayerButtonDown', gamemode: GM|table|nil, player: Player, button: number)
---@overload fun(eventName: 'PlayerButtonUp', gamemode: GM|table|nil, player: Player, button: number)
---@overload fun(eventName: 'PlayerCanHearPlayersVoice', gamemode: GM|table|nil, listener: Player, speaker: Player): (boolean?, boolean?)
---@overload fun(eventName: 'PlayerCanJoinTeam', gamemode: GM|table|nil, player: Player, teamId: number): boolean?
---@overload fun(eventName: 'PlayerCanPickupItem', gamemode: GM|table|nil, player: Player, item: Entity): boolean?
---@overload fun(eventName: 'PlayerCanPickupWeapon', gamemode: GM|table|nil, player: Player, weapon: Weapon): boolean?
---@overload fun(eventName: 'PlayerCanSeePlayersChat', gamemode: GM|table|nil, text: string, teamOnly: boolean, listener: Player, speaker: Player): boolean?
---@overload fun(eventName: 'PlayerConnect', gamemode: GM|table|nil, name: string, address: string)
---@overload fun(eventName: 'PlayerDeath', gamemode: GM|table|nil, victim: Player, inflictor: Entity, attacker: Entity)
---@overload fun(eventName: 'PlayerDeathSound', gamemode: GM|table|nil, player: Player): boolean?
---@overload fun(eventName: 'PlayerDeathThink', gamemode: GM|table|nil, player: Player): boolean?
---@overload fun(eventName: 'PlayerDisconnected', gamemode: GM|table|nil, player: Player)
---@overload fun(eventName: 'PlayerEndVoice', gamemode: GM|table|nil, player: Player)
---@overload fun(eventName: 'PlayerEnteredVehicle', gamemode: GM|table|nil, player: Player, vehicle: Vehicle, role: number)
---@overload fun(eventName: 'PlayerFootstep', gamemode: GM|table|nil, player: Player, position: Vector, foot: number, sound: string, volume: number, filter?: any): boolean?
---@overload fun(eventName: 'PlayerGiveSWEP', gamemode: GM|table|nil, player: Player, className: string, data: table): boolean?
---@overload fun(eventName: 'PlayerHurt', gamemode: GM|table|nil, victim: Player, attacker: Entity, health: number, amount: number)
---@overload fun(eventName: 'PlayerInitialSpawn', gamemode: GM|table|nil, player: Player, transition?: boolean)
---@overload fun(eventName: 'PlayerLeaveVehicle', gamemode: GM|table|nil, player: Player, vehicle: Vehicle)
---@overload fun(eventName: 'PlayerLoadout', gamemode: GM|table|nil, player: Player): boolean?
---@overload fun(eventName: 'PlayerNoClip', gamemode: GM|table|nil, player: Player, enabled: boolean): boolean?
---@overload fun(eventName: 'PlayerPostThink', gamemode: GM|table|nil, player: Player)
---@overload fun(eventName: 'PlayerRequestTeam', gamemode: GM|table|nil, player: Player, teamId: number)
---@overload fun(eventName: 'PlayerSay', gamemode: GM|table|nil, player: Player, text: string, teamOnly: boolean): string?
---@overload fun(eventName: 'PlayerSelectSpawn', gamemode: GM|table|nil, player: Player, transition?: boolean): Entity?
---@overload fun(eventName: 'PlayerSetModel', gamemode: GM|table|nil, player: Player)
---@overload fun(eventName: 'PlayerShouldTakeDamage', gamemode: GM|table|nil, player: Player, attacker: Entity): boolean?
---@overload fun(eventName: 'PlayerSilentDeath', gamemode: GM|table|nil, player: Player)
---@overload fun(eventName: 'PlayerSpawn', gamemode: GM|table|nil, player: Player, transition?: boolean)
---@overload fun(eventName: 'PlayerSpawnAsSpectator', gamemode: GM|table|nil, player: Player)
---@overload fun(eventName: 'PlayerSpawnEffect', gamemode: GM|table|nil, player: Player, model: string): boolean?
---@overload fun(eventName: 'PlayerSpawnNPC', gamemode: GM|table|nil, player: Player, npcType: string, weapon: string): boolean?
---@overload fun(eventName: 'PlayerSpawnProp', gamemode: GM|table|nil, player: Player, model: string): boolean?
---@overload fun(eventName: 'PlayerSpawnRagdoll', gamemode: GM|table|nil, player: Player, model: string): boolean?
---@overload fun(eventName: 'PlayerSpawnSENT', gamemode: GM|table|nil, player: Player, className: string): boolean?
---@overload fun(eventName: 'PlayerSpawnSWEP', gamemode: GM|table|nil, player: Player, className: string, data: table): boolean?
---@overload fun(eventName: 'PlayerSpawnVehicle', gamemode: GM|table|nil, player: Player, model: string, name: string, data: table): boolean?
---@overload fun(eventName: 'PlayerSpawnedEffect', gamemode: GM|table|nil, player: Player, model: string, effect: Entity)
---@overload fun(eventName: 'PlayerSpawnedNPC', gamemode: GM|table|nil, player: Player, npc: NPC)
---@overload fun(eventName: 'PlayerSpawnedProp', gamemode: GM|table|nil, player: Player, model: string, prop: Entity)
---@overload fun(eventName: 'PlayerSpawnedRagdoll', gamemode: GM|table|nil, player: Player, model: string, ragdoll: Entity)
---@overload fun(eventName: 'PlayerSpawnedSENT', gamemode: GM|table|nil, player: Player, entity: Entity)
---@overload fun(eventName: 'PlayerSpawnedSWEP', gamemode: GM|table|nil, player: Player, weapon: Weapon)
---@overload fun(eventName: 'PlayerSpawnedVehicle', gamemode: GM|table|nil, player: Player, vehicle: Vehicle)
---@overload fun(eventName: 'PlayerSpray', gamemode: GM|table|nil, player: Player): boolean?
---@overload fun(eventName: 'PlayerStartVoice', gamemode: GM|table|nil, player: Player): boolean?
---@overload fun(eventName: 'PlayerStepSoundTime', gamemode: GM|table|nil, player: Player, stepType: number, walking: boolean): number?
---@overload fun(eventName: 'PlayerSwitchFlashlight', gamemode: GM|table|nil, player: Player, enabled: boolean): boolean?
---@overload fun(eventName: 'PlayerSwitchWeapon', gamemode: GM|table|nil, player: Player, previous: Weapon, nextWeapon: Weapon): boolean?
---@overload fun(eventName: 'PlayerTick', gamemode: GM|table|nil, player: Player, move: MoveData)
---@overload fun(eventName: 'PlayerUse', gamemode: GM|table|nil, player: Player, entity: Entity): boolean?
---@overload fun(eventName: 'PopulateContent', gamemode: GM|table|nil, panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PopulateNPCs', gamemode: GM|table|nil, panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PopulatePostProcess', gamemode: GM|table|nil, panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PopulateSENTs', gamemode: GM|table|nil, panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PopulateSWEPs', gamemode: GM|table|nil, panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PopulateToolMenu', gamemode: GM|table|nil)
---@overload fun(eventName: 'PopulateVehicles', gamemode: GM|table|nil, panel: Panel, tree: Panel, node: Panel)
---@overload fun(eventName: 'PostCleanupMap', gamemode: GM|table|nil)
---@overload fun(eventName: 'PostDraw2DSkyBox', gamemode: GM|table|nil)
---@overload fun(eventName: 'PostDrawEffects', gamemode: GM|table|nil)
---@overload fun(eventName: 'PostDrawHUD', gamemode: GM|table|nil)
---@overload fun(eventName: 'PostDrawOpaqueRenderables', gamemode: GM|table|nil, depth: boolean, skybox: boolean, skybox3D: boolean)
---@overload fun(eventName: 'PostDrawPlayerHands', gamemode: GM|table|nil, hands: Entity, viewModel: Entity, player: Player, weapon: Weapon)
---@overload fun(eventName: 'PostDrawSkyBox', gamemode: GM|table|nil)
---@overload fun(eventName: 'PostDrawTranslucentRenderables', gamemode: GM|table|nil, depth: boolean, skybox: boolean, skybox3D: boolean)
---@overload fun(eventName: 'PostDrawViewModel', gamemode: GM|table|nil, viewModel: Entity, player: Player, weapon: Weapon)
---@overload fun(eventName: 'PostEntityFireBullets', gamemode: GM|table|nil, source: Entity, bullet: table)
---@overload fun(eventName: 'PostEntityTakeDamage', gamemode: GM|table|nil, target: Entity, damage: DamageInfo, applied: boolean)
---@overload fun(eventName: 'PostGamemodeLoaded', gamemode: GM|table|nil)
---@overload fun(eventName: 'PostPlayerDraw', gamemode: GM|table|nil, player: Player, flags: number)
---@overload fun(eventName: 'PostRender', gamemode: GM|table|nil)
---@overload fun(eventName: 'PreCleanupMap', gamemode: GM|table|nil)
---@overload fun(eventName: 'PreDrawEffects', gamemode: GM|table|nil)
---@overload fun(eventName: 'PreDrawHUD', gamemode: GM|table|nil)
---@overload fun(eventName: 'PreDrawHalos', gamemode: GM|table|nil)
---@overload fun(eventName: 'PreDrawOpaqueRenderables', gamemode: GM|table|nil, depth: boolean, skybox: boolean, skybox3D: boolean): boolean?
---@overload fun(eventName: 'PreDrawPlayerHands', gamemode: GM|table|nil, hands: Entity, viewModel: Entity, player: Player, weapon: Weapon): boolean?
---@overload fun(eventName: 'PreDrawSkyBox', gamemode: GM|table|nil): boolean?
---@overload fun(eventName: 'PreDrawTranslucentRenderables', gamemode: GM|table|nil, depth: boolean, skybox: boolean, skybox3D: boolean): boolean?
---@overload fun(eventName: 'PreDrawViewModel', gamemode: GM|table|nil, viewModel: Entity, player: Player, weapon: Weapon): boolean?
---@overload fun(eventName: 'PrePlayerDraw', gamemode: GM|table|nil, player: Player, flags: number): boolean?
---@overload fun(eventName: 'PreRender', gamemode: GM|table|nil): boolean?
---@overload fun(eventName: 'PreventScreenClicks', gamemode: GM|table|nil, mouse: Vector, button: number, pressed: boolean): boolean?
---@overload fun(eventName: 'RenderScene', gamemode: GM|table|nil, origin: Vector, angles: Angle, fov: number): boolean?
---@overload fun(eventName: 'RenderScreenspaceEffects', gamemode: GM|table|nil)
---@overload fun(eventName: 'ScaleNPCDamage', gamemode: GM|table|nil, npc: NPC, hitGroup: number, damage: DamageInfo)
---@overload fun(eventName: 'ScalePlayerDamage', gamemode: GM|table|nil, player: Player, hitGroup: number, damage: DamageInfo)
---@overload fun(eventName: 'ScoreboardHide', gamemode: GM|table|nil)
---@overload fun(eventName: 'ScoreboardShow', gamemode: GM|table|nil): boolean?
---@overload fun(eventName: 'SetupMove', gamemode: GM|table|nil, player: Player, move: MoveData, command: CUserCmd)
---@overload fun(eventName: 'SetupPlayerVisibility', gamemode: GM|table|nil, player: Player, viewEntity: Entity)
---@overload fun(eventName: 'SetupSkyboxFog', gamemode: GM|table|nil, scale: number): boolean?
---@overload fun(eventName: 'SetupWorldFog', gamemode: GM|table|nil): boolean?
---@overload fun(eventName: 'ShouldCollide', gamemode: GM|table|nil, first: Entity, second: Entity): boolean?
---@overload fun(eventName: 'ShouldDrawLocalPlayer', gamemode: GM|table|nil, player: Player): boolean?
---@overload fun(eventName: 'ShowHelp', gamemode: GM|table|nil, player: Player)
---@overload fun(eventName: 'ShowSpare1', gamemode: GM|table|nil, player: Player)
---@overload fun(eventName: 'ShowSpare2', gamemode: GM|table|nil, player: Player)
---@overload fun(eventName: 'ShowTeam', gamemode: GM|table|nil, player: Player)
---@overload fun(eventName: 'ShutDown', gamemode: GM|table|nil)
---@overload fun(eventName: 'SpawnMenuEnabled', gamemode: GM|table|nil): boolean?
---@overload fun(eventName: 'SpawnMenuOpen', gamemode: GM|table|nil): boolean?
---@overload fun(eventName: 'StartChat', gamemode: GM|table|nil, teamOnly: boolean): boolean?
---@overload fun(eventName: 'StartCommand', gamemode: GM|table|nil, player: Player, command: CUserCmd)
---@overload fun(eventName: 'Think', gamemode: GM|table|nil)
---@overload fun(eventName: 'Tick', gamemode: GM|table|nil)
---@overload fun(eventName: 'TranslateActivity', gamemode: GM|table|nil, player: Player, activity: number): number?
---@overload fun(eventName: 'UpdateAnimation', gamemode: GM|table|nil, player: Player, velocity: Vector, maxSpeed: number): boolean?
---@overload fun(eventName: 'VGUIMousePressed', gamemode: GM|table|nil, panel: Panel, button: number)
---@overload fun(eventName: 'WeaponEquip', gamemode: GM|table|nil, weapon: Weapon, owner: Entity)
---@param eventName string
---@param gamemode GM|table|nil
---@param ... any
---@return any ...
function hook.Call(eventName, gamemode, ...) end
