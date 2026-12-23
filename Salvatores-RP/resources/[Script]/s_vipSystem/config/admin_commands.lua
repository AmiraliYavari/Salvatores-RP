TriggerEvent('es:addAdminCommand', 'addcoin', 17, function(source, args, user)
    if tonumber(args[1]) and tonumber(args[2]) then
        local Target = tonumber(args[1])
        local credit = tonumber(args[2])
        if GetPlayerName(Target) then
            addCredit(Target, credit)
        else
            TriggerClientEvent('chat:addMessage', source,
                { args = { '^1[SYSTEM]', '^0Player Mored Nazar Peyda Nashod' } })
        end
    else
        TriggerClientEvent('chat:addMessage', source,
            { args = { '^1[SYSTEM]', "^0Syntax Vared Shode Eshtebah Ast(/addcoin id count)" } })
    end
    TriggerClientEvent('chat:clear', -1)
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Insufficienct Permissions" } })
end, { help = "AddCoin The Shop" })


TriggerEvent('es:addAdminCommand', 'removecoin', 17, function(source, args, user)
    if tonumber(args[1]) and tonumber(args[2]) then
        local Target = tonumber(args[1])
        local credit = tonumber(args[2])
        if GetPlayerName(Target) then
            removeCredit(Target, credit)
        else
            TriggerClientEvent('chat:addMessage', source,
                { args = { '^1[SYSTEM]', '^0Player Mored Nazar Peyda Nashod' } })
        end
    else
        TriggerClientEvent('chat:addMessage', source,
            { args = { '^1[SYSTEM]', "^0Syntax Vared Shode Eshtebah Ast(/removecoin id count)" } })
    end
    TriggerClientEvent('chat:clear', -1)
end, function(source, args, user)
    TriggerClientEvent('chat:addMessage', source, { args = { "^1[SYSTEM]", "Insufficienct Permissions" } })
end, { help = "RemoveCoin The Shop" })
