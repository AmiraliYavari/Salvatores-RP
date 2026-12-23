local dailyLimits = {}
local spawnedPeds = {}
pedNetworkIds = {}

local function spawnBankPeds()
    for pedIndex = 1, #Config.Peds, 1 do
        local pedModel = Config.Peds[pedIndex].model
        local pedPosition = Config.Peds[pedIndex].position

        spawnedPeds[pedIndex] = CreatePed(
            0,
            pedModel,
            pedPosition.x,
            pedPosition.y,
            pedPosition.z,
            pedPosition.w,
            true,
            true
        )

        pedNetworkIds[pedIndex] = NetworkGetNetworkIdFromEntity(spawnedPeds[pedIndex])
        while not DoesEntityExist(spawnedPeds[pedIndex]) do
            Wait(50)
        end
        FreezeEntityPosition(spawnedPeds[pedIndex], true)
    end
    Wait(100)
    TriggerClientEvent("banking:client:pedHandler", -1, pedNetworkIds)
end

local function deleteBankPeds()
    for pedIndex = 1, #spawnedPeds, 1 do
        DeleteEntity(spawnedPeds[pedIndex])
        spawnedPeds[pedIndex] = nil
    end
end

AddEventHandler("onResourceStart", function(resourceName)
    if GetCurrentResourceName() ~= resourceName then
        return
    end
    if Config.EnablePeds then
        spawnBankPeds()
    end
end)

AddEventHandler("onResourceStop", function(resourceName)
    if GetCurrentResourceName() ~= resourceName then
        return
    end

    if Config.EnablePeds then
        deleteBankPeds()
    end
end)

local function handleDeposit(source, amount, owner, xTargetPlayer, xPlayer)
    if xTargetPlayer then
        local currentMoney = GetMoney(xPlayer, "money")

        if amount > currentMoney then
            TriggerClientEvent("banking:client:sendTextMessage", source, _U("BANKING_NOTIFICATION_NO_MONEY"), "error")
            return
        end

        AddMoney(xTargetPlayer, "bank", amount)
        RemoveMoney(xPlayer, "money", amount)
        AddHistory(owner, amount, "deposit")
        NewProcess(
            source,
            owner,
            _U("BANKING_TRANSACTION_DEPOSITED_TITLE"),
            "fa-solid fa-piggy-bank",
            _U("BANKING_TRANSACTION_DEPOSITED_INFORMATION") .. " " .. amount
        )
    else
        local result = MySQL.Sync.fetchAll(
            "SELECT bank FROM " .. userTable .. " WHERE " .. identifierColumn .. " = ?", { owner })

        xTargetPlayer = result[1]
        if not xTargetPlayer then
            Error("shet")
            return
        end
        local playerCash = GetMoney(xPlayer, "money")
        local playerBank = tonumber(xTargetPlayer.bank) or 0
        if amount > playerCash then
            TriggerClientEvent("banking:client:sendTextMessage", source, _U("BANKING_NOTIFICATION_NO_MONEY"), "error")
            return
        end

        playerBank = playerBank + amount
        RemoveMoney(xPlayer, "money", amount)

        MySQL.Sync.execute("UPDATE " .. userTable .. " SET bank = ? WHERE " .. identifierColumn .. " = ?",
            { playerBank, owner })

        AddHistory(owner, amount, "deposit")
        NewProcess(
            source,
            owner,
            _U("BANKING_TRANSACTION_DEPOSITED_TITLE"),
            "fa-solid fa-piggy-bank",
            _U("BANKING_TRANSACTION_DEPOSITED_INFORMATION") .. " " .. amount
        )
    end
    return amount
end

