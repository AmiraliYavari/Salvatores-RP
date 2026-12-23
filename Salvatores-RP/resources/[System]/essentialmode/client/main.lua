Citizen.CreateThread(function()
	while true do
		Citizen.Wait(0)
		if NetworkIsSessionStarted() then
			TriggerServerEvent('esx:onPlayerJoined')
			return
		end
	end
end)

local oldPos
Citizen.CreateThread(function()
	while true do
		Citizen.Wait(5000)
		local pos = GetEntityCoords(PlayerPedId())
		local heading = GetEntityHeading(PlayerPedId())
		if (oldPos ~= pos) then
			TriggerServerEvent('updatePositions', pos.x, pos.y, pos.z, heading)
			oldPos = pos
		end
	end
end)

function DBSave()
	ESX.TriggerServerEvent('sl:saveme')
	Citizen.SetTimeout(5 * 1000 * 60, DBSave)
end
Citizen.SetTimeout(5 * 1000 * 60, DBSave)

function SetVehicleMaxMods(vehicle)
	local props = {}
	props = {
		modEngine       = 3,
		modBrakes       = 2,
		windowTint      = 1,
		modArmor        = 4,
		modTransmission = 2,
		modSuspension   = -1,
		modTurbo        = true,
	}
	ESX.Game.SetVehicleProperties(vehicle, props)
end

local myDecorators = {}
RegisterNetEvent("es:setPlayerDecorator")
AddEventHandler("es:setPlayerDecorator", function(key, value, doNow)
	myDecorators[key] = value
	DecorRegister(key, 3)
	if (doNow) then
		DecorSetInt(PlayerPedId(), key, value)
	end
end)

local firstSpawn = true
AddEventHandler("playerSpawned", function()
	while not ESX.PlayerLoaded do
		Citizen.Wait(1)
	end
	local playerPed = PlayerPedId()
	if firstSpawn then
		SetEntityCoords(playerPed, ESX.PlayerData.lastPosition.x, ESX.PlayerData.lastPosition.y, ESX.PlayerData.lastPosition.z - 1.0)
		TriggerEvent('es_admin:freezePlayer', true)
		SetTimeout(10000, function()
			TriggerEvent('es_admin:freezePlayer', false)
		end)
		TriggerEvent('s_loading:teleported')
	end
	firstSpawn = false
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	if ESX ~= nil then
		ESX.PlayerLoaded = true
		ESX.PlayerData   = xPlayer
		ClearPlayerWantedLevel(PlayerId())
		SetMaxWantedLevel(0)
		if xPlayer.ncz then
			TriggerEvent('es:ncz', true)
		end
	end
end)

RegisterNetEvent('ChangeCarPlate')
AddEventHandler('ChangeCarPlate', function(newPlate)
	newPlate = ESX.Math.Trim(newPlate)
	local entity = ESX.Game.GetVehicleInDirection(Config.TargetDistance)
	if entity == 0 then
		entity = GetVehiclePedIsIn(PlayerPedId(), false)
	end
	if entity == 0 then
		return
	end
	local vehicleProps = ESX.Game.GetVehicleProperties(entity)
	local oldPlate = vehicleProps.plate
	vehicleProps.plate = newPlate
	SetVehicleNumberPlateText(entity, newPlate)
	TriggerServerEvent('esx_vehicleshop:ChangeVehiclePlate', vehicleProps, oldPlate)
	TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)), newPlate)
end)

RegisterNetEvent('addGangCar')
AddEventHandler('addGangCar', function(newOwner, plate)
	local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
	local vehClass = GetVehicleClass(vehicle)
	local newPlate
	local type
	if plate then
		newPlate = plate
	else
		newPlate = exports["s_vehicleshop"]:GeneratePlate()
	end
	if vehClass == 14 then
		type = 'boat'
	elseif vehClass == 15 or vehClass == 16 then
		type = 'aircraft'
	else
		type = 'car'
	end
	local vehicleProps = ESX.Game.GetVehicleProperties(vehicle)
	vehicleProps.plate = newPlate
	SetVehicleNumberPlateText(vehicle, newPlate)
	TriggerServerEvent('esx_vehicleshop:setVehicleGang', vehicleProps, newOwner, type)
	TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
		GetVehicleNumberPlateText(vehicle))
end)


RegisterNetEvent('addDonationCar')
AddEventHandler('addDonationCar', function(newOwner, plate)
	local vehicle = GetVehiclePedIsIn(PlayerPedId(), false)
	local vehClass = GetVehicleClass(vehicle)
	local newPlate
	local type
	if plate then
		newPlate = plate
	else
		newPlate = exports["s_vehicleshop"]:GeneratePlate()
	end
	if vehClass == 14 then
		type = 'boat'
	elseif vehClass == 15 or vehClass == 16 then
		type = 'aircraft'
	else
		type = 'car'
	end
	local vehicleProps = ESX.Game.GetVehicleProperties(vehicle)
	vehicleProps.plate = newPlate
	SetVehicleNumberPlateText(vehicle, newPlate)
	TriggerServerEvent('esx_vehicleshop:AdminSetVehicleOwnedPlayerId', newOwner, vehicleProps, type)
	TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
		GetVehicleNumberPlateText(vehicle))
end)

RegisterNetEvent('es_admin:heal')
AddEventHandler('es_admin:heal', function()
	ESX.SetEntityHealth(PlayerPedId(), 200)
end)

RegisterNetEvent('es_admin:kill')
AddEventHandler('es_admin:kill', function()
	ESX.SetEntityHealth(PlayerPedId(), 0)
end)

