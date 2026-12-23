CreateThread(function()
    if Config.Framework ~= 'esx' then return end

    local export, ESX = pcall(function()
        return exports['essentialmode']:getSharedObject()
    end)
    if not export then
        while not ESX do
            TriggerEvent("esx:getSharedObject", function(obj) ESX = obj end)
            Wait(500)
        end
    end
    Framework = ESX
    local playersTable = 'users'
    GetOfflinePlayer = function(playerIdentifier)
        local playerData = MySQL.query.await('SELECT * FROM users WHERE identifier = ?', { playerIdentifier })
        if playerData then
            local xPlayer = {}
            local player = playerData[1]
            if not player then
                return nil
            end
            xPlayer.identifier = player.identifier
            xPlayer.license = player.license
            xPlayer.getName = function()
                if player.firstname and player.lastname then
                    return player.firstname..'-'..player.lastname
                else
                    return 'Unknown'
                end
            end

            xPlayer.job = {
                name = player.job,
                grade = player.job_grade
            }

            xPlayer.addAccountMoney = function(accountType, amount)
                if amount <= 0 then
                    return false
                end
                local column
                if accountType == 'money' then
                    column = 'money'
                elseif accountType == 'bank' then
                    column = 'bank'
                else
                    return false
                end
                local affectedRows = MySQL.update.await(
                    'UPDATE `' ..
                    playersTable .. '` SET `' .. column .. '` = `' .. column .. '` + ? WHERE identifier = ?',
                    { amount, player.identifier }
                )
                return affectedRows > 0
            end

            xPlayer.removeAccountMoney = function(accountType, amount)
                if amount <= 0 then
                    return false
                end
                local column
                if accountType == 'money' then
                    column = 'money'
                elseif accountType == 'bank' then
                    column = 'bank'
                else
                    return false
                end
                local affectedRows = MySQL.update.await(
                    'UPDATE `' ..
                    playersTable ..
                    '` SET `' .. column .. '` = `' .. column .. '` - ? WHERE identifier = ? AND `' .. column .. '` >= ?',
                    { amount, player.identifier, amount })
                return affectedRows > 0
            end

            xPlayer.getAccount = function(accountType)
                local column
                if accountType == 'money' then
                    column = 'money'
                elseif accountType == 'bank' then
                    column = 'bank'
                else
                    return 0
                end
                local result = MySQL.single.await(
                    'SELECT ' .. column .. ' FROM `' .. playersTable .. '` WHERE identifier = ?',
                    { player.identifier }
                )
                return result and tonumber(result[column]) or 0
            end
            return xPlayer
        end
        return nil
    end

    function AddWorkerMoney(senderID, workerAmount)
        local sender = Framework.GetPlayerFromIdentifier(senderID)
        sender.addBank(workerAmount)
    end

    function AddOfflineWorkerMoney(senderIdentifier, workerAmount)
        local sender = GetOfflinePlayer(senderIdentifier)
        if not sender then return end
        sender.addAccountMoney('bank', workerAmount)
    end

    function RemoveRecipientMoney(source, invoiceAmount)
        local recipient = Framework.GetPlayerFromId(source)
        recipient.removeBank(invoiceAmount)
    end

    Framework.RegisterServerCallback('billing:invoice:server:count-by-recipient', function(source, cb, identifier)
        if not identifier then
            cb(0)
            return
        end

        MySQL.scalar([[
        SELECT COUNT(*)
        FROM `s_billing_invoices`
        WHERE `recipient_id` = @identifier
          AND `status` = 'unpaid'
    ]], {
            ['@identifier'] = identifier
        }, function(count)
            cb(tonumber(count) or 0)
        end)
    end)
end)