RegisterServerEvent("banking:server:deposit")
AddEventHandler("banking:server:deposit", function(owner, amount, isAtm, authType)
    local depositAmount = tonumber(amount)
    local playerId = source

    if not depositAmount or depositAmount <= 0 then
        TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_BAD_AMOUNT"), "error")
        return
    end

    local xPlayer = GetPlayerFromId(playerId)
    if not owner then
        owner = GetPlayerIdentifier(playerId)
        TriggerClientEvent("banking:client:sendTextMessage", playerId, 'Owner Peyda Nashod', "error")
        Debug("Owner is not valid")
    end

    local xTargetPlayer = GetPlayerFromIdentifier(owner)
    local canDeposit, currentLimit = CheckLimit(GetPlayerIdentifier(playerId), tonumber(depositAmount))
    Debug("Daily limit in Deposit:", json.encode(canDeposit))
    if Config.DepositLimit and not canDeposit and isAtm then
        TriggerClientEvent("banking:client:sendTextMessage", playerId,
            _U("BANKING_NOTIFICATION_WITHDRAWAL_LIMIT") .. " " .. (Config.AtmLimit - currentLimit), "inform")
        return
    end

    if authType then
        local societyData = nil
        if authType == "job" then
            societyData = GetJob(xPlayer)
        elseif authType == "gang" then
            societyData = GetGang(xPlayer)
        end

        local playerMoney = GetMoney(xPlayer, "money")
        if depositAmount > playerMoney then
            TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_NO_MONEY"), "error")
            return
        end

        local depositSuccess = SocietyDeposit(societyData.name, depositAmount)
        if not depositSuccess then
            TriggerClientEvent("banking:client:sendTextMessage", playerId, "Society is not valid", "error")
            return
        end

        RemoveMoney(xPlayer, "money", depositAmount)
        AddHistory(societyData.name, depositAmount, "deposit")
        NewProcess(
            nil,
            societyData.name,
            _U("BANKING_TRANSACTION_DEPOSITED_TITLE"),
            "fa-solid fa-piggy-bank",
            _U("BANKING_TRANSACTION_DEPOSITED_INFORMATION") .. " " .. depositAmount
        )
    else
        handleDeposit(playerId, depositAmount, owner, xTargetPlayer, xPlayer)
        TransactionEvent(owner, playerId, depositAmount, "deposit")
    end

    local location = isAtm and _U("BANKING_WEBHOOK_LOCATION_ATM") or _U("BANKING_WEBHOOK_LOCATION_BANK")

    SendWebhook(
        Webhooks.deposit,
        _U("BANKING_WEBHOOK_DEPOSIT_TITLE"),
        7393279,
        "**" .. _U("BANKING_WEBHOOK_DEPOSIT_PLAYER") .. "** " ..
        GetPlayerName(playerId) .. " (id: " .. playerId .. ")\n\n" ..
        "**" .. _U("BANKING_WEBHOOK_DEPOSIT_OWNER") .. "** " .. owner .. "\n\n" ..
        "**" .. _U("BANKING_WEBHOOK_DEPOSIT_DEPOSITED") .. "** €" .. depositAmount .. "\n\n" ..
        "**" .. _U("BANKING_WEBHOOK_DEPOSIT_LOCATION") .. " **" .. location
    )

    Debug("Player " .. GetPlayerName(playerId) .. " (id: " .. playerId ..
        ") deposited €" .. depositAmount)
end)

