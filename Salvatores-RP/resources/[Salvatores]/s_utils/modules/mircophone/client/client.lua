local prop = "v_ilev_fos_mic"
local zones = {}
local holdingMega = false
local prop = nil

CreateThread(function()
    for k, v in pairs(ConfigMic.MicrophoneZones) do
        zones[v.name] = lib.zones.box({
            coords = v.coords,
            size = vec3(v.length, v.width, v.data.maxZ - v.data.minZ),
            rotation = v.data.heading or 0,
            debug = v.data.debugPoly or false,
            onEnter = function()
                exports["pma-voice"]:overrideProximityRange(v.data.range, true)
            end,
            onExit = function()
                exports["pma-voice"]:clearProximityOverride()
            end
        })
    end
end)

CreateThread(function()
    while true do
        local sleep = 500
        local ped = PlayerPedId()
        local pos = GetEntityCoords(ped)
        for k, v in pairs(ConfigMic.MicrophoneZones) do
            if v.spawnProp then
                local dist = #(pos - v.coords)
                if dist <= 150.0 then
                    sleep = 7
                    if not v.obj then
                        local obj = CreateObject(GetHashKey(prop), v.coords.x, v.coords.y, v.coords.z - 1.0, false, false, false)
                        SetEntityHeading(obj, v.data.heading or 0)
                        FreezeEntityPosition(obj, true)
                        v.obj = obj
                    end
                else
                    if v.obj then
                        DeleteEntity(v.obj)
                        v.obj = nil
                    end
                end
            end
        end
        Wait(sleep)
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    for k, v in pairs(ConfigMic.MicrophoneZones) do
        if v.obj then
            DeleteEntity(v.obj)
            v.obj = nil
        end
    end
    for _, zone in pairs(zones) do
        zone:remove()
    end
end)

local function loadAnimDict(dict)
    while (not HasAnimDictLoaded(dict)) do
        RequestAnimDict(dict)
        Citizen.Wait(1)
    end
end

local function LoadPropDict(model)
    while not HasModelLoaded(GetHashKey(model)) do
        RequestModel(GetHashKey(model))
        Wait(10)
    end
end

local function AddPropToPlayerAndAnim(prop1, bone, off1, off2, off3, rot1, rot2, rot3)
    loadAnimDict("amb@world_human_mobile_film_shocking@female@base")
    local Player = PlayerPedId()
    local x, y, z = table.unpack(GetEntityCoords(Player))
    if not HasModelLoaded(prop1) then
        LoadPropDict(prop1)
    end
    prop = CreateObject(GetHashKey(prop1), x, y, z + 0.2, true, true, true)
    AttachEntityToEntity(prop, Player, GetPedBoneIndex(Player, bone), off1, off2, off3, rot1, rot2, rot3, true, true, false, true, 1, true)
    SetModelAsNoLongerNeeded(prop1)
    TaskPlayAnim(Player, "amb@world_human_mobile_film_shocking@female@base", "base", 8.0, 1.0, -1, 49, 0, 0, 0, 0)
end

RegisterNetEvent("megaphone:Toggle", function()
    if not holdingMega then
        holdingMega = true
        CreateThread(function()
            while holdingMega do
                Wait(1000)
                if not IsEntityPlayingAnim(PlayerPedId(), "amb@world_human_mobile_film_shocking@female@base", "base", 3) and holdingMega then
                    holdingMega = false
                    ClearPedTasksImmediately(PlayerPedId())
                    exports["pma-voice"]:clearProximityOverride()
                    DeleteEntity(prop)
                end
            end
        end)
        AddPropToPlayerAndAnim("prop_megaphone_01", 28422, 0.0, 0.0, 0.0, 0.0, 0.0, 80.0)
        exports["pma-voice"]:overrideProximityRange(50.0, true)
    else
        holdingMega = false
        ClearPedTasksImmediately(PlayerPedId())
        DeleteEntity(prop)
        exports["pma-voice"]:clearProximityOverride()
    end
end)