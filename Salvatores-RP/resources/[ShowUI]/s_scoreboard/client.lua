ESX = nil
Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent("esx:getSharedObject", function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

local isOpen = false

AddEventHandler('onKeyDown', function(key)
    if key == Config.OpenKey then
        if ESX.checkCooldown('openf10', 10000) then
            if not isOpen then
                TriggerServerEvent('s_scoreboard:requestOpen')
            else
                CloseScoreboard()
            end
        end
    end
end)

function CloseScoreboard()
    if not isOpen then return end
    isOpen = false
    SetNuiFocus(false, false)
    SendNUIMessage({
        action = 'display',
        show = false
    })
    TriggerServerEvent('s_scoreboard:close')
end

RegisterNetEvent('s_scoreboard:openScoreboard', function(data)
    isOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = 'open',
        show = true,
        data = data
    })
end)

RegisterNetEvent('s_scoreboard:updateScoreboard', function(data)
    if not isOpen then return end
    SendNUIMessage({
        action = 'update',
        data = data
    })
end)

RegisterNUICallback('nuiExit', function(_, cb)
    CloseScoreboard()
    cb({})
end)

RegisterNUICallback('setBusinessWaypoint', function(data, cb)
    local x = tonumber(data.x)
    local y = tonumber(data.y)
    if x and y then
        SetNewWaypoint(x + 0.0, y + 0.0)
    end
    cb({})
end)

AddEventHandler('onResourceStop', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then return end
    CloseScoreboard()
end)
