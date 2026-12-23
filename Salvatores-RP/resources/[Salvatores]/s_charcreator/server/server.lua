if Config.Core == "ESX" then
    ESX = Config.CoreExport()
    if Config.AdminCommand.Enabled then
        TriggerEvent('es:addAdminCommand', 'skin', 10, function(source, args, user)
            if tonumber(args[1]) then
                if GetPlayerName(args[1]) then
                    TriggerClientEvent('vms_charcreator:openCreator', tonumber(args[1]), nil, true)
                else
                    TriggerClientEvent('chatMessage', source, "[SYSTEM]", { 255, 0, 0 },
                        " Player Mored Nazar Peyda Nashod")
                end
            else
                TriggerClientEvent('chat:addMessage', source,
                    { args = { '^1[SYSTEM]', "^0Syntax Vared Shode Eshtebah Ast(/skin id)" } })
            end
        end, function(source, args, user)
            TriggerClientEvent('chat:addMessage', source, { args = { '^1[SYSTEM]', 'Insufficient Permissions' } })
        end, { help = "Open A Skin Menu For Player", params = { { name = "ID", help = "Player The ID" } } })
    end
end