RegisterServerEvent("banking:server:transfer")
AddEventHandler("banking:server:transfer", function(owner, targetPlayerId, amount, isAtm)
    local transferAmount = tonumber(targetPlayerId)
    local playerId = source

    if not owner then
        owner = GetPlayerIdentifier(playerId)
        Debug("Owner is not valid")
    end

    local xPlayer = GetPlayerFromIdentifier(owner)
    local xTargetPlayer = GetPlayerFromId(targetPlayerId)

    local senderData = MySQL.Sync.fetchAll(
        "SELECT bank FROM " .. userTable .. " WHERE " .. identifierColumn .. " = ?", { owner })[1]
    if not senderData then
        Error("hum")
        return
    end
    local playerBank = tonumber(senderData.bank) or 0
    local senderBalance = 0
    local canTransfer, currentLimit = CheckLimit(GetPlayerIdentifier(playerId), tonumber(amount))
    Debug("Daily limit in Transfer:", json.encode(canTransfer))
    if not tonumber(amount) or tonumber(amount) <= 0 then
        TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_BAD_AMOUNT"), "error")
        return
    end

    if Config.TransferLimit and not canTransfer and isAtm then
        TriggerClientEvent("banking:client:sendTextMessage", playerId,
            _U("BANKING_NOTIFICATION_WITHDRAWAL_LIMIT") .. " " .. (Config.AtmLimit - currentLimit), "inform")
        return
    end

    if xTargetPlayer then
        local targetIdentifier = GetPlayerIdentifier(targetPlayerId)

        local targetData = MySQL.Sync.fetchAll(
            "SELECT bank FROM " .. userTable .. " WHERE " .. identifierColumn .. " = ?",
            { targetIdentifier })[1]


        local playerBank2 = tonumber(targetData.bank) or 0
        if xPlayer then
            senderBalance = GetMoney(xPlayer, "bank")
        else
            senderBalance = playerBank
        end

        if targetIdentifier == owner then
            Debug("Transfer between id:", tonumber(playerId), tonumber(targetPlayerId))
            TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_TRANSFER_YOURSELF"),
                "error")
            return
        end

        if senderBalance <= 0 or senderBalance < tonumber(amount) or tonumber(amount) <= 0 then
            TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_NO_MONEY"), "error")
        else
            local senderIdentifier = GetPlayerIdentifier(playerId)
            dailyLimits[senderIdentifier].count = dailyLimits[senderIdentifier].count + tonumber(amount)

            if xPlayer then
                RemoveMoney(xPlayer, "bank", tonumber(amount))
            else
                playerBank = playerBank - tonumber(amount)
            end

            if xTargetPlayer then
                AddMoney(xTargetPlayer, "bank", tonumber(amount))
                MySQL.Sync.execute(
                    "UPDATE " .. userTable .. " SET bank = ? WHERE " .. identifierColumn .. " = ?",
                    { playerBank, owner }
                )
            else
                playerBank2 = playerBank2 + tonumber(amount)

                MySQL.Sync.execute(
                    "UPDATE " .. userTable .. " SET bank = ? WHERE " .. identifierColumn .. " = ?",
                    { playerBank2, targetIdentifier }
                )
            end

            AddHistory(owner, amount, "withdraw")
            AddHistory(targetIdentifier, amount, "deposit")

            NewProcess(
                playerId,
                owner,
                _U("BANKING_TRANSACTION_TRANSFER_TITLE"),
                "fas fa-exchange-alt",
                _U("BANKING_TRANSACTION_TRANSFER_INFORMATION_SENDED") .. " " .. amount
            )

            NewProcess(
                targetPlayerId,
                targetIdentifier,
                _U("BANKING_TRANSACTION_TRANSFER_TITLE"),
                "fas fa-exchange-alt",
                _U("BANKING_TRANSACTION_TRANSFER_INFORMATION_TAKEN") .. " " .. amount
            )

            TriggerClientEvent("banking:client:sendTextMessage", playerId,
                _U("BANKING_NOTIFICATION_TRANSFERRED") ..
                " " .. amount .. " " .. _U("BANKING_NOTIFICATION_TO_PLAYER") .. " " .. targetPlayerId, "success")

            TriggerClientEvent("banking:client:sendTextMessage", targetPlayerId,
                _U("BANKING_NOTIFICATION_RECEIVED") ..
                " " .. amount .. " " .. _U("BANKING_NOTIFICATION_FROM_PLAYER") .. playerId, "success")
        end

        TransactionEvent(owner, playerId, amount, "withdraw")
        TransactionEvent(targetPlayerId, owner, amount, "deposit")

        local location = isAtm and _U("BANKING_WEBHOOK_LOCATION_ATM") or _U("BANKING_WEBHOOK_LOCATION_BANK")

        SendWebhook(
            Webhooks.transfer,
            _U("BANKING_WEBHOOK_TRANSFER_TITLE"),
            7393279,
            "**" .. _U("BANKING_WEBHOOK_TRANSFER_PLAYER") .. "** " ..
            GetPlayerName(playerId) .. " (id: " .. playerId .. ")\n\n" ..
            "**" .. _U("BANKING_WEBHOOK_TRANSFER_OWNER") .. "** " .. owner .. "\n\n" ..
            "**" .. _U("BANKING_WEBHOOK_TRANSFER_TRANSFERRED") .. "** €" .. amount .. "\n\n" ..
            "**" .. _U("BANKING_WEBHOOK_TRANSFER_TO") .. "** " ..
            GetPlayerName(targetPlayerId) .. " (id: " .. targetPlayerId .. ")\n\n" ..
            "**" .. _U("BANKING_WEBHOOK_TRANSFER_LOCATION") .. " **" .. location
        )

        Debug("Player " .. GetPlayerName(playerId) .. " (id: " .. playerId ..
            ") transferred €" .. amount .. " to player " ..
            GetPlayerName(targetPlayerId) .. " (id: " .. targetPlayerId .. ")")
    else
        TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_NO_PLAYER"), "error")
    end
