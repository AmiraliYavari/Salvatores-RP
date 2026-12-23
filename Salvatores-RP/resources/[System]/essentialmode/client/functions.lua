local antiSpam = {}
ESX.checkCooldown = function(key, time)
	if antiSpam[key] then
		return false
	else
		antiSpam[key] = true
		SetTimeout(time, function()
			antiSpam[key] = nil
		end)
		return true
	end
end

ESX.IsPlayerLoaded = function()
	return ESX.PlayerLoaded
end

ESX.GetPlayerData = function()
	return ESX.PlayerData
end

ESX.SetPlayerData = function(key, val)
	ESX.PlayerData[key] = val
end

ESX.SetPlayerState = function(key, val)
	LocalPlayer.state:set(key, val, true)
end

ESX.GetPlayerState = function(id, key)
	return Player(id or ESX.PlayerData.source).state[key]
end

ESX.ShowNotification = function(msg, types, title, time)
	if not msg then return end
	title = title or "Salvatores RP"
	type = type or "info"
	time = time or 5000
	TriggerEvent('esx_Notification:SendNotification', msg, title, types, time)
end

ESX.hmShowNotification = function(msg)
	SetNotificationTextEntry('STRING')
	AddTextComponentSubstringWebsite(msg)
	local notification = DrawNotification(false, true)
	Citizen.SetTimeout(3000, function()
		RemoveNotification(notification)
	end)
end

ESX.ShowMissionText = function(tx)
	ClearPrints()
	SetTextEntry_2("STRING")
	AddTextComponentString(tx)
	DrawSubtitleTimed(8000, 1)
end

ESX.ShowAdvancedNotification = function(title, subject, msg, icon, iconType)
	SetNotificationTextEntry('STRING')
	AddTextComponentSubstringWebsite(msg)
	SetNotificationMessage(icon, icon, false, iconType, title, subject)
	DrawNotification(false, false)
end

ESX.ShowHelpNotification = function(msg)
	if not IsHelpMessageOnScreen() then
		BeginTextCommandDisplayHelp('STRING')
		AddTextComponentSubstringWebsite(msg)
		EndTextCommandDisplayHelp(0, false, true, -1)
	end
end

ESX.ShowFloatingHelpNotification = function(msg, coords)
	AddTextEntry('esxFloatingHelpNotification', msg)
	SetFloatingHelpTextWorldPosition(1, coords)
	SetFloatingHelpTextStyle(1, 1, 2, -1, 3, 0)
	BeginTextCommandDisplayHelp('esxFloatingHelpNotification')
	EndTextCommandDisplayHelp(2, false, false, -1)
end

ESX.UI.HUD.SetDisplay = function(opacity)
	SendNUIMessage({
		action  = 'setHUDDisplay',
		opacity = opacity
	})
end

ESX.UI.HUD.RegisterElement = function(name, index, priority, html, data)
	local found = false

	for i = 1, #ESX.UI.HUD.RegisteredElements, 1 do
		if ESX.UI.HUD.RegisteredElements[i] == name then
			found = true
			break
		end
	end

	if found then
		return
	end

	table.insert(ESX.UI.HUD.RegisteredElements, name)

	SendNUIMessage({
		action   = 'insertHUDElement',
		name     = name,
		index    = index,
		priority = priority,
		html     = html,
		data     = data
	})

	ESX.UI.HUD.UpdateElement(name, data)
end

ESX.UI.HUD.RemoveElement = function(name)
	for i = 1, #ESX.UI.HUD.RegisteredElements, 1 do
		if ESX.UI.HUD.RegisteredElements[i] == name then
			table.remove(ESX.UI.HUD.RegisteredElements, i)
			break
		end
	end

	SendNUIMessage({
		action = 'deleteHUDElement',
		name   = name
	})
end

ESX.UI.HUD.UpdateElement = function(name, data)
	SendNUIMessage({
		action = 'updateHUDElement',
		name   = name,
		data   = data,
	})
end

ESX.UI.Menu.RegisterType = function(type, open, close)
	ESX.UI.Menu.RegisteredTypes[type] = {
		open  = open,
		close = close,
	}
end

ESX.UI.Menu.Open = function(type, namespace, name, data, submit, cancel, change, close)
	local menu      = {}

	menu.type       = type
	menu.namespace  = namespace
	menu.name       = name
	menu.data       = data
	menu.submit     = submit
	menu.cancel     = cancel
	menu.change     = change

	menu.close      = function()
		ESX.UI.Menu.RegisteredTypes[type].close(namespace, name)
		for i = 1, #ESX.UI.Menu.Opened, 1 do
			if ESX.UI.Menu.Opened[i] ~= nil then
				if ESX.UI.Menu.Opened[i].type == type and ESX.UI.Menu.Opened[i].namespace == namespace and ESX.UI.Menu.Opened[i].name == name then
					ESX.UI.Menu.Opened[i] = nil
				end
			end
		end
		if close ~= nil then
			close()
		end
	end

	menu.update     = function(query, newData)
		for i = 1, #menu.data.elements, 1 do
			local match = true
			for k, v in pairs(query) do
				if menu.data.elements[i][k] ~= v then
					match = false
				end
			end
			if match then
				for k, v in pairs(newData) do
					menu.data.elements[i][k] = v
				end
			end
		end
	end

	menu.refresh    = function()
		ESX.UI.Menu.RegisteredTypes[type].open(namespace, name, menu.data)
	end

	menu.setElement = function(i, key, val)
		menu.data.elements[i][key] = val
	end

	table.insert(ESX.UI.Menu.Opened, menu)
	ESX.UI.Menu.RegisteredTypes[type].open(namespace, name, data)

	return menu
end

ESX.UI.Menu.Close = function(type, namespace, name)
	for i = 1, #ESX.UI.Menu.Opened, 1 do
		if ESX.UI.Menu.Opened[i] ~= nil then
			if ESX.UI.Menu.Opened[i].type == type and ESX.UI.Menu.Opened[i].namespace == namespace and ESX.UI.Menu.Opened[i].name == name then
				ESX.UI.Menu.Opened[i].close()

				ESX.UI.Menu.Opened[i] = nil
			end
		end
	end
end

ESX.UI.Menu.CloseAll = function()
	for i = 1, #ESX.UI.Menu.Opened, 1 do
		if ESX.UI.Menu.Opened[i] ~= nil then
			ESX.UI.Menu.Opened[i].close()

			ESX.UI.Menu.Opened[i] = nil
		end
	end
end

ESX.UI.Menu.GetOpened = function(type, namespace, name)
	for i = 1, #ESX.UI.Menu.Opened, 1 do
		if ESX.UI.Menu.Opened[i] ~= nil then
			if ESX.UI.Menu.Opened[i].type == type and ESX.UI.Menu.Opened[i].namespace == namespace and ESX.UI.Menu.Opened[i].name == name then
				return ESX.UI.Menu.Opened[i]
			end
		end
	end
end

ESX.UI.Menu.OpenCount = function()
	return #ESX.UI.Menu.Opened
end

ESX.UI.Menu.GetOpenedMenus = function()
	return ESX.UI.Menu.Opened
end

