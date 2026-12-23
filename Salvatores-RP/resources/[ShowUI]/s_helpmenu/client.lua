ESX = exports['essentialmode']:getSharedObject()

local helpConfig
local showHelp = false
Citizen.CreateThread(function()
    Citizen.Wait(1000)

    ESX.TriggerServerCallback('s_helpmenu:GetHelp', function(_)
        helpConfig = _
    end)

    ESX.TriggerServerCallback('timeplay:getMyTime', function(time)
        if time and time < 60 then
            showHelp = true
        end
        show()
    end)
    TriggerEvent('chat:addSuggestion', '/help', 'Help Menu')
end)

local function open(...)
    SendNUIMessage(...)
    SetNuiFocus(true, true)
end

RegisterCommand('help', function()
    open({
        app = 's_helpmenu',
        method = 'open',
        data = {
            allowed = { ESX.GetPlayerData().job.name },
            helpConfig = helpConfig,
        }
    })
end, false)


RegisterNUICallback('close', function(data, cb)
    SetNuiFocus(false, false)
    cb()
end)

exports('open', function(...)
    open(...)
end)



exports('open2', function(defaultId)
    open({
        app = 's_helpmenu',
        method = 'open',
        data = {
            allowed = { ESX.GetPlayerData().job.name },
            helpConfig = helpConfig,
            defaultId = defaultId,
        }
    })
end)

function show()
    while showHelp do
        Citizen.Wait(3000)
        if ESX.GetPlayerData().IsLoaded then
            ESX.ShowMissionText("Baraye Rahnama Az ~y~/help~w~ Estefade Konid")
        end
    end
end