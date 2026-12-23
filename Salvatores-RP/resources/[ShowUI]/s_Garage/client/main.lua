---------------- Locales ---------------------

ESX = nil
Citizen.CreateThread(function()
	while ESX == nil do
		TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
		Wait(0)
	end
end)
local vehs = {}
local damages = {}
local spawnedVehicles = {}

local ingarage = false


--------------------- ESX ---------------------

Citizen.CreateThread(function()
	while ESX.GetPlayerData().job == nil do
		Citizen.Wait(10)
	end
	Wait(100)
	ESX.PlayerData = ESX.GetPlayerData()
	addPeds()
end)


RegisterNetEvent('esx:setJob', function(job)
	ESX.PlayerData.job = job
end)


RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
	ESX.PlayerData = xPlayer
end)



local isVehicleBeingStored = {}

Citizen.CreateThread(function()
	---------- GET YTD Texure ----------
	if not HasStreamedTextureDictLoaded('tehran') then
		RequestStreamedTextureDict('tehran', true)
		while not HasStreamedTextureDictLoaded('tehran') do
			Wait(1)
		end
	end

	while true do
		local _sleep = true
		Citizen.Wait(1)
		local ply = PlayerPedId()
		local plycoords = GetEntityCoords(ply)

		for k, v in pairs(Config.Garages) do
			if IsPedInAnyVehicle(ply, true) then
				for _, coord in pairs(v.putvehicle) do
					local distance2 = GetDistanceBetweenCoords(coord, plycoords, true)
					if distance2 <= 50 then
						_sleep = false
						DrawMarker(9, coord.x, coord.y, coord.z + 2, 0.0, 0.0, 0.0, 90.0, 90.0, 90.0, 2.0, 2.0, 2.0, 255,
							255, 255, 255, true, true, 2, false, 'tehran', 'tehranroleplay', false)
						if distance2 < 5.0 then
							showHelp(Locales['putgarage'] .. k)
							if IsControlJustReleased(0, 38) then
								if not isVehicleBeingStored[ply] then
									local vehicle = GetVehiclePedIsUsing(PlayerPedId())
									local veh = GetVehiclePedIsIn(ply, false)
									local playerdrive = GetPedInVehicleSeat(veh, -1) == ply
									if playerdrive then
										local props               = ESX.Game.GetVehicleProperties(veh)
										local plate               = props.plate
										isVehicleBeingStored[ply] = true
										ESX.TriggerServerCallback('s_Garage:storeVehicle',
											function(valid, carInformation)
												if valid then
													local GetInfor = GetInformationGarage(carInformation, v)
													if GetInfor == 'done' then
														TaskLeaveVehicle(PlayerPedId(), vehicle, 0)
														while IsPedInVehicle(PlayerPedId(), vehicle, true) do
															Citizen.Wait(0)
														end
														SetVehicleEngineOn(vehicle, false, false, true)
														Citizen.Wait(500)
														damages[plate] = GetVehicleProperties(vehicle)
														NetworkFadeOutEntity(vehicle, true, true)
														Citizen.Wait(100)
														TriggerServerEvent("s_Garage:putInVehicle", props.plate, k, props, damages[plate])
														ESX.Game.DeleteVehicle(veh)
														notfiction(Locales['puted_garage'])
													else
														notfiction(GetInfor)
													end
												else
													notfiction(Locales['not_for_you'])
												end
												isVehicleBeingStored[ply] = false
											end, props)
									else
										notfiction(Locales['driver_seat'])
									end
								end
							end
						end
					end
				end
			end
		end
		if _sleep then Citizen.Wait(1000) end
	end
end)


OpenGarageNUI = function(garage, info)
	ESX.TriggerServerCallback("s_Garage:getVehiclesinGarage", function(veharray)
		if veharray[1] ~= nil then
			ingarage = true
			mashinhayemojod = {}

			for i = 1, #veharray do
				Wait(0)

				if IsModelInCdimage(joaat(veharray[i].props.model)) then
					table.insert(mashinhayemojod, veharray[i])
				else
					print('S_Garage System :' .. veharray[i].props.model)
					notfiction(Locales['Car_Not_Found_Model'])
				end
				veharray[i].label = GetDisplayNameFromVehicleModel(veharray[i].props.model)

				veharray[i].garageid = garage
			end

			SendNUIMessage({ action = 'open', veharray = mashinhayemojod })
		else
			notfiction(Locales['no_car'])
		end
	end, garage, info)