RegisterNetEvent("es_admin:armor")
AddEventHandler("es_admin:armor", function(armor)
	SetPedArmour(PlayerPedId(), armor)
end)

RegisterNetEvent('es_admin:slap')
AddEventHandler('es_admin:slap', function()
	ApplyForceToEntity(PlayerPedId(), 0, 10.0, 0.0, 0.0, 0.0, 0.0, 0.0, 1, false, true, false, false)
end)

RegisterNetEvent('es_admin:teleportUser')
AddEventHandler('es_admin:teleportUser', function(x, y, z)
	SetEntityCoords(PlayerPedId(), x, y, z)
end)

RegisterNetEvent('es_admin:freezePlayer')
AddEventHandler("es_admin:freezePlayer", function(state)
	local player = PlayerId()
	local ped = PlayerPedId()

	if not state then
		if not IsEntityVisible(ped) then
			SetEntityVisible(ped, true)
		end
		if not IsPedInAnyVehicle(ped) then
			SetEntityCollision(ped, true)
		end
		FreezeEntityPosition(ped, false)
		SetPlayerInvincible(player, false)
	else
		SetEntityCollision(ped, false)
		FreezeEntityPosition(ped, true)
		SetPlayerInvincible(player, true)
		if not IsPedFatallyInjured(ped) then
			ClearPedTasksImmediately(ped)
		end
	end
end)

RegisterNetEvent('es_admin:repair')
AddEventHandler('es_admin:repair', function()
	local PlayerPed = PlayerPedId()
	local Vehicle   = ESX.Game.GetVehicleInDirection(Config.TargetDistance)

	if IsPedInAnyVehicle(PlayerPed, true) then
		Vehicle = GetVehiclePedIsIn(PlayerPed, false)
	end
	local Driver = GetPedInVehicleSeat(Vehicle, -1)
	if PlayerPed == Driver then
		ESX.SetVehicleFixed(Vehicle)
		SetVehicleDirtLevel(Vehicle, 0.0)
	end
end)

RegisterNetEvent('es_admin:flip')
AddEventHandler('es_admin:flip', function()
	local PlayerPed = PlayerPedId()
	local Vehicle   = ESX.Game.GetVehicleInDirection(Config.TargetDistance)

	if IsPedInAnyVehicle(PlayerPed, true) then
		Vehicle = GetVehiclePedIsIn(PlayerPed, false)
	end
	local Driver = GetPedInVehicleSeat(Vehicle, -1)

	if PlayerPed == Driver then
		SetVehicleOnGroundProperly(Vehicle)
	end
end)

local activencz = false
RegisterNetEvent('es:ncz')
AddEventHandler('es:ncz', function(active)
	activencz = active
	if activencz then
		Citizen.CreateThread(function()
			while activencz do
				Wait(0)
				DisableControlAction(0, 45, true)
				DisableControlAction(0, 24, true) -- Attack
				DisableControlAction(0, 257, true) -- Attack 2
				DisableControlAction(0, 25, true) -- Right click
				DisableControlAction(0, 47, true) -- Disable weapon
				DisableControlAction(0, 264, true) -- Disable melee
				DisableControlAction(0, 257, true) -- Disable melee
				DisableControlAction(0, 140, true) -- Disable melee
				DisableControlAction(0, 141, true) -- Disable melee
				DisableControlAction(0, 142, true) -- Disable melee
				DisableControlAction(0, 143, true) -- Disable melee
				DisableControlAction(0, 263, true) -- Melee Attack 1
			end
		end)
	end
end)

RegisterNetEvent('freezePlayer')
AddEventHandler('freezePlayer', function(status, time, text)
	local playerPed = PlayerPedId()
	if status then
		FreezeEntityPosition(playerPed, true)
		exports['s_progress']:muestra(time, text)
	else
		FreezeEntityPosition(playerPed, false)
	end
end)

RegisterNetEvent('moneyUpdate')
AddEventHandler('moneyUpdate', function(m)
	ESX.PlayerData.money = m
end)

RegisterNetEvent('bankUpdate')
AddEventHandler('bankUpdate', function(m)
	ESX.PlayerData.bank = m
end)

RegisterNetEvent('esx:newName')
AddEventHandler('esx:newName', function(f, l)
	ESX.PlayerData.firstName = f
	ESX.PlayerData.lastName = l
	ESX.PlayerData.fullname = f .. ' ' .. l
end)

RegisterNetEvent('esx:updateInventory')
AddEventHandler('esx:updateInventory', function(Inventory)
	ESX.PlayerData.inventory = Inventory
end)

RegisterNetEvent('esx:addInventoryItem')
AddEventHandler('esx:addInventoryItem', function(item, count)
	if item then
		ESX.UI.ShowInventoryItemNotification(true, item, count)
	end
end)

RegisterNetEvent('esx:removeInventoryItem')
AddEventHandler('esx:removeInventoryItem', function(item, count)
	if item then
		ESX.UI.ShowInventoryItemNotification(false, item, count)
	end
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
	ESX.PlayerData.job = job
end)

RegisterNetEvent('esx:setGang')
AddEventHandler('esx:setGang', function(gang)
	ESX.PlayerData.gang = gang
end)

RegisterNetEvent('esx:teleport')
AddEventHandler('esx:teleport', function(pos)
	pos.x = pos.x + 0.0
	pos.y = pos.y + 0.0
	pos.z = pos.z + 0.0
	RequestCollisionAtCoord(pos.x, pos.y, pos.z)
	while not HasCollisionLoadedAroundEntity(PlayerPedId()) do
		RequestCollisionAtCoord(pos.x, pos.y, pos.z)
		Citizen.Wait(1)
	end
	SetEntityCoords(PlayerPedId(), pos.x, pos.y, pos.z)
	if pos.w then SetEntityHeading(PlayerPedId(), pos.w) end
end)

