local farm, ownedFarms, currentFarmConfig, canPlant, nearPlant = nil, nil, {}, false, false
local cooldown = false
local function fetchOwnedFarm()
    local p = promise.new()
    ESX.TriggerServerCallback('farm:getOwnedFarms', function(result)
        p:resolve(result)
    end)
    ownedFarms = Citizen.Await(p)
end

local function PlayAbyariAnim(time)
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local playing = true
    CreateThread(function()
        while playing do
            DisablePlayerFiring(PlayerId(), true)
            DisableControlAction(0, 24, true) -- disable attack
            DisableControlAction(0, 47, true) -- disable weapon
            DisableControlAction(0, 58, true) -- disable weapon
            DisableControlAction(0, 263, true) -- disable melee
            DisableControlAction(0, 264, true) -- disable melee
            DisableControlAction(0, 257, true) -- disable melee
            DisableControlAction(0, 140, true) -- disable melee
            DisableControlAction(0, 141, true) -- disable melee
            DisableControlAction(0, 142, true) -- disable melee
            DisableControlAction(0, 143, true) -- disable melee
            DisableControlAction(0, 45, true)
            DisableControlAction(0, 69, true) -- Melee Attack 1
            DisableControlAction(0, 70, true)
            DisableControlAction(0, 92, true)
            DisableControlAction(0, 23, true)
            Wait(0)
        end
    end)
    local object = ESX.Game.SpawnObject('prop_wateringcan', coords, nil, true)
    AttachEntityToEntity(object, ped, GetPedBoneIndex(ped, 57005), 0.338, -0.147, -0.065, -65.9, -2.9, 1.8, true, true, false, true, 1, true)
    ESX.Streaming.RequestAnimDict('amb@world_human_gardener_leaf_blower@base')
    TaskPlayAnim(ped, 'amb@world_human_gardener_leaf_blower@base', 'base', 8.0, 8.0, -1, 1, 0, false, false, false)
    SetTimeout(time, function()
        playing = false
        ClearPedTasks(PlayerPedId())
        DeleteEntity(object)
        RemoveAnimDict('amb@world_human_gardener_leaf_blower@base')
    end)
end

local EntityFaceEntity = function(entity1, entity2)
	local p1 = GetEntityCoords(entity1, true)
	local p2 = GetEntityCoords(entity2, true)
	local dx = p2.x - p1.x
	local dy = p2.y - p1.y
	local heading = GetHeadingFromVector_2d(dx, dy)
	SetEntityHeading(entity1, heading)
end

local function hasOwnedFarmType(farmType)
    if not ownedFarms then
        fetchOwnedFarm()
    end
    for _, v in pairs(ownedFarms) do
        if v.type == farmType then
            return v.id
        end
    end
    return false
end

local function exitFarm()
    if farm then
        ESX.TriggerServerEvent('farm:exit')
        if farm.poly then
            farm.poly:remove()
        end
        for k, v in pairs(farm.data.plants or {}) do
            if v.entity then
                DeleteEntity(v.entity)
            end
        end
        farm = nil
    end
end

RegisterNetEvent('farm:updateOwned', function(owned)
    ownedFarms = owned
end)