ESX.UI.Menu.IsOpen = function(type, namespace, name)
	return ESX.UI.Menu.GetOpened(type, namespace, name) ~= nil
end

ESX.UI.ShowInventoryItemNotification = function(add, item, count)
	SendNUIMessage({
		action = 'inventoryNotification',
		add    = add,
		item   = item,
		count  = count
	})
end

ESX.EntityFaceEntity = function(entity1, entity2)
	local p1 = GetEntityCoords(entity1, true)
	local p2 = GetEntityCoords(entity2, true)
	local dx = p2.x - p1.x
	local dy = p2.y - p1.y
	local heading = GetHeadingFromVector_2d(dx, dy)
	SetEntityHeading(entity1, heading)
end

ESX.registerCommand = function(command, cb, helper)
	RegisterCommand(command, cb)
	if helper then
		TriggerEvent('chat:addSuggestion', ('/%s'):format(command), helper.help, helper.args)
	end
end
ESX.RegisterCommand = ESX.registerCommand

ESX.GetPlayerPed = function(player)
	local timeout = 4000
	while timeout > 0 and GetPlayerPed(player) == 0 do
		Wait(100)
		timeout = timeout - 100
	end
	return GetPlayerPed(player)
end

function ESX.DisableKey(key, state)
	exports['essentialmode']:disablecontrol(key, state)
end

ESX.Src = function()
	return GetPlayerServerId(PlayerId())
end

ESX.FormatCoord = function(coord)
	if coord == nil then
		return "unknown"
	end
	return tonumber(string.format("%.2f", coord))
end

ESX.GetCoordsString = function(vec4)
	if vec4 == true or type(vec4) == 'vector4' then
		local coords = type(vec4) == 'vector4' and vec4 or GetEntityCoords(PlayerPedId())
		return ('vec(%s, %s, %s, %s)'):format(ESX.FormatCoord(coords.x), ESX.FormatCoord(coords.y), ESX.FormatCoord(coords.z), ESX.FormatCoord(GetEntityHeading(PlayerPedId())))
	else
		local coords = type(vec4) == 'vector3' and vec4 or GetEntityCoords(PlayerPedId())
		return ('vec(%s, %s, %s)'):format(ESX.FormatCoord(coords.x), ESX.FormatCoord(coords.y), ESX.FormatCoord(coords.z))
	end
end

ESX.SetEntityHealth = function(entity, health)
	exports['s_core']:whiteStuff('health', 5000)
	SetEntityHealth(entity, health)
end

ESX.SetVehicleFixed = function(vehicle)
	exports['s_core']:whiteStuff('car', 5000)
	SetVehicleFixed(vehicle)
end

ESX.SetVehicleEngineHealth = function(vehicle, health)
	exports['s_core']:whiteStuff('car', 5000)
	SetVehicleEngineHealth(vehicle, health)
end

ESX.isVehicleDriver = function()
	local ped = PlayerPedId()
	local vehicle = GetVehiclePedIsIn(ped)
	if vehicle ~= 0 then
		if GetPedInVehicleSeat(vehicle, -1) == ped then
			return vehicle
		else
			return false
		end
	else
		return false
	end
end

ESX.chatMessage = function(message)
	TriggerEvent('chatMessage', "[SYSTEM]", { 255, 0, 0 }, " " .. (message or ''))
end

ESX.Game.SpawnLocalPed = function(ptype, model, coords, heading, cb)
	local model = (type(model) == 'number' and model or GetHashKey(model))
	RequestModel(model)
	while not HasModelLoaded(model) do
		Citizen.Wait(0)
	end
	local ped = CreatePed(ptype, model, coords.x, coords.y, coords.z, heading or 0, false, false)
	if cb ~= nil then
		cb(ped)
	end
	return ped
end

ESX.Game.MiniMapPos = function()
	local aspect_ratio = GetAspectRatio(0)
	local res_x, res_y = GetActiveScreenResolution()
	local xscale = 1.0 / res_x
	local yscale = 1.0 / res_y
	local Minimap = {}

	SetScriptGfxAlign(string.byte('L'), string.byte('B'))
	local gfx_x, gfx_y = GetScriptGfxPosition(0, 0)
	ResetScriptGfxAlign()
	Minimap.width = (xscale * (res_x / (4 * aspect_ratio))) * res_x
	Minimap.height = yscale * (res_y / 5.674)
	Minimap.left_x = gfx_x
	Minimap.bottom_y = gfx_y
	Minimap.top_y = (Minimap.bottom_y - Minimap.height) * res_y
	Minimap.height = Minimap.height * res_y
	Minimap.x = Minimap.left_x * res_x
	return Minimap
end

ESX.Game.GetPedMugshot = function(ped, transparent)
	if not DoesEntityExist(ped) then
		return
	end
	local mugshot = transparent and RegisterPedheadshotTransparent(ped) or RegisterPedheadshot(ped)
	while not IsPedheadshotReady(mugshot) do
		Wait(0)
	end
	return mugshot, GetPedheadshotTxdString(mugshot)
end

ESX.Game.GetPlayersToSend = function(area)
	local players       = ESX.Game.GetPlayers()
	local playersInArea = {}
	local coords        = GetEntityCoords(PlayerPedId())
	for i = 1, #players, 1 do
		local target       = GetPlayerPed(players[i])
		local targetCoords = GetEntityCoords(target)
		local distance     = GetDistanceBetweenCoords(targetCoords, coords.x, coords.y, coords.z, true)
		if distance <= area then
			table.insert(playersInArea, GetPlayerServerId(players[i]))
		end
	end
	return playersInArea
end

ESX.CountNearbyJob = function(job, dis)
    local count = 0
    for k2, v2 in ipairs(GetActivePlayers()) do
        if v2 ~= PlayerId() and ESX.GetDistance(GetEntityCoords(GetPlayerPed(v2)), GetEntityCoords(PlayerPedId())) < dis then
            local playerJob = ESX.GetPlayerState(GetPlayerServerId(v2), 'job')
            if playerJob == job then
                count = count + 1
            end
        end
        Wait(1)
    end
    return count
end

ESX.Game.Teleport = function(entity, coords, cb, placeOnGround)
	RequestCollisionAtCoord(coords.x, coords.y, coords.z)
	while not HasCollisionLoadedAroundEntity(entity) do
		RequestCollisionAtCoord(coords.x, coords.y, coords.z)
		Citizen.Wait(0)
	end
	SetEntityCoords(entity, coords.x, coords.y, coords.z)
	if coords.w then
		SetEntityHeading(entity, coords.w)
	end
	if cb ~= nil then
		cb()
	end
end

ESX.Game.SpawnObject = function(model, coords, cb, await)
	local model = (type(model) == 'number' and model or GetHashKey(model))
	local p = await and promise.new()
	CreateThread(function()
		ESX.Streaming.RequestModel(model)
		local obj = CreateObject(model, coords.x, coords.y, coords.z, true, false, true)
		SetModelAsNoLongerNeeded(model)
		if coords.w then
			SetEntityHeading(obj, coords.w)
		end
		if cb ~= nil then
			cb(obj)
		end
		if p then
			p:resolve(obj)
		end
	end)
	if await then
		return Citizen.Await(p)
	end
