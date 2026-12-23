function TeleportToPlayer(serverId)
    local targetId = GetPlayerFromServerId(serverId)
    local playerPed = PlayerPedId()
    local targetPed = GetPlayerPed(targetId)
    NetworkSetInSpectatorMode(false, playerPed)
    DetachEntity(playerPed, true, true)
    SetEntityCompletelyDisableCollision(playerPed, true, true)
    if not invisibility and not invisibility2 then
        SetEntityVisible(playerPed, true)
    end
    if PlayerId() == targetId then
        drawNotification("~r~This Player Is You!")
    elseif not NetworkIsPlayerActive(targetId) then
        drawNotification("his Player Is Not In Game")
    else
        local targetCoords = GetEntityCoords(targetPed)
        local targetVeh = GetVehiclePedIsIn(targetPed, False)
        local seat = -1
        drawNotification("Teleporting To " .. GetPlayerName(targetId) .. " (Player " .. serverId .. ")")
        local freeSeat = nil
        if targetVeh then
            local maxSeats = GetVehicleMaxNumberOfPassengers(targetVeh)
            for i=maxSeats - 1, 0, -1 do
                if IsVehicleSeatFree(targetVeh, i) then
                    freeSeat = i
                    break
                end
            end
        end
        if freeSeat == nil then
            SetEntityCoords(playerPed, targetCoords, 1, 0, 0, 1)
        else
            TaskWarpPedIntoVehicle(playerPed, targetVeh, freeSeat)
        end
    end
end

function drawNotification(string)
  SetNotificationTextEntry("STRING")
  AddTextComponentString(string)
  DrawNotification(true, false)
end

function GetLast(table)
  local last = 0
  for c in pairs(table) do
    if c > last then
      last = c
    end
  end
  return last
end

function GetKeyboardInput(entryTitle, textEntry, inputText, maxLength)
  AddTextEntry(entryTitle, textEntry)
  DisplayOnscreenKeyboard(1, entryTitle, '', tostring(inputText or ''), '', '', '', maxLength)

  while UpdateOnscreenKeyboard() ~= 1 and UpdateOnscreenKeyboard() ~= 2 do
    Citizen.Wait(0)
  end

  if UpdateOnscreenKeyboard() ~= 2 then
    local result = GetOnscreenKeyboardResult()
    Citizen.Wait(100)
    return result
  else
    Citizen.Wait(100)
    return nil
  end
end

function LoadAnimDict(dict)
  while (not HasAnimDictLoaded(dict)) do
    RequestAnimDict(dict)
    Citizen.Wait(5)
  end
end

function getEntity(player)
  local result, entity = GetEntityPlayerIsFreeAimingAt(player)
  return entity
end

function bulletCoords()
  local result, coord = GetPedLastWeaponImpactCoord(PlayerPedId())
  return coord
end

function getGroundZ(x, y, z)
  local result, groundZ = GetGroundZFor_3dCoord(x + 0.0, y + 0.0, z + 0.0, Citizen.ReturnResultAnyway())
  return groundZ
end