CreateThread(function()
    waitForLoad()
    Wait(2000)
    while not lib do Wait(100) end
    for k, v in pairs(farmConfig.farms) do
        ESX.AddBlipForCoord(v.enterCoords.xyz, 0.7, 140, 2, v.label)
        ESX.RegisterPoint(v.enterCoords.xyz - vec(0, 0, 1), 10, 3.0, 'e', {
            type = 1,
            size = 1.5,
            color = { 255, 0, 0, 255 },
            up = false,
            rotate = false,
            camera = false,
        },
        {
            type = 2,
            text = '[E] Farm',
        },
        {
            Enter = function()
                lib.hideMenu()
                if not ownedFarms then
                    fetchOwnedFarm()
                end
                ESX.TriggerServerCallback('farm:getFarmsId', function(farmsId)
                    local options = {}
                    local ownedId = false
                    for k2, v2 in pairs(ownedFarms) do
                        if v2.type == k then
                            ownedId = k2
                        end
                    end
                    if not ownedId then
                        local buy = farmsId[k] or 0
                        if tonumber(buy) < v.buySlot then
                            table.insert(options, { label = ('Buy($%s)'):format(ESX.Math.GroupDigits(v.price)), icon = 'money-bill', args = { type = 'buy' } })
                        end
                    end
                    table.insert(options, {label = ('%s Plant Slot'):format(v.plantSlot), icon = 'shop', close = false})
                    table.insert(options, {label = ('%s/%s Purchased'):format(farmsId[k] or 0, v.buySlot), icon = 'shop', close = false})
                    lib.registerMenu({
                        id = 'farmMenu1',
                        title = 'Farm',
                        position = 'top-left',
                        options = options
                    }, function(selected, scrollIndex, args)
                        if args.type == 'buy' then
                            local alert = lib.alertDialog({
                                header = 'Buy Farm',
                                content = ('Aya Mayel Be Kharid In Mazrae Ba Mablagh(%s)?'):format(ESX.Math.GroupDigits(v.price)),
                                centered = true,
                                cancel = true
                            })
                            if alert == 'confirm' then
                                ESX.TriggerServerEvent('farm:buy', k)
                            end
                        end
                    end)
                    lib.showMenu('farmMenu1')
                end)
            end,
            In = nil,
            Out = function()
                lib.hideMenu(true)
            end
        })
        lib.zones.poly({
            points = v.poly,
            thickness = 5,
            onEnter = function()
                local ownedId = hasOwnedFarmType(k)
                if ownedId then
                    if ESX.isDead() or IsPedInAnyVehicle(PlayerPedId()) then return end
                    if farm then return end
                    ESX.TriggerServerEvent('farm:enter', ownedId)
                end
            end,
            onExit = function()
                exitFarm()
            end
        })
    end
    for k, v in pairs(farmConfig.seeds) do
        v.key = k
    end
end)

