RegisterServerEvent('3dme:shareDisplay')
AddEventHandler('3dme:shareDisplay', function(token, text, players, cmd)
    if not ESX.isValidToken(token) then return end
    ESX.TriggerClientEvent('3dme:triggerDisplay', players, text, source, cmd)
end)

RegisterServerEvent('3dme:shareDisplayDo')
AddEventHandler('3dme:shareDisplayDo', function(token, text, players)
    if not ESX.isValidToken(token) then return end
    ESX.TriggerClientEvent('3dme:triggerDisplayDo', players, text, source)
end)