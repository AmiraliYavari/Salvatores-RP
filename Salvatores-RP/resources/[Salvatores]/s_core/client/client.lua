ESX = nil
isAdmin = false
whitelisted = {}
isloaded = false

Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Citizen.Wait(0)
	end
	while ESX.GetPlayerData().job == nil do
		Citizen.Wait(10)
	end
	ESX.PlayerData = ESX.GetPlayerData()
	Wait(3000)
	ESX.TriggerServerCallback('esx_aduty:checkAdmin', function(admin)
		isAdmin = admin
	end)
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(playerData)
	Citizen.Wait(5000)
	isloaded = true
end)

AddEventHandler('populationPedCreating', function()
	CancelEvent()
end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(0)
		if not isAdmin then
			local playerPed = PlayerPedId()
			if Config.AntiTeleport and not whitelisted['coords'] and not IsPedInAnyVehicle(playerPed, false) and isloaded and not IsPlayerSwitchInProgress() and not IsPlayerCamControlDisabled() then
				local currentPosition = GetEntityCoords(playerPed)
				Citizen.Wait(3000)
				local newPlayerPed = PlayerPedId()
				local newPosition = GetEntityCoords(newPlayerPed)
				local distance = #(vector3(currentPosition) - vector3(newPosition))
				if distance > 200 and not IsEntityDead(playerPed) and not IsPedInParachuteFreeFall(playerPed) and not IsPedJumpingOutOfVehicle(playerPed) and playerPed == newPlayerPed then
					Alarm('Used Teleport Hacks')
				end
			end
		end
	end
end)

Citizen.CreateThread(function()
	local last_veh = nil
	local last_plate = nil
	local last_veh2 = nil
	local last_enginehealth = nil
	local last_heal = nil

	while true do
		Wait(2000) -- Wait for 2 seconds
		local PED = PlayerPedId()
		local HEALTH = GetEntityHealth(PED)
		local ARMOR = GetPedArmour(PED)

		if not IsPlayerSwitchInProgress() then
			if Config.AntiSpectate and not isAdmin and not whitelisted['spectate'] then
				if NetworkIsInSpectatorMode() then
					Alarm('Try To Spectate')
				end
			end

			if Config.AntiHealthHack then
				if HEALTH > 200 then
					Alarm("Used Health Hacks: " .. HEALTH)
				end
			end

			if Config.AntiArmorHack then
				if ARMOR > 100 then
					Alarm("Used Armor Hacks: " .. ARMOR)
				end
			end

			if Config.AntiBlackListWeapon then
				for _, weapon in ipairs(Config.BlackListWeapon) do
					local currentWeaponHash = GetSelectedPedWeapon(PlayerPedId())
					if currentWeaponHash == GetHashKey(weapon) then
						RemoveAllPedWeapons(PlayerPedId(), true)
						Alarm("Used Blacklisted Weapon: " .. weapon)
						break
					end
				end
			end

			if Config.AntiGodMode and not isAdmin then
				if NetworkIsPlayerActive(PlayerId()) then
					if not IsNuiFocused() then
						if IsScreenFadedIn() then
							local retval, bulletProof, fireProof, explosionProof, collisionProof, meleeProof, steamProof, p7, drownProof =
								GetEntityProofs(PlayerPedId())

							if GetPlayerInvincible(PlayerId()) or GetPlayerInvincible_2(PlayerId()) then
								if isloaded then
									Alarm('Used GodMode Hacks 1')
									SetPlayerInvincible(PlayerId(), false)
								end
							end

							if retval == 1 and bulletProof == 1 and fireProof == 1 and explosionProof == 1 and collisionProof == 1 and steamProof == 1 and p7 == 1 and drownProof == 1 then
								Alarm("Used GodMode Hacks 2")
							end

							if not GetEntityCanBeDamaged(PlayerPedId()) then
								Alarm("Used GodMode Hacks 3")
								SetEntityCanBeDamaged(PlayerPedId(), true)
							end
						end
					end
				end
			end

			if Config.AntiFixEngine then
				if last_veh2 == 0 or last_veh2 == nil or whitelisted['car'] or last_veh2 ~= GetVehiclePedIsIn(PlayerPedId()) then
					last_veh2 = GetVehiclePedIsIn(PlayerPedId())
					last_enginehealth = ESX.Math.Round(GetVehicleEngineHealth(last_veh2))
				else
					local EngineHealth = ESX.Math.Round(GetVehicleEngineHealth(last_veh2))
					local IsDriver = ESX.isVehicleDriver()
					if (EngineHealth - last_enginehealth) > 10 and IsDriver and not whitelisted['car'] and last_veh2 == IsDriver then
						Alarm("Mashkuk Be Vehicle Engine Fix: " .. last_enginehealth .. " --> " .. EngineHealth)
					end
					last_veh2 = GetVehiclePedIsIn(PlayerPedId())
					last_enginehealth = ESX.Math.Round(GetVehicleEngineHealth(last_veh2))
				end
			end

			if Config.AntiHeal then
				if last_heal == nil then
					last_heal = HEALTH
				else
					if (HEALTH - last_heal) > 5 and not whitelisted['health'] then
						Alarm("Mashkuk Be Set Heal: " .. last_heal .. " --> " .. HEALTH)
					end
					last_heal = HEALTH
				end
			end

			if Config.AntiPlateChanger and not isAdmin then
				local ped = PlayerPedId()
				if IsPedInAnyVehicle(ped, false) then
					local vehicle = GetVehiclePedIsIn(ped, false)
					local plate = GetVehicleNumberPlateText(vehicle)
					local hash = GetHashKey(vehicle)
					if last_veh == nil then
						last_veh = vehicle
						last_plate = plate
					end
					if plate and hash and last_veh == vehicle and last_plate ~= plate then
						Alarm("Changed The Vehicle Plate: " .. last_plate .. " --> " .. plate)
					end
					last_veh = vehicle
					last_plate = plate
				else
					last_veh = nil
					last_plate = nil
				end
			end

			if Config.AntiInvisible and not isAdmin then
				Citizen.Wait(1000)
				if isloaded and not whitelisted['invisible'] and ((not IsEntityVisible(PlayerPedId()) and not IsEntityVisibleToScript(PlayerPedId())) or (GetEntityAlpha(PlayerPedId()) <= 150 and GetEntityAlpha(PlayerPedId()) ~= 0)) then
					SetEntityVisible(PlayerPedId(), true, 0)
					Alarm('Mashkuk Be Invisibility')
				end
			end

			if Config.AntiWeaponDamageChanger then
				local weapon = GetSelectedPedWeapon(PlayerPedId())
				local weaponDamage = math.floor(GetWeaponDamage(weapon))
				local weaponData = Config.Damage[weapon]
				if weaponData and weaponDamage > weaponData.DAMAGE then
					local weaponName = weaponData.NAME
					local normalDamage = weaponData.DAMAGE
					Alarm(string.format("Tried to change %s damage to %d (Normal damage is: %d)", weaponName, weaponDamage, normalDamage))
				end
			end

			if Config.AntiWeaponsExplosive then
				local weapon = GetSelectedPedWeapon(PlayerPedId())
				local damageType = GetWeaponDamageType(weapon)
				N_0x4757f00bc6323cfe(GetHashKey("WEAPON_EXPLOSION"), 0.0)

				local explosiveDamageTypes = { 4, 5, 6, 13 }
				local isExplosive = false

				for _, damage in ipairs(explosiveDamageTypes) do
					if damage == damageType then
						isExplosive = true
						break
					end
				end

				if isExplosive then
					RemoveAllPedWeapons(PlayerPedId(), true)
					local weaponName = GetWeapontypeModel(weapon)
					Alarm("Tried To Use Weapon(Explosive)")
				end
			end
		end
	end
end)