RegisterNetEvent('farm:enterFarm', function(id, data)
    if farm then return end
    farm = data
    CreateThread(function()
        local config = farmConfig.farms[data.type]
        currentFarmConfig = config
        if farm.data.plants then
            for k, v in pairs(farm.data.plants) do
                local plantConfig = farmConfig.seeds[v.name]
                if plantConfig.spoilTime and GetServerOSTime() - v.plantTime > (plantConfig.spoilTime * 3600) then
                    ESX.TriggerServerEvent('farm:removePlant', v.plantId)
                end
            end
        end
        farm.poly = lib.zones.poly({
            points = config.poly,
            thickness = 5,
            onEnter = function()
                lib.showTextUI('[E] Kesht', {
                    icon = 'plant-wilt',
                    position = 'left-center',
                    style = {
                        borderRadius = 5,
                        backgroundColor = 'B2858585',
                        color = 'white',
                    }
                })
                canPlant = true
            end,
            onExit = function()
                lib.hideTextUI()
                lib.hideMenu(true)
                canPlant = false
            end
        })
        while farm do
            local ts = GetServerOSTime()
            if farm.data.plants then
                local near = false
                for k, v in pairs(farm.data.plants) do
                    local plantConfig = farmConfig.seeds[v.name]
                    if type(v.coords) ~= 'vector3' then
                        v.coords = vec(v.coords.x, v.coords.y, v.coords.z)
                    end
                    local distance = #(GetEntityCoords(PlayerPedId()) - v.coords)
                    if not v.entity then
                        if not v.irrigated then
                            v.entity = ESX.Game.SpawnLocalObject(farmConfig.seedModel, v.coords - vec(0, 0, 0.7), nil, true)
                            v.entityType = 1
                            FreezeEntityPosition(v.entity, true)
                        end
                    end
                    local percent
                    if v.irrigatedTime then
                        local _ts = (ts - v.irrigatedTime)
                        local fruitingTime = plantConfig.fruitingTime
                        percent = ESX.Math.Round(100 - (((fruitingTime - _ts) / fruitingTime) * 100))
                        if percent > 100 then
                            percent = 100
                        end
                        local model = nil
                        if plantConfig.models then
                            local _percent = 0
                            for k2, v2 in pairs(plantConfig.models.list) do
                                if type(v2) == 'number' then
                                    if percent > k2 and k2 > _percent then
                                        _percent = k2
                                        model = v2
                                    end
                                else
                                    if percent > k2 and k2 > _percent then
                                        _percent = k2
                                        model = v2.model
                                        if GetEntityModel(v.entity) == v2.model then
                                            local coords = v.coords - vec(0, 0, v2.offset - ((v2.offset / 100) * percent))
                                            SetEntityCoords(v.entity, coords.x, coords.y, coords.z)
                                        end
                                    end
                                end
                            end
                        end
                        if model and GetEntityModel(v.entity) ~= model then
                            DeleteEntity(v.entity)
                            v.entity = ESX.Game.SpawnLocalObject(model, v.coords, nil, true)
                            v.entityType = 2
                            PlaceObjectOnGroundProperly(v.entity)
                            FreezeEntityPosition(v.entity, true)
                        end
                    end
                    if distance < 4 then
                        if not v.irrigated then
                            ESX.Game.Utils.DrawText3D((v.coords + vec(0, 0, 1)), plantConfig.label .. (distance <= 1.5 and '\n~g~[E] Abyari💦' or ''), 0.5)
                        else
                            if percent >= 100 then
                                ESX.Game.Utils.DrawText3D((v.coords + vec(0, 0, 1.08)), '~g~[E] Bardasht Mahsul', 0.5)
                            end
                            ESX.Game.Utils.DrawText3D((v.coords + vec(0, 0, 1)), plantConfig.label .. ' ~g~' .. percent .. '%\n~o~[G] Kandan Giah', 0.5)
                        end
                    end
                    if distance <= 1.5 then
                        if IsControlPressed(0, 38) and not cooldown then
                            cooldown = true
                            if not v.irrigated then
                                EntityFaceEntity(PlayerPedId(), v.entity)
                                PlayAbyariAnim(plantConfig.waterTime * 1000)
                                if lib.progressCircle({
                                    duration = plantConfig.waterTime * 1000,
                                    position = 'bottom',
                                    useWhileDead = false,
                                    canCancel = true,
                                    allowRagdoll = true,
                                    allowFalling = true,
                                    disable = {
                                        car = true,
                                        move = true,
                                    },
                                }) then
                                    ESX.TriggerServerEvent('farm:irrigated', v.plantId)
                                end
                            elseif percent >= 100 then
                                EntityFaceEntity(PlayerPedId(), v.entity)
                                ESX.DisableKey('x', true)
                                TaskStartScenarioInPlace(PlayerPedId(), 'WORLD_HUMAN_GARDENER_PLANT', 0, false)
                                if lib.progressCircle({
                                    duration = plantConfig.pickupTime * 1000,
                                    position = 'bottom',
                                    useWhileDead = false,
                                    canCancel = true,
                                    allowRagdoll = true,
                                    allowFalling = true,
                                    disable = {
                                        car = true,
                                        move = true,
                                    },
                                }) then
                                    ESX.TriggerServerEvent('farm:pickup', v.plantId)
                                end
                                ESX.DisableKey('x', false)
                                ClearPedTasksImmediately(PlayerPedId())
                            end
                            Wait(2000)
                            cooldown = false
                        elseif IsControlJustPressed(0, 47) then
                            EntityFaceEntity(PlayerPedId(), v.entity)
                            ESX.DisableKey('x', true)
                            TaskStartScenarioInPlace(PlayerPedId(), 'WORLD_HUMAN_GARDENER_PLANT', 0, false)
                            if lib.progressCircle({
                                duration = plantConfig.deleteTime * 1000,
                                position = 'bottom',
                                useWhileDead = false,
                                canCancel = true,
                                allowRagdoll = true,
                                allowFalling = true,
                                disable = {
                                    car = true,
                                    move = true,
                                },
                            }) then
                                ESX.TriggerServerEvent('farm:removePlant', v.plantId)
                            end
                            ESX.DisableKey('x', false)
                            ClearPedTasksImmediately(PlayerPedId())
                            Wait(2000)
                            cooldown = false
                        end
                        near = true
                    end
                end
                nearPlant = near
            end
            Wait(0)
        end
    end)
end)