end

ESX.Game.SpawnLocalObject = function(model, coords, cb, await)
	local model = (type(model) == 'number' and model or GetHashKey(model))
	local p = promise.new()
	CreateThread(function()
		ESX.Streaming.RequestModel(model)
		local obj = CreateObject(model, coords.x, coords.y, coords.z, false, false, true)
		SetModelAsNoLongerNeeded(model)
		if coords.w then
			SetEntityHeading(obj, coords.w)
		end
		p:resolve(obj)
		if cb then
			cb(obj)
		end
	end)
	if await then
		return Citizen.Await(p)
	end
end

ESX.showTextUI = function(message, pos, data)
	lib.showTextUI(message, {
		position = pos or 'bottom-center',
		icon = data and data.icon or nil,
		style = {
			borderRadius = data and data.Radius or 5,
			backgroundColor = data and data.BColor or 'FF696969',
			color = data and data.Color or 'white',
		}
	})
end

ESX.hideTextUI = function()
	lib.hideTextUI()
end

ESX.progressCircle = function(duration, canCancel, disableMove, anim)
	if canCancel == nil then canCancel = false end
	if disableMove == nil then disableMove = false end
	return lib.progressCircle({
		duration = duration,
		position = 'bottom',
		useWhileDead = false,
		canCancel = canCancel,
		allowFalling = true,
		allowRagdoll = true,
		disable = {
			car = disableMove,
			move = disableMove,
			combat = disableMove,
		},
		anim = anim
	})
end

ESX.playMiniGame = function(game, gameData)
	local p = promise.new()
	exports['s_minigame']:start_game({
		game = game,
		data = gameData or {}
	}, function(result)
		if not result then
			p:resolve(false)
			return
		end
		p:resolve(result.success == true)
	end)
	return Citizen.Await(p)
end

ESX.Game.DeleteVehicle = function(vehicle)
	NetworkRequestControlOfEntity(vehicle)

	local timeout = 2000
	while timeout > 0 and not NetworkHasControlOfEntity(vehicle) do
		Wait(100)
		timeout = timeout - 100
	end

	SetEntityAsMissionEntity(vehicle, true, true)

	local timeout = 2000
	while timeout > 0 and not IsEntityAMissionEntity(vehicle) do
		Wait(100)
		timeout = timeout - 100
	end
	TriggerServerEvent("garage:removeKeys", GetVehicleNumberPlateText(vehicle))
	Citizen.InvokeNative(0xEA386986E786A54F, Citizen.PointerValueIntInitialized(vehicle))
	DeleteEntity(vehicle)
end

ESX.Game.DeleteObject = function(object)
	ESX.Game.DeleteEntity(object)
end

ESX.Game.DeleteEntity = function(entity, server)
	if DoesEntityExist(entity) then
		if GetEntityType(entity) == 2 then
			TriggerServerEvent("garage:removeKeys", GetVehicleNumberPlateText(entity))
		end
		if (not NetworkGetEntityIsNetworked(entity) or NetworkHasControlOfEntity(entity)) and not server then
			SetEntityAsMissionEntity(entity, false, true)
			DeleteEntity(entity)
		else
			ESX.TriggerServerEvent('esx:DeleteEntity', NetworkGetNetworkIdFromEntity(entity))
		end
	end
end

ESX.Game.DeleteLocalObject = function(object)
	SetEntityAsMissionEntity(object, false, true)
	DeleteObject(object)
end

ESX.Game.SpawnVehicle = function(modelName, coords, heading, cb)
	local model = (type(modelName) == 'number' and modelName or GetHashKey(modelName))
	Citizen.CreateThread(function()
		RequestModel(model)
		while not HasModelLoaded(model) do
			Citizen.Wait(0)
		end
		local vehicle = CreateVehicle(model, coords.x, coords.y, coords.z, heading, true, false)
		local id      = NetworkGetNetworkIdFromEntity(vehicle)
		SetNetworkIdCanMigrate(id, true)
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
		SetDisableVehiclePetrolTankDamage(vehicle, true)
		if cb ~= nil then
			cb(vehicle)
		end
	end)
end

ESX.Game.SpawnLocalVehicle = function(modelName, coords, heading, cb)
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
		if cb ~= nil then
			cb(vehicle)
		end
	end)
end

ESX.Game.GetObjects = function()
	return GetGamePool('CObject')
end

