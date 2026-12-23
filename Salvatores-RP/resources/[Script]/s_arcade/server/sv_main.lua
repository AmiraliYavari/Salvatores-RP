

-- RegisterNetEvent('s_arcade:server:buyToken')
-- AddEventHandler('s_arcade:server:buyToken', function(amount)
--     local src = source
--     local xPlayer = ESX.GetPlayerFromId(src)
--     if not xPlayer then return end

--     local price = Config.TokenPrice * amount
--     local paymentType = Config.PaymentType

--     local playerMoney = 0
--     if paymentType == 'cash' then
--         playerMoney = xPlayer.money
--     elseif paymentType == 'bank' then
--         playerMoney = xPlayer.bank
--     end

--     if playerMoney < price then
--         TriggerClientEvent('chatMessage', src, "[SYSTEM]", { 255, 0, 0 }, "^0Shoma Poul Kafi Nadarid")
--         return
--     end

--     if paymentType == 'cash' then
--         xPlayer.removeMoney(price)
--     elseif paymentType == 'bank' then
--         xPlayer.removeBank(price)
--     end

--     xPlayer.addInventoryItem(Config.TokenItem, amount)
-- end)
