ESX = exports["essentialmode"]:getSharedObject()

RegisterNetEvent("Garbage:Reward")
AddEventHandler("Garbage:Reward", function(Amount, Boolean)
    if Boolean then
        local Player = ESX.GetPlayerFromId(source)
        Player.addMoney(math.random(500, 800))
    end
end)


ESX.RegisterServerCallback("Garbage:removeMoney", function(source, cb, amount)
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer.bank >= amount then
        xPlayer.removeBank(amount)
        cb(true)
    else
        cb(false)
    end
end)

ESX.RegisterServerCallback("Garbage:addMoney", function(source, cb, amount)
    local xPlayer = ESX.GetPlayerFromId(source)
    xPlayer.addBank(amount)
    cb(true)
end)