ESX.Game.GetClosestObject = function(filter, coords)
	local objects         = ESX.Game.GetObjects()
	local closestDistance = -1
	local closestObject   = -1
	local filter          = filter
	local coords          = coords

	if type(filter) == 'string' then
		if filter ~= '' then
			filter = { filter }
		end
	end

	if coords == nil then
		local playerPed = PlayerPedId()
		coords          = GetEntityCoords(playerPed)
	end

	for i = 1, #objects, 1 do
		local foundObject = false
		if filter == nil or (type(filter) == 'table' and #filter == 0) then
			foundObject = true
		else
			local objectModel = GetEntityModel(objects[i])
			for j = 1, #filter, 1 do
				if objectModel == GetHashKey(filter[j]) then
					foundObject = true
				end
			end
		end

		if foundObject then
			local objectCoords = GetEntityCoords(objects[i])
			local distance     = GetDistanceBetweenCoords(objectCoords, coords.x, coords.y, coords.z, true)
			if closestDistance == -1 or closestDistance > distance then
				closestObject   = objects[i]
				closestDistance = distance
			end
		end
	end
	return closestObject, closestDistance
end

ESX.Game.GetPlayers = function()
	local players = {}
	for _, player in ipairs(GetActivePlayers()) do
		local ped = GetPlayerPed(player)
		if DoesEntityExist(ped) then
			table.insert(players, player)
		end
	end
	return players
end

ESX.Game.DoesPlayerExistInArea = function(source)
	local Players = GetActivePlayers()
	for k, v in pairs(Players) do
		if GetPlayerServerId(v) == source then
			return true
		end
	end
	return false
end

ESX.Game.PlayerExist = function(src)
	local Players = GetActivePlayers()
	for k, v in pairs(Players) do
		if GetPlayerServerId(v) == src then
			return true
		end
	end
	return false
end
ESX.Game.DoesPlayerExist = ESX.Game.PlayerExist

ESX.Game.GetClosestPlayer = function(coords)
	local players         = ESX.Game.GetPlayers()
	local closestDistance = -1
	local closestPlayer   = -1
	local coords          = coords
	local usePlayerPed    = false
	local playerPed       = PlayerPedId()
	local playerId        = PlayerId()
	if coords == nil then
		usePlayerPed = true
		coords       = GetEntityCoords(playerPed)
	end
	for i = 1, #players, 1 do
		local target = GetPlayerPed(players[i])
		if (not usePlayerPed or (usePlayerPed and players[i] ~= playerId)) and IsEntityVisible(target) then
			local targetCoords = GetEntityCoords(target)
			local distance     = GetDistanceBetweenCoords(targetCoords, coords.x, coords.y, coords.z, true)
			if closestDistance == -1 or closestDistance > distance then
				closestPlayer   = players[i]
				closestDistance = distance
			end
		end
	end
	return closestPlayer, closestDistance
end

ESX.Game.GetPlayersInArea = function(coords, area)
	local players       = ESX.Game.GetPlayers()
	local playersInArea = {}
	for i = 1, #players, 1 do
		local target       = GetPlayerPed(players[i])
		local targetCoords = GetEntityCoords(target)
		local distance     = GetDistanceBetweenCoords(targetCoords, coords.x, coords.y, coords.z, true)
		if distance <= area then
			table.insert(playersInArea, players[i])
		end
	end
	return playersInArea
end

ESX.Game.GetVehicles = function()
	return GetGamePool('CVehicle')
end

ESX.Game.GetClosestVehicle = function(coords)
	local vehicles        = ESX.Game.GetVehicles()
	local closestDistance = -1
	local closestVehicle  = -1
	local coords          = coords
	if coords == nil then
		local playerPed = PlayerPedId()
		coords          = GetEntityCoords(playerPed)
	end
	for i=1, #vehicles, 1 do
		local vehicleCoords = GetEntityCoords(vehicles[i])
		local distance      = GetDistanceBetweenCoords(vehicleCoords, coords.x, coords.y, coords.z, true)
		if closestDistance == -1 or closestDistance > distance then
			closestVehicle  = vehicles[i]
			closestDistance = distance
		end
	end
	return closestVehicle, closestDistance
end

ESX.Game.GetVehiclesInArea = function(coords, area)
	local vehicles       = ESX.Game.GetVehicles()
	local vehiclesInArea = {}
	for i = 1, #vehicles, 1 do
		local vehicleCoords = GetEntityCoords(vehicles[i])
		local distance      = GetDistanceBetweenCoords(vehicleCoords, coords.x, coords.y, coords.z, true)
		if distance <= area and NetworkGetEntityIsNetworked(vehicles[i]) then
			table.insert(vehiclesInArea, vehicles[i])
		end
	end
	return vehiclesInArea
end

ESX.Game.getVehicleFromRadius = function(area)
	local vehicles    = ESX.Game.GetVehicles()
	local nearVehicle = nil
	local coords      = GetEntityCoords(PlayerPedId())
	for i = 1, #vehicles, 1 do
		local vehicleCoords = GetEntityCoords(vehicles[i])
		local distance      = GetDistanceBetweenCoords(vehicleCoords, coords.x, coords.y, coords.z, true)
		if distance <= area then
			if nearVehicle == nil or nearVehicle.distance > distance then
				nearVehicle = { vehicle = vehicles[i], distance = distance }
			end
		end
	end
	return nearVehicle
end

ESX.Game.GetObjectsInArea = function(coords, area)
	local objects       = ESX.Game.GetObjects()
	local objectsInArea = {}
	for i = 1, #objects, 1 do
		local objectsCoords = GetEntityCoords(objects[i])
		local distance      = #(objectsCoords - coords.xyz)
		if distance <= area then
			table.insert(objectsInArea, objects[i])
		end
	end
	return objectsInArea
end

ESX.Game.GetCameraCoords = function(distance)
	local rot = GetGameplayCamRot(2)
	local coord = GetGameplayCamCoord()
	local tZ = rot.z * 0.0174532924
	local tX = rot.x * 0.0174532924
	local num = math.abs(math.cos(tX))
	newCoordX = coord.x + (-math.sin(tZ)) * (num + distance)
	newCoordY = coord.y + (math.cos(tZ)) * (num + distance)
	newCoordZ = coord.z + (math.sin(tX) * 8.0)
	return newCoordX, newCoordY, newCoordZ
end

ESX.Game.GetVehicleInDirection = function(distance)
	local playerPed = PlayerPedId()
	local entityHit = nil
	local camCoords = GetGameplayCamCoord()
	local farCoordsX, farCoordsY, farCoordsZ = ESX.Game.GetCameraCoords(distance or 4)
	local RayHandle = StartShapeTestRay(camCoords.x, camCoords.y, camCoords.z, farCoordsX, farCoordsY, farCoordsZ, -1, playerPed, 0)
	local numRayHandle, hit, endCoords, surfaceNormal, entityHit = GetShapeTestResult(RayHandle)
	if hit == 1 and GetEntityType(entityHit) == 2 then
		return entityHit
	end
	return 0
end

ESX.Game.IsSpawnPointClear = function(coords, radius)
	local vehicles = ESX.Game.GetVehiclesInArea(coords, radius)
	return #vehicles == 0
end

ESX.Game.GetPeds = function(ignoreList)
	local ignoreList = ignoreList or {}
	local peds       = {}
	for ped in EnumeratePeds() do
		local found = false
		for j = 1, #ignoreList, 1 do
			if ignoreList[j] == ped then
				found = true
			end
		end
		if not found then
			table.insert(peds, ped)
		end
	end
	return peds
end

ESX.Game.GetClosestPed = function(coords, ignoreList)
	local ignoreList      = ignoreList or {}
	local peds            = ESX.Game.GetPeds(ignoreList)
	local closestDistance = -1
	local closestPed      = -1
	for i = 1, #peds, 1 do
		local pedCoords = GetEntityCoords(peds[i])
		local distance  = GetDistanceBetweenCoords(pedCoords, coords.x, coords.y, coords.z, true)

		if closestDistance == -1 or closestDistance > distance then
			closestPed      = peds[i]
			closestDistance = distance
		end
	end
	return closestPed, closestDistance
end

ESX.Game.GetVehicleProperties = function(vehicle)
	if DoesEntityExist(vehicle) then
		local colorPrimary, colorSecondary = GetVehicleColours(vehicle)
		local pearlescentColor, wheelColor = GetVehicleExtraColours(vehicle)
		local extras = {}
		local Ccolor1, Ccolor2 = false, false
		for id = 0, 25 do
			if DoesExtraExist(vehicle, id) then
				local state = IsVehicleExtraTurnedOn(vehicle, id) == 1
				extras[tostring(id)] = state
			end
		end

		if GetIsVehiclePrimaryColourCustom(vehicle) then
			Ccolor1 = table.pack(GetVehicleCustomPrimaryColour(vehicle))
		end
		if GetIsVehicleSecondaryColourCustom(vehicle) then
			Ccolor2 = table.pack(GetVehicleCustomSecondaryColour(vehicle))
		end

		return {
			model             = GetEntityModel(vehicle),

			plate             = ESX.Math.Trim(GetVehicleNumberPlateText(vehicle)),
			plateIndex        = GetVehicleNumberPlateTextIndex(vehicle),

			bodyHealth        = ESX.Math.Round(GetVehicleBodyHealth(vehicle), 1),
			engineHealth      = ESX.Math.Round(GetVehicleEngineHealth(vehicle), 1),

			fuelLevel         = ESX.Math.Round(GetVehicleFuelLevel(vehicle), 1),
			dirtLevel         = ESX.Math.Round(GetVehicleDirtLevel(vehicle), 1),
			color1            = colorPrimary,
			color2            = colorSecondary,
			Ccolor1           = Ccolor1,
			Ccolor2           = Ccolor2,

			pearlescentColor  = pearlescentColor,
			wheelColor        = wheelColor,

			wheels            = GetVehicleWheelType(vehicle),
			windowTint        = GetVehicleWindowTint(vehicle),
			xenonColor        = GetVehicleXenonLightsColour(vehicle),

			neonEnabled       = {
				IsVehicleNeonLightEnabled(vehicle, 0),
				IsVehicleNeonLightEnabled(vehicle, 1),
				IsVehicleNeonLightEnabled(vehicle, 2),
				IsVehicleNeonLightEnabled(vehicle, 3)
			},

			neonColor         = table.pack(GetVehicleNeonLightsColour(vehicle)),
			extras            = extras,
			tyreSmokeColor    = table.pack(GetVehicleTyreSmokeColor(vehicle)),

			modSpoilers       = GetVehicleMod(vehicle, 0),
			modFrontBumper    = GetVehicleMod(vehicle, 1),
			modRearBumper     = GetVehicleMod(vehicle, 2),
			modSideSkirt      = GetVehicleMod(vehicle, 3),
			modExhaust        = GetVehicleMod(vehicle, 4),
			modFrame          = GetVehicleMod(vehicle, 5),
			modGrille         = GetVehicleMod(vehicle, 6),
			modHood           = GetVehicleMod(vehicle, 7),
			modFender         = GetVehicleMod(vehicle, 8),
			modRightFender    = GetVehicleMod(vehicle, 9),
			modRoof           = GetVehicleMod(vehicle, 10),

			modEngine         = GetVehicleMod(vehicle, 11),
			modBrakes         = GetVehicleMod(vehicle, 12),
			modTransmission   = GetVehicleMod(vehicle, 13),
			modHorns          = GetVehicleMod(vehicle, 14),
			modSuspension     = GetVehicleMod(vehicle, 15),
			modArmor          = GetVehicleMod(vehicle, 16),

			modTurbo          = IsToggleModOn(vehicle, 18),
			modSmokeEnabled   = IsToggleModOn(vehicle, 20),
			modXenon          = IsToggleModOn(vehicle, 22),

			modFrontWheels    = GetVehicleMod(vehicle, 23),
			modBackWheels     = GetVehicleMod(vehicle, 24),

			modPlateHolder    = GetVehicleMod(vehicle, 25),
			modVanityPlate    = GetVehicleMod(vehicle, 26),
			modTrimA          = GetVehicleMod(vehicle, 27),
			modOrnaments      = GetVehicleMod(vehicle, 28),
			modDashboard      = GetVehicleMod(vehicle, 29),
			modDial           = GetVehicleMod(vehicle, 30),
			modDoorSpeaker    = GetVehicleMod(vehicle, 31),
			modSeats          = GetVehicleMod(vehicle, 32),
			modSteeringWheel  = GetVehicleMod(vehicle, 33),
			modShifterLeavers = GetVehicleMod(vehicle, 34),
			modAPlate         = GetVehicleMod(vehicle, 35),
			modSpeakers       = GetVehicleMod(vehicle, 36),
			modTrunk          = GetVehicleMod(vehicle, 37),
			modHydrolic       = GetVehicleMod(vehicle, 38),
			modEngineBlock    = GetVehicleMod(vehicle, 39),
			modAirFilter      = GetVehicleMod(vehicle, 40),
			modStruts         = GetVehicleMod(vehicle, 41),
			modArchCover      = GetVehicleMod(vehicle, 42),
			modAerials        = GetVehicleMod(vehicle, 43),
			modTrimB          = GetVehicleMod(vehicle, 44),
			modTank           = GetVehicleMod(vehicle, 45),
			modWindows        = GetVehicleMod(vehicle, 46),
			modLivery         = GetVehicleMod(vehicle, 48),
			livery            = GetVehicleLivery(vehicle)
		}
	else
		return
	end
end

ESX.Game.SetVehicleProperties = function(vehicle, props)
	if DoesEntityExist(vehicle) then
		local colorPrimary, colorSecondary = GetVehicleColours(vehicle)
		local pearlescentColor, wheelColor = GetVehicleExtraColours(vehicle)
		SetVehicleModKit(vehicle, 0)

		if props.plate then SetVehicleNumberPlateText(vehicle, props.plate) end
		if props.plateIndex then SetVehicleNumberPlateTextIndex(vehicle, props.plateIndex) end
		if props.bodyHealth then SetVehicleBodyHealth(vehicle, props.bodyHealth + 0.0) end
		if props.engineHealth then ESX.SetVehicleEngineHealth(vehicle, props.engineHealth + 0.0) end
		if props.fuelLevel then SetVehicleFuelLevel(vehicle, props.fuelLevel + 0.0) end
		if props.dirtLevel then SetVehicleDirtLevel(vehicle, props.dirtLevel + 0.0) end
		if props.color1 then SetVehicleColours(vehicle, props.color1, colorSecondary) end
		if props.color2 then SetVehicleColours(vehicle, props.color1 or colorPrimary, props.color2) end
		if props.Ccolor1 then
			SetVehicleCustomPrimaryColour(vehicle, props.Ccolor1[1], props.Ccolor1[2], props.Ccolor1
				[3])
		end
		if props.Ccolor2 then
			SetVehicleCustomSecondaryColour(vehicle, props.Ccolor2[1], props.Ccolor2[2],
				props.Ccolor2[3])
		end
		if props.pearlescentColor then SetVehicleExtraColours(vehicle, props.pearlescentColor, wheelColor) end
		if props.wheelColor then
			SetVehicleExtraColours(vehicle, props.pearlescentColor or pearlescentColor,
				props.wheelColor)
		end
		if props.wheels then SetVehicleWheelType(vehicle, props.wheels) end
		if props.windowTint then SetVehicleWindowTint(vehicle, props.windowTint) end

		if props.neonEnabled then
			SetVehicleNeonLightEnabled(vehicle, 0, props.neonEnabled[1])
			SetVehicleNeonLightEnabled(vehicle, 1, props.neonEnabled[2])
			SetVehicleNeonLightEnabled(vehicle, 2, props.neonEnabled[3])
			SetVehicleNeonLightEnabled(vehicle, 3, props.neonEnabled[4])
		end

		if props.extras then
			for id, enabled in pairs(props.extras) do
				if enabled then
					SetVehicleExtra(vehicle, tonumber(id), 0)
				else
					SetVehicleExtra(vehicle, tonumber(id), 1)
				end
			end
		end

		if props.neonColor then
			SetVehicleNeonLightsColour(vehicle, props.neonColor[1], props.neonColor[2],
				props.neonColor[3])
		end
		if props.xenonColor then SetVehicleXenonLightsColour(vehicle, props.xenonColor) end
		if props.modSmokeEnabled then ToggleVehicleMod(vehicle, 20, true) end
		if props.tyreSmokeColor then
			SetVehicleTyreSmokeColor(vehicle, props.tyreSmokeColor[1], props.tyreSmokeColor[2],
				props.tyreSmokeColor[3])
		end
		if props.modSpoilers then SetVehicleMod(vehicle, 0, props.modSpoilers, false) end
		if props.modFrontBumper then SetVehicleMod(vehicle, 1, props.modFrontBumper, false) end
		if props.modRearBumper then SetVehicleMod(vehicle, 2, props.modRearBumper, false) end
		if props.modSideSkirt then SetVehicleMod(vehicle, 3, props.modSideSkirt, false) end
		if props.modExhaust then SetVehicleMod(vehicle, 4, props.modExhaust, false) end
		if props.modFrame then SetVehicleMod(vehicle, 5, props.modFrame, false) end
		if props.modGrille then SetVehicleMod(vehicle, 6, props.modGrille, false) end
		if props.modHood then SetVehicleMod(vehicle, 7, props.modHood, false) end
		if props.modFender then SetVehicleMod(vehicle, 8, props.modFender, false) end
		if props.modRightFender then SetVehicleMod(vehicle, 9, props.modRightFender, false) end
		if props.modRoof then SetVehicleMod(vehicle, 10, props.modRoof, false) end
		if props.modEngine then SetVehicleMod(vehicle, 11, props.modEngine, false) end
		if props.modBrakes then SetVehicleMod(vehicle, 12, props.modBrakes, false) end
		if props.modTransmission then SetVehicleMod(vehicle, 13, props.modTransmission, false) end
		if props.modHorns then SetVehicleMod(vehicle, 14, props.modHorns, false) end
		if props.modSuspension then SetVehicleMod(vehicle, 15, props.modSuspension, false) end
		if props.modArmor then SetVehicleMod(vehicle, 16, props.modArmor, false) end
		if props.modTurbo then ToggleVehicleMod(vehicle, 18, props.modTurbo) end
		if props.modXenon then ToggleVehicleMod(vehicle, 22, props.modXenon) end
		if props.modFrontWheels then SetVehicleMod(vehicle, 23, props.modFrontWheels, false) end
		if props.modBackWheels then SetVehicleMod(vehicle, 24, props.modBackWheels, false) end
		if props.modPlateHolder then SetVehicleMod(vehicle, 25, props.modPlateHolder, false) end
		if props.modVanityPlate then SetVehicleMod(vehicle, 26, props.modVanityPlate, false) end
		if props.modTrimA then SetVehicleMod(vehicle, 27, props.modTrimA, false) end
		if props.modOrnaments then SetVehicleMod(vehicle, 28, props.modOrnaments, false) end
		if props.modDashboard then SetVehicleMod(vehicle, 29, props.modDashboard, false) end
		if props.modDial then SetVehicleMod(vehicle, 30, props.modDial, false) end
		if props.modDoorSpeaker then SetVehicleMod(vehicle, 31, props.modDoorSpeaker, false) end
		if props.modSeats then SetVehicleMod(vehicle, 32, props.modSeats, false) end
		if props.modSteeringWheel then SetVehicleMod(vehicle, 33, props.modSteeringWheel, false) end
		if props.modShifterLeavers then SetVehicleMod(vehicle, 34, props.modShifterLeavers, false) end
		if props.modAPlate then SetVehicleMod(vehicle, 35, props.modAPlate, false) end
		if props.modSpeakers then SetVehicleMod(vehicle, 36, props.modSpeakers, false) end
		if props.modTrunk then SetVehicleMod(vehicle, 37, props.modTrunk, false) end
		if props.modHydrolic then SetVehicleMod(vehicle, 38, props.modHydrolic, false) end
		if props.modEngineBlock then SetVehicleMod(vehicle, 39, props.modEngineBlock, false) end
		if props.modAirFilter then SetVehicleMod(vehicle, 40, props.modAirFilter, false) end
		if props.modStruts then SetVehicleMod(vehicle, 41, props.modStruts, false) end
		if props.modArchCover then SetVehicleMod(vehicle, 42, props.modArchCover, false) end
		if props.modAerials then SetVehicleMod(vehicle, 43, props.modAerials, false) end
		if props.modTrimB then SetVehicleMod(vehicle, 44, props.modTrimB, false) end
		if props.modTank then SetVehicleMod(vehicle, 45, props.modTank, false) end
		if props.modWindows then SetVehicleMod(vehicle, 46, props.modWindows, false) end
		if (props.modLivery) then SetVehicleMod(vehicle, 48, props.modLivery, false) end
		if (props.livery) then SetVehicleLivery(vehicle, props.livery) end
	end
end

ESX.AddBlipForCoord = function(coords, scale, type, color, text, display, short)
	blip = AddBlipForCoord(coords.x, coords.y, coords.z)
	SetBlipSprite(blip, type)
	SetBlipDisplay(blip, display or 4)
	SetBlipScale(blip, scale or 1.0)
	SetBlipColour(blip, color or 1)
	SetBlipAsShortRange(blip, short == nil and true or short)
	BeginTextCommandSetBlipName("STRING")
	AddTextComponentString(text)
	EndTextCommandSetBlipName(blip)
	local resource = GetInvokingResource()
	if resource then
		if not ESX.resourceBlips[resource] then ESX.resourceBlips[resource] = {} end
		table.insert(ESX.resourceBlips[resource], blip)
	end
	return blip
end

ESX.Game.CreateMarker = function(coords, r, g, b, a, radius, type2)
	local radius2 = type(radius) == 'table' and radius[1] or radius
	local checkPoint = CreateCheckpoint(type2 or 45, coords, coords, radius2, r, g, b, a, 0)
	if type(radius) == 'table' then
		SetCheckpointCylinderHeight(checkPoint, radius[1], radius[2], radius[3])
	else
		SetCheckpointCylinderHeight(checkPoint, radius, radius, radius)
	end
	local key = coords.x .. coords.y .. coords.z
	if ESX.CheckPoints[key] then
		DeleteCheckpoint(ESX.CheckPoints[key])
	end
	ESX.CheckPoints[key] = checkPoint
	return key
end

ESX.Game.ChangeMarkerColor = function(id, r, g, b, a)
	if ESX.CheckPoints[id] then
		SetCheckpointRgba(ESX.CheckPoints[id], r, g, b, a)
	end
end

ESX.Game.DeleteMarker = function(coords)
	local key = coords.x .. coords.y .. coords.z
	if ESX.CheckPoints[key] then
		DeleteCheckpoint(ESX.CheckPoints[key])
		ESX.CheckPoints[key] = nil
	end
end

local function GetMaxSize(zoneRadius)
	return math.floor(math.max(4500.0 + 8192.0, 0.0) / zoneRadius + math.max(8022.0 + 8192.0, 0.0) / zoneRadius)
end

ESX.GetZone = function(coords, radius)
	local targetcoords = GetEntityCoords(PlayerPedId())
	if coords then
		targetcoords = coords
	end
	local zoneRadius = radius or 256
	local sectorX = math.max(targetcoords.x + 8192.0, 0.0) / zoneRadius
	local sectorY = math.max(targetcoords.y + 8192.0, 0.0) / zoneRadius
	return (math.ceil(sectorX + sectorY) + (0 * GetMaxSize(zoneRadius)))
end

ESX.Game.Utils.DrawText3D = function(coords, text, size, box)
	local onScreen, x, y = World3dToScreen2d(coords.x, coords.y, coords.z)
	local camCoords      = GetGameplayCamCoords()
	local dist           = GetDistanceBetweenCoords(camCoords, coords.x, coords.y, coords.z, true)
	local size           = size
	if size == nil then
		size = 1
	end
	local scale = (size / dist) * 2
	local fov   = (1 / GetGameplayCamFov()) * 100
	local scale = scale * fov
	if onScreen then
		SetTextScale(0.0 * scale, 0.55 * scale)
		SetTextFont(0)
		SetTextProportional(1)
		SetTextColour(255, 255, 255, 255)
		SetTextDropshadow(0, 0, 0, 0, 255)
		SetTextEdge(2, 0, 0, 0, 150)
		SetTextDropShadow()
		SetTextOutline()
		SetTextEntry('STRING')
		SetTextCentre(1)
		AddTextComponentString(text)
		DrawText(x, y)
		if box then
			DrawRect(x, y + 0.0175, (size / 25) + (#text / 250), (size / 25) + (#text / 250) / 15, 255, 165, 0, 80)
		end
	end
end

ESX.Game.Utils.DrawText2D = function(text, x, y, scale)
	SetTextFont(0)
	SetTextProportional(7)
	SetTextScale(scale, scale)
	SetTextColour(255, 255, 255, 255)
	SetTextDropShadow(0, 0, 0, 0, 255)
	SetTextDropShadow()
	SetTextEdge(4, 0, 0, 0, 255)
	SetTextOutline()
	SetTextCentre(true)
	SetTextEntry("STRING")
	AddTextComponentString(text)
	DrawText(x, y)
end

ESX.Game.Utils.Draw3D = function(coords, text)
	local str = text
	local start, stop = string.find(text, "~([^~]+)~")
	if start and start > 1 then
		start = start - 2
		stop = stop + 2
		str = ""
		str = str ..
		string.sub(text, 0, start) .. "   " .. string.sub(text, start + 2, stop - 2) .. string.sub(text, stop, #text)
	end
	AddTextEntry(GetCurrentResourceName(), str)
	BeginTextCommandDisplayHelp(GetCurrentResourceName())
	EndTextCommandDisplayHelp(2, false, false, -1)
	SetFloatingHelpTextWorldPosition(1, coords)
	SetFloatingHelpTextStyle(1, 1, 2, -1, 3, 0)
end

ESX.GetCoords = function()
	return GetEntityCoords(PlayerPedId())
end

ESX.GetPlate = function(vehicle)
	if vehicle == 0 then return end
	return ESX.Math.Trim(GetVehicleNumberPlateText(vehicle))
end

ESX.isDead = function()
	return ESX.PlayerData.IsInjure or ESX.PlayerData.IsDead or IsEntityDead(PlayerPedId())
end

ESX.isCuff = function()
	return ESX.PlayerData.isCuff
end

ESX.isDeadOrCuff = function()
	return ESX.isDead() or ESX.PlayerData.isCuff
end

ESX.GetInventoryClient = function()
	return exports['s_inventory']:GetClientPlayerInventory()
end

ESX.DoesHaveItem = function(name, count, cb, dnoti, label)
	local tname = name
	local lname = label or name
	local have = exports['s_inventory']:HasItem(tname, count)
	if not have and dnoti then
		ESX.ShowNotification('Shoma Had Aghal Be ' .. count .. ' Adad Az ' .. lname .. ' Niaz Darid')
	end
	if cb then
		cb(have)
	end
	return have
end

ESX.GetInventoryItemName = function(name)
	local inv = ESX.GetInventoryClient()
	if not inv then return nil end
	local items = {}
	for _, item in pairs(inv) do
		if item.name == name then
			table.insert(items, item)
		end
	end
	if #items > 0 then
		return items
	end
	return false
end

ESX.GetItem = function(name)
	local items = exports['s_inventory']:GetItemList()
	for key, value in pairs(items) do
		if value.name == name then
			return value
		end
	end
	return nil
end

ESX.GetItemCount = function(name)
    local count = 0
    for k, v in pairs(ESX.GetInventoryClient()) do
        if v.name == name then
            count = count + (v.count or v.amount or 0)
        end
    end
    return count
end

ESX.GenerateUUID = function()
	local template = 'xxxxxxxx-xxxx-4xxx-yxxx-xxxxxxxxxxxx'
	return string.gsub(template, '[xy]', function(c)
		local v = (c == 'x') and math.random(0, 0xf) or math.random(8, 0xb)
		return string.format('%x', v)
	end)
end

ESX.selectPlayerMenu = function(cb, range, show, showSelf)
	local drawPlayer = {}
	local coords = ESX.GetCoords()
	local players = ESX.Game.GetPlayersInArea(coords, range or 4)
	local elements = {}
	local p = promise.new()
	for k, v in pairs(players) do
		local ped = GetPlayerPed(v)
		local distance = ESX.Math.Round(GetDistanceBetweenCoords(coords.x, coords.y, coords.z, GetEntityCoords(ped).x, GetEntityCoords(ped).y, GetEntityCoords(ped).z), 1)
		local src = GetPlayerServerId(v)
		if (v == PlayerId() and not showSelf) or not HasEntityClearLosToEntity(PlayerPedId(), ped, 17) or not IsEntityVisible(ped) then
			players[k] = nil
		else
			if not show or show(src) then
				table.insert(elements, {
					label = string.format('ID: %d | %sm', src, distance),
					distance = distance,
					id = v,
					ped = ped,
					src = src
				})
			end
		end
	end
	table.sort(elements, function(a, b)
		return a.distance < b.distance
	end)
	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'search', {
		title    = 'Kodam Fard Ro Entekhab Mikonid?',
		align    = 'top-left',
		elements = elements,
	}, function(data, menu)
		menu.close()
		cb(data.current.src)
	end, function(data, menu)
		menu.close()
		drawPlayer = {}
	end, function(data, menu)
		drawPlayer = {}
		Wait(20)
		drawPlayer[data.current.ped] = true
		Citizen.CreateThread(function()
			while drawPlayer[data.current.ped] and ESX.UI.Menu.IsOpen('default', GetCurrentResourceName(), 'search') and GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()).x, GetEntityCoords(PlayerPedId()).y, GetEntityCoords(PlayerPedId()).z, GetEntityCoords(data.current.ped).x, GetEntityCoords(data.current.ped).y, GetEntityCoords(data.current.ped).z) <= 5 do
				Wait(0)
				local coords = GetOffsetFromEntityInWorldCoords(data.current.ped, 0.0, 0.0, 0.0)
				local distance = ESX.Math.Round(GetDistanceBetweenCoords(coords.x, coords.y, coords.z, GetEntityCoords(PlayerPedId()).x, GetEntityCoords(PlayerPedId()).y, GetEntityCoords(PlayerPedId()).z), 1)
				DrawMarker(1, coords.x, coords.y, coords.z - 1.0, 0, 0, 0, 0, 0, 0, 0.8, 0.8, 1.5, 255, 0, 0, 50, 0, 0, 0, 0)
				ESX.Game.Utils.DrawText3D(coords, distance .. 'm', 1)
			end
			drawPlayer[data.current.ped] = nil
			if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()).x, GetEntityCoords(PlayerPedId()).y, GetEntityCoords(PlayerPedId()).z, GetEntityCoords(data.current.ped).x, GetEntityCoords(data.current.ped).y, GetEntityCoords(data.current.ped).z) > 5 then
				ESX.selectPlayerMenu(cb, range)
			end
		end)
	end)
	Wait(200)
	if elements[1] then
		local current = elements[1]
		drawPlayer[current.ped] = true
		Citizen.CreateThread(function()
			while drawPlayer[current.ped] and ESX.UI.Menu.IsOpen('default', GetCurrentResourceName(), 'search') and GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()).x, GetEntityCoords(PlayerPedId()).y, GetEntityCoords(PlayerPedId()).z, GetEntityCoords(current.ped).x, GetEntityCoords(current.ped).y, GetEntityCoords(current.ped).z) <= 5 do
				Wait(0)
				local coords = GetOffsetFromEntityInWorldCoords(current.ped, 0.0, 0.0, 0.0)
				local distance = ESX.Math.Round(GetDistanceBetweenCoords(coords.x, coords.y, coords.z, GetEntityCoords(PlayerPedId()).x, GetEntityCoords(PlayerPedId()).y, GetEntityCoords(PlayerPedId()).z), 1)
				DrawMarker(1, coords.x, coords.y, coords.z - 1.0, 0, 0, 0, 0, 0, 0, 0.8, 0.8, 1.5, 255, 0, 0, 50, 0, 0, 0, 0)
				ESX.Game.Utils.DrawText3D(coords, distance .. 'm', 1)
			end
			drawPlayer[current.ped] = nil
			if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()).x, GetEntityCoords(PlayerPedId()).y, GetEntityCoords(PlayerPedId()).z, GetEntityCoords(current.ped).x, GetEntityCoords(current.ped).y, GetEntityCoords(current.ped).z) > 5 then
				ESX.selectPlayerMenu(cb, range)
			end
		end)
	end
