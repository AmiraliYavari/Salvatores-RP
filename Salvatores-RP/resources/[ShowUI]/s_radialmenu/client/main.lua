ESX = nil
local inRadialMenu = false


Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(10)
    end
    while ESX.GetPlayerData().job == nil do
        Citizen.Wait(10)
    end
    ESX.PlayerData = ESX.GetPlayerData()
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    ESX.PlayerData.job = job
end)

RegisterNetEvent('esx:setGang')
AddEventHandler('esx:setGang', function(gang)
    ESX.PlayerData.gang = gang
end)


function openRadial(bool)
    SetNuiFocus(bool, bool)
    SetNuiFocusKeepInput(bool, true)
    SendNUIMessage({
        action = "ui",
        radial = bool,
        items = Config.MenuItems
    })
    inRadialMenu = bool
end

function closeRadial(bool)
    SetNuiFocus(false, false)
    SetNuiFocusKeepInput(bool, true)
    inRadialMenu = bool
end

function SetClipboard(text)
    SendNUIMessage({
        action = "copy",
        cdata = text
    })
end

exports('SetClipboard', SetClipboard)

RegisterCommand('radialmenu', function(source)
    if not inRadialMenu then
        openRadial(true)
        SetCursorLocation(0.5, 0.5)
    end
end, false)

RegisterKeyMapping('radialmenu', 'Open Radial Menu', 'keyboard', 'END')



-- ======= NUI ======= --

RegisterNUICallback('closeRadial', function()
    closeRadial(false)
end)


RegisterNUICallback('selectItem', function(data)
    local itemData = data.itemData

    if itemData.type == 'client' then
        TriggerEvent(itemData.event, itemData)
    elseif itemData.type == 'server' then
        TriggerServerEvent(itemData.event, itemData)
    end
end)

-- ======= EVENET ======= --

AddEventHandler('copynearplate', function()
    local veh, distance = ESX.Game.GetClosestVehicle()
    if veh ~= -1 and distance <= 10 then
        SetClipboard(GetVehicleNumberPlateText(veh))


        ESX.ShowNotification("Copy Shod!")
    else
        ESX.ShowNotification("Mashini Dar Kenar Shoma Nist!")
    end
end)

AddEventHandler('copyhex', function()
    SetClipboard(ESX.PlayerData.identifier)

    ESX.ShowNotification("Copy Shod!")
end)

AddEventHandler('sendalert', function()
    local playerCoords = GetEntityCoords(PlayerPedId())
    local location = GetStreetNameFromHashKey(GetStreetNameAtCoord(playerCoords.x, playerCoords.y, playerCoords.z))
    TriggerServerEvent('S_Alerts:sendAlert', ESX.PlayerData.job.name, ESX.PlayerData.name, location,
        'Darkhast Poshtibani Daram', playerCoords, ESX.PlayerData.sex, '10-70', 15000)
end)

AddEventHandler('sendlockme', function()
    local playerCoords = GetEntityCoords(PlayerPedId())
    local location = GetStreetNameFromHashKey(GetStreetNameAtCoord(playerCoords.x, playerCoords.y, playerCoords.z))
    TriggerServerEvent('S_Alerts:sendAlertGang', ESX.PlayerData.gang.name, ESX.PlayerData.name, location, 'Komam Mikham',
        playerCoords, ESX.PlayerData.sex)
end)