RegisterNetEvent('esx:loadIPL')
AddEventHandler('esx:loadIPL', function(name)
	Citizen.CreateThread(function()
		LoadMpDlcMaps()
		EnableMpDlcMaps(true)
		RequestIpl(name)
	end)
end)

RegisterNetEvent('esx:unloadIPL')
AddEventHandler('esx:unloadIPL', function(name)
	Citizen.CreateThread(function()
		RemoveIpl(name)
	end)
end)

RegisterNetEvent('esx:playAnim')
AddEventHandler('esx:playAnim', function(dict, anim)
	Citizen.CreateThread(function()
		local playerPed = PlayerPedId()
		RequestAnimDict(dict)
		while not HasAnimDictLoaded(dict) do
			Citizen.Wait(1)
		end
		TaskPlayAnim(playerPed, dict, anim, 1.0, -1.0, 20000, 0, 1, true, true, true)
	end)
end)

RegisterNetEvent('esx:playEmote')
AddEventHandler('esx:playEmote', function(emote)
	Citizen.CreateThread(function()
		local playerPed = PlayerPedId()
		TaskStartScenarioInPlace(playerPed, emote, 0, false);
		Citizen.Wait(20000)
		ClearPedTasks(playerPed)
	end)
end)

RegisterNetEvent('esx:spawnVehicle')
AddEventHandler('esx:spawnVehicle', function(model)
	local playerPed = PlayerPedId()
	local coords    = GetEntityCoords(playerPed)
	ESX.Game.SpawnVehicle(model, coords, 90.0, function(vehicle)
		TaskWarpPedIntoVehicle(playerPed, vehicle, -1)
		TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)), GetVehicleNumberPlateText(vehicle))
	end)
end)

RegisterNetEvent('es:spawnMaxVehicle')
AddEventHandler('es:spawnMaxVehicle', function(model)
	local playerPed = PlayerPedId()
	local coords    = GetEntityCoords(playerPed)
	ESX.Game.SpawnVehicle(model, coords, 90.0, function(vehicle)
		TaskWarpPedIntoVehicle(playerPed, vehicle, -1)
		SetVehicleMaxMods(vehicle)
		TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)), GetVehicleNumberPlateText(vehicle))
	end)
end)

-- RegisterNetEvent('esx:spawnObject')
-- AddEventHandler('esx:spawnObject', function(model)
-- 	local playerPed = PlayerPedId()
-- 	local coords    = GetEntityCoords(playerPed)
-- 	local forward   = GetEntityForwardVector(playerPed)
-- 	local x, y, z   = table.unpack(coords + forward * 1.0)
-- 	ESX.Game.SpawnObject(model, {
-- 		x = x,
-- 		y = y,
-- 		z = z
-- 	}, function(obj)
-- 		SetEntityHeading(obj, GetEntityHeading(playerPed))
-- 		PlaceObjectOnGroundProperly(obj)
-- 	end)
-- end)

-- RegisterNetEvent('esx:spawnPed')
-- AddEventHandler('esx:spawnPed', function(model)
-- 	model           = (tonumber(model) ~= nil and tonumber(model) or GetHashKey(model))
-- 	local playerPed = PlayerPedId()
-- 	local coords    = GetEntityCoords(playerPed)
-- 	local forward   = GetEntityForwardVector(playerPed)
-- 	local x, y, z   = table.unpack(coords + forward * 1.0)
-- 	Citizen.CreateThread(function()
-- 		RequestModel(model)
-- 		while not HasModelLoaded(model) do
-- 			Citizen.Wait(1)
-- 		end
-- 		CreatePed(5, model, x, y, z, 0.0, false, false)
-- 	end)
-- end)

function IsAnyPedInVehicle(veh)
	return (GetVehicleNumberOfPassengers(veh) + (IsVehicleSeatFree(veh, -1) and 0 or 1)) > 0
end

RegisterNetEvent('esx:DeleteAllVehicle', function()
	local vehicles = ESX.Game.GetVehicles()
	for _, entity in ipairs(vehicles) do
		if IsAnyPedInVehicle(entity) then
			return
		end
		NetworkRequestControlOfEntity(entity)
		local timeout = 2000
		while timeout > 0 and not NetworkHasControlOfEntity(entity) do
			Wait(100)
			timeout = timeout - 100
		end
		SetEntityAsMissionEntity(entity, true, true)
		local timeout = 2000
		while timeout > 0 and not IsEntityAMissionEntity(entity) do
			Wait(100)
			timeout = timeout - 100
		end
		Citizen.InvokeNative(0xEA386986E786A54F, Citizen.PointerValueIntInitialized(entity))
		if (DoesEntityExist(entity)) then
			DeleteEntity(entity)
		end
	end
end)

RegisterNetEvent("esx:deleteVehicle")
AddEventHandler("esx:deleteVehicle", function()
	local entity = ESX.Game.GetVehicleInDirection(Config.TargetDistance)
	if entity == 0 then
		entity = GetVehiclePedIsIn(PlayerPedId(), false)
	end
	if entity == 0 then
		return
	end
	NetworkRequestControlOfEntity(entity)

	local timeout = 2000
	while timeout > 0 and not NetworkHasControlOfEntity(entity) do
		Wait(100)
		timeout = timeout - 100
	end
	SetEntityAsMissionEntity(entity, true, true)

	local timeout = 2000
	while timeout > 0 and not IsEntityAMissionEntity(entity) do
		Wait(100)
		timeout = timeout - 100
	end

	TriggerServerEvent("garage:removeKeys", GetVehicleNumberPlateText(entity))
	Citizen.InvokeNative(0xEA386986E786A54F, Citizen.PointerValueIntInitialized(entity))
	if (DoesEntityExist(entity)) then
		DeleteEntity(entity)
	end
end)