end)

local function handleWithdrawal(source, amount, owner, xTargetPlayer, xPlayer)
    if xTargetPlayer then
        local bankBalance = GetMoney(xTargetPlayer, "bank")
        if amount > bankBalance then
            TriggerClientEvent("banking:client:sendTextMessage", source, _U("BANKING_NOTIFICATION_NO_MONEY"), "error")
            return
        end
        RemoveMoney(xTargetPlayer, "bank", amount)
        AddMoney(xPlayer, "money", amount)
        AddHistory(owner, amount, "withdraw")
        NewProcess(
            source,
            owner,
            _U("BANKING_TRANSACTION_WITHDRAW_TITLE"),
            "fa-solid fa-money-check",
            _U("BANKING_TRANSACTION_WITHDRAW_INFORMATION") .. " " .. amount
        )
    else
        local result = MySQL.Sync.fetchAll(
            "SELECT bank FROM " .. userTable .. " WHERE " .. identifierColumn .. " = ?",
            { owner }
        )
        xTargetPlayer = result[1]
        if not xTargetPlayer then
            Error("wtf")
            return
        end
        local playerBank = tonumber(xTargetPlayer.bank) or 0
        if amount > playerBank then
            TriggerClientEvent("banking:client:sendTextMessage", source, _U("BANKING_NOTIFICATION_NO_MONEY"), "error")
            return
        end

        playerBank = playerBank - tonumber(amount)
        AddMoney(xPlayer, "money", amount)

        MySQL.Sync.execute(
            "UPDATE " .. userTable .. " SET bank = ? WHERE " .. identifierColumn .. " = ?",
            { playerBank, owner })

        AddHistory(owner, amount, "withdraw")
        NewProcess(
            source,
            owner,
            _U("BANKING_TRANSACTION_WITHDRAW_TITLE"),
            "fa-solid fa-money-check",
            _U("BANKING_TRANSACTION_WITHDRAW_INFORMATION") .. " " .. amount
        )
    end
end

