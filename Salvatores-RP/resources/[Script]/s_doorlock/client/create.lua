Create = {}

function Create.SelectDoors(doorConfig, callback)
    local playerId = PlayerId()
    CreatingDoor = true
    doorConfig.state = doorConfig.locked
    doorConfig.maxDistance = tonumber(doorConfig.maxDistance)
    if doorConfig.type == "normal" or doorConfig.type == "double" then
        doorConfig.doorRate = 10.0
    end
    doorConfig.doorRate = string.format("%.1f", tonumber(doorConfig.doorRate))
    doorConfig.autolock = tonumber(doorConfig.autolock) or 0
    local numDoors = doorConfig.doors and 2 or 1
    local previousEntity = 0
    repeat
        local ped = PlayerPedId()
        local pedCoords = GetEntityCoords(ped)
        DisablePlayerFiring(playerId, true)
        DisableControlAction(0, 25, true)
        local hit, entityHit, hitCoords = Utils.Raycast(17)
        local isNewEntity = previousEntity ~= entityHit
        local firstTempEntity = tempData[1] and tempData[1].entity
        if isNewEntity and previousEntity ~= firstTempEntity then
            Utils.DrawEntity(previousEntity, false)
        end
        previousEntity = entityHit
        if hit and entityHit > 0 then
            if GetEntityType(entityHit) == 3 and (numDoors == 1 or firstTempEntity ~= entityHit) then
                if Utils.IsNotDoor(entityHit) then
                    if isNewEntity then
                        Utils.DrawEntity(entityHit, true)
                    end
                    DrawLine(pedCoords, hitCoords.x, hitCoords.y, hitCoords.z, 255, 255, 255, 100)
                    if IsDisabledControlJustPressed(0, 24) then
                        Utils.addDoorlock(entityHit)
                    end
                end
            end
        end
        if IsDisabledControlJustPressed(0, 25) then
            Utils.DrawEntity(entityHit, false)
            if not firstTempEntity then
                CreatingDoor = false
                Utils.DrawEntity(previousEntity, false)
                callback(false)
                return
            end
            Utils.DrawEntity(firstTempEntity, false)
            tempData = {}
        end
        local lastEntry = tempData[numDoors]
    until lastEntry
    Utils.DrawEntity(previousEntity, false)
    SetEntityDrawOutline(tempData[1].entity, false)
    if doorConfig.doors then
        SetEntityDrawOutline(tempData[2].entity, false)
        tempData[1].entity = nil
        tempData[2].entity = nil
        doorConfig.doors = tempData
    else
        doorConfig.model = tempData[1].model
        doorConfig.coords = tempData[1].coords
        doorConfig.heading = tempData[1].heading
    end
    CreatingDoor = false
    tempData = {}
    callback(true)
end

RegisterNUICallback("createDoor", function(data, cb)
    local doorConfig = {}
    doorConfig.name = data.name
    doorConfig.type = data.double and "double" or "normal"
    if data.double then
        doorConfig.doors = {}
    end
    doorConfig.maxDistance = tonumber(data.distance) or 1.5
    if data.groups and next(data.groups) then
        doorConfig.groups = {}
        for _, group in pairs(data.groups) do
            doorConfig.groups[group.name] = tonumber(group.grade)
        end
    end
    if data.players and next(data.players) then
        doorConfig.players = {}
        for _, player in pairs(data.players) do
            doorConfig.players[player.identifier] = true
        end
    end
    doorConfig.lockpick = data.lockpick and 1 or 0
    doorConfig.passcode = data.passcode or false
    doorConfig.locked = (data.locked == true) and 1 or 0
    doorConfig.autolock = tonumber(data.autolock) or 0
    Create.SelectDoors(doorConfig, function(success)
        if success then
            lib.callback.await("s_doorlock:server:CreateDoor", false, doorConfig)
        end
    end)

    cb(true)
end)