local lastVehicle = nil
local isDriver = false
local lastWeapon = nil
local unarmed = `weapon_unarmed`

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(100)
		local playerPed = PlayerPedId()
		local CurrentWeaponModel = GetSelectedPedWeapon(playerPed)
		local vehicle = GetVehiclePedIsIn(playerPed, false)
		local PlayerIsDriver = GetPedInVehicleSeat(vehicle, -1) == PlayerPedId()
		if DoesEntityExist(vehicle) then
			if lastVehicle ~= vehicle then
				if lastVehicle then
					TriggerEvent('exitVehicle', lastVehicle, isDriver)
				end
				Wait(50)
				lastVehicle = vehicle
				TriggerEvent('enterVehicle', vehicle, PlayerIsDriver)
				if PlayerIsDriver then
					isDriver = true
				end
			else
				if not isDriver and PlayerIsDriver then
					isDriver = true
					TriggerEvent('enterVehicle', vehicle, true)
				elseif isDriver and not PlayerIsDriver then
					TriggerEvent('exitVehicle', vehicle, true)
					isDriver = false
				end
			end
		else
			if lastVehicle then
				TriggerEvent('exitVehicle', lastVehicle, isDriver)
				if isDriver then
					isDriver = false
				end
				lastVehicle = nil
			end
		end

		if CurrentWeaponModel ~= lastWeapon then
			TriggerEvent('onSelectWeapon', CurrentWeaponModel ~= unarmed, CurrentWeaponModel, lastWeapon)
			lastWeapon = CurrentWeaponModel
		end
	end
end)


local Uniforms = {
	male = {
		['bproof_1'] = 2, ['bproof_2'] = 0
	},
	female = {
		['bproof_1'] = 2, ['bproof_2'] = 0
	}
}

function setUniform()
	TriggerEvent('skinchanger:getSkin', function(skin)
		if tonumber(skin.sex) == 0 then
			if Uniforms.male ~= nil then
				TriggerEvent('skinchanger:loadClothes', skin, Uniforms.male)
			else
				ESX.ShowNotification("Lebasi Braye Admin Set Nashode", 'error')
			end
		elseif tonumber(skin.sex) == 1 then
			if Uniforms.female ~= nil then
				TriggerEvent('skinchanger:loadClothes', skin, Uniforms.female)
			else
				ESX.ShowNotification("Lebasi Braye Admin Set Nashode", 'error')
			end
		end
	end)
end

RegisterNetEvent("es:AdminOnDuty")
AddEventHandler("es:AdminOnDuty", function()
	AdminPerks = true
	ShowID = true
	AdminPerksFunc()
	ShowPlayerNames()
	local ped = PlayerPedId()
	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(perm)
		if perm >= 1 then
			if perm < 16 then
				-- setUniform()
				SetEntityCoords(ped, -5869.378418, -958.645813, 502.757202)
				FreezeEntityPosition(ped, true)
				Citizen.Wait(3000)
				FreezeEntityPosition(ped, false)
			end
		end
	end)
end)

RegisterNetEvent("es:AdminOnDuty2")
AddEventHandler("es:AdminOnDuty2", function()
	ShowID = true
	ShowPlayerNames()
end)

RegisterNetEvent("es:AdminOffDuty")
AddEventHandler("es:AdminOffDuty", function()
	AdminPerks = false
	ShowID = false
	-- ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
	-- 	TriggerEvent('skinchanger:loadSkin', skin)
	-- end)
end)

function ShowPlayerNames()
	Citizen.CreateThread(function()
		Wait(200)
		while ShowID do
			local players = ESX.Game.GetPlayersInArea(GetEntityCoords(PlayerPedId()), 80.0)
			for i = 1, #players, 1 do
				if NetworkIsPlayerActive(players[i]) then
					if GetPlayerPed(players[i]) ~= PlayerPedId() then
						x2, y2, z2 = table.unpack(GetEntityCoords(GetPlayerPed(players[i]), true))
						if NetworkIsPlayerTalking(players[i]) then
							DrawText3D(x2, y2, z2 + 1.0, GetPlayerServerId(players[i]) .. " | " .. GetPlayerName(players[i]), 255, 0, 0)
						else
							DrawText3D(x2, y2, z2 + 1.0, GetPlayerServerId(players[i]) .. " | " .. GetPlayerName(players[i]), 255, 255, 255)
						end
					end
				end
			end
			Citizen.Wait(0)
		end
	end)
end

function DrawText3D(x, y, z, text, r, g, b)
	local onScreen, _x, _y = World3dToScreen2d(x, y, z)
	local px, py, pz = table.unpack(GetGameplayCamCoords())
	local dist = GetDistanceBetweenCoords(px, py, pz, x, y, z, 1)

	local scale = (1 / dist) * 2
	local fov = (1 / GetGameplayCamFov()) * 100
	local scale = scale * fov

	if onScreen then
		SetTextScale(0.0 * scale, 0.80 * scale)
		SetTextFont(0)
		SetTextProportional(1)
		SetTextColour(r, g, b, 255)
		SetTextDropshadow(0, 0, 0, 0, 255)
		SetTextEdge(2, 0, 0, 0, 150)
		SetTextDropShadow()
		SetTextOutline()
		SetTextEntry("STRING")
		SetTextCentre(1)
		AddTextComponentString(text)
		DrawText(_x, _y)
	end
