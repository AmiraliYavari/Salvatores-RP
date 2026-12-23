local prevtime = GetGameTimer()
local prevframes = GetFrameCount()
local fps = -1

CreateThread(function()
  while not NetworkIsPlayerActive(PlayerId()) or not NetworkIsSessionStarted() do
    Wait(500)
    prevframes = GetFrameCount()
    prevtime = GetGameTimer()
  end

  while true do
    curtime = GetGameTimer()
    curframes = GetFrameCount()

    if ((curtime - prevtime) > 1000) then
      fps = (curframes - prevframes) - 1
      prevtime = curtime
      prevframes = curframes
    end
    Wait(350)
  end
end)

Citizen.CreateThread(function()
  while true do
    local name
    local ass
    Citizen.Wait(1000)
    if ESX.PlayerData.job ~= nil then
      if ESX.PlayerData.job.name == "police" then
        name = "Police"
        ass = "police"
      elseif ESX.PlayerData.job.name == "taxi" then
        name = "Taxi"
        ass = "taxi"
      elseif ESX.PlayerData.job.name == "ambulance" then
        name = "Ambulance"
        ass = "ems"
      elseif ESX.PlayerData.job.name == "mechanic" then
        name = "Mechanic"
        ass = "mechanic"
      elseif ESX.PlayerData.job.name == "sheriff" then
        name = "Sheriff"
        ass = "sheriff"
      elseif ESX.PlayerData.job.name == "artesh" then
        name = "Artesh"
        ass = "artesh"
      elseif ESX.PlayerData.job.name == "weazel" then
        name = "Weazel"
        ass = "weazel"
      end
    end

    SetDiscordAppId(1316419511909486674)
    SetDiscordRichPresenceAsset('logo')
    SetDiscordRichPresenceAssetSmall(ass)
    SetDiscordRichPresenceAssetSmallText(name)
    SetDiscordRichPresenceAction(1, "Discord", "https://discord.gg/X2PqauHG ")
    SetDiscordRichPresenceAction(2, "WebSite", "https://salvatoresrp.ir")
    ESX.TriggerServerCallback('Discord:GetPlayersCount', function(Count)
      local pId = GetPlayerServerId(PlayerId())
      local maxPlayerSlots = 100
      local playerCount = Count
      local name = GetPlayerName(PlayerId())
      SetRichPresence(string.format("FPS: %s | %s[%s] | %s/%s", fps, name, pId, playerCount, maxPlayerSlots))
    end)
    Citizen.Wait(60000)
  end
end)
