vehicles = {}
ESX = nil

ESX = exports['essentialmode']:getSharedObject()

function WaitCore()
    while not ESX do
        Wait(0)
    end
end

RegisterServerEvent("xRent:SaveVehicle")
AddEventHandler("xRent:SaveVehicle", function(vehicle)
    local src = source
    vehicles[src] = vehicle
end)

AddEventHandler("playerDropped", function()
    local src = source
    TriggerClientEvent("xRent:DeleteVehicle", src, vehicles[src])
end)

-- function AddMoney(source, value)
--     local Player = ESX.GetPlayerFromId(source)
--     Player.addMoney(value)
-- end

-- RegisterServerEvent("xRent:DepositMoney")
-- AddEventHandler("xRent:DepositMoney", function(money)
--     local src = source
--     AddMoney(src, money)
-- end)

ESX.RegisterServerCallback('xRent:PayRent', function(source, cb, price, type)
    local Player = ESX.GetPlayerFromId(source)
    if type == 'cash' then
        if Player.money >= price then
            Player.removeMoney(price)
            cb(true)
        else
            cb(false)
        end
    else
        local money = Player.bank
        if money >= price then
            Player.removeBank(price)
            cb(true)
        else
            cb(false)
        end
    end
end)
