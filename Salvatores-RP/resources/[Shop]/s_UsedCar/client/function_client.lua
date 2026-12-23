ESX = nil
Citizen.CreateThread(function()
        while ESX == nil do
            TriggerEvent(Config.GetSharedObject, function(obj) ESX = obj end)
            Citizen.Wait(200)
        end
end)

RegisterNetEvent('ataCarMarket:Notify')
AddEventHandler('ataCarMarket:Notify', function(msg)
    ESX.ShowNotification(msg)
end)