---@meta

---@param transactionId number
---@return boolean
function NetworkShopEndService(transactionId) end

---@param itemHash string|Hash
---@param categoryHash string|Hash
---@param p2 boolean
---@return number
function NetworkShopGetPrice(itemHash, categoryHash, p2) end

---@return boolean
function NetworkShopGetTransactionsDisabled() end

---@param charSlot number
---@return boolean
function NetworkShopGetTransactionsEnabledForCharacter(charSlot) end

---@param name string
---@return boolean
function NetworkShopIsItemUnlocked(name) end

---@param hash string|Hash
---@return boolean
function NetworkShopIsItemUnlockedHash(hash) end

---@param charSlot number
---@return boolean
function NetworkShopSessionApplyReceivedData(charSlot) end

---@param p0 number
---@return boolean
function NetworkShopSetTelemetryNonceSeed(p0) end

---@param charSlot number
---@return boolean
function NetworkShopStartSession(charSlot) end

---@param transactionId number
---@return boolean
function NetworkShopTerminateService(transactionId) end

---@return boolean
function NetworkShouldShowConnectivityTroubleshooting() end

---@param networkHandle number
function NetworkShowProfileUi(networkHandle) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentAmmoDrop(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function NetworkSpentArcadeGame(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function NetworkSpentArcadeGeneric(p0, p1, p2, p3, p4) end

---@param amount number
---@param p1 number
---@param p2 boolean
---@param p3 boolean
function NetworkSpentArenaJoinSpectator(amount, p1, p2, p3) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentArenaPremium(amount, p1, p2) end

---@param amount number
---@param p1 number
---@param p2 boolean
---@param p3 boolean
function NetworkSpentArenaSpectatorBox(amount, p1, p2, p3) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentArrestBail(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function NetworkSpentAutoshopModifications(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentAutoshopPropertyUtilityFee(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function NetworkSpentBaService(p0, p1, p2, p3, p4) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentBallisticEquipment(amount, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentBankInterest(p0, p1, p2) end

---@param p0 number
function NetworkSpentBeachPartyGeneric(p0) end

---@param amount number
---@param p1 number
---@param matchId string
---@param p3 boolean
---@param p4 boolean
function NetworkSpentBetting(amount, p1, matchId, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentBikeShopModify(p0, p1, p2, p3) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentBoatPickup(p0, p1, p2) end

---@return boolean
function NetworkSpentBoss() end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentBounty(p0, p1, p2) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentBountyHunterMission(amount, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentBullShark(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentBusiness(p0, p1, p2, p3) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
---@param p3 string
function NetworkSpentBuyArena(amount, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentBuyAutoshop(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentBuyBase(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentBuyBunker(p0, p1, p2, p3) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
---@param data? number
---@return number
function NetworkSpentBuyCasino(amount, p1, p2, data) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentBuyOfftheradar(p0, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentBuyPassiveMode(p0, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentBuyRevealPlayers(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentBuyTiltrotor(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentBuyTruck(p0, p1, p2, p3) end

---@param p0 number
---@param p2 boolean
---@param p3 boolean
---@return number
function NetworkSpentBuyWantedlevel(p0, p2, p3) end

---@param p0 number
---@param p2 boolean
---@param p3 boolean
---@return number
function NetworkSpentCallPlayer(p0, p2, p3) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
---@param p3 number
function NetworkSpentCarclub(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function NetworkSpentCarclubMembership(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentCarclubTakeover(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function NetworkSpentCargoSourcing(p0, p1, p2, p3, p4, p5) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 boolean
---@param p4 boolean
function NetworkSpentCarwash(p0, p1, p2, p3, p4) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentCashDrop(amount, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
function NetworkSpentCasinoClubGeneric(p0, p1, p2, p3, p4, p5, p6, p7, p8) end

---@param amount number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function NetworkSpentCasinoGeneric(amount, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
---@param p10 number
function NetworkSpentCasinoHeist(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9, p10) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentCasinoHeistSkipMission(p0, p1, p2, p3) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
---@param p3 number
function NetworkSpentCasinoMembership(amount, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 boolean
---@param p3 boolean
function NetworkSpentCinema(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentEmployAssassins(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 boolean
function NetworkSpentFromBank(p0, p1, p2, p3) end

---@param bank number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentFromRockstar(bank, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentGangopsCannon(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentGangopsStartMission(p0, p1, p2, p3) end

---@param _type number
---@param amount number
---@param p2 boolean
---@param p3 boolean
function NetworkSpentGangopsStartStrand(_type, amount, p2, p3) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentGangopsTripSkip(amount, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentGunrunningContactService(p0, p1, p2, p3) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentHangarStaffCharges(amount, p1, p2) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentHangarUtilityCharges(amount, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentHeliPickup(p0, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentHireMercenary(p0, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentHireMugger(p0, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentHoldups(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentImAbility(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
function NetworkSpentImportExportRepair(p0, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 number
---@param p3 boolean
function NetworkSpentInStripclub(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentIslandHeist(p0, p1, p2, p3) end

---@param amount number
---@param matchId string
---@param p2 boolean
---@param p3 boolean
function NetworkSpentJobSkip(amount, matchId, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentJukebox(p0, p1, p2, p3) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentMakeItRain(amount, p1, p2) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentMoveYacht(amount, p1, p2) end

---@param amount number
---@param p1 number
---@param p2 boolean
---@param p3 boolean
function NetworkSpentNightclubBarDrink(amount, p1, p2, p3) end

---@param player Player
---@param amount number
---@param p1 number
---@param p2 boolean
---@param p3 boolean
function NetworkSpentNightclubEntryFee(player, amount, p1, p2, p3) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentNoCops(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentOrderBodyguardVehicle(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentOrderWarehouseVehicle(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentPaServiceDancer(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentPaServiceHeliPickup(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
function NetworkSpentPayBoss(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param amount number
function NetworkSpentPayGoon(p0, p1, amount) end

---@param amount number
---@param vehicleModel string|Hash
---@param notBankrupt boolean
---@param hasTheMoney boolean
---@return number
function NetworkSpentPayVehicleInsurancePremium(amount, vehicleModel, notBankrupt, hasTheMoney) end

---@param p0 number
---@param p1 number
---@param p2 boolean
---@param p3 boolean
function NetworkSpentPlayerHealthcare(p0, p1, p2, p3) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentProstitutes(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentPurchaseHangar(p0, p1, p2, p3) end

---@param amount number
---@param data number
---@param p2 boolean
---@param p3 boolean
function NetworkSpentPurchaseWarehouse(amount, data, p2, p3) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentRdrhatchetBonus(amount, p1, p2) end

---@param amount number
---@param p1 number
---@param p2 boolean
---@param p3 boolean
function NetworkSpentRehireDj(amount, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
function NetworkSpentRenameOrganization(p0, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentRequestHeist(p0, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentRequestJob(p0, p1, p2) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentRobbedByMugger(amount, p1, p2) end

---@param p0 boolean
function NetworkSpentSalesDisplay(p0) end

---@param amount number
---@param p1 number
---@param p2 boolean
---@param p3 boolean
function NetworkSpentSpinTheWheelPayment(amount, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
function NetworkSpentSubmarine(p0, p1, p2, p3, p4, p5) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentTaxi(amount, p1, p2) end

---@param p0 number
---@param p1 boolean
---@param p2 boolean
function NetworkSpentTelescope(p0, p1, p2) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
---@param p3 string
function NetworkSpentUpgradeArena(amount, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentUpgradeAutoshop(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentUpgradeBase(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentUpgradeBunker(p0, p1, p2, p3) end

---@param amount number
---@param p1 boolean
---@param p2 boolean
---@param data? number
---@return number
function NetworkSpentUpgradeCasino(amount, p1, p2, data) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentUpgradeHangar(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentUpgradeSub(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentUpgradeTiltrotor(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
function NetworkSpentUpgradeTruck(p0, p1, p2, p3) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
---@param p5 number
---@param p6 number
---@param p7 number
---@param p8 number
---@param p9 number
function NetworkSpentVehicleExportMods(p0, p1, p2, p3, p4, p5, p6, p7, p8, p9) end

---@param p0 number
---@param p1 number
---@param p2 number
---@param p3 number
---@param p4 number
function NetworkSpentVehicleRequested(p0, p1, p2, p3, p4) end

---@param p0 number
---@param p1 number
---@param p2 number
function NetworkSpentVipUtilityCharges(p0, p1, p2) end

---@param p0 number
---@param p1 number
---@param amount number
function NetworkSpentWager(p0, p1, amount) end

---@param player Player
---@param x number
---@param y number
---@param z number
---@param radius number
---@param p5 number
---@param p6 number
---@param p7 number
---@param flags number
---@return boolean
function NetworkStartRespawnSearchForPlayer(player, x, y, z, radius, p5, p6, p7, flags) end

---@param player Player
---@param x1 number
---@param y1 number
---@param z1 number
---@param x2 number
---@param y2 number
---@param z2 number
---@param width number
---@param p8 number
---@param p9 number
---@param p10 number
---@param flags number
---@return boolean
function NetworkStartRespawnSearchInAngledAreaForPlayer(player, x1, y1, z1, x2, y2, z2, width, p8, p9, p10, flags) end

function NetworkStartSoloTutorialSession() end

---@param netScene number
function NetworkStartSynchronisedScene(netScene) end

---@param netHandle number
---@return number
function NetworkStartUserContentPermissionsCheck(netHandle) end

function NetworkStopLoadScene() end

---@param netScene number
function NetworkStopSynchronisedScene(netScene) end

---@param toggle boolean
function NetworkSuppressInvite(toggle) end

---@param charSlot number
---@param amount number
---@return boolean
function NetworkTransferBankToWallet(charSlot, amount) end

---@param charSlot number
---@param amount number
---@return boolean
function NetworkTransferWalletToBank(charSlot, amount) end

---@param hash string|Hash
---@param p1 number
---@param p2 number
---@param state number
---@param p4 number
function NetworkTransitionTrack(hash, p1, p2, state, p4) end
