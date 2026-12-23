local ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterCommand(Config.commands.sendReport, function(source)
  if not ESX.checkCooldown(source, 'cmdreport', 5000) then
    TriggerClientEvent('esx:showNotification', source, 'Spam Nakonid')
    return
  end
  TriggerClientEvent("s_reports:reportCommand", source)
end)

RegisterCommand(Config.commands.viewReports, function(source)
  local xPlayer = ESX.GetPlayerFromId(source)
  if xPlayer and xPlayer.permission_level >= 1 and xPlayer.get('aduty') then
    TriggerClientEvent("s_reports:reportsCommand", source)
  end
end)