end

AddEventHandler('OpenGarageMenu', function(spawncoords, gang, type)
	OpenGarageNUIGang(spawncoords, gang, type)
end)

OpenGarageNUIGang = function(spawncoords, gang, type)
	ESX.TriggerServerCallback("s_Garage:getVehiclesinGarage2", function(veharray)
		if veharray[1] ~= nil then
			ingarage = true
			mashinhayemojod = {}

			for i = 1, #veharray do
				Wait(0)

				if IsModelInCdimage(joaat(veharray[i].props.model)) then
					table.insert(mashinhayemojod, veharray[i])
				else
					print('S_Garage System :' .. veharray[i].props.model)
					notfiction(Locales['Car_Not_Found_Model'])
				end
				veharray[i].label = GetDisplayNameFromVehicleModel(veharray[i].props.model)

				veharray[i].garageid = spawncoords
			end

			SendNUIMessage({ action = 'open2', veharray = mashinhayemojod })
		else
			notfiction(Locales['no_car'])
		end
	end, gang, type)
end

RegisterNUICallback('closemenu', function()
	ingarage = false
	CreateCam(false)
	DeleteVeh(vehs[0])
	vehs = {}
end)

RegisterNUICallback('preview', function(data, cb)
	ESX.TriggerServerCallback('s_Garage:getVehicledamage', function(damages)
		SpawnTempVehicle(data.props, data.garagename, damages)
	end, data.props.plate)
end)

RegisterNUICallback('previewgang', function(data, cb)
	ESX.TriggerServerCallback('s_Garage:getVehicledamage', function(damages)
		SpawnTempVehicleGang(data.props, data.spawncoords, damages)
	end, data.props.plate)
end)

RegisterNUICallback('spawn', function(data, cb)
	ingarage = false
	-- TriggerServerEvent('s_Garage:antidublicate', data.props.plate)
	ESX.TriggerServerCallback('s_Garage:getVehicledamage', function(damages)
		SpawnVehicle(data.props, data.garagename, damages)
	end, data.props.plate)

	DeleteVeh(vehs[0])
	vehs = {}
	CreateCam(false)
end)

RegisterNUICallback('spawngang', function(data, cb)
	ingarage = false
	Wait(math.random(50, 150))
	TriggerServerEvent('s_Garage:antidublicate', data.props.plate)
	ESX.TriggerServerCallback('s_Garage:getVehicledamage', function(damages)
		SpawnVehicleGang(data.props, data.spawncoords, damages)
	end, data.props.plate)

	DeleteVeh(vehs[0])
	vehs = {}
	CreateCam(false)
end)


SpawnVehicle = function(props, garage_id, damages)
	local spawned = false
	local spot = 1
	damages = damages or nil
	while not spawned do
		if ESX.Game.IsSpawnPointClear(Config.ParkingSpots[garage_id][spot].coords, 2) then
			ESX.Game.SpawnVehicle(props.model, Config.ParkingSpots[garage_id][spot].coords, Config.ParkingSpots[garage_id][spot].heading, function(vehicle)
					NetworkFadeInEntity(vehicle, 6)
					TaskWarpPedIntoVehicle(PlayerPedId(), vehicle, -1)
					ESX.Game.SetVehicleProperties(vehicle, props)

					if damages ~= nil then
						SetVehicleProperties(vehicle, damages)
					end
					TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)), GetVehicleNumberPlateText(vehicle))
				end)
			TriggerServerEvent("s_Garage:putOutVehicle", props.plate)
			notfiction(Locales['Vehicle_take_out'])
			spawned = true
		else
			spot = spot + 1
		end
		if spot > #Config.ParkingSpots[garage_id] then
			notfiction(Locales['spawn_loction_busy'])
			break
		end
	end
end

