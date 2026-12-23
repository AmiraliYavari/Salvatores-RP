local banned = false

local function hourCheck()
    ESX.TriggerServerEvent('fireBan:hourCheck')
    SetTimeout(60 * 60000, hourCheck)
end

local function FireBanThread()
    Citizen.CreateThread(function()
        while banned do
            Citizen.Wait(0)
            DisablePlayerFiring(PlayerPedId(), true)
            DisableControlAction(0, 24, true)
            DisableControlAction(0, 47, true)
            DisableControlAction(0, 58, true)
            DisableControlAction(0, 263, true)
            DisableControlAction(0, 264, true)
            DisableControlAction(0, 257, true)
            DisableControlAction(0, 140, true)
            DisableControlAction(0, 141, true)
            DisableControlAction(0, 142, true)
            DisableControlAction(0, 143, true)
            DisableControlAction(0, 45, true)
            DisableControlAction(0, 69, true)
            DisableControlAction(0, 70, true)
            DisableControlAction(0, 92, true)
        end
    end)
end

RegisterNetEvent('esx:setGang')
RegisterNetEvent('esx:setGang', function(gang)
    if not banned and ESX.Table.TableContains(FireBanConfig.gang, gang.name) then
        TriggerEvent('fireBan:setBan', true)
    end
end)

Citizen.CreateThread(function()
    waitForLoad()
    while ESX == nil do Wait(1000) end
    ESX.TriggerServerCallback('fireBan:check', function(state)
        Citizen.Wait(1000)
        banned = state or ESX.Table.TableContains(FireBanConfig.gang, ESX.PlayerData.gang.name)
        if banned then
            FireBanThread()
            AddEventHandler('KeyDown:mouse_left', function()
                if banned then
                    ExecuteCommand('checkfireban')
                end
            end)
            SetTimeout(60 * 60000, hourCheck)
        end
    end)
end)

RegisterNetEvent('fireBan:setBan', function(state)
    banned = state
    if banned then
        FireBanThread()
    end
end)