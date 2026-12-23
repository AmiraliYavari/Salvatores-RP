

AddEventHandler("playerDropped", function(reason)
    local source = source
    local crds = GetEntityCoords(GetPlayerPed(source))
    local identifier = GetPlayerIdentifier(source, 0)
    local name = GetPlayerName(source)
    local players = GetPlayers()

    for _, playerId in ipairs(players) do
        local playerCrds = GetEntityCoords(GetPlayerPed(playerId))
        local distance = math.sqrt((crds.x - playerCrds.x)^2 + (crds.y - playerCrds.y)^2 + (crds.z - playerCrds.z)^2)
        
        if distance < 30.0 then
            TriggerClientEvent("MH:AntiCL", playerId, source, crds, identifier, name, reason)

            TriggerClientEvent('chatMessage', playerId, "^3[Disconnect Message]:^2("..source..') '..name.." ^9Server Ro Tark Kard Be Dalil: ^3".. reason)
        end
    end
end)