end

function AdminPerksFunc()
	Citizen.CreateThread(function()
		while true do
			Citizen.Wait(5000)
			local ped = PlayerPedId()
			if AdminPerks then
				ResetPlayerStamina(PlayerId())
				SetEntityInvincible(ped, true)
				SetPlayerInvincible(PlayerId(), true)
				SetPedCanRagdoll(ped, false)
				ClearPedBloodDamage(ped)
				ResetPedVisibleDamage(ped)
				ClearPedLastWeaponDamage(ped)
				SetEntityProofs(ped, true, true, true, true, true, true, true, true)
				SetEntityCanBeDamaged(ped, false)
				ESX.SetEntityHealth(ped, 200)
			else
				SetEntityVisible(PlayerPedId(), true, false)
				NetworkSetEntityInvisibleToNetwork(PlayerPedId(), false)
				SetEntityInvincible(ped, false)
				SetPlayerInvincible(PlayerId(), false)
				SetPedCanRagdoll(ped, true)
				ClearPedLastWeaponDamage(ped)
				SetEntityProofs(ped, false, true, true, false, false, false, false, false)
				SetEntityCanBeDamaged(ped, true)
				return
			end
		end
	end)
end

Citizen.CreateThread(function()
	local show = false
	while true do
		local entity = ESX.Game.GetVehicleInDirection(Config.TargetDistance)
		if entity > 0 then
			if not show then
				show = true
				SendNUIMessage({
					action = 'show',
					show   = true
				})
			end
		else
			if show then
				show = false
				SendNUIMessage({
					action = 'show',
					show   = false
				})
			end
		end
		Citizen.Wait(1000)
	end
end)

local previewVeh = nil
local function deletePreviewVehicle()
	if previewVeh and DoesEntityExist(previewVeh) then
		DeleteEntity(previewVeh)
		previewVeh = nil
	end
end
local function previewVehicle(vehicleProps)
	deletePreviewVehicle()

	local playerPed = PlayerPedId()
	local coords = GetEntityCoords(playerPed)
	local heading = GetEntityHeading(playerPed)

	local model = vehicleProps.model
	RequestModel(model)
	while not HasModelLoaded(model) do Wait(0) end

	local vehicle = CreateVehicle(model, coords.x + 2.0, coords.y, coords.z, heading, false, false)
	if not DoesEntityExist(vehicle) then
		ESX.ShowNotification("Error To Cerate Vehicle")
		return
	end

	previewVeh = vehicle
	ESX.Game.SetVehicleProperties(vehicle, vehicleProps)

	SetEntityAsMissionEntity(vehicle, true, true)
	FreezeEntityPosition(vehicle, true)
	SetEntityAlpha(vehicle, 200, false)
	SetEntityCollision(vehicle, false, true)
	SetVehicleDoorsLocked(vehicle, 2)
	SetVehicleUndriveable(vehicle, true)
	SetVehicleNumberPlateText(vehicle, "PREVIEW")
	SetEntityInvincible(vehicle, true)
	SetEntityNoCollisionEntity(vehicle, playerPed, true)

	SetModelAsNoLongerNeeded(model)
end
local function openVehicleOptions(data)
	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(level)
		if level < 1 then return end
		local options = { { label = "Show", action = "show" } }
		if level >= 15 then table.insert(options, { label = "Change Impound", action = "impound" }) end
		if level >= 16 then table.insert(options, { label = "Remove Vehicle", action = "remove" }) end

		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'vehicle_options_menu', {
			title    = 'Edit Vehicle - ' .. data.plate,
			align    = 'top-left',
			elements = options
		}, function(option, menu)
			local act = option.current.action
			if act == "show" then
				previewVehicle(data.vehdata)
			elseif act == "impound" then
				menu.close()
				ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'vehicle_impound_input', {
					title = "(Y/N)"
				}, function(dialog, dialogMenu)
					local input = string.upper(dialog.value)
					dialogMenu.close()
					if input == "Y" or input == "N" then
						TriggerServerEvent("s_Admin:editVehicle", 'impound', data.plate, input)
					else
						ESX.ShowNotification("Vorodi Eshtebah Ast")
					end
				end, function(dialog, dialogMenu)
					dialogMenu.close()
				end)
			elseif act == "remove" then
				menu.close()
				deletePreviewVehicle()
				local confirm = lib.alertDialog({
					header = 'Delete Vehicle',
					content = ('Aya Mikhahid Vehicle Ba Plak %s Ra Remove Konid ?'):format(data.plate),
					centered = true,
					cancel = true
				})
				if confirm == 'confirm' then
					TriggerServerEvent("s_Admin:editVehicle", 'remove', data.plate)
					ESX.ShowNotification("Car Delete Shod")
				end
			end
		end, function(option, menu)
			menu.close()
			deletePreviewVehicle()
		end)
	end)
end

RegisterNetEvent("s_Admin:openVehicleAdminMenu")
AddEventHandler("s_Admin:openVehicleAdminMenu", function(vehicles)
	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(level)
		if level < 1 then return end
		local elements = {}
		for _, v in pairs(vehicles) do
			local status = v.impounded and "پارک شده" or "توقیف شده"
			table.insert(elements, {
				label = ("%s | %s | %s | %s"):format(GetDisplayNameFromVehicleModel(v.model), v.plate, v.garage, status),
				value = v
			})
		end
		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'vehicle_list_menu', {
			title = "List Car",
			align = 'top-left',
			elements = elements
		}, function(data, menu)
			menu.close()
			openVehicleOptions(data.current.value)
		end, function(data, menu)
			menu.close()
		end)
	end)