RegisterServerEvent("banking:server:withdraw")
AddEventHandler("banking:server:withdraw", function(owner, amount, isAtm, authType)
    local playerId = source
    local withdrawAmount = tonumber(amount)
    if not withdrawAmount or withdrawAmount <= 0 then
        TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_BAD_AMOUNT"), "error")
        return
    end
    local xPlayer = GetPlayerFromId(playerId)
    if not owner then
        owner = GetPlayerIdentifier(playerId)
        Debug("Owner is not valid")
    end
    local xTargetPlayer = GetPlayerFromIdentifier(owner)
    local canWithdraw, currentLimit = CheckLimit(GetPlayerIdentifier(playerId), tonumber(withdrawAmount))
    Debug("Daily limit in Withdraw:", json.encode(canWithdraw))
    if Config.WithdrawLimit and not canWithdraw and isAtm then
        TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_WITHDRAWAL_LIMIT") .. " " .. (Config.AtmLimit - currentLimit), "inform")
        return
    end

    if authType then
        local societyData = nil
        if authType == "job" then
            societyData = GetJob(xPlayer)
        elseif authType == "gang" then
            societyData = GetGang(xPlayer)
        end
        local societyMoney = GetSocietyMoney(societyData.name)
        if withdrawAmount > societyMoney then
            TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_NO_MONEY"), "error")
            return
        end
        local withdrawSuccess = SocietyWithdraw(societyData.name, withdrawAmount)
        if not withdrawSuccess then
            TriggerClientEvent("banking:client:sendTextMessage", playerId, "Society is not valid", "error")
            return
        end
        AddMoney(xPlayer, "money", withdrawAmount)
        AddHistory(societyData.name, withdrawAmount, "withdraw")
        NewProcess(
            nil,
            societyData.name,
            _U("BANKING_TRANSACTION_WITHDRAW_TITLE"),
            "fa-solid fa-money-check",
            _U("BANKING_TRANSACTION_WITHDRAW_INFORMATION") .. " " .. withdrawAmount
        )
    else
        handleWithdrawal(playerId, withdrawAmount, owner, xTargetPlayer, xPlayer)
        TransactionEvent(owner, playerId, withdrawAmount, "withdraw")
    end

    local location = isAtm and _U("BANKING_WEBHOOK_LOCATION_ATM") or _U("BANKING_WEBHOOK_LOCATION_BANK")

    SendWebhook(
        Webhooks.withdraw,
        _U("BANKING_WEBHOOK_WITHDRAW_TITLE"),
        7393279,
        "**" .. _U("BANKING_WEBHOOK_WITHDRAW_PLAYER") .. "** " ..
        GetPlayerName(playerId) .. " (id: " .. playerId .. ")\n\n" ..
        "**" .. _U("BANKING_WEBHOOK_WITHDRAW_OWNER") .. "** " .. owner .. "\n\n" ..
        "**" .. _U("BANKING_WEBHOOK_WITHDRAW_WITHDRAWAL") .. "** €" .. withdrawAmount .. "\n\n" ..
        "**" .. _U("BANKING_WEBHOOK_WITHDRAW_LOCATION") .. " **" .. location
    )

    Debug("Player " .. GetPlayerName(playerId) .. " (id: " .. playerId .. ") withdrew €" .. withdrawAmount)
end)

function NewProcess(source, owner, transactionType, icon, text)
    MySQL.Sync.execute("INSERT INTO bank_process (owner, type, icon, text, created) VALUES (?, ?, ?, ?, ?)",
        {
            owner,
            transactionType,
            icon,
            text,
            os.date("%Y-%m-%d %H:%M:%S")
        }
    )
    if not source then
        return
    end
    UpdateBalance(owner, source)
end

exports("AddTransaction", function(owner, transactionType, icon, text)
    NewProcess(nil, owner, transactionType, icon, text)
end)

RegisterNetEvent("banking:server:addTransaction")
AddEventHandler("banking:server:addTransaction", function(transactionType, icon, text)
    local playerId = source
    local identifier = GetPlayerIdentifier(playerId)
    NewProcess(nil, identifier, transactionType, icon, text)
end)

