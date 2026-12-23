RegisterServerEvent('InteractSound_SV:PlayOnOne')
AddEventHandler('InteractSound_SV:PlayOnOne', function(clientNetId, soundFile, soundVolume)
    TriggerClientEvent('InteractSound_CL:PlayOnOne', clientNetId, soundFile, soundVolume)
end)

RegisterServerEvent('InteractSound_SV:PlayOnSource')
AddEventHandler('InteractSound_SV:PlayOnSource', function(soundFile, soundVolume)
    TriggerClientEvent('InteractSound_CL:PlayOnOne', source, soundFile, soundVolume)
end)

RegisterServerEvent('InteractSound_SV:PlayOnAll')
AddEventHandler('InteractSound_SV:PlayOnAll', function(soundFile, soundVolume)
    TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Chera Akhe Azizam Meshkel Chie Bgo Halash Mikonim Baham!' } })
    -- TriggerClientEvent('InteractSound_CL:PlayOnAll', -1, soundFile, soundVolume)
end)

local allowedsounds = {
    ["buckle"] = true,
    ["cuff"] = true,
    ["devicealarm"] = true,
    ["drinking_1"] = true,
    ["drinking_2"] = true,
    ["eating_1"] = true,
    ["eating_2"] = true,
    ["eating_3"] = true,
    ["eating_4"] = true,
    ["hit"] = true,
    ["lock"] = true,
    ["unlock"] = true,
    ["seatbeltalarm"] = true,
    ["unbuckle"] = true,
    ["uncuff"] = true,
}
RegisterServerEvent('InteractSound_SV:PlayWithinDistance')
AddEventHandler('InteractSound_SV:PlayWithinDistance', function(maxDistance, soundFile, soundVolume)
    local ped = GetPlayerPed(source)
    if not allowedsounds[soundFile] then return end
    local srcCoords = GetEntityCoords(ped)
    for _, player in ipairs(GetPlayers()) do
        local tPed = GetPlayerPed(player)
        if tPed then
            local tCoords = GetEntityCoords(tPed)
            if #(srcCoords - tCoords) <= config.distanceBeforeUpdatingPos + 10 then
                TriggerClientEvent('InteractSound_CL:PlayWithinDistance', player, source, maxDistance, soundFile, soundVolume)
            end
        end
    end
end)