SpawnVehicleGang = function(props, garage_id, damages)
	damages = damages or nil

	local h = tonumber(garage_id.h) + 0.0

	ESX.Game.SpawnVehicle(props.model, vector3(garage_id.x, garage_id.y, garage_id.z), h, function(vehicle)
		NetworkFadeInEntity(vehicle, 6)
		TaskWarpPedIntoVehicle(PlayerPedId(), vehicle, -1)
		ESX.Game.SetVehicleProperties(vehicle, props)

		if damages ~= nil then
			SetVehicleProperties(vehicle, damages)
		end
		TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
			GetVehicleNumberPlateText(vehicle))
	end)
	TriggerServerEvent("s_Garage:putOutVehicle", props.plate)
	notfiction(Locales['Vehicle_take_out'])
end

SpawnLocalVehicle = function(modelName, coords, heading, cb)
	local model = (type(modelName) == 'number' and modelName or GetHashKey(modelName))

	Citizen.CreateThread(function()
		RequestModel(model)

		while not HasModelLoaded(model) do
			Citizen.Wait(0)
		end

		local vehicle = CreateVehicle(model, coords.x, coords.y, coords.z, heading, false, false)
		SetEntityAsMissionEntity(vehicle, true, false)
		SetVehicleHasBeenOwnedByPlayer(vehicle, true)
		SetVehicleNeedsToBeHotwired(vehicle, false)
		SetModelAsNoLongerNeeded(model)
		RequestCollisionAtCoord(coords.x, coords.y, coords.z)
		while not HasCollisionLoadedAroundEntity(vehicle) do
			RequestCollisionAtCoord(coords.x, coords.y, coords.z)
			Citizen.Wait(0)
		end
		SetVehRadioStation(vehicle, 'OFF')
		SetVehicleDoorsLocked(vehicle, 1)
		if cb ~= nil then
			cb(vehicle)
		end
	end)
end

