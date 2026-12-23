Utils = {}
tempData = {}

Utils.PlayAnim = function(ped, animDict, animName, waitTime)
    RequestAnimDict(animDict)
    while not HasAnimDictLoaded(animDict) do
        Wait(100)
    end
    TaskPlayAnim(ped, animDict, animName, 8.0, 8.0, -1, 48, 0, 0, 0, 0)
    if waitTime then
        Wait(waitTime)
        ClearPedTasks(ped)
    end
end

Utils.PlaySound = function(sound, volume)
    SendNUIMessage({
        action = "playSound",
        sound = sound,
        volume = volume
    })
end

Utils.Raycast = function(flags, options, distance)
    local playerPed = PlayerPedId()
    local screenCoord, direction = GetWorldCoordFromScreenCoord(0.5, 0.5)
    distance = distance or 10
    local endCoord = screenCoord + direction * distance
    flags = flags or 511
    options = options or 4
    local rayHandle = StartShapeTestLosProbe(screenCoord.x, screenCoord.y, screenCoord.z, endCoord.x, endCoord.y, endCoord.z, flags, playerPed, options)
    while true do
        Wait(0)
        local status, hit, endCoords, surfaceNormal, materialHash, entityHit = GetShapeTestResultIncludingMaterial(rayHandle)
        if status ~= 1 then
            return hit, entityHit, endCoords, surfaceNormal, materialHash
        end
    end
end

Utils.getDoorFromEntity = function(entityOrTable)
    local entity = (type(entityOrTable) == "table" and entityOrTable.entity) or entityOrTable
    if not entity then return end
    local entState = Entity(entity).state
    local doorId = entState and entState.doorId
    if not doorId then return end
    local door = Doors[doorId]
    if not door then
        entState.doorId = nil
    end
    return door
end

Utils.IsNotDoor = function(entityOrTable)
    local entity = (type(entityOrTable) == "number" and entityOrTable) or (entityOrTable and entityOrTable.entity)
    return not Utils.getDoorFromEntity(entity)
end

Utils.DrawEntity = function(entity, enable)
    SetEntityDrawOutline(entity, enable)
    SetEntityDrawOutlineColor(255, 255, 255, 100)
    SetEntityDrawOutlineShader(1)
end

Utils.addDoorlock = function(entityOrTable)
    local entity = (type(entityOrTable) == "number" and entityOrTable) or (entityOrTable and entityOrTable.entity)
    if not entity then return end
    local model = GetEntityModel(entity)
    local coords = GetEntityCoords(entity)
    AddDoorToSystem(1826661658, model, coords.x, coords.y, coords.z, false, false, false)
    DoorSystemSetDoorState(1826661658, 4, false, false)
    coords = GetEntityCoords(entity)  -- Re-fetch coords (original behavior preserved)
    table.insert(tempData, {
        entity = entity,
        model = model,
        coords = coords,
        heading = math.floor(GetEntityHeading(entity) + 0.5)
    })
    RemoveDoorFromSystem(1826661658)
end