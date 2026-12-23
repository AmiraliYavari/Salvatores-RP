local function GetNearbyDevices()
  local nearbyDevices = {}
  local nearbyPlayers = GetNearbyPlayers()
  local playerPedId = PlayerPedId()
  local playerCoords = GetEntityCoords(playerPedId)

  debugprint("Nearby players:", nearbyPlayers)

  for i = 1, #nearbyPlayers do
    local targetPlayer = nearbyPlayers[i]
    local targetPlayerState = Player(targetPlayer.source).state
    local targetPedCoords = GetEntityCoords(targetPlayer.ped)
    local distance = #(playerCoords - targetPedCoords)

    if distance > 7.5 then
      debugprint("Player is too far away", targetPlayer.source)
    else
      debugprint("Player data", targetPlayer.source, targetPlayer)

      if targetPlayerState.lbTabletOpen then
        debugprint("Player has tablet open", targetPlayer.source)

        local deviceCount = #nearbyDevices + 1
        nearbyDevices[deviceCount] = {
          name = targetPlayerState.lbTabletName or "??",
          source = targetPlayer.source,
          device = "tablet"
        }
      elseif targetPlayerState.phoneOpen then
        debugprint("Player has phone open", targetPlayer.source)

        local deviceCount = #nearbyDevices + 1
        nearbyDevices[deviceCount] = {
          name = targetPlayerState.phoneName or "??",
          source = targetPlayer.source,
          device = "phone"
        }
      else
        debugprint("Player has no device open", targetPlayer.source)
      end
    end
  end

  debugprint("Nearby devices:", nearbyDevices)
  return nearbyDevices
end

RegisterNUICallback("AirShare", function(data, cb)
  if not currentPhone then
    return
  end

  local action = data.action or ""
  debugprint("AirShare: " .. action)

  if action == "getNearby" then
    cb(GetNearbyDevices())
  elseif action == "share" then
    TriggerCallback("airShare:share", cb, data.source, data.device, data.data)
  elseif action == "accept" then
    TriggerServerEvent("phone:airShare:interacted", data.source, data.device, true)
    cb("ok")
  elseif action == "deny" then
    TriggerServerEvent("phone:airShare:interacted", data.source, data.device, false)
    cb("ok")
  end
end)

RegisterNetEvent("phone:airShare:received", function(data)
  debugprint("phone:airShare:received", data)
  SendReactMessage("airShare:received", data)
end)

RegisterNetEvent("phone:airShare:interacted", function(source, accepted)
  SendReactMessage("airShare:interacted", {
    source = source,
    accepted = accepted
  })
end)
