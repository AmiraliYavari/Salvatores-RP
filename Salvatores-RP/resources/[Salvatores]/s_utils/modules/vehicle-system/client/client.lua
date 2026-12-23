local impound = { busy = false, vehicle = 0 }

local function IsAnyPedInVehicle(veh)
	return (GetVehicleNumberOfPassengers(veh) + (IsVehicleSeatFree(veh, -1) and 0 or 1)) > 0
end

local function impoundBusyThread()
	Citizen.CreateThread(function()
		while impound.busy do
			Citizen.Wait(10)

			if impound.busy and impound.vehicle ~= 0 then
				local coords = GetEntityCoords(PlayerPedId())

				if not DoesEntityExist(impound.vehicle) then
					lib.cancelProgress()
					impound.busy = false
					impound.vehicle = 0
				end

				local vcoords = GetEntityCoords(impound.vehicle)
				local distance = GetDistanceBetweenCoords(coords, vcoords, false)

				if IsAnyPedInVehicle(impound.vehicle) then
					ESX.ShowNotification("Mashin Ranande Darad")
					Wait(1000)
					lib.cancelProgress()
					impound.busy = false
					impound.vehicle = 0
				end

				if distance > 4 then
					ESX.ShowNotification("Mashin Mored Nazar Az Shoma Door Shod")
					lib.cancelProgress()
					impound.busy = false
					impound.vehicle = 0
				end
			end
		end
	end)
end

local function hijack(vehicle)
	if impound.Busy then return end
	if GetVehicleDoorLockStatus(vehicle) == 2 then
		impound.busy = true
		impoundBusyThread()
		impound.vehicle = vehicle
		if ESX.progressCircle(30000, true, true, { scenario = 'WORLD_HUMAN_WELDING', playEnter = true }) then
			ClearPedTasksImmediately(PlayerPedId())
			SetVehicleDoorsLocked(vehicle, 1)
			SetVehicleDoorsLockedForAllPlayers(vehicle, false)
			ESX.ShowNotification('The Vehicle Has Been Unlocked')
			impound.busy = false
			impound.vehicle = 0
		else
			ClearPedTasksImmediately(PlayerPedId())
			impound.busy = false
			impound.vehicle = 0
		end
	else
		TriggerEvent("chatMessage", "[SYSTEM]", { 255, 0, 0 }, "^0Dare Mashin Mored Nazar Ghofl Nist")
	end
end

local function ImpoundPolice(vehicle, time)
	if not impound.busy then
		impound.busy = true
		impoundBusyThread()
		impound.vehicle = vehicle
		if ESX.progressCircle(15000, true, true, { scenario = 'CODE_HUMAN_MEDIC_TEND_TO_DEAD', playEnter = true }) then
			ClearPedTasksImmediately(GetPlayerPed(-1))
			impound.busy = false
			impound.vehicle = 0
			ESX.Game.DeleteVehicle(vehicle)
		else
			ClearPedTasksImmediately(GetPlayerPed(-1))
			impound.busy = false
			impound.vehicle = 0
		end
	end
end

local function Clean(vehicle)
	NetworkRequestControlOfEntity(vehicle)
	local timeout = 2000
	while timeout > 0 and not NetworkHasControlOfEntity(vehicle) do
		Wait(100)
		timeout = timeout - 100
	end
	SetVehicleDirtLevel(vehicle, 0)
end

local function CleanVehicle(vehicle)
	if not impound.busy then
		impound.busy = true
		impoundBusyThread()
		impound.vehicle = vehicle
		if ESX.progressCircle(5000, true, true, { scenario = 'WORLD_HUMAN_MAID_CLEAN', playEnter = true}) then
			ClearPedTasksImmediately(PlayerPedId())
			Clean(vehicle)
			impound.busy = false
			impound.vehicle = 0
		else
			ClearPedTasksImmediately(PlayerPedId())
			impound.busy = false
			impound.vehicle = 0
		end
	end
end

local function Repair(vehicle)
	TriggerServerEvent('esx_vehiclecontol:fixcar', VehToNet(vehicle), ESX.Game.GetPlayersToSend(400))
end

RegisterNetEvent('esx_vehiclecontol:fixcarcl')
AddEventHandler('esx_vehiclecontol:fixcarcl', function(net)
	local vehicle = NetToVeh(net)
	if vehicle ~= 0 then
		ESX.SetVehicleFixed(vehicle)
		SetVehicleDeformationFixed(vehicle)
		SetVehicleUndriveable(vehicle, false)
		SetVehicleEngineOn(vehicle, true, true)
	end
end)

