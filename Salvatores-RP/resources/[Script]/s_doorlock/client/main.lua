local function LoadAllDoors()
    local count = 0
    local doors = lib.callback.await("s_doorlock:server:GetAllDoors", false)
    LocalPlayer.state.orgPlayerIdentifier = Framework.GetPlayerIdentifier()
    if not doors then
        debugger("No doors found")
        return
    end
    if next(doors) == nil then
        debugger("No doors found")
        return
    end
    for _, doorData in pairs(doors) do
        local door = Door:new(doorData)
        door:RegisterDoor()
        count = count + 1
    end
    if count > 0 then
        debugger("Player loaded with identifier", LocalPlayer.state.orgPlayerIdentifier)
        debugger("Doors loaded", count)
    end
end

RegisterNetEvent("s_doorlock:client:onPLayerLoad", function()
    LoadAllDoors()
end)

RegisterNetEvent("s_doorlock:client:onPlayerUnload", function()
    Doors = {}
    LocalPlayer.state.orgPlayerIdentifier = nil
end)

RegisterNetEvent("s_doorlock:client:CreateDoor", function(doorData)
    local door = Door:new(doorData)
    door:RegisterDoor()
    debugger("Created door with id", door.id)
end)

Citizen.CreateThread(function()
    LoadAllDoors()
end)
