ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterServerEvent('esx_skin:save')
AddEventHandler('esx_skin:save', function(skin)
  local xPlayer = ESX.GetPlayerFromId(source)
  MySQL.query.await('UPDATE users SET `skin` = @skin WHERE identifier = @identifier',
    {
      ['@skin']       = json.encode(skin),
      ['@identifier'] = xPlayer.identifier
    }
  )
end)

RegisterServerEvent('esx_skin:responseSaveSkin')
AddEventHandler('esx_skin:responseSaveSkin', function(skin)
  local xPlayer = ESX.GetPlayerFromId(source)
  if xPlayer.permission_level >= 15 then
    local file = io.open('resources/[esx]/esx_skin/skins.txt', "a")
    file:write(json.encode(skin) .. "\n\n")
    file:flush()
    file:close()
  end
end)

RegisterCommand('saveskin', function(source)
  local xPlayer = ESX.GetPlayerFromId(source)
  if xPlayer.permission_level >= 15 then
    TriggerClientEvent('esx_skin:requestSaveSkin', source)
  end
end, false)