function UpdateBalance(owner, source, authType)
    if authType then
        local xPlayer = GetPlayerFromId(source)
        local societyData = nil
        if authType == "job" then
            societyData = GetJob(xPlayer)
        elseif authType == "gang" then
            societyData = GetGang(xPlayer)
        end
        local societyMoney = GetSocietyMoney(societyData.name)
        local transactions = MySQL.Sync.fetchAll(
            "SELECT * FROM bank_process WHERE owner = ? ORDER BY created DESC LIMIT 50",
            { societyData.name }
        )
        TriggerClientEvent("banking:client:currentBalance", source, societyMoney, transactions)
        Debug("Society balance updated:", societyMoney, "Society", societyData.name)
        return
    end

    if not owner then
        local xPlayer = GetPlayerFromId(source)
        if not xPlayer then
            return
        end
        owner = GetPlayerIdentifier(source)
    end
    Debug("UpdateBalance", owner, source)
    local xTargetPlayer = GetPlayerFromIdentifier(owner)
    if xTargetPlayer then
        local balance = GetMoney(xTargetPlayer, "bank")
        local transactions = MySQL.Sync.fetchAll(
            "SELECT * FROM bank_process WHERE owner = ? ORDER BY created DESC LIMIT 50",
            { owner })
        TriggerClientEvent("banking:client:currentBalance", source, balance, transactions)
    else
        local result = MySQL.Sync.fetchAll(
            "SELECT bank FROM " .. userTable .. " WHERE " .. identifierColumn .. " = ?",
            { owner })[1]

        if not result then
            Error("wtf man wtf")
            return
        end
        local balance = result.bank
        local transactions = MySQL.Sync.fetchAll(
            "SELECT * FROM bank_process WHERE owner = ? ORDER BY created DESC LIMIT 50",
            { owner }
        )
        TriggerClientEvent("banking:client:currentBalance", source, balance, transactions)
    end
end

function NewCard(identifier, cardData)
    local result = MySQL.Sync.fetchAll(
        "INSERT INTO bank_cards (identifier, cardNumber, ownerName, valid, cardType, active, passCode) VALUES (?, ?, ?, ?, ?, ?, ?)",
        {
            identifier,
            cardData.cardNumber,
            cardData.ownerName,
            cardData.valid,
            cardData.cardType,
            cardData.active,
            cardData.passCode
        }
    )
    return result.insertId
end

RegisterServerCallback("banking:server:getCards", function(source, callback, data)
    local xPlayer = GetPlayerFromId(source)
    local cards = MySQL.Sync.fetchAll("SELECT * FROM bank_cards WHERE identifier = ?", { GetPlayerIdentifier(source) })
    for _, card in pairs(cards) do
        card.active = card.active == 1
    end
    callback(cards)
end)

RegisterServerEvent("banking:server:balance")
AddEventHandler("banking:server:balance", function(owner, authType)
    local playerId = source
    UpdateBalance(owner, playerId, authType)
end)

RegisterServerEvent("banking:server:SetActiveFalse")
AddEventHandler("banking:server:SetActiveFalse", function(cardData)
    local playerId = source
    local cardNumber = cardData.cardNumber
    local cardStatus = MySQL.Sync.fetchAll("SELECT active FROM bank_cards WHERE cardNumber = ?", { cardNumber })[1]
    if cardStatus then
        if cardStatus.active == 0 then
            TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NUI_CARDS_BLOCKED"), "error")
            return
        end
    end

    MySQL.Async.execute("UPDATE bank_cards SET active = 0 WHERE cardNumber = @cardNumber",
        { ["@cardNumber"] = cardNumber },
        function(rowsChanged)
            if rowsChanged > 0 then
                TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_FAILED_ATTEMPTS"),
                    "inform")
            else
                TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_FAILED_ATTEMPTS"),
                    "inform")
            end
        end)
end)

local charset = {}
for i = 48, 57 do
    table.insert(charset, string.char(i))
end
for i = 65, 90 do
    table.insert(charset, string.char(i))
end
for i = 97, 122 do
    table.insert(charset, string.char(i))
end

-- RegisterNetEvent("s_banking:useCard")
-- AddEventHandler("s_banking:useCard", function(cardMetadata)
--     local playerId = source
--     Debug("info", json.encode(cardMetadata))
--     local cardData = MySQL.Sync.fetchAll("SELECT active, passCode FROM bank_cards WHERE id = ?", { cardMetadata.id })[1]
--     if not cardData then
--         TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_CARD_NOT_VALID"), "error")
--         return
--     end
--     if cardData.active == 0 then
--         TriggerClientEvent("banking:client:sendTextMessage", playerId, _U("BANKING_NOTIFICATION_CARD_NOT_ACTIVE"),
--             "error")
--         return
--     end
--     cardMetadata.passCode = cardData.passCode
--     UpdateBalance(cardMetadata.owner, playerId)
--     TriggerClientEvent("banking:client:OpenAtm", playerId, cardMetadata)
-- end)