end

ESX.selectVehicleMenu = function(cb, range, show)
	local drawVehicle = {}
	local coords = ESX.GetCoords()
	local vehicles = ESX.Game.GetVehiclesInArea(coords, range or 4)
	local elements = {}
	if IsPedInAnyVehicle(PlayerPedId(), false) then
		ESX.chatMessage("Shoma Nmitonid Az In Ghabliyat Dar Mashin Estefade Konid")
		return
	end
	for k, v in pairs(vehicles) do
		local distance = ESX.Math.Round(GetDistanceBetweenCoords(coords, GetEntityCoords(v), true), 1)
		local src = GetPlayerServerId(v)
		if not HasEntityClearLosToEntity(PlayerPedId(), v, 17) or not IsEntityVisible(v) then
			vehicles[k] = nil
		else
			if not show or show(src) then
				table.insert(elements, {
					label = ('%s | %sm'):format(ESX.GetPlate(v), distance),
					distance = distance,
					vehicle = v,
				})
			end
		end
	end
	table.sort(elements, function(a, b)
		return a.distance < b.distance
	end)
	ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'search',
		{
			title    = 'Kodam Mashin Ro Entekhab Mikonid?',
			align    = 'top-left',
			elements = elements,
		},
		function(data, menu)
			menu.close()
			cb(data.current.vehicle)
		end,
		function(data, menu)
			menu.close()
			drawVehicle = {}
		end,
		function(data, menu)
			drawVehicle = {}
			Wait(20)
			drawVehicle[data.current.vehicle] = true
			Citizen.CreateThread(function()
				while drawVehicle[data.current.vehicle] and ESX.UI.Menu.IsOpen('default', GetCurrentResourceName(), 'search') and GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), GetEntityCoords(data.current.vehicle), true) <= range do
					Wait(0)
					local coords = GetEntityCoords(data.current.vehicle)
					local distance = ESX.Math.Round(GetDistanceBetweenCoords(coords, GetEntityCoords(PlayerPedId()), true), 1)
					SetEntityDrawOutlineColor(255, 255, 0, 255)
					SetEntityDrawOutline(data.current.vehicle, true)
					ESX.Game.Utils.DrawText3D(coords + vec(0, 0, 1), distance .. 'm', 1)
				end
				drawVehicle[data.current.vehicle] = nil
				SetEntityDrawOutline(data.current.vehicle, false)
				if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), GetEntityCoords(data.current.vehicle), true) > range then
					ESX.selectVehicleMenu(cb, range)
				end
			end)
		end)
	Wait(200)
	if elements[1] then
		local current = elements[1]
		drawVehicle[current.vehicle] = true
		Citizen.CreateThread(function()
			while drawVehicle[current.vehicle] and ESX.UI.Menu.IsOpen('default', GetCurrentResourceName(), 'search') and GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), GetEntityCoords(current.vehicle), true) <= 5 do
				Wait(0)
				local coords = GetEntityCoords(current.vehicle)
				local distance = ESX.Math.Round(GetDistanceBetweenCoords(coords, GetEntityCoords(PlayerPedId()), true), 1)
				SetEntityDrawOutlineColor(255, 255, 0, 255)
				SetEntityDrawOutline(current.vehicle, true)
				ESX.Game.Utils.DrawText3D(coords + vec(0, 0, 1), distance .. 'm', 1)
			end
			drawVehicle[current.vehicle] = nil
			SetEntityDrawOutline(current.vehicle, false)
			if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), GetEntityCoords(current.vehicle), true) > 5 then
				ESX.selectVehicleMenu(cb, range)
			end
		end)
	end