local function RepairVehicle(vehicle, _)
	if not impound.busy then
		impound.busy = true
		impoundBusyThread()
		impound.vehicle = vehicle
		if ESX.progressCircle(10000, true, true, { dict = 'mini@repair', clip = 'fixing_a_ped'}) then
			ClearPedTasksImmediately(PlayerPedId())
			if _ then
				if not ESX.DoesHaveItem('repairkit', 1) then
					return
				else
					TriggerServerEvent('s_jobs:removeItem', 'repairkit', 1, false)
				end
			end
			Repair(vehicle)
			impound.busy = false
			impound.vehicle = 0
		else
			ClearPedTasksImmediately(PlayerPedId())
			impound.busy = false
			impound.vehicle = 0
		end
	end
end

local function flip(vehicle)
	local try = 0
	CreateThread(function()
		while try < 5 do
			try = try + 1
			local roll = GetEntityRoll(vehicle)
			if (roll > 75.0 or roll < -75.0) then
				NetworkRequestControlOfEntity(vehicle)
				SetVehicleOnGroundProperly(vehicle)
			else
				break
			end
			Wait(1000)
		end
	end)
end

exports('repair', Repair)
exports("ImpoundPolice", ImpoundPolice)
exports("CleanVehicle", CleanVehicle)
exports("RepairVehicle", RepairVehicle)
exports('flip', flip)
exports('hijack', hijack)

local inVeh = false
local drawThread = false
local accessChecked = false
local currentVehicleMaxSpeed
local hotwire = {}
local currentVehicleTempMaxSpeed = {}
local vehicleChopedStatus = {}

local limit = {
	[1] = 16.88,
	[2] = 8.46,
	[3] = 3.05,
	[4] = 1.52,
}

local function IsBlackList(vehicle)
	if ConfigVehicleS.VehicleBlacklist[string.lower(GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)))] then
		return true
	else
		return false
	end
end

exports('setVehicleTempSpeed', function(k, v)
	currentVehicleTempMaxSpeed[k] = v
end)

local offLoop = true
local currentVehicle = 0
function inVehThread(vehicle)
	if DoesEntityExist(vehicle) then
		offLoop = true
		local counter = 0
		local plate = ESX.GetPlate(vehicle)
		ESX.TriggerServerCallback('chopshop:server:isChopped', function(choped)
			vehicleChopedStatus[plate] = choped
		end, plate)
		SetVehicleEngineOn(vehicle, false, true, true)
		CreateThread(function()
			while offLoop and currentVehicle == vehicle do
				Wait(0)
				if GetIsVehicleEngineRunning(vehicle) then
					SetVehicleEngineOn(vehicle, false, false, true)
				end
			end
			Wait(100)
			if inVeh then
				SetVehicleEngineOn(vehicle, true, false, false)
			end
		end)
		Wait(100)
		if vehicleChopedStatus[plate] then
			Citizen.CreateThread(function()
				while inVeh do
					if counter == 0 or counter == 45 or counter == 90 or counter == 120 then
						ESX.ShowNotification("In Mashin Engine Nadarad")
					end
					Citizen.Wait(1000)
					counter = counter + 1
				end
			end)
		end
		accessChecked = false
		CreateThread(function()
			currentVehicleMaxSpeed = GetVehicleHandlingFloat(vehicle, "CHandlingData", "fInitialDriveMaxFlatVel")
			local haveAccess = false
			local thread2 = false
			while inVeh do
				Wait(500)
				if not accessChecked and not haveAccess then
					accessChecked = true
					if canAccessToVehicle(vehicle) or hotwire[vehicle] or IsBlackList(vehicle) then
						haveAccess = true
					end
				end
				if haveAccess then
					drawThread = false
					offLoop = false
					if not thread2 then
						thread2 = true
						CreateThread(function()
							while inVeh and thread2 do
								Wait(500)
								local count = 0
								if IsVehicleTyreBurst(vehicle, 0, false) then
									count = count + 1
								end
								--Right Front
								if IsVehicleTyreBurst(vehicle, 1, false) then
									count = count + 1
								end
								--Left Rear
								if IsVehicleTyreBurst(vehicle, 4, false) then
									count = count + 1
								end
								--Right Rear
								if IsVehicleTyreBurst(vehicle, 5, false) then
									count = count + 1
								end
								local choped = vehicleChopedStatus[plate] or false
								if choped and count < 2 then
									currentVehicleTempMaxSpeed['chop'] = 12.26
								else
									currentVehicleTempMaxSpeed['chop'] = nil
								end
								if limit[count] then
									if (not choped or count >= 2) then
										if limit[count] * 3.6 then
											currentVehicleTempMaxSpeed['tire'] = limit[count]
										end
									end
								else
									currentVehicleTempMaxSpeed['tire'] = nil
								end
								local speed = currentVehicleMaxSpeed
								for k, v in pairs(currentVehicleTempMaxSpeed) do
									if not speed or v < speed then
										speed = v
									end
								end
								SetVehicleMaxSpeed(vehicle, speed or currentVehicleMaxSpeed)
							end
						end)
					end
				else
					if not drawThread then
						drawThread = true
						CreateThread(function()
							while drawThread do
								Wait(0)
								local vehpos = GetOffsetFromEntityInWorldCoords(vehicle, 0.0, 2.0, 1.0)
								ESX.Game.Utils.DrawText3D(vector3(vehpos.x, vehpos.y, vehpos.z), "[H] Hotwire", 2)
								if IsControlJustPressed(0, 74) then
									local ncz = Checkncz()
									if not ncz then
										ESX.TriggerServerCallback('chopshop:server:usePich', function(cb)
											if cb then
												if Hotwire() then
													accessChecked = false
													drawThread = false
													offLoop = false
												end
											end
										end)
									else
										ESX.ShowNotification('Shoma Nemitavanid Dar In Makan Dozdi Konid')
									end
								end
							end
						end)
					end
				end
			end
			offLoop = false
			drawThread = false
		end)
	end