Citizen.CreateThread(function()
	while true do
		if not isAdmin then
			SetEntityCanBeDamaged(PlayerPedId(), true)
			SetPedInfiniteAmmoClip(PlayerPedId(), false)
			SetPlayerHealthRechargeMultiplier(PlayerId(), 0.0)
			SetRunSprintMultiplierForPlayer(PlayerId(), 1.0)
			SetPedMoveRateOverride(PlayerId(), 1.0)
			SetSwimMultiplierForPlayer(PlayerId(), 1.0)
			SetEntityProofs(PlayerPedId(), false, true, true, false, false, false, false, false)
			SetEntityMaxHealth(PlayerPedId(), 200)
			SetPedMaxHealth(PlayerPedId(), 200)
			SetPlayerMaxArmour(PlayerId(), 100)
			if Config.AntiTeleport then
				while IsPlayerSwitchInProgress() do
					Wait(5000)
				end
				local coords = GetEntityCoords(PlayerPedId())
				if IsPedInAnyVehicle(PlayerPedId(), false) and not IsPedFalling(PlayerPedId()) and not whitelisted['coords'] then
					Wait(1000)
					local newCoords = GetEntityCoords(PlayerPedId())
					local distance  = Vdist(coords, newCoords)
					if distance >= 600 then
						Alarm('Tried Teleporting in a Vehicle')
					end
				end
			end
		end
		Wait(0)
	end
end)

RegisterNUICallback('opening', function()
	Alarm('Open Nui DevTools')
end)

AddEventHandler("esx:onPlayerDeath", function(data)
	if not data.distance and not data.killerServerId then
		return
	end
	if data.distance > 100 then
		Alarm("This Player Has Been Killed By PlayerID: [" .. data.killerServerId .. "] From Dis [" ..
			data.distance .. "] M")
	end
end)