SpawnTempVehicle = function(props, garage_id, damages)
	damages = damages or nil

	for i = 1, #spawnedVehicles do
		local vehicle = spawnedVehicles[i]
		DeleteVehicle(vehicle)
		if (DoesEntityExist(vehicle)) then
			DeleteEntity(vehicle)
		end
		table.remove(spawnedVehicles, 1)
	end
	DeleteSpawnedVehicles()

	WaitForVehicleToLoad(props.model)
	SpawnLocalVehicle(props.model, Config.Garages[garage_id].vehicle.spawn, Config.Garages[garage_id].vehicle.heading,
		function(vehicle)
			table.insert(spawnedVehicles, vehicle)
			CreateCam(true, vehicle)
			local vehstats = GetVehicleStats(vehicle)

			SendNUIMessage({ action = 'maxspeed', speed = vehstats })

			ESX.Game.SetVehicleProperties(vehicle, props)
			if damages ~= nil then
				SetVehicleProperties(vehicle, damages)
			end
			SendNUIMessage({ action = 'fuel', fuel = damages['fuelLevel'] })
			SendNUIMessage({ action = 'health', health = damages['engineHealth'] })
			FreezeEntityPosition(vehicle, true)
			SetModelAsNoLongerNeeded(props.model)
			while vehicle == nil do
				Citizen.Wait(1)
			end
			vehs[#vehs] = vehicle
		end)
	if DoesEntityExist(vehicle) then
		DeleteVeh(vehicle)
	end
	DeleteVeh(vehs[0])
end

SpawnTempVehicleGang = function(props, spawncoord, damages)
	damages = damages or nil

	for i = 1, #spawnedVehicles do
		local vehicle = spawnedVehicles[i]
		DeleteVehicle(vehicle)
		if (DoesEntityExist(vehicle)) then
			DeleteEntity(vehicle)
		end
		table.remove(spawnedVehicles, 1)
	end
	DeleteSpawnedVehicles()

	WaitForVehicleToLoad(props.model)

	local h = tonumber(spawncoord.h)

	if h % 1 == 0 then
		h = h + 0.0
	end

	SpawnLocalVehicle(props.model, vector3(spawncoord.x, spawncoord.y, spawncoord.z), h, function(vehicle)
		table.insert(spawnedVehicles, vehicle)
		CreateCam(true, vehicle)
		local vehstats = GetVehicleStats(vehicle)

		SendNUIMessage({ action = 'maxspeed', speed = vehstats })

		ESX.Game.SetVehicleProperties(vehicle, props)
		if damages ~= nil then
			SetVehicleProperties(vehicle, damages)
		end
		SendNUIMessage({ action = 'fuel', fuel = damages['fuelLevel'] })
		SendNUIMessage({ action = 'health', health = damages['engineHealth'] })
		FreezeEntityPosition(vehicle, true)
		SetModelAsNoLongerNeeded(props.model)
		while vehicle == nil do
			Citizen.Wait(1)
		end
		vehs[#vehs] = vehicle
	end)
	if DoesEntityExist(vehicle) then
		DeleteVeh(vehicle)
	end
	DeleteVeh(vehs[0])
end

function DeleteVeh(vehicle)
	NetworkRequestControlOfEntity(vehicle)
	local timeout = 2000
	Wait(10)
	while timeout > 0 and not NetworkHasControlOfEntity(vehicle) do
		Wait(100)
		timeout = timeout - 100
	end
	Wait(10)
	SetEntityAsMissionEntity(vehicle, true, true)
	Wait(10)
	local timeout = 2000
	while timeout > 0 and not IsEntityAMissionEntity(vehicle) do
		Wait(100)
		timeout = timeout - 100
	end
	Wait(10)
	DeleteVehicle(vehicle)
	Wait(10)
	if (DoesEntityExist(vehicle)) then
		DeleteEntity(vehicle)
	end
end

function GetVehicleStats(vehicle)
	local data
	local fInitialDriveMaxFlatVel = GetVehicleHandlingFloat(vehicle, 'CHandlingData', 'fInitialDriveMaxFlatVel')
	data = math.ceil(fInitialDriveMaxFlatVel * 1.3)
	return data
end

function DeleteSpawnedVehicles()
	while #spawnedVehicles > 0 do
		local vehicle = spawnedVehicles[1]
		DeleteVeh(vehicle)
		table.remove(spawnedVehicles, 1)
	end
end

function WaitForVehicleToLoad(modelHash)
	modelHash = (type(modelHash) == 'number' and modelHash or GetHashKey(modelHash))

	if not HasModelLoaded(modelHash) then
		RequestModel(modelHash)

		BeginTextCommandBusyspinnerOn('STRING')
		AddTextComponentSubstringPlayerName(Locales['Vehicle_Loading'])
		EndTextCommandBusyspinnerOn(4)

		while not HasModelLoaded(modelHash) do
			Citizen.Wait(0)
			DisableAllControlActions(0)
		end
		BusyspinnerOff()
	end
end

SetVehicleProperties = function(vehicle, vehicleProps)
	ESX.SetVehicleEngineHealth(vehicle, vehicleProps["engineHealth"] and vehicleProps["engineHealth"] + 0.0 or 1000.0)
	SetVehicleBodyHealth(vehicle, vehicleProps["bodyHealth"] and vehicleProps["bodyHealth"] + 0.0 or 1000.0)
	SetVehicleFuelLevel(vehicle, vehicleProps["fuelLevel"] and vehicleProps["fuelLevel"] + 0.0 or 1000.0)
	if Config.UseLegacyFuel then
		exports[Config.LegacyFuelExport]:SetFuel(vehicle, vehicleProps["fuelLevel"])
	else
		SetVehicleFuelLevel(vehicle, vehicleProps["fuelLevel"] and vehicleProps["fuelLevel"] + 0.0 or 1000.0)
	end

	if vehicleProps["windows"] then
		for windowId = 1, 6, 1 do
			if vehicleProps["windows"][windowId] == false then
				SmashVehicleWindow(vehicle, windowId - 1)
			end
		end
	end

	if vehicleProps["tyres"] then
		for tyreId = 1, 7, 1 do
			if vehicleProps["tyres"][tyreId] ~= false then
				SetVehicleTyreBurst(vehicle, tyreId, true, 1000)
			end
		end
	end

	if vehicleProps["doors"] then
		for doorId = 0, 5, 1 do
			if vehicleProps["doors"][doorId] ~= false then
				SetVehicleDoorBroken(vehicle, doorId - 1, true)
			end
		end
	end
end


GetVehicleProperties = function(vehicle)
	if DoesEntityExist(vehicle) then
		local vehicleProps = {}

		vehicleProps["tyres"] = {}
		vehicleProps["windows"] = {}
		vehicleProps["doors"] = {}

		for id = 1, 7 do
			local tyreId = IsVehicleTyreBurst(vehicle, id, false)

			if tyreId then
				vehicleProps["tyres"][#vehicleProps["tyres"] + 1] = tyreId

				if tyreId == false then
					tyreId = IsVehicleTyreBurst(vehicle, id, true)
					vehicleProps["tyres"][#vehicleProps["tyres"]] = tyreId
				end
			else
				vehicleProps["tyres"][#vehicleProps["tyres"] + 1] = false
			end
		end

		for id = 0, 9 do
			local windowId = IsVehicleWindowIntact(vehicle, id)

			if windowId ~= nil then
				vehicleProps["windows"][#vehicleProps["windows"] + 1] = windowId
			else
				vehicleProps["windows"][#vehicleProps["windows"] + 1] = true
			end
		end

		for id = 0, 5 do
			local doorId = IsVehicleDoorDamaged(vehicle, id)

			if doorId then
				vehicleProps["doors"][#vehicleProps["doors"] + 1] = doorId
			else
				vehicleProps["doors"][#vehicleProps["doors"] + 1] = false
			end
		end

		vehicleProps["engineHealth"] = GetVehicleEngineHealth(vehicle)
		vehicleProps["bodyHealth"] = GetVehicleBodyHealth(vehicle)
		if Config.UseLegacyFuel then
			vehicleProps["fuelLevel"] = exports[Config.LegacyFuelExport]:GetFuel(vehicle)
		else
			vehicleProps["fuelLevel"] = GetVehicleFuelLevel(vehicle)
		end
		return vehicleProps
	end
end

exports('GetVehicleProperties', GetVehicleProperties)

CreateCam = function(valid, playerVeh)
	if valid then
		SetNuiFocus(true, true)
		local customVehicle = playerVeh
		SetVehicleOnGroundProperly(customVehicle)
		local vehPos = GetEntityCoords(customVehicle)
		local vehClass = GetVehicleClass(customVehicle)
		local offset

		if vehClass == 14 then                 -- Boat
			offset = vector3(-15.0, 20.0, 10.0)
		elseif vehClass == 15 or vehClass == 16 then -- Plane/Heli
			offset = vector3(10.0, 20.0, 10.0)
		elseif vehClass == 8 then              -- Motorcycle
			offset = vector3(-3.0, 5.0, 5.0)
		else
			offset = vector3(-3.0, 5.0, 3.0)
		end

		local camPos = GetOffsetFromEntityInWorldCoords(customVehicle, offset)
		local headingToObject = GetHeadingFromVector_2d(vehPos.x - camPos.x, vehPos.y - camPos.y)
		SetVehicleEngineOn(customVehicle, true, true)
		local cam = CreateCamWithParams('DEFAULT_SCRIPTED_CAMERA', camPos.x, camPos.y, camPos.z - 2, -15.0, 0.0,
			headingToObject + 10, GetGameplayCamFov(), false, 2)
		SetCamActive(cam, true)
		DisplayHud(false)
		DisplayRadar(false)
		TriggerEvent('s_hud:show/hide', 'hide')
		RenderScriptCams(true, true, 1000, true, true)
	else
		SetNuiFocus(false, false)
		TriggerEvent('s_hud:show/hide', 'show')
		RenderScriptCams(false, true, 1000, false, false)
		DestroyAllCams(true)
		ClearFocus()
		DisplayHud(true)
		DisplayRadar(true)
	end
end



----------------------------------
---       IMPOUND              ---
----------------------------------
Citizen.CreateThread(function()
	for k, v in pairs(Config.impound.CarPounds) do
		if v.PoundPoint.blip then
			local blip = AddBlipForCoord(v.PoundPoint.x, v.PoundPoint.y, v.PoundPoint.z)
			SetBlipSprite(blip, Config.impound.BlipPound.Sprite)
			SetBlipColour(blip, Config.impound.BlipPound.Color)
			SetBlipScale(blip, Config.impound.BlipPound.Scale)
			SetBlipAsShortRange(blip, true)
			BeginTextCommandSetBlipName("STRING")
			AddTextComponentSubstringPlayerName('Impound')
			EndTextCommandSetBlipName(blip)
		end


		CreateThread(function()
			local playerPed, playerCoords, distance, sleep
			while true do
				sleep = 1000
				playerPed = PlayerPedId()
				playerCoords = GetEntityCoords(playerPed)

				distance = #(playerCoords - vector3(v.PoundPoint.x, v.PoundPoint.y, v.PoundPoint.z))
				if distance < 10 then
					sleep = 0

					local marker = Config.impound.PoundMarker
					DrawMarker(6, v.PoundPoint.x, v.PoundPoint.y, v.PoundPoint.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
						marker.x, marker.y, marker.z, marker.r, marker.g, marker.b, 500, false, true, 2, false, nil, nil,
						false)
					DrawMarker(39, v.PoundPoint.x, v.PoundPoint.y, v.PoundPoint.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
						marker.x, marker.y, marker.z, marker.r, marker.g, marker.b, 500, false, true, 2, false, false,
						false, false)

					if distance < marker.x then
						ESX.ShowHelpNotification('Dokme ~INPUT_PICKUP~ To Open Menu Impound')
						if IsControlJustPressed(0, 38) then
							ShowCarPoundMenu()
						end
					end
				end

				Wait(sleep)
			end
		end)
	end
end)


function ShowCarPoundMenu()
	local elements = {}

	table.insert(elements,
		{
			label = "Impound Car" .. " ($" .. Config.impound.CarPoundPrice .. ")",
			value = 'return_owned_cars'
		})
	table.insert(elements,
		{
			label = "Impound Boats" .. " ($" .. Config.impound.BoatPoundPrice .. ")",
			value = 'return_owned_boats'
		})
	table.insert(elements,
		{
			label = "Impound Aircraft" .. " ($" .. Config.impound.AircraftPoundPrice .. ")",
			value = 'return_owned_aircrafts'
		})


	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'car_pound_menu', {
		title    = 'Impound',
		align    = 'top-left',
		elements = elements
	}, function(data, menu)
		local action = data.current.value

		if action == 'return_owned_cars' then
			ReturnOwnedCarsMenu()
		elseif action == 'return_owned_boats' then
			ReturnOwnedBoatsMenu()
		elseif action == 'return_owned_aircrafts' then
			ReturnOwnedAircraftsMenu()
		end
	end, function(data, menu)
		menu.close()
	end)
end

function ReturnOwnedCarsMenu()
	ESX.UI.Menu.CloseAll()
	ESX.TriggerServerCallback('billing:invoice:server:count-by-recipient', function(count)
		if count > 0 then
			ESX.chatMessage('Shoma Baraye Estefade Az Impound Bayad Tamam Ghabz Haye Khod Ra Pardakht Konid')
		else
			ESX.TriggerServerCallback('s_Garage:getOutOwnedCars', function(ownedCars)
				local elements = {}
				table.insert(elements, { label = ' Pelak | Esm Mashin |', value = "title" })
				for _, v in pairs(ownedCars) do
					local hashVehicule = v.model
					local vehicleName  = GetDisplayNameFromVehicleModel(hashVehicule)
					local plate        = v.plate
					local labelvehicle
					labelvehicle       = plate .. ' | ' .. vehicleName .. ' | '
					table.insert(elements, { label = labelvehicle, value = v })
				end
				ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'return_owned_car', {
					title    = 'Impound Mashin',
					align    = 'left',
					elements = elements
				}, function(data, menu)
					if data.current.value ~= "title" then
						ESX.TriggerServerCallback('s_Garage:checkMoney', function(hasEnoughMoney)
							if hasEnoughMoney then
								TriggerServerEvent('s_Garage:StartFindingVehicle', data.current.value.plate,
									'cars')
								ESX.UI.Menu.CloseAll()
							else
								ESX.ShowNotification('Shoma Poul Kafi Nadarid!')
							end
						end, 'cars')
					end
				end, function(data, menu)
					menu.close()
				end)
			end)
		end
	end, ESX.PlayerData.identifier)
end

function ReturnOwnedBoatsMenu()
	ESX.UI.Menu.CloseAll()
	ESX.TriggerServerCallback('billing:invoice:server:count-by-recipient', function(count)
		if count > 0 then
			ESX.chatMessage('Shoma Baraye Estefade Az Impound Bayad Tamam Ghabz Haye Khod Ra Pardakht Konid')
		else
			ESX.TriggerServerCallback('s_Garage:getOutOwnedBoats', function(ownedBoats)
				local elements = {}
				table.insert(elements, { label = 'Pelak | Esm Mashin |', value = "title" })
				for _, v in pairs(ownedBoats) do
					local hashVehicule = v.model
					local vehicleName  = GetDisplayNameFromVehicleModel(hashVehicule)
					local plate        = v.plate
					local labelvehicle
					labelvehicle       = plate .. ' | ' .. vehicleName .. ' | '
					table.insert(elements, { label = labelvehicle, value = v })
				end
				ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'return_owned_boat', {
					title    = 'Boat Impound',
					align    = 'left',
					elements = elements
				}, function(data, menu)
					ESX.TriggerServerCallback('s_Garage:checkMoney', function(hasEnoughMoney)
						if hasEnoughMoney then
							TriggerServerEvent('s_Garage:StartFindingVehicle', data.current.value.plate,
								'boats')
							ESX.UI.Menu.CloseAll()
						else
							ESX.ShowNotification('Shoma Poul Kafi Nadarid!')
						end
					end, 'boats')
				end, function(data, menu)
					menu.close()
				end)
			end)
		end
	end, ESX.PlayerData.identifier)
end

function ReturnOwnedAircraftsMenu()
	ESX.UI.Menu.CloseAll()
	ESX.TriggerServerCallback('billing:invoice:server:count-by-recipient', function(count)
		if count > 0 then
			ESX.chatMessage('Shoma Baraye Estefade Az Impound Bayad Tamam Ghabz Haye Khod Ra Pardakht Konid')
		else
			ESX.TriggerServerCallback('s_Garage:getOutOwnedAircrafts', function(ownedAircrafts)
				local elements = {}
				table.insert(elements, { label = 'Pelak | Esm Mashin |', value = "title" })
				for _, v in pairs(ownedAircrafts) do
					local hashVehicule = v.model
					local vehicleName  = GetDisplayNameFromVehicleModel(hashVehicule)
					local plate        = v.plate
					local labelvehicle
					labelvehicle       = plate .. ' | ' .. vehicleName .. ' | '
					table.insert(elements, { label = labelvehicle, value = v })
				end
				ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'return_owned_aircraft', {
					title    = 'Aircraft Impound',
					align    = 'left',
					elements = elements
				}, function(data, menu)
					ESX.TriggerServerCallback('s_Garage:checkMoney', function(hasEnoughMoney)
						if hasEnoughMoney then
							TriggerServerEvent('s_Garage:StartFindingVehicle', data.current.value.plate,
								'aircrafts')
							ESX.UI.Menu.CloseAll()
						else
							ESX.ShowNotification('Shoma Poul Kafi Nadarid!')
						end
					end, 'aircraft')
				end, function(data, menu)
					menu.close()
				end)
			end)
		end
	end, ESX.PlayerData.identifier)
end

RegisterNetEvent('s_Garage:FindVehicle')
AddEventHandler('s_Garage:FindVehicle', function(plate)
	local vehicles = ESX.Game.GetVehicles()
	local entity
	for _, v in ipairs(vehicles) do
		local plateText = GetVehicleNumberPlateText(v)
		if plateText then
			if plate == ESX.Math.Trim(plateText) then
				entity = v
				break
			end
		end
	end

	if entity then
		carModel = GetEntityModel(entity)
		carName = GetDisplayNameFromVehicleModel(carModel)
		NetworkRequestControlOfEntity(entity)

		local timeout = 2000
		while timeout > 0 and not NetworkHasControlOfEntity(entity) do
			Citizen.Wait(100)
			timeout = timeout - 100
		end

		SetEntityAsMissionEntity(entity, true, true)

		local timeout = 2000
		while timeout > 0 and not IsEntityAMissionEntity(entity) do
			Citizen.Wait(100)
			timeout = timeout - 100
		end

		if IsVehicleSeatFree(entity, -1) then
			DeleteVehicle(entity)
			if (DoesEntityExist(entity)) then
				DeleteEntity(entity)
			end
			TriggerServerEvent('s_Garage:ResponseFindVehicle', true, plate)
		else
			TriggerServerEvent('s_Garage:ResponseFindVehicle', false, plate)
		end
	end
end)
