RegisterServerEvent('carry:sendRequest')
AddEventHandler('carry:sendRequest', function(targetid)
    local xPlayer = ESX.GetPlayerFromId(source)
    local xPlayer2 = ESX.GetPlayerFromId(targetid)
    local jonname = xPlayer.job.name

    if #(GetEntityCoords(GetPlayerPed(source)) - GetEntityCoords(GetPlayerPed(targetid))) >= 5 then return end
        TriggerClientEvent('carry:AskToCarry', targetid, source)
end)

RegisterServerEvent('carry:AcceptCarry')
AddEventHandler('carry:AcceptCarry', function(id)
    if #(GetEntityCoords(GetPlayerPed(source)) - GetEntityCoords(GetPlayerPed(id))) >= 5 then return end
    TriggerClientEvent('carry:syncTarget', source, id)
    TriggerClientEvent('carry:syncMe', id, source)
end)

RegisterServerEvent('carry:DeclineCarry')
AddEventHandler('carry:DeclineCarry', function(id)
    if #(GetEntityCoords(GetPlayerPed(source)) - GetEntityCoords(GetPlayerPed(id))) >= 5 then return end
    TriggerClientEvent('esx:showNotification', id, "Darkhast Carry Shoma Rad Shod!")
end)

RegisterServerEvent('carry:stop')
AddEventHandler('carry:stop', function(id)
    if #(GetEntityCoords(GetPlayerPed(source)) - GetEntityCoords(GetPlayerPed(id))) >= 5 then return end
    TriggerClientEvent('carry:stop', id)
    TriggerClientEvent('carry:stop', source)
end)
