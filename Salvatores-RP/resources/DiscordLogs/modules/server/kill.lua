RegisterServerEvent('DiscordLogs:PlayerDied')
AddEventHandler('DiscordLogs:PlayerDied', function(KillerName, KillerId, DeathReason, VictimName, VictimId, Weapon)
    local src = source
    local target = VictimId or 0


    exports[GetCurrentResourceName()]:CreateLog({
        category = "killlog",
        title = "Kill Log",
        action = DeathReason,
        color = "orange",
        players = {
            { id = KillerId or src, role = "Killer"},
            { id = target, role = "Target"},
        },
        info = {
            { name = "Killer Name", value = KillerName or "Unknown" },
            { name = "Victim Name", value = VictimName or "Unknown" },
            { name = "Distance", value = target ~= 0 and string.format("%.2fm", #(GetEntityCoords(GetPlayerPed(KillerId)) - GetEntityCoords(GetPlayerPed(target)))) or "N/A" },
            { name = "Weapon", value = Weapon or "Unknown" },
        },
        -- takeScreenshot = true,
    })
end)