end)


RegisterCommand('alock', function(source)
	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(perm)
		if perm >= 3 then
			ESX.TriggerServerCallback('esx_aduty:checkAduty', function(isAduty)
				if not isAduty then
					TriggerEvent('chat:addMessage', {
						color = { 255, 0, 0 },
						multiline = true,
						args = { "[SYSTEM]", "^0Shoma Nemitavanid Dar Halat ^1OffDuty ^0Az Command Estefade Konid!" }
					})
					return
				end

				local ped = PlayerPedId()
				local vehicle = nil

				if IsPedInAnyVehicle(ped, false) then
					vehicle = GetVehiclePedIsIn(ped, false)
				else
					vehicle = ESX.Game.GetVehicleInDirection(Config.TargetDistance)
					if not DoesEntityExist(vehicle) then
						ESX.ShowNotification("~r~~h~Hich Mashini Nazdik Shoma Nist!")
						return
					end
				end
				local lock = GetVehicleDoorLockStatus(vehicle)
				local vehicleLabel = GetDisplayNameFromVehicleModel(GetEntityModel(vehicle))
				local NetId = NetworkGetNetworkIdFromEntity(vehicle)
				if lock == 1 or lock == 0 then
					SetVehicleDoorShut(vehicle, 0, false)
					SetVehicleDoorShut(vehicle, 1, false)
					SetVehicleDoorShut(vehicle, 2, false)
					SetVehicleDoorShut(vehicle, 3, false)
					SetVehicleDoorsLocked(vehicle, 2)
					PlayVehicleDoorCloseSound(vehicle, 1)
					TriggerServerEvent("s_carlock:synclock", NetId, true)
					ESX.ShowNotification('You Have Locked Your ' .. vehicleLabel)
				elseif lock == 2 then
					SetVehicleDoorsLocked(vehicle, 1)
					PlayVehicleDoorOpenSound(vehicle, 0)
					TriggerServerEvent("s_carlock:synclock", NetId, false)
					ESX.ShowNotification('You Have Unlocked Your ' .. vehicleLabel)
				end
			end)
		end
	end)
end, false)

RegisterCommand('getin', function(source, args)
	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(perm)
		if perm >= 17 then
			ESX.TriggerServerCallback('esx_aduty:checkAduty', function(isAduty)
				if isAduty then
					local vehicle = ESX.Game.GetVehicleInDirection(Config.TargetDistance)
					if vehicle ~= 0 then
						if DoesEntityExist(vehicle) then
							local seat = tonumber(args[1]) or -1
							if IsVehicleSeatFree(vehicle, seat) then
								SetPedIntoVehicle(PlayerPedId(), vehicle, seat)
							else
								TriggerEvent('chat:addMessage',
									{ color = { 255, 0, 0 }, multiline = true, args = { "[SYSTEM]", ("^0Seat ^2%s ^0por ast!"):format(seat) } })
							end
						end
					else
						ESX.ShowNotification("Hich Mashini Kenar Shoma Nist", 'error')
					end
				else
					TriggerEvent('chat:addMessage',
						{ color = { 255, 0, 0 }, multiline = true, args = { "[SYSTEM]", "^0Shoma Nemitavanid Dar Halat ^1OffDuty ^0Az Command Haye Admini Estefade Konid!" } })
				end
			end)
		end
	end)
end, false)


local function OpenExtra(vehicle)
	local elements = {}

	if vehicle then
		for i = 0, 20 do
			if DoesExtraExist(vehicle, i) then
				table.insert(elements,
					{ label = '#' .. i .. ' ' .. tostring(IsVehicleExtraTurnedOn(vehicle, i)), id = i })
			end
		end

		ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'extra',
			{
				title    = 'Extra Menu',
				align    = 'bottom-right',
				elements = elements
			},
			function(data, menu)
				menu.close()
				local disable = 0
				if IsVehicleExtraTurnedOn(vehicle, data.current.id) then
					disable = 1
				end
				SetVehicleExtra(vehicle, data.current.id, disable)
				OpenExtra(vehicle)
			end,
			function(data, menu)
				menu.close()
			end)
	end
end

RegisterCommand('extra', function(source, args)
	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(aperm)
		if aperm >= 17 then
			local vehicle = GetVehiclePedIsIn(PlayerPedId())
			if vehicle then
				OpenExtra(vehicle)
			end
		end
	end)
end, false)