RegisterUsableItem("bank_card", function(source, item)
    local xPlayer = GetPlayerFromId(source)
    Debug("info", json.encode(item))
    local cardData = MySQL.Sync.fetchAll("SELECT active, passCode FROM bank_cards WHERE id = ?", { item.info.id })[1]
    if not cardData then
        TriggerClientEvent("banking:client:sendTextMessage", source, _U("BANKING_NOTIFICATION_CARD_NOT_VALID"), "error")
        return
    end
    if cardData.active == 0 then
        TriggerClientEvent("banking:client:sendTextMessage", source, _U("BANKING_NOTIFICATION_CARD_NOT_ACTIVE"), "error")
        return
    end
    if item.info.owner ~= xPlayer.identifier then
        TriggerClientEvent("banking:client:sendTextMessage", source, 'فعلا قطع شده', "error")
        return
    end
    item.info.passCode = cardData.passCode
    UpdateBalance(item.info.owner, source)
    TriggerClientEvent("banking:client:OpenAtm", source, item.info)
end)

function CheckLimit(identifier, amount)
    if not Config.AtmLimit then
        return true, amount
    end
    local limitData = dailyLimits[identifier]
    if not limitData then
        dailyLimits[identifier] = {
            time = os.time(),
            count = 0
        }
        if not amount then
            return
        end
        if amount > Config.AtmLimit then
            return false, 0
        end

        return true, amount
    end
    if limitData.count >= Config.AtmLimit then
        return false, limitData.count
    end
    if limitData.count + amount > Config.AtmLimit then
        return false, limitData.count
    end
    limitData.count = limitData.count + amount
    return true, limitData.count
end

function GetUserData(identifier)
    local xPlayer = GetPlayerFromIdentifier(identifier)
    if not xPlayer then
        return false
    end
    Debug("Player information saved:", xPlayer.firstName .. " " .. xPlayer.lastName)
    return xPlayer.firstName, xPlayer.lastName
end

RegisterServerCallback("banking:server:createCard", function(source, callback, cardData)
    local xPlayer = GetPlayerFromId(source)
    local identifier = GetPlayerIdentifier(source)
    local firstname, lastname = GetUserData(identifier)
    local cardCount = MySQL.Sync.fetchScalar("SELECT COUNT(*) FROM bank_cards WHERE identifier = ?", { identifier })
    if cardCount >= Config.MaxiCardsCreated then
        TriggerClientEvent("banking:client:sendTextMessage", source, _U("BANKING_NOTIFICATION_MAX_CARDS"), "error")
        callback(false)
        return
    end
    if not firstname or not lastname then
        Error("firstName is not valid")
        callback(false)
        return
    end

    local playerMoney = GetMoney(xPlayer, "bank")
    if playerMoney < Config.CreateCardPrice then
        TriggerClientEvent("banking:client:sendTextMessage", source, _U("BANKING_NOTIFICATION_NO_MONEY"), "error")
        callback(false)
        return
    end

    cardData.ownerName = firstname .. " " .. lastname
    cardData.id = NewCard(identifier, cardData)

    SendWebhook(
        Webhooks.create_card,
        _U("BANKING_WEBHOOK_CARD_TITLE"),
        7393279,
        "**" .. _U("BANKING_WEBHOOK_CARD_PLAYER") .. "** " ..
        GetPlayerName(source) .. " (id: " .. source .. ")\n\n" ..
        "**" .. _U("BANKING_WEBHOOK_CARD_OWNER") .. "** " .. cardData.ownerName .. "\n\n" ..
        "**" .. _U("BANKING_WEBHOOK_CARD_TRANSFERRED") .. "** " .. cardData.cardNumber
    )

    Debug("Player" ..
        GetPlayerName(source) ..
        " (id: " ..
        source .. ") created a new credit card, name: " .. cardData.ownerName .. " number: " .. cardData.cardNumber)

    AddItem(source, "bank_card", 1, nil,
        {
            id = cardData.id,
            owner = identifier,
            cardNumber = cardData.cardNumber,
            ownerName = cardData.ownerName,
            cardType = cardData.cardType,
            passCode = cardData.passCode,
            -- valid = cardData.valid,
            -- active = cardData.active,
        }
    )
    RemoveMoney(xPlayer, "bank", Config.CreateCardPrice)
    callback(true)
end)