end

AddEventHandler('enterVehicle', function(vehicle, isDriver)
	if isDriver and not inVeh then
		inVeh = true
		currentVehicle = vehicle
		inVehThread(vehicle)
	end
end)

AddEventHandler('exitVehicle', function(vehicle, isDriver)
	currentVehicle = 0
	inVeh = false
	offLoop = false
	currentVehicleTempMaxSpeed = {}
end)

AddEventHandler('hotwire:add', function(vehicle)
	hotwire[vehicle] = true
end)

function Hotwire()
	local vehicle = GetVehiclePedIsIn(PlayerPedId(), true)
	local hotwireShod = false
	if vehicle ~= nil and vehicle ~= 0 then
		if GetPedInVehicleSeat(vehicle, -1) == PlayerPedId() then
			IsHotwiring = true
			local dict = "anim@amb@clubhouse@tutorial@bkr_tut_ig3@"
			TaskPlayAnim(PlayerPedId(), 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@', 'machinic_loop_mechandplayer', 1.0, 4.0, -1, 49, 0, false, false, false)
			RequestAnimDict(dict)
			while not HasAnimDictLoaded(dict) do
				RequestAnimDict(dict)
				Citizen.Wait(100)
			end
			local challenge = false
			challenge = ESX.playMiniGame('skill_bar', {
				icon = "fa-solid fa-lock",
				orientation = 1,
				area_size = 4,
				perfect_area_size = 4,
				speed = 2.0,
				moving_icon = true,
				icon_speed = 5.0
			})
			print(challenge)
			if challenge then
				StopAnimTask(PlayerPedId(), "anim@amb@clubhouse@tutorial@bkr_tut_ig3@", "machinic_loop_mechandplayer", 1.0)
				IsHotwiring = false
				ESX.ShowNotification('Baraye Roshan Shodan W Ra Bezanid')
				hotwire[vehicle] = true
				Wait(2000)
				hotwireShod = true
				SetVehicleEngineOn(vehicle, true, false, true)
				Wait(1000)
				return hotwireShod
			else
				StopAnimTask(PlayerPedId(), "anim@amb@clubhouse@tutorial@bkr_tut_ig3@", "machinic_loop_mechandplayer", 1.0)
				ESX.ShowNotification('LockPick Shekast')
				hotwireShod = false
				IsHotwiring = false
			end
		end
	end
end

function HaveAccess(vehicle)
	local job = PlayerData.job.name:gsub('off', '')
	local vehiclejob = nil
	local kJob = Entity(vehicle).state.kJob
	for k, v in pairs(decorlist) do
		if kJob == v then
			vehiclejob = v
			break
		end
	end
	if vehiclejob then
		if JobAccess[job] and JobAccess[job][vehiclejob] then
			return true
		else
			return false
		end
	else
		return false
	end
end

exports("HaveAccess", HaveAccess)

RegisterNetEvent('codem-inventory:client:removeitemtoclientInventory', function(slot, amount)
	local inv = ESX.GetInventoryClient()
	if not inv then return end
	local item = inv[tostring(slot)]
	if not item then return end
	if item.name == 'carkey' and item.info and item.info.carplate then
		accessChecked = false
	end
end)

RegisterNetEvent('codem-inventory:client:clearinventory', function()
	accessChecked = false
end)

RegisterNetEvent("codem-inventory:client:additem", function(slot, itemData)
	if not itemData or itemData.name ~= 'carkey' or not itemData.info or not itemData.info.carplate then return end
	accessChecked = false
end)