ESX, QBCore = nil, nil
if CAS.Framework == "qb" then
    QBCore = exports["qb-core"]:GetCoreObject()
else
    CreateThread(function()
        while ESX == nil do
            TriggerEvent(Config.ESX, function(obj) ESX = obj end)
            Wait(0)
        end
    end)
end
AddEventHandler('FMBlackMarket:openShop', function()
    CASFunctions.DisplayUI()
end)
CASFunctions = {
    DisplayUI = function()
        local Items = {}
        ESX.TriggerServerCallback("FMGangs:MyGangLevel", function(GangLevel)
            for i in pairs(CAS.Items) do
                if not CAS.Items[i].gang or (CAS.Items[i].level <= GangLevel and GangLevel) then
                    Items[#Items + 1] = {
                        label = CAS.Items[i].label,
                        price = CAS.Items[i].price,
                        imageSrc = CAS.Items[i].imageSrc,
                        key = i,
                        type = CAS.Items[i].type
                    }
                end
            end
            SendNUIMessage({
                action = "market",
                items = Items,
                imgs = Config.inventoryimg,
            })
            SetNuiFocus(true, true)
        end)
    end
}

RegisterNUICallback("EscapeFromJs", function()
    SetNuiFocus(false, false)
end)

RegisterNUICallback("CompleteOrder", function(data, cb)
    if not data.item or not data.price then return end
    if CAS.Framework == "qb" then
        QBCore.Functions.TriggerCallback("FMBlackMarket:BuyProducts", function(_)
            if (_) then
                Notify(CAS.CompleteText)
            end
            cb(_)
        end, data)
    elseif CAS.Framework == "esx" then
        ESX.TriggerServerCallback("FMBlackMarket:BuyProducts", function(_)
            if (_) then
                Notify(CAS.CompleteText)
            end
            cb(_)
        end, data)
    end
end)

function Notify(msg)
    if CAS.Framework == "esx" then
        ESX.ShowNotification(msg)
    end
end

Citizen.CreateThread(function()
    for _, loc in pairs(Config.BlackMarketLocations) do
        local modelHash = GetHashKey('g_m_y_lost_03')
        RequestModel(modelHash)
        while not HasModelLoaded(modelHash) do
            Wait(10)
        end

        local ped = CreatePed(4, modelHash, loc.x, loc.y, loc.z-1, loc.w, false, true)
        FreezeEntityPosition(ped, true)
        SetEntityAsMissionEntity(ped, true, true)
        SetEntityInvincible(ped, true)
        SetBlockingOfNonTemporaryEvents(ped, true)

        exports.ox_target:addLocalEntity(ped, {
            {
                name = 'blackmarketshop',
                onSelect = function(data)
                    TriggerEvent('FMBlackMarket:openShop')
                end,
                label = 'تجهیزات',
                icon = 'fa-solid fa-gun',
                distance = 2.0
            }
        })
    end
end)