RegisterCommand('livery', function(source, args)
	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(perm)
		if perm >= 17 then
			ESX.TriggerServerCallback('esx_aduty:checkAduty', function(isAduty)
				if isAduty then
					if not args[1] then
						TriggerEvent('chat:addMessage',
							{ color = { 255, 0, 0 }, multiline = true, args = { "[SYSTEM]", "^0Shoma dar ghesmat livery chizi vared nakardid" } })
						return
					end
					if not tonumber(args[1]) then
						TriggerEvent('chat:addMessage',
							{ color = { 255, 0, 0 }, multiline = true, args = { "[SYSTEM]", "^0Shoma dar ghesmat livery faghat mitavanid adad vared konid" } })
						return
					end
					local livery = tonumber(args[1])
					local ped = PlayerPedId()
					if IsPedSittingInAnyVehicle(ped) then
						local vehicle = GetVehiclePedIsIn(ped, false)
						SetVehicleLivery(vehicle, livery)
					else
						local vehicle = ESX.Game.GetVehicleInDirection(Config.TargetDistance)
						if vehicle ~= 0 then
							NetworkRequestControlOfEntity(vehicle)
							while not NetworkHasControlOfEntity(vehicle) do
								Citizen.Wait(100)
							end
							SetVehicleLivery(vehicle, livery)
						else
							TriggerEvent('chat:addMessage',
								{ color = { 255, 0, 0 }, multiline = true, args = { "[SYSTEM]", "^0Hich mashini nazdik shoma nist!" } })
						end
					end
				else
					TriggerEvent('chat:addMessage',
						{ color = { 255, 0, 0 }, multiline = true, args = { "[SYSTEM]", "^0Shoma Nemitavanid Dar Halat ^1OffDuty ^0Az Command Haye Admini Estefade Konid!" } })
				end
			end)
		else
			TriggerEvent('chat:addMessage', { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
		end
	end)
end, false)

RegisterCommand('armorrange', function(source, args)
	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(aperm)
		if aperm >= 16 then
			ESX.TriggerServerCallback('esx_aduty:checkAduty', function(isAduty)
				if isAduty then
					if tonumber(args[1]) and tonumber(args[2]) and tonumber(args[1]) <= 50 and tonumber(args[2]) <= 100 then
						local players = ESX.Game.GetPlayers()
						local coords = GetEntityCoords(PlayerPedId())
						for i = 1, #players, 1 do
							local target       = GetPlayerPed(players[i])
							local targetCoords = GetEntityCoords(target)
							local distance     = GetDistanceBetweenCoords(targetCoords, coords.x, coords.y, coords.z,
								true)
							if distance <= tonumber(args[1]) + 10 then
								Wait(100)
								ExecuteCommand("setarmor " .. GetPlayerServerId(players[i]) .. " " .. tonumber(args[2]))
							end
						end
					else
						TriggerEvent('chat:addMessage',
							{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/armorrange range(50m) amount(Max100) )' } })
					end
				else
					TriggerEvent('chat:addMessage',
						{ color = { 255, 0, 0 }, multiline = true, args = { "[SYSTEM]", "^0Shoma Nemitavanid Dar Halat ^1OffDuty ^0Az Command Haye Admini Estefade Konid!" } })
				end
			end)
		else
			TriggerEvent('chat:addMessage', { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
		end
	end)
end, false)

RegisterCommand('reviverange', function(source, args)
	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(aperm)
		if aperm >= 13 then
			ESX.TriggerServerCallback('esx_aduty:checkAduty', function(isAduty)
				if isAduty then
					if tonumber(args[1]) and tonumber(args[1]) <= 50 then
						local players = ESX.Game.GetPlayers()
						local coords = GetEntityCoords(PlayerPedId())
						for i = 1, #players, 1 do
							local target       = GetPlayerPed(players[i])
							local targetCoords = GetEntityCoords(target)
							local distance     = GetDistanceBetweenCoords(targetCoords, coords.x, coords.y, coords.z, true)
							if distance <= tonumber(args[1]) + 10 then
								Wait(100)
								ExecuteCommand("revive " .. GetPlayerServerId(players[i]))
							end
						end
					else
						TriggerEvent('chat:addMessage',
							{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/reviverange range(50m))' } })
					end
				else
					TriggerEvent('chat:addMessage',
						{ color = { 255, 0, 0 }, multiline = true, args = { "[SYSTEM]", "^0Shoma Nemitavanid Dar Halat ^1OffDuty ^0Az Command Haye Admini Estefade Konid!" } })
				end
			end)
		else
			TriggerEvent('chat:addMessage', { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
		end
	end)
end, false)

RegisterCommand('healrange', function(source, args)
	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(aperm)
		if aperm >= 15 then
			ESX.TriggerServerCallback('esx_aduty:checkAduty', function(isAduty)
				if isAduty then
					if tonumber(args[1]) and tonumber(args[1]) <= 50 then
						local players = ESX.Game.GetPlayers()
						local coords = GetEntityCoords(PlayerPedId())
						for i = 1, #players, 1 do
							local target       = GetPlayerPed(players[i])
							local targetCoords = GetEntityCoords(target)
							local distance     = GetDistanceBetweenCoords(targetCoords, coords.x, coords.y, coords.z,
								true)
							if distance <= tonumber(args[1]) + 10 then
								Wait(100)
								ExecuteCommand("heal " .. GetPlayerServerId(players[i]))
							end
						end
					else
						TriggerEvent('chat:addMessage',
							{ args = { '^1[SYSTEM]', '^0Syntax Vared Shode Eshtebah Ast(/healrange range(50m))' } })
					end
				else
					TriggerEvent('chat:addMessage',
						{ color = { 255, 0, 0 }, multiline = true, args = { "[SYSTEM]", "^0Shoma Nemitavanid Dar Halat ^1OffDuty ^0Az Command Haye Admini Estefade Konid!" } })
				end
			end)
		else
			TriggerEvent('chat:addMessage', { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
		end
	end)
end, false)

RegisterCommand('admins', function(source)
    ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(aperm)
        if aperm >= 1 then
            ESX.TriggerServerCallback('esx_aduty:checkAduty', function(isAduty)
                if isAduty then
                    ESX.TriggerServerCallback('esx_aduty:getadminsinfo', function(info, cc)
                        local elements = {}
                        for i = 1, #info, 1 do
                            table.insert(elements, {
                                label = info[i].name .. "[" .. info[i].source .. "] - " .. info[i].perm .. " - " .. info[i].vaziat
                            })
                        end
                        ESX.UI.Menu.CloseAll()
                        ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'get_admins',
                            {
                                title    = 'Admin Haye Online (' .. cc .. ') Nafar',
                                align    = 'center',
                                elements = elements
                            },
                            function(data2, menu2)
                            end,
                            function(data2, menu2)
                                menu2.close()
                            end)
                    end)
                end
            end)
        end
    end)
end)

local function StartDarkScreen()
	DoScreenFadeOut(500)
	while IsScreenFadingOut() do
		Citizen.Wait(1)
	end
end
local function EndDarkScreen()
	ShutdownLoadingScreen()
	DoScreenFadeIn(500)
	while IsScreenFadingIn() do
		Citizen.Wait(1)
	end
end

RegisterNetEvent('s_Admin:tpwaypoint')
AddEventHandler('s_Admin:tpwaypoint', function(coords)
	if coords then
		local playerPed = PlayerPedId()
		if (IsPedInAnyVehicle(playerPed)) then
			playerPed = GetVehiclePedIsUsing(playerPed)
		end
		StartDarkScreen()
		RequestCollisionAtCoord(coords.x, coords.y, -199.5)
		while not HasCollisionLoadedAroundEntity(playerPed) do
			RequestCollisionAtCoord(coords.x, coords.y, -199.5)
			Citizen.Wait(0)
		end
		SetEntityCoordsNoOffset(playerPed, coords.x, coords.y, -199.5, false, false, false, true)
		Citizen.Wait(250)
		TriggerServerEvent('cd_easytime:SyncMe')
		EndDarkScreen()
		ESX.ShowNotification("Shoma Tavasot Admin Teleport Shodid")
	end
end)

AddEventHandler("onMultiplePress", function(keys)
	if keys["lshift"] and keys["e"] then
		if ESX.GetPlayerData().permission_level >= 1 then
			ESX.TriggerServerCallback('esx_aduty:checkAduty', function(isAduty)
				if isAduty then
					local WaypointHandle = GetFirstBlipInfoId(8)
					if DoesBlipExist(WaypointHandle) then
						local playerPed = PlayerPedId()
						if (IsPedInAnyVehicle(playerPed)) then
							playerPed = GetVehiclePedIsUsing(playerPed)
						end
						StartDarkScreen()
						local coord = Citizen.InvokeNative(0xFA7C7F0AADF25D09, WaypointHandle, Citizen.ResultAsVector())
						RequestCollisionAtCoord(coord.x, coord.y, -199.5)
						while not HasCollisionLoadedAroundEntity(playerPed) do
							RequestCollisionAtCoord(coord.x, coord.y, -199.5)
							Citizen.Wait(0)
						end
						SetEntityCoordsNoOffset(playerPed, coord.x, coord.y, -199.5, false, false, false, true)
						Citizen.Wait(250)
						TriggerServerEvent('cd_easytime:SyncMe')
						EndDarkScreen()
						ESX.ShowNotification("Shoma Be Marker Roye Map Teleport Shodid")
					else
						ESX.ShowNotification("Markeri Baraye Teleport Shodan Vojoud Nadarad")
					end
				end
			end)
		end
	end
end)

RegisterCommand('tpw', function(source, args)
	ESX.TriggerServerCallback('esx_aduty:getAdminPerm', function(perm)
		if perm >= 1 then
			ESX.TriggerServerCallback('esx_aduty:checkAduty', function(isAduty)
				if isAduty then
					local WaypointHandle = GetFirstBlipInfoId(8)
					if DoesBlipExist(WaypointHandle) then
						if tonumber(args[1]) then
							local target = tonumber(args[1])
							local coord = Citizen.InvokeNative(0xFA7C7F0AADF25D09, WaypointHandle, Citizen.ResultAsVector())
							TriggerServerEvent("s_Admin:settpwcoords", target, coord)
						else
							local playerPed = PlayerPedId()
							if (IsPedInAnyVehicle(playerPed)) then
								playerPed = GetVehiclePedIsUsing(playerPed)
							end
							StartDarkScreen()
							local coord = Citizen.InvokeNative(0xFA7C7F0AADF25D09, WaypointHandle, Citizen.ResultAsVector())
							RequestCollisionAtCoord(coord.x, coord.y, -199.5)
							while not HasCollisionLoadedAroundEntity(playerPed) do
								RequestCollisionAtCoord(coord.x, coord.y, -199.5)
								Citizen.Wait(0)
							end
							SetEntityCoordsNoOffset(playerPed, coord.x, coord.y, -199.5, false, false, false, true)
							Citizen.Wait(250)
							TriggerServerEvent('cd_easytime:SyncMe')
							EndDarkScreen()
							ESX.ShowNotification("Shoma Be Marker Roye Map Teleport Shodid")
						end
					else
						ESX.ShowNotification("Markeri Baraye Teleport Shodan Vojoud Nadarad")
					end
				else
					TriggerEvent('chat:addMessage',
						{ args = { '^1[SYSTEM]', ' ^0Shoma Nemitavanid Dar Halate ^1Off-Duty ^0Az Command Admini Estefade Konid' } })
				end
			end)
		else
			TriggerEvent('chat:addMessage', { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
		end
	end)
end, false)

AddEventHandler('onResourceStop', function(resource)
	if ESX.resourceBlips[resource] then
		for k, v in pairs(ESX.resourceBlips[resource]) do
			RemoveBlip(v)
		end
		ESX.resourceBlips[resource] = nil
	end
end)