AddEventHandler("onKeyDown", function(key)
	if key == 'e' then
		if canPlant and not nearPlant then
			lib.hideMenu(true)
			local options = {}
			local usedSlot = ESX.TableLength(farm.data.plants or {})
			local scroll = {}
			if usedSlot < currentFarmConfig.plantSlot then
				local values = {}
				for k, v in pairs(farmConfig.seeds) do
					if currentFarmConfig.seeds[k] then
						local doesHaveItems = true
						for k2, v2 in pairs(v.requiredItems) do
							if not ESX.DoesHaveItem(k2, v2) then
								doesHaveItems = false
							end
						end
						if doesHaveItems then
							table.insert(values, v.label)
							scroll[#values] = k
						end
					end
				end
				if #values > 0 then
					table.insert(options, { label = 'Kesht', values = values, args = 'planting', icon = 'plant-wilt' })
				else
					table.insert(options,
						{ label = 'Shoma Bazri Baraye Kesh Nadaraid', icon = 'plant-wilt', close = false })
				end
			end
			table.insert(options, { label = ('%s/%s Slot'):format(usedSlot, currentFarmConfig.plantSlot), close = false })
			lib.registerMenu({
				id = 'farmMenu2',
				title = 'Kesht',
				options = options
			}, function(selected, scrollIndex, args)
				if args == 'planting' then
					local config = farmConfig.seeds[scroll[scrollIndex]]
					if not lib.progressActive() then
						local coords = GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, 0.7, 0.0)
						local doesLocationFree = true
						for k, v in pairs(farm.data.plants or {}) do
							if #(coords - vec(v.coords.x, v.coords.y, v.coords.z)) < 1.5 then
								doesLocationFree = false
							end
						end
						if doesLocationFree then
							ESX.DisableKey('x', true)
							TaskStartScenarioInPlace(PlayerPedId(), 'WORLD_HUMAN_GARDENER_PLANT', 0, false)
							if lib.progressCircle({
									duration = config.plantTime * 1000,
									position = 'bottom',
									useWhileDead = false,
									canCancel = true,
									allowRagdoll = true,
									allowFalling = true,
									disable = {
										car = true,
										move = true,
									},
								}) then
								ESX.TriggerServerEvent('farm:plant', config.key,
									{ x = ESX.Math.Round(coords.x, 2), y = ESX.Math.Round(coords.y, 2), z = ESX.Math
									.Round(coords.z - 1, 2) })
							end
							ClearPedTasksImmediately(PlayerPedId())
							ESX.DisableKey('x', false)
						else
							ESX.chatMessage('Yek Giah Dar Inja Kashte Shode, Jaye Khod Ra ^2Avaz Konid^0')
						end
					end
				end
			end)
			lib.showMenu('farmMenu2')
		end
	end
end)

RegisterNetEvent('farm:addPlant', function(data)
    if farm then
        if not farm.data.plants then
            farm.data.plants = {}
        end
        table.insert(farm.data.plants, data)
    end
end)

RegisterNetEvent('farm:updatePlant', function(data)
    if farm then
        for k, v in pairs(farm.data.plants) do
            if v.plantId == data.plantId then
                data.entity = v.entity
                data.entityType = v.entityType
                farm.data.plants[k] = data
            end
        end
    end
end)

RegisterNetEvent('farm:removePlant', function(plantId)
    if farm then
        for k, v in pairs(farm.data.plants) do
            if v.plantId == plantId then
                DeleteEntity(v.entity)
                farm.data.plants[k] = nil
            end
        end
    end
end)

RegisterNetEvent('farm:exit', function()
    exitFarm()
end)