local spam = false

AddEventHandler('onKeyDown', function(key)
	if key == 'u' then
		if not spam then
			if not ESX.isDeadOrCuff() then
				ManageLock()
			end
			spam = true
			Citizen.SetTimeout(5000, function()
				spam = false
			end)
		else
			ESX.ShowNotification('Spam Nakon')
		end
	end
end)

RegisterNetEvent("s_carlock:clientsynclock")
AddEventHandler("s_carlock:clientsynclock", function(NetId, state)
	local vehicle = NetworkGetEntityFromNetworkId(NetId)
	if DoesEntityExist(vehicle) then
		if state then
			SetVehicleDoorsLocked(vehicle, 2) -- gholf
		else
			SetVehicleDoorsLocked(vehicle, 1) -- baz
		end
	end
end)

local function LockVehicle(vehicle)
	SetVehicleDoorShut(vehicle, 0, false)
	SetVehicleDoorShut(vehicle, 1, false)
	SetVehicleDoorShut(vehicle, 2, false)
	SetVehicleDoorShut(vehicle, 3, false)
	SetVehicleDoorShut(vehicle, 4, false)
	SetVehicleDoorShut(vehicle, 5, false)
	SetVehicleDoorsLocked(vehicle, 2)
	local NetId = NetworkGetNetworkIdFromEntity(vehicle)
	TriggerServerEvent('s_carlock:synclock', NetId, true, ESX.Game.GetPlayersToSend(400))
	PlayVehicleDoorCloseSound(vehicle, 1)
end
exports('LockVehicle', LockVehicle)

local function UnlockVehicle(vehicle)
	SetVehicleDoorsLocked(vehicle, 1)
	local NetId = NetworkGetNetworkIdFromEntity(vehicle)
	TriggerServerEvent('s_carlock:synclock', NetId, false, ESX.Game.GetPlayersToSend(400))
	PlayVehicleDoorOpenSound(vehicle, 0)
end
exports('UnlockVehicle', UnlockVehicle)

local dict = "anim@mp_player_intmenu@key_fob@"
function ManageLockAction(action)
	ESX.Streaming.RequestAnimDict(dict)
	local ped = PlayerPedId()
	local vehicle
	if IsPedSittingInAnyVehicle(ped) then
		vehicle = GetVehiclePedIsIn(ped, false)
	else
		local vehicle2, distance = ESX.Game.GetClosestVehicle(GetEntityCoords(PlayerPedId()))
		if distance <= 5.0 then
			vehicle = vehicle2
		end
	end
	if vehicle then
		local plate = ESX.Math.Trim(GetVehicleNumberPlateText(vehicle))
		if canAccessToVehicle(vehicle) then
			SetCurrentPedWeapon(ped, `WEAPON_UNARMED`, true)
			local lock = GetVehicleDoorLockStatus(vehicle)
			if action == 'lock' then
				if lock == 2 then
					ESX.ShowNotification(plate .. ' Az Ghabl Ghofle')
					return
				end
				LockVehicle(vehicle)
				SetEntityDrawOutlineColor(255, 0, 0, 0)
				SetEntityDrawOutline(vehicle, true)
				SetTimeout(1000, function() SetEntityDrawOutline(vehicle, false) end)
				ESX.ShowNotification('Locked ' .. plate)
				if not IsPedInAnyVehicle(ped, true) then
					TaskPlayAnim(ped, dict, "fob_click_fp", 8.0, 8.0, -1, 48, 1, false, false, false)
				end
				-- TriggerServerEvent("InteractSound_SV:PlayWithinDistance", 3, "lock", 0.5)
			elseif action == 'unlock' then
				if lock == 1 or lock == 0 then
					ESX.ShowNotification(plate .. ' Az Ghabl Baze')
					return
				end
				UnlockVehicle(vehicle)
				SetEntityDrawOutlineColor(0, 255, 0, 0)
				SetEntityDrawOutline(vehicle, true)
				SetTimeout(1000, function() SetEntityDrawOutline(vehicle, false) end)
				ESX.ShowNotification('Unlocked ' .. plate)
				if not IsPedInAnyVehicle(ped, true) then
					TaskPlayAnim(ped, dict, "fob_click_fp", 8.0, 8.0, -1, 48, 1, false, false, false)
				end
				-- TriggerServerEvent("InteractSound_SV:PlayWithinDistance", 3, "unlock", 0.5)
			end
		else
			ESX.ShowNotification('Shoma Kilid In Mashin Ra Nadarid')
		end
	else
		ESX.ShowNotification('Mashini Kenar Shoma Nist')
	end
end

function ManageLock()
	local ped = PlayerPedId()
	local vehicle
	if IsPedSittingInAnyVehicle(ped) then
		vehicle = GetVehiclePedIsIn(ped, false)
	else
		local vehicle2, distance = ESX.Game.GetClosestVehicle(GetEntityCoords(ped))
		if distance <= 5.0 then
			vehicle = vehicle2
		end
	end
	if vehicle then
		local lock = GetVehicleDoorLockStatus(vehicle)
		if lock == 1 or lock == 0 then
			ManageLockAction('lock')
		elseif lock == 2 then
			ManageLockAction('unlock')
		end
	else
		ESX.ShowNotification('Mashini Kenar Shoma Nist')
	end
end

exports('ManageLock', ManageLock)

function canAccessToVehicle(vehicle)
	if DoesEntityExist(vehicle) then
		local plate = ESX.GetPlate(vehicle)
		if plate then
			local Items = ESX.GetInventoryItemName('carkey')
			if Items then
				for _, Item in pairs(Items) do
					if Item.info and Item.info.carplate then
						if string.lower(ESX.Math.Trim(Item.info.carplate)) == string.lower(ESX.Math.Trim(plate)) then
							return true
						end
					end
				end
			end
			return false
		else
			return false
		end
	end
end

exports('canAccessToVehicle', canAccessToVehicle)