AddEventHandler("gameEventTriggered", function(name, args)
	if Config.AntiSuicide and name == "CEventNetworkEntityDamage" then
		local playerPed = PlayerPedId()
		local attacker  = NetworkGetEntityOwner(args[1])
		local weapon    = args[7]
		local isFall    = weapon == GetHashKey('WEAPON_FALL')

		if args[1] == playerPed and args[2] == -1 and #args == 14 and args[3] == 0 and args[4] == 0 and args[5] == 0 and args[6] == 1 and isFall and args[8] == 0 and args[9] == 0 and args[10] == 0 and args[11] == 0 and args[12] == 0 and args[13] == 0 then
			Alarm('Tried To Suicide')
		end
	end

	if Config.AntiPickupCollect and name == 'CEventNetworkPlayerCollectedPickup' then
		Alarm('Anti Collected Pickup')
	end
end)

RegisterNetEvent('s_core:checkentity')
AddEventHandler('s_core:checkentity', function(obj)
    if obj == nil then return end
    if not NetworkDoesEntityExistWithNetworkId(obj) then return end
    local ent = NetworkGetEntityFromNetworkId(obj)
    local type = GetEntityType(ent)
    local model = GetEntityModel(ent)
    if type == 2 then
        local script = GetEntityScript(ent)
        if script ~= nil and script ~= "essentialmode" and script ~= "s_carrent" and script ~= "s_vehicleshop" and model ~= 0 then
            Alarm('Try To Spawn Vehicle(' .. model .. ') With Script : ' .. script)
            ESX.Game.DeleteVehicle(ent)
        else
            local thread = true
            SetTimeout(60000, function()
                thread = false
            end)
            Citizen.CreateThread(function()
                while thread do
                    Wait(1000)
                    if DoesEntityExist(ent) then
                        if IsEntityAttached(ent) then
                            if GetEntityAttachedTo(ent) ~= PlayerPedId() and GetPlayerServerId(NetworkGetPlayerIndexFromPed(GetEntityAttachedTo(ent))) ~= 0 then
                                Alarm('Try To Attach Vehicle To Other Player(Vehicle : ' .. model .. ' | Player Target : ' .. GetPlayerServerId(NetworkGetPlayerIndexFromPed(GetEntityAttachedTo(ent))) .. ')')
                                ESX.Game.DeleteVehicle(ent)
                            end
                        end
                    end
                end
            end)
        end
    elseif type == 3 then
        local script = GetEntityScript(ent)
        if script ~= nil and script ~= "essentialmode" and script ~= "bob74_ipl" and script ~= "rpemotes" and script ~= "esx_jobs" and script ~= "s_Jobs" and script ~= "mythic_progbar" and script ~= "s_documents" and script ~= "s_Jail" and script ~= "s_Radio" and script ~= "s_headbag" and script ~= "s_fuel" and script ~= "s_boxing" and script ~= "lb-phone" and script ~= "s_billing" and script ~= "s_utils" and script ~= "lb-tablet" and model ~= 0 then
            Alarm('Try To Spawn Object(' .. model .. ') With Script : ' .. script)
            ESX.Game.DeleteEntity(ent)
        else
            local thread = true
            SetTimeout(60000, function()
                thread = false
            end)
            Citizen.CreateThread(function()
                while thread do
                    Wait(1000)
                    if DoesEntityExist(ent) then
                        if IsEntityAttached(ent) then
                            if GetEntityAttachedTo(ent) ~= PlayerPedId() and GetPlayerServerId(NetworkGetPlayerIndexFromPed(GetEntityAttachedTo(ent))) ~= 0 then
                                Alarm('Try To Attach Object To Other Player(Object : ' .. model .. ' | Player Target : ' .. GetPlayerServerId(NetworkGetPlayerIndexFromPed(GetEntityAttachedTo(ent))) .. ')')
                                ESX.Game.DeleteEntity(ent)
                            end
                        end
                    end
                end
            end)
        end
    end
end)

AddEventHandler("onClientResourceStop", function(resource)
	if GetCurrentResourceName() == resource then
		ForceSocialClubUpdate()
	end
end)

AddEventHandler("onResourceStop", function(resource)
	if GetCurrentResourceName() == resource then
		ForceSocialClubUpdate()
	end
end)

function Alarm(Reason)
	Reason = Reason .. ' | ' .. ESX.GetCoordsString(false)
	TriggerServerEvent("sl:adminalarm", Reason)
end

RegisterNetEvent("sickme")
AddEventHandler("sickme", function()
	TriggerEvent('InteractSound_CL:PlayOnOne', 'hassan', 1.0)
	exports['essentialmode']:disableallControl(true)
	FreezeEntityPosition(PlayerPedId(), true)
	ExecuteCommand("e twerk")
	SetTimeout(9000, function()
		while true do end
	end)
end)

exports('whiteStuff', function(key, interval)
	whitelisted[key] = true
	if whitelisted[key] then
		ESX.ClearTimeout(whitelisted[key])
	end
	whitelisted[key] = ESX.SetTimeout(interval, function()
		whitelisted[key] = false
	end)
end)

exports('whiteStuff2', function(key, state)
	whitelisted[key] = state
end)