RegisterServerCallback("banking:server:deleteCard", function(source, callback, cardId)
    local xPlayer = GetPlayerFromId(source)
    local cardData = MySQL.Sync.fetchAll("SELECT * FROM bank_cards WHERE id = ?", { cardId })[1]
    if not cardData then
        callback(false)
        return
    end
    if cardData.identifier ~= GetPlayerIdentifier(source) then
        callback(false)
        return
    end
    MySQL.Sync.execute("DELETE FROM bank_cards WHERE id = ?", { cardId })
    callback(true)
end)

RegisterServerCallback("banking:server:updateState", function(source, callback, isActive, cardId)
    local xPlayer = GetPlayerFromId(source)
    local activeStatus = isActive and 1 or 0
    local cardData = MySQL.Sync.fetchAll("SELECT * FROM bank_cards WHERE id = ?", { cardId })[1]
    if not cardData then
        callback(false)
        return
    end
    if cardData.identifier ~= GetPlayerIdentifier(source) then
        callback(false)
        return
    end
    MySQL.Sync.execute("UPDATE bank_cards SET active = ? WHERE id = ?", { activeStatus, cardId })
    callback(true)
end)

RegisterServerCallback("banking:server:changePasscode", function(source, callback, newPasscode, cardId)
    local xPlayer = GetPlayerFromId(source)
    local cardData = MySQL.Sync.fetchAll("SELECT * FROM bank_cards WHERE id = ?", { cardId })[1]
    if not cardData then
        callback(false)
        return
    end
    if cardData.identifier ~= GetPlayerIdentifier(source) then
        callback(false)
        return
    end
    MySQL.Sync.execute("UPDATE bank_cards SET passCode = ? WHERE id = ?", { newPasscode, cardId })
    callback(true)
end)

function AddHistory(identifier, amount, transactionType)
    MySQL.Sync.execute("INSERT INTO bank_history (identifier, amount, type) VALUES (?, ?, ?)",
        { identifier, amount, transactionType })
end

RegisterServerCallback("banking:server:getHistory", function(source, callback, authType)
    local xPlayer = GetPlayerFromId(source)
    local identifier = GetPlayerIdentifier(source)

    if authType then
        local societyData = nil

        if authType == "job" then
            societyData = GetJob(xPlayer)
        elseif authType == "gang" then
            societyData = GetGang(xPlayer)
        end

        identifier = societyData.name
    end

    local history = MySQL.Sync.fetchAll(
        "SELECT * FROM bank_history WHERE identifier = ? ORDER BY date DESC LIMIT 50",
        { identifier }
    )

    callback(history)
end)

Citizen.CreateThread(function()
    while true do
        for identifier, limitData in pairs(dailyLimits) do
            if limitData.time + 3600 < os.time() then
                dailyLimits[identifier] = nil
                Debug("Limit reset. Player: " .. identifier)
            end
        end
        Citizen.Wait(10000) -- Check every 10 seconds
    end
end)


-- Citizen.CreateThread(function()
--     local resourceName = GetCurrentResourceName()
--     if resourceName == "s_banking" then
--         verify = true
--     end
--     if verify ~= true then
--         repeat
--             Citizen.Wait(3000)
--             print("^1[ERROR]^0: You have renamed the script! ^4s_banking^0 must not be renamed.")
--             print("^3[WARNING]^0: If you rename the script, your console will freeze and you won't be able to access the game.")
--             Citizen.Wait(5000)
--             while true do end
--         until verify == true
--     end
-- end)
