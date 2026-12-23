local spawnedObjects = {}
local maxObjects = 10
local addedToTarget = {}

Citizen.CreateThread(function()
    repeat Wait(0) until ESX ~= nil
    while not lib do Wait(100) end

    lib.registerMenu({
        id = 'spawnObject',
        title = 'Spawn Object',
        options = {},
        disableInput = false,
        onSideScroll = function(selected, scrollIndex, args)
            if not IsPedInAnyVehicle(PlayerPedId(), true) and scrollIndex ~= 0 then
                local selectedItem = args[scrollIndex]
                if selectedItem and selectedItem.model then
                    if RayCast.isPlacing then
                        RayCast.changeModel(joaat(selectedItem.model), selectedItem)
                    else
                        local coords, itemArgs = RayCast.RpPut(joaat(selectedItem.model), 15, selectedItem)
                        if coords and itemArgs then
                            spawnObject(coords, itemArgs)
                        end
                    end
                end
            else
                lib.hideMenu(true)
            end
        end,
        onClose = function()
            RayCast.Cancel()
        end
    })
end)

local function disableObject(entity)
    if DoesEntityExist(entity) then
        FreezeEntityPosition(entity, true)
        SetEntityCollision(entity, false, false)
        SetEntityVisible(entity, false, false)
        Entity(entity).state:set('spawnJob', nil, true)
        if addedToTarget[entity] then
            exports['ox_target']:removeLocalEntity(entity)
            addedToTarget[entity] = nil
        end
    end
end

function spawnObject(coords, args)
    local model = joaat(args.model)

    if #spawnedObjects >= maxObjects then
        disableObject(spawnedObjects[1])
        table.remove(spawnedObjects, 1)
    end

    RequestModel(model)
    while not HasModelLoaded(model) do Wait(0) end

    local obj = CreateObject(model, coords.x, coords.y, coords.z, true, true, true)
    NetworkRegisterEntityAsNetworked(obj)
    local netId = NetworkGetNetworkIdFromEntity(obj)
    SetNetworkIdCanMigrate(netId, true)
    SetEntityHeading(obj, coords.w)
    SetEntityCollision(obj, true, true)
    FreezeEntityPosition(obj, args.freeze or false)

    table.insert(spawnedObjects, obj)

    TriggerServerEvent('job:spawnObject', netId, ESX.PlayerData.job.name)

    lib.hideMenu(true)
    openSpawnObject()
end

function openSpawnObject()
    ESX.UI.Menu.CloseAll()
    if jobConfig and jobConfig.config.objects then
        local options = {'None'}
        local args = {'None'}
        for k, v in pairs(jobConfig.config.objects) do
            if not v.grade or ESX.PlayerData.job.grade >= v.grade then
                table.insert(options, v.label)
                table.insert(args, v)
            end
        end
        lib.setMenuOptions('spawnObject', {
            { label = 'Object :', values = options, args = args }
        })
        lib.showMenu('spawnObject')
    end
end

RegisterCommand('delobjectjob', function()
    local objects, entity, distance = ESX.Game.GetObjects()
    local coords = GetEntityCoords(PlayerPedId())
    for k, v in pairs(objects) do
        if Entity(v).state.spawnJob == ESX.PlayerData.job.name or ESX.PlayerData.permission_level >= 3 then
            local dist = #(coords - GetEntityCoords(v))
            if not distance or dist < distance then
                distance = dist
                entity = v
            end
        end
    end
    if entity then
        local netId = NetworkGetNetworkIdFromEntity(entity)
        TriggerServerEvent('job:deleteObject', netId)
    else
        ESX.ShowNotification('Hich Object Nadik Shoma Nist')
    end
end, false)


AddStateBagChangeHandler('spawnJob', nil, function(bagName, key, value)
    local entity = GetEntityFromStateBagName(bagName)
    if entity ~= 0 then
        if value == ESX.PlayerData.job.name then
            if not addedToTarget[entity] then
                exports['ox_target']:addLocalEntity({ entity }, {
                    {
                        label = 'برداشت ابجکت',
                        onSelect = function(data)
                            local netId = NetworkGetNetworkIdFromEntity(data.entity)
                            TriggerServerEvent('job:deleteObject', netId)
                        end
                    }
                })
                addedToTarget[entity] = true
            end
        else
            if addedToTarget[entity] then
                exports['ox_target']:removeLocalEntity(entity)
                addedToTarget[entity] = nil
            end
        end
    end
end)


RegisterNetEvent('job:removeObject')
AddEventHandler('job:removeObject', function(netId)
    local entity = NetworkGetEntityFromNetworkId(netId)
    if DoesEntityExist(entity) then
        disableObject(entity)
    end
end)


RegisterNetEvent('job:syncObjectState')
AddEventHandler('job:syncObjectState', function(netId, jobName)
    local entity = NetworkGetEntityFromNetworkId(netId)
    if DoesEntityExist(entity) then
        Entity(entity).state:set('spawnJob', jobName, true)
    end
end)
