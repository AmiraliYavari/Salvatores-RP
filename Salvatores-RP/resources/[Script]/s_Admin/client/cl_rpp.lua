local blips = {}

local function missionTextDisplay(text, time)
    ClearPrints()
    SetTextEntry_2("STRING")
    AddTextComponentString(text)
    DrawSubtitleTimed(time, 1)
end

RegisterNetEvent('Fax:AdminAreaSet')
AddEventHandler("Fax:AdminAreaSet", function(blip)
    coords = blip.coords
    if not blips[blip.index] then
        blips[blip.index] = {}
    end
    blips[blip.index]["blip"] = AddBlipForCoord(coords.x, coords.y, coords.z)
    blips[blip.index]["radius"] = AddBlipForRadius(coords.x, coords.y, coords.z, blip.radius)
    blips[blip.index]["coords"] = coords
    blips[blip.index]["radius2"] = blip.radius
    SetBlipSprite(blips[blip.index].blip, 269)
    SetBlipAsShortRange(blips[blip.index].blip, true)
    SetBlipColour(blips[blip.index].blip, 32)
    SetBlipScale(blips[blip.index].blip, 1.0)
    BeginTextCommandSetBlipName('STRING')
    AddTextComponentString(blip.name)
    EndTextCommandSetBlipName(blips[blip.index].blip)
    SetBlipAlpha(blips[blip.index]["radius"], 80)
    SetBlipColour(blips[blip.index]["radius"], 32)
    blips[blip.index]["active"] = true
    while blips[blip.index] and blips[blip.index]["active"] do
        Wait(0)
        if blips[blip.index] ~= nil then
            local coords = GetEntityCoords(PlayerPedId())
            local coords2 = blips[blip.index]["coords"]
            local distance = math.floor(GetDistanceBetweenCoords(coords.x, coords.y, coords.z, coords2.x, coords2.y, coords2.z, 1))
            if distance > blips[blip.index]["radius2"] - 1 then
                DrawMarker(28, blips[blip.index]["coords"], 0.0, 0.0, 0.0, 0, 0.0, 0.0, blip.radius, blip.radius, blip.radius, 255, 255, 0, 100, false, true, 2, false, false, false, false)
            else
                DrawMarker(28, blips[blip.index]["coords"], 0.0, 0.0, 0.0, 0, 0.0, 0.0, blip.radius, blip.radius, blip.radius, 255, 255, 255, 100, false, true, 2, false, false, false, false)
                SetCurrentPedWeapon(PlayerPedId(), `WEAPON_UNARMED`, true)
                DisableControlAction(0, 45, true)
                DisableControlAction(0, 24, true)  -- Attack
                DisableControlAction(0, 257, true) -- Attack 2
                DisableControlAction(0, 25, true)  -- Right click
                DisableControlAction(0, 47, true)  -- Disable weapon
                DisableControlAction(0, 264, true) -- Disable melee
                DisableControlAction(0, 257, true) -- Disable melee
                DisableControlAction(0, 140, true) -- Disable melee
                DisableControlAction(0, 141, true) -- Disable melee
                DisableControlAction(0, 142, true) -- Disable melee
                DisableControlAction(0, 143, true) -- Disable melee
                DisableControlAction(0, 263, true) -- Melee Attack 1
                DisableControlAction(0, 170, true) -- Melee Attack 1
                missionTextDisplay("~r~Dar In Mantaghe RP Pause Shode Ast | Admin Nazer : "..GetPlayerName(GetPlayerFromServerId(blip.owner)), 10)
            end
        end
    end
end)

RegisterNetEvent('Fax:AdminAreaClear')
AddEventHandler("Fax:AdminAreaClear", function(blipID)
    if blips[blipID] then
        blips[blipID]["active"] = false
        if blips[blipID].blip then
            RemoveBlip(blips[blipID].blip)
            RemoveBlip(blips[blipID].radius)
        end
        blips[blipID] = nil
    else
        print("There was a issue with removing blip: " .. tostring(blipID))
    end
end)