end

ESX.SetVehicleFuel = function(vehicle, fuel)
	exports['s_fuel']:SetFuel(vehicle, fuel)
end

ESX.RegisterExitPoint = function(radius, cb)
	Citizen.CreateThread(function()
		local coords = GetEntityCoords(PlayerPedId())
		while true do
			Wait(100)
			if ESX.GetDistance(coords, GetEntityCoords(PlayerPedId())) > radius then
				if cb then
					cb()
				else
					ESX.UI.Menu.CloseAll()
					lib.hideMenu()
				end
				break
			end
		end
	end)
end

ESX.ShowLoadingPromt = function(label, time)
	Citizen.CreateThread(function()
		BeginTextCommandBusyString(tostring(label))
		EndTextCommandBusyString(3)
		Citizen.Wait(time)
		RemoveLoadingPrompt()
	end)
end

RegisterNetEvent('esx:showNotification')
AddEventHandler('esx:showNotification', function(msg, types, title, time)
	ESX.ShowNotification(msg, types, title, time)
end)

RegisterNetEvent('esx:hmshowNotification')
AddEventHandler('esx:hmshowNotification', function(msg)
	ESX.hmShowNotification(msg)
end)

RegisterNetEvent('esx:showAdvancedNotification')
AddEventHandler('esx:showAdvancedNotification', function(title, subject, msg, icon, iconType)
	ESX.ShowAdvancedNotification(title, subject, msg, icon, iconType)
end)

RegisterNetEvent('esx:showHelpNotification')
AddEventHandler('esx:showHelpNotification', function(msg)
	ESX.ShowHelpNotification(msg)
end)