ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

ESX.RegisterServerCallback('s_Admin:GetActivePlayers', function(source, cb)
  local cX = ESX.GetPlayers()
  local cJ = {}
  for i = 1, #cX, 1 do
    local cSource = cX[i]
    local name = GetPlayerName(cSource)
    if name ~= '**Invalid**' then
      cJ[cSource] = name
    end
  end
  cb(cJ)
end)

AddEventHandler('esx:playerLoaded', function(source)
  Wait(100)
  local xPlayers = ESX.GetExtendedPlayers('admin', 1, true)
  ESX.TriggerClientEvent('s_Admin:PlayerJoined', xPlayers, source, GetPlayerName(source))
end)

AddEventHandler('esx:playerDropped', function(source)
  Wait(100)
  local xPlayers = ESX.GetExtendedPlayers('admin', 1, true)
  ESX.TriggerClientEvent('s_Admin:PlayerLeft', xPlayers, source)
end)