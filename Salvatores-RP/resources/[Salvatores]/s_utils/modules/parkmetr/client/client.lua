local parkMeterPreviewVehicles = {}
local bParkMeterPreviewThread = false
local blockedModels = {
    [`stockade`] = true,
}

local function parkMeterPreviewThread()
    if not bParkMeterPreviewThread then
        bParkMeterPreviewThread = true
        CreateThread(function()
            while ESX.TableLength(parkMeterPreviewVehicles) > 0 do
                Wait(10)
                for k, v in pairs(parkMeterPreviewVehicles) do
                    SetEntityCollision(v, false, true)
                end
            end
            bParkMeterPreviewThread = false
        end)
    end
end

local function setVehicleDamages(car, damages)
	damages = json.decode(damages)

	for i = 0, GetVehicleNumberOfWheels(car) do
        if damages['burst_tires'] then
            if damages['burst_tires'][i] then
                SetVehicleTyreBurst(car, damages['burst_tires'][i], true, 1000.0)
            end
        end
	end

	for i = 0, 7 do
        if damages['damaged_windows'] then
            if damages['damaged_windows'][i] then
                SmashVehicleWindow(car, damages['damaged_windows'][i])
            end
        end
	end

	for i = 0, GetNumberOfVehicleDoors(car) do 
        if damages['broken_doors'] then
			if damages['broken_doors'][i] then
                SetVehicleDoorBroken(car, damages['broken_doors'][i], true)
            end
        end
	end

    if damages['body_health'] then
        SetVehicleBodyHealth(car, damages['body_health'])
    end
    if damages['engine_health'] then
        ESX.SetVehicleEngineHealth(car, damages['engine_health'])
    end
end

local function getVehicleDamages(vehicle)
	local damages 	   = {['damaged_windows'] = {}, ['burst_tires'] = {}, ['broken_doors'] = {}, ['body_health'] = GetVehicleBodyHealth(vehicle), ['engine_health'] = GetVehicleEngineHealth(vehicle)}

	for i = 0, GetVehicleNumberOfWheels(vehicle) do
		if IsVehicleTyreBurst(vehicle, i, false) then table.insert(damages['burst_tires'], i) end
	end
	for i = 0, 7 do
		if not IsVehicleWindowIntact(vehicle, i) then table.insert(damages['damaged_windows'], i) end
	end
	for i = 0, GetNumberOfVehicleDoors(vehicle) do
		if IsVehicleDoorDamaged(vehicle, i) then table.insert(damages['broken_doors'], i) end
	end
	return damages
end

local function parkVehicleMeter(key, vehicle)
    if exports['s_utils']:canAccessToVehicle(vehicle) and DoesEntityExist(vehicle) and NetworkGetEntityIsNetworked(vehicle) then
        ESX.TriggerServerCallback('ParkMeter:CheckUsed', function(used)
            if used then
                ESX.ShowNotification('Shoma Yek Mashin Dar In Garage Gozashtid')
            else
                local model = GetEntityModel(vehicle)
                if blockedModels[model] then
                    ESX.ShowNotification('Shoma Nmitavanid In Mashin Ra Dar ParkMeter Park Konid')
                    return
                end
                local plate = ESX.GetPlate(vehicle)
                local damages = getVehicleDamages(vehicle)
                local prop = ESX.Game.GetVehicleProperties(vehicle)
                ESX.Game.DeleteVehicle(vehicle)
                ESX.Game.SpawnLocalVehicle(prop.model, configparkmeter.ParkMeter[key].coords, configparkmeter.ParkMeter[key].coords.w, function(vehicle)
                    while not DoesEntityExist(vehicle) do Wait(0) end
                    ESX.Game.SetVehicleProperties(vehicle, prop)
                    SetEntityAlpha(vehicle, 204, true)
                    FreezeEntityPosition(vehicle, true)
                    parkMeterPreviewVehicles[plate] = vehicle
                    parkMeterPreviewThread()
                end)
                TriggerServerEvent('ParkMeter:Set', key, plate, prop, json.encode(damages))
                ESX.ShowNotification('Mashin Ba Movafaghiat Park Shod')
            end
        end, key)
    end
end

