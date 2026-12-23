local ESX = nil

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

RegisterServerEvent('taxi:giveMoneyForEndingJob')
AddEventHandler('taxi:giveMoneyForEndingJob', function(amount)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)

    if xPlayer and amount and amount > 0 then
        xPlayer.addMoney(amount)
    else
        print(('taxi:giveMoneyForEndingJob: Invalid player or amount! Source: %s, Amount: %s'):format(_source, tostring(amount)))
    end
end)
