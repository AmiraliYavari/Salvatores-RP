local cardMetadata = {}
local pinAttempts = {}
local isAtm = false
local AuthType = false
local isUIOpen = false
local isInitializingUI = false

local function HandlePedBehavior(pedIndex, networkId)
    CreateThread(function()
        while true do
            if NetworkDoesEntityExistWithNetworkId(networkId) then
                break
            end
            Wait(200)
        end
        local pedEntity = NetworkGetEntityFromNetworkId(networkId)
        local pedConfig = Config.Peds[pedIndex]
        local scenarioName = pedConfig.scenario
        Wait(500)
        TaskStartScenarioInPlace(pedEntity, scenarioName, 0, true)
        SetEntityProofs(pedEntity, true, true, true, true, true, true, true, true)
        SetBlockingOfNonTemporaryEvents(pedEntity, true)
        FreezeEntityPosition(pedEntity, true)
        SetPedCanRagdollFromPlayerImpact(pedEntity, false)
        SetPedCanRagdoll(pedEntity, false)
        SetEntityAsMissionEntity(pedEntity, true, true)
        SetEntityDynamic(pedEntity, false)
    end)
end

RegisterNetEvent("banking:client:pedHandler", function(pedNetworkIds)
    for index = 1, #pedNetworkIds, 1 do
        HandlePedBehavior(index, pedNetworkIds[index])
    end
end)

RegisterNUICallback("getConfig", function(data, callback)
    callback(Config)
end)

local function PlayAnimation(animDict, animName, duration)
    RequestAnimDict(animDict)
    while not HasAnimDictLoaded(animDict) do
        Wait(0)
    end

    TaskPlayAnim(
        PlayerPedId(),
        animDict,
        animName,
        1.0,
        -1.0,
        duration,
        49,
        1,
        false,
        false,
        false
    )

    RemoveAnimDict(animDict)
end

local function IsAtBankLocation()
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed, 0)

    for _, bankLocation in pairs(Config.Bank) do
        local bankCoords = vec3(bankLocation.x, bankLocation.y, bankLocation.z)
        local distance = #(bankCoords - playerCoords)

        if distance <= 1.5 then
            return true
        end
    end

    return false
end

local function GetNearestATM()
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    for _, atmModel in pairs(Config.ATMModels) do
        local modelHash = GetHashKey(atmModel)
        local atmObject = GetClosestObjectOfType(
            playerCoords.x,
            playerCoords.y,
            playerCoords.z,
            1.0,
            modelHash,
            false,
            false,
            false
        )

        if atmObject ~= 0 then
            local atmCoords = GetEntityCoords(atmObject)
            return atmCoords
        end
    end
    return nil
end

local function CloseUI()
    isUIOpen = false
    SetNuiFocus(false, false)
    PlayAnimation("mp_common", "givetake1_a", 1250)
end

local function OpenUI(isAtmMode, playerName, isSocietyAccount)
    isInitializingUI = true
    isUIOpen = true
    PlayAnimation("mp_common", "givetake1_a", 1250)
    Wait(1250)
    SetNuiFocus(true, true)

    if not playerName then
        playerName = GetPlayerName()
    end

    SendNUIMessage({
        type = "openGeneral",
        atm = isAtmMode or false,
        isSociety = isSocietyAccount or false,
        player = playerName
    })

    Wait(500)
    isInitializingUI = false
end

openUI = OpenUI


if Config.UseTarget == "none" then
    CreateThread(function()
        local sleepTimer = 1250
        while true do
            sleepTimer = 1250
            local playerCoords = GetEntityCoords(PlayerPedId())
            for _, bankLocation in pairs(Config.Bank) do
                local distance = #(playerCoords - bankLocation)
                if distance < 2.5 then
                    if not isUIOpen then
                        sleepTimer = 0
                        local bankPrompt = _U("BANKING_HELPTEXT_OPEN_BANKING")
                        DrawText3D(
                            bankLocation.x,
                            bankLocation.y,
                            bankLocation.z + 0.2,
                            bankPrompt,
                            "open_bank",
                            "E"
                        )
                        if Config.EnableSociety then
                            local societyPrompt = _U("BANKING_HELPTEXT_OPEN_SOCIETY_BANKING")
                            DrawText3D(
                                bankLocation.x,
                                bankLocation.y,
                                bankLocation.z,
                                societyPrompt,
                                "open_society",
                                "G"
                            )
                            if IsControlJustPressed(1, Keys.G) then
                                CreateThread(function()
                                    local isBoss = IsAuthBoss()

                                    if isBoss then
                                        AuthType = isBoss
                                        OpenUI(false, nil, true)
                                        isAtm = false
                                        TriggerServerEvent("banking:server:balance", nil, isBoss)
                                    else
                                        SendTextMessage(
                                            _U("BANKING_NOTIFICATION_NO_SOCIETY"),
                                            "error"
                                        )
                                    end
                                end)
                            end
                        end
                        if IsControlJustPressed(1, Keys.E) then
                            CreateThread(function()
                                AuthType = false
                                OpenUI(false)
                                isAtm = false
                                TriggerServerEvent("banking:server:balance")
                            end)
                        end
                    end
                end
            end
            if IsControlJustPressed(1, Keys.ESC) and isUIOpen then
                if IsAtBankLocation() or GetNearestATM() then
                    CloseUI()
                    cardMetadata = {}
                end
            end
            Wait(sleepTimer)
        end
    end)
end

RegisterNetEvent("banking:client:OpenAtm", function(metadata)
    local atmCoords = GetNearestATM()
    if not atmCoords then
        SendTextMessage(_U("BANKING_NOTIFICATION_NO_ATM_NEARBY"), "error")
        return
    end

    if not Config.Metadata then
        isAtm = true
        OpenUI(true)
        TriggerServerEvent("banking:server:balance", nil, AuthType)
        return
    end

    if not metadata then
        SendTextMessage(_U("BANKING_NOTIFICATION_NO_CARD"), "error")
        return
    end

    if not metadata.passCode then
        SendTextMessage(_U("BANKING_NOTIFICATION_NO_PASSCODE"), "error")
        return
    end

    cardMetadata = metadata
    isAtm = true
    OpenUI(true, cardMetadata.ownerName)
    TriggerServerEvent("banking:server:balance", cardMetadata.owner, AuthType)
end)

-- exports("CreateCard", function(itemData)
--     if GetResourceState("ox_inventory") ~= "started" then
--         Error("Your inventory is not ox why are you using ox inventory exports?")
--         return
--     end

--     local playerItems = exports.ox_inventory:GetPlayerItems()
--     local cardItem = playerItems[itemData.slot]
--     local metadata = cardItem.metadata

--     TriggerServerEvent("s_banking:useCard", metadata)
-- end)

RegisterNUICallback("getCards", function(data, callback)
    TriggerServerCallback("banking:server:getCards", function(cards)
        callback(cards)
    end)
end)

CreateThread(function()
    if Config.ShowBlips then
        for _, bankLocation in ipairs(Config.Bank) do
            local blip = AddBlipForCoord(bankLocation.x, bankLocation.y, bankLocation.z)

            SetBlipSprite(blip, 108)
            SetBlipDisplay(blip, 4)
            SetBlipScale(blip, 0.7)
            SetBlipColour(blip, 69)
            SetBlipAsShortRange(blip, true)

            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(_U("BANKING_BLIP_NAME"))
            EndTextCommandSetBlipName(blip)
        end
    end
end)

RegisterNetEvent("banking:client:currentBalance")
AddEventHandler("banking:client:currentBalance", function(balance, transactionType)
    local playerId = PlayerId()
    local playerName = GetPlayerName(playerId)

    SendNUIMessage({
        type = "balanceHUD",
        balance = balance,
        process = transactionType
    })
end)

RegisterNUICallback("deposit", function(data)
    TriggerServerEvent("banking:server:deposit",
        cardMetadata.owner,
        tonumber(data.amount),
        isAtm,
        AuthType
    )
    TriggerServerEvent("banking:server:balance", cardMetadata.owner, AuthType)
end)

RegisterNUICallback("withdrawl", function(data)
    TriggerServerEvent("banking:server:withdraw",
        cardMetadata.owner,
        tonumber(data.amount),
        isAtm,
        AuthType
    )
    TriggerServerEvent("banking:server:balance", cardMetadata.owner, AuthType)
end)

RegisterNUICallback("balance", function()
    TriggerServerEvent("banking:server:balance", cardMetadata.owner, AuthType)
end)

RegisterNUICallback("transfer", function(data)
    if AuthType then
        SendTextMessage("You can't transfer money from society account", "error")
        return
    end

    TriggerServerEvent("banking:server:transfer",
        cardMetadata.owner,
        data.to,
        data.amountt,
        isAtm
    )
    TriggerServerEvent("banking:server:balance", cardMetadata.owner, AuthType)
end)

if Config.Metadata then
    if Config.UseTarget == "none" then
        CreateThread(function()
            while true do
                local sleepTimer = 1250
                local playerCoords = GetEntityCoords(PlayerPedId())

                for _, cardLocation in pairs(Config.CreateCard) do
                    local distance = #(cardLocation.coords - playerCoords)

                    if distance <= 2 then
                        sleepTimer = 0

                        local cardPrompt = _U("BANKING_HELPTEXT_OPEN_CREATE_CARD")
                        DrawText3D(
                            cardLocation.coords.x,
                            cardLocation.coords.y,
                            cardLocation.coords.z + 0.2,
                            cardPrompt,
                            "track_sit",
                            "E"
                        )

                        if IsControlJustPressed(0, Keys.E) then
                            SendNUIMessage({
                                type = "createPin"
                            })
                            SetNuiFocus(true, true)
                        end
                    end
                end
                Wait(sleepTimer)
            end
        end)
    end
end

RegisterNetEvent("banking:client:result")
AddEventHandler("banking:client:result", function(resultType, message)
    SendNUIMessage({
        type = "result",
        m = message,
        t = resultType
    })
end)

RegisterNUICallback("NUIFocusOff", function()
    if isInitializingUI then
        return
    end
    CloseUI()
end)

if not Config.Metadata then
    if Config.UseTarget == "none" then
        CreateThread(function()
            while true do
                local sleepTimer = 2000
                local atmCoords = GetNearestATM()

                if atmCoords then
                    sleepTimer = 0

                    local atmPrompt = _U("BANKING_HELPTEXT_OPEN_ATM")
                    DrawText3D(
                        atmCoords.x,
                        atmCoords.y,
                        atmCoords.z + 1.0,
                        atmPrompt,
                        "track_sit",
                        "E"
                    )

                    if IsControlJustPressed(0, 38) then
                        TriggerEvent("banking:client:OpenAtm")
                    end
                end
                Wait(sleepTimer)
            end
        end)
    end
end

RegisterNUICallback("checkPasscode", function(data, callback)
    local cardNumber = cardMetadata.cardNumber
    local maxAttempts = Config.AttemptsCards
    if data.passCode == cardMetadata.passCode then
        callback(true)
    else
        if not pinAttempts[cardNumber] then
            pinAttempts[cardNumber] = 1
        else
            pinAttempts[cardNumber] = pinAttempts[cardNumber] + 1
        end
        SendTextMessage(_U("BANKING_NOTIFICATION_BAD_PINCODE"), "error")
        if pinAttempts[cardNumber] >= maxAttempts then
            TriggerServerEvent("banking:server:SetActiveFalse", cardMetadata)
            pinAttempts[cardNumber] = nil
            Wait(1250)
            isUIOpen = false
            SetNuiFocus(false, false)
            SendNUIMessage({
                type = "closeAll"
            })
        end
        callback(false)
    end
end)

RegisterNUICallback("createCard", function(data, callback)
    local cardNumber = data.cardNumber
    local cardPin = data.cardPin
    local cardValid = data.cardValid
    local cardData = {
        cardNumber = cardNumber,
        passCode = cardPin,
        cardType = "Visa",
        active = true,
        valid = cardValid
    }
    TriggerServerCallback("banking:server:createCard", function(result)
        callback(result)
    end, cardData)
end)

RegisterNUICallback("deleteCard", function(data, callback)
    local cardId = data.cardId

    TriggerServerCallback("banking:server:deleteCard", function(result)
        callback(result)
    end, cardId)
end)

RegisterNUICallback("updateState", function(data, callback)
    local isActive = data.active
    local cardId = data.cardId

    TriggerServerCallback("banking:server:updateState", function(result)
        callback(result)
    end, isActive, cardId)
end)

RegisterNUICallback("getHistory", function(data, callback)
    TriggerServerCallback("banking:server:getHistory", function(history)
        callback(history)
    end, AuthType)
end)

RegisterNUICallback("changePasscode", function(data, callback)
    local newPasscode = data.passCode
    local cardId = data.cardId

    TriggerServerCallback("banking:server:changePasscode", function(result)
        callback(result)
    end, newPasscode, cardId)
end)

RegisterNetEvent("banking:client:sendTextMessage")
AddEventHandler("banking:client:sendTextMessage", function(message, messageType)
    SendTextMessage(message, messageType)
end)

RegisterNUICallback("GetLangData", function(data, callback)
    callback({
        table = Locales,
        current = Config.Language
    })
end)

AddEventHandler("onResourceStop", function(resourceName)
    if resourceName ~= GetCurrentResourceName() then
        return
    end
    if isUIOpen then
        CloseUI()
    end
end)

AddEventHandler("onResourceStart", function(resourceName)
    if resourceName ~= GetCurrentResourceName() then
        return
    end
    if isUIOpen then
        CloseUI()
    end
end)