AddEventHandler('exitVehicle', function(vehicle, isDriver)
	if isDriver then
		local nearMeter = nil
		local coords = GetEntityCoords(PlayerPedId())
		for k, v in pairs(configparkmeter.ParkMeter) do
			if type(v) == 'table' and v.range then
				if #(coords - v.coords.xyz) < v.range and (not nearMeter or nearMeter.distance > #(coords - v.coords.xyz)) then
					nearMeter = { k = k, distance = #(coords - v.coords.xyz) }
				end
			end
		end
		if nearMeter then
			ESX.TriggerServerCallback('ParkMeter:CheckUsed', function(used)
				if not used then
					CreateThread(function()
						local active = true
						local timer = 15
						CreateThread(function()
							while active do
								Wait(1000)
								if #(GetEntityCoords(PlayerPedId()) - GetEntityCoords(vehicle)) > 5.0 then
									timer -= 1
									if timer <= 0 then
										active = false
										parkVehicleMeter(nearMeter.k, vehicle, true)
									end
								end
							end
						end)
						while DoesEntityExist(vehicle) and not GetIsVehicleEngineRunning(vehicle) and active do
							ESX.Game.Utils.DrawText3D(GetEntityCoords(vehicle) + vec(0, 0, 1), timer, 3)
							Wait(0)
						end
						active = false
					end)
				end
			end, nearMeter.k)
		end
	end
end)

Citizen.CreateThread(function()
    waitForLoad()
    for k, v in pairs(configparkmeter.ParkMeter) do
        ESX.RegisterPoint(v.coords.xyz, 10, 1.5, 'e', {
            type = 24,
            size = 1.0,
            color = { 0, 191, 255, 255 },
            up = false,
            rotate = true,
            camera = false,
        },
        {
            type = 3,
            text = 'Dokme ~INPUT_CONTEXT~ Jahat Estefade Az Park',
        },
        {
            Enter = function()
                key = k
                if ESX.isDead() then return end
                local vehicle = GetVehiclePedIsIn(PlayerPedId())
                if GetEntitySpeed(vehicle) * 3.6 > 10 then
                    return ESX.ShowNotification('برای پارک ابتدا ماشین را متوقف کنید')
                end
                if vehicle ~= 0 then
                    local seat = GetPedInVehicleSeat(vehicle, -1)
                    if seat == PlayerPedId() then
                        if not ESX.checkCooldown('parkMeter', 6000) then return ESX.ShowNotification('Spam Nakonid') end
                        if exports['s_utils']:canAccessToVehicle(vehicle) then
                            if ESX.progressCircle(3000, false, true) then
                                parkVehicleMeter(key, vehicle)
                            end
                        else
                            ESX.ShowNotification('Shoma Nemitavanid In Mashin Ra Park Konid')
                        end
                    else
                        ESX.ShowNotification('Shoma Ranande Mashin Nistid')
                    end
                else
                    if not ESX.checkCooldown('parkMeter', 6000) then return ESX.ShowNotification('Spam Nakonid')end
                    ESX.TriggerServerCallback('ParkMeter:CheckUsed', function(used)
                        if used then
                            if ESX.progressCircle(math.random(1000, 4000), false, true) then
                                if not ESX.checkCooldown('parkMeter2', 6000) then return ESX.ShowNotification('Spam Nakonid') end
                                local spawnCoord = nil
                                if v.outputCoords and #v.outputCoords > 0 then
                                    local shuffled = {}
                                    for _, c in ipairs(v.outputCoords) do
                                        shuffled[#shuffled + 1] = c
                                    end
                                    for i = #shuffled, 2, -1 do
                                        local j = math.random(1, i)
                                        shuffled[i], shuffled[j] = shuffled[j], shuffled[i]
                                    end
                                    for _, c in ipairs(shuffled) do
                                        if ESX.Game.IsSpawnPointClear(c.xyz, 2) then
                                            spawnCoord = c
                                            break
                                        end
                                    end
                                else
                                    if ESX.Game.IsSpawnPointClear(v.coords.xyz, 2) then
                                        spawnCoord = v.coords
                                    end
                                end
                                if spawnCoord then
                                    TriggerServerEvent('ParkMeter:Set', key, used.plate, nil)
                                    if parkMeterPreviewVehicles[used.prop.plate] then
                                        ESX.Game.DeleteVehicle(parkMeterPreviewVehicles[used.prop.plate])
                                        parkMeterPreviewVehicles[used.prop.plate] = nil
                                    end
                                    Wait(300)
                                    ESX.Game.SpawnVehicle(used.prop.model, spawnCoord.xyz, spawnCoord.w, function(callback_vehicle)
                                        ESX.Game.SetVehicleProperties(callback_vehicle, used.prop)
                                        SetVehRadioStation(callback_vehicle, "OFF")
                                        TaskWarpPedIntoVehicle(GetPlayerPed(-1), callback_vehicle, -1)
                                        while GetVehiclePedIsIn(PlayerPedId()) ~= callback_vehicle do Wait(0) end
                                        TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(callback_vehicle)), used.prop.plate)
                                        setVehicleDamages(callback_vehicle, used.damages)
                                    end)
                                else
                                    ESX.ShowNotification('In Makan Jahat Spawn Mashin Por Ast')
                                end
                            end
                        else
                            ESX.ShowNotification('Shoma Mashini Dar In Garage Nazashtid')
                        end
                    end, key)
                end
            end,
            In = nil,
            Out = nil
        })
    end
    for k, v in pairs(configparkmeter.ParkMeter) do
        local blip = AddBlipForCoord(v.coords.x, v.coords.y, v.coords.z)
        SetBlipSprite(blip, 267)
        SetBlipDisplay(blip, 5)
        SetBlipScale(blip, 0.3)
        SetBlipColour(blip, 74)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString('Park Meter')
        EndTextCommandSetBlipName(blip)
        Citizen.Wait(10)
    end
end)