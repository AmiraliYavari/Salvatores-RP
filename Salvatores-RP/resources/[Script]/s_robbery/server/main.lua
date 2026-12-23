local robbers = {}
local pendingRobbery = {}
local lastRobbedTime = {}
local activeRobberyTypes = {}
local activeRobberyTimers = {}

ESX = nil
TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

local function now()
    return os.time()
end

local function isOnCooldown(shopName, shopConfig)
    local last = lastRobbedTime[shopName]
    if not last then return false, 0 end

    local diff = now() - last
    if diff < shopConfig.cooldown then
        return true, shopConfig.cooldown - diff
    end
    return false, 0
end

local function isTypeActive(type)
    return type and activeRobberyTypes[type]
end

AddEventHandler('playerDropped', function()
    local src = source
    for shopName, list in pairs(robbers) do
        for i = 1, #list do
            if list[i] == src then
                RemoveRobber(src, shopName)
                break
            end
        end
    end
end)

RegisterServerEvent('s_robbery:checkConditions')
AddEventHandler('s_robbery:checkConditions', function(shopName)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local shopConfig = Shop[shopName]

    if not shopConfig or not xPlayer then return end

    if isTypeActive(shopConfig.type) then
        TriggerClientEvent('chat:addMessage', src, { args = { '^1[ROBBERY]', "Yek Robbery Digari Dar Hal Anjam Hast" } })
        return
    end

    local onCd, remaining = isOnCooldown(shopName, shopConfig)
    if onCd then
        TriggerClientEvent('chat:addMessage', src, { args = { '^1[ROBBERY]', "Cooldown: " .. remaining } })
        return
    end

    local list = robbers[shopName]
    if list then
        for i = 1, #list do
            if list[i] == src then return end
        end
    end

    local startCheck = shopConfig.startCheck
    if startCheck and startCheck.militaryNeed then
        local cops = 0
        local jobs = startCheck.militaryNeed.jobs
        for _, xP in pairs(ESX.GetExtendedPlayers()) do
            local job = xP.job and xP.job.name
            if job then
                for i = 1, #jobs do
                    if job == jobs[i] then
                        cops = cops + 1
                        break
                    end
                end
            end
        end

        if cops < startCheck.militaryNeed.count then
            TriggerClientEvent('chat:addMessage', src, { args = { '^1[ROBBERY]', "Police Kafi Nist" } })
            return
        end
    end

    if startCheck and startCheck.requiredItem then
        for item, count in pairs(startCheck.requiredItem) do
            if not exports['s_inventory']:HasItem(src, item, count) then
                TriggerClientEvent('chat:addMessage', src, {
                    args = { '^1[ROBBERY]', ('%dx %s niaz darid'):format(count, item) }
                })
                return
            end
        end

        for item, count in pairs(startCheck.requiredItem) do
            exports['s_inventory']:RemoveItem(src, item, count)
        end
    end

    pendingRobbery[src] = shopName
    TriggerClientEvent('s_robbery:conditionsMet', src, shopName)
end)

RegisterServerEvent('s_robbery:robberyStarted')
AddEventHandler('s_robbery:robberyStarted', function(token, shopName)
    if not ESX.isValidToken(token) then return end

    local src = source
    local shopConfig = Shop[shopName]
    if not shopConfig then return end

    if isTypeActive(shopConfig.type) then return end

    local onCd = isOnCooldown(shopName, shopConfig)
    if onCd then return end

    if pendingRobbery[src] ~= shopName then return end

    if not robbers[shopName] then
        robbers[shopName] = {}
        lastRobbedTime[shopName] = now()

        if shopConfig.type then
            activeRobberyTypes[shopConfig.type] = true
        end

        StartShopTimer(shopName, shopConfig.secondsRemaining)
        AlertPolice(shopName, shopConfig)
    end

    robbers[shopName][#robbers[shopName] + 1] = src
    pendingRobbery[src] = nil

    TriggerClientEvent('s_robbery:currentlyRobbing', src, shopName)
    TriggerClientEvent('s_robbery:startTimer', src, shopConfig.secondsRemaining)
    TriggerClientEvent('esx:showNotification', src, 'Robbery Started: ' .. shopConfig.name)
end)

function StartShopTimer(shopName, duration)
    if activeRobberyTimers[shopName] then return end
    activeRobberyTimers[shopName] = true

    SetTimeout(duration * 1000, function()
        activeRobberyTimers[shopName] = nil

        local list = robbers[shopName]
        if not list then return end

        for i = #list, 1, -1 do
            CompleteRobbery(list[i], shopName)
        end
    end)
end

function AlertPolice(shopName, shopConfig)
    local jobs = shopConfig.alertJobs

    for _, xP in ipairs(ESX.GetExtendedPlayers()) do
        local job = xP and xP.job and xP.job.name
        if job then
            for i = 1, #jobs do
                if job == jobs[i] then
                    TriggerClientEvent('chat:addMessage', xP.source, {
                        args = { '^1[ROBBERY]', shopConfig.name .. " Start Shod" }
                    })
                    TriggerClientEvent('s_robbery:setBlip', xP.source, shopConfig.position, shopName)
                    break
                end
            end
        end
    end
end

function RemoveRobber(playerId, shopName)
    local list = robbers[shopName]
    if not list then return end

    for i = #list, 1, -1 do
        if list[i] == playerId then
            table.remove(list, i)
            break
        end
    end

    if #list == 0 then
        robbers[shopName] = nil
        local shopConfig = Shop[shopName]

        if shopConfig and shopConfig.type then
            activeRobberyTypes[shopConfig.type] = nil
        end

        if shopConfig then
            for _, xP in ipairs(ESX.GetExtendedPlayers()) do
                local job = xP and xP.job and xP.job.name
                if job then
                    for i = 1, #shopConfig.alertJobs do
                        if job == shopConfig.alertJobs[i] then
                            TriggerClientEvent('s_robbery:killBlip', xP.source, shopName)
                            break
                        end
                    end
                end
            end
        end
    end

    pendingRobbery[playerId] = nil
end

function CompleteRobbery(src, shopName)
    local xPlayer = ESX.GetPlayerFromId(src)
    local shopConfig = Shop[shopName]
    if not shopConfig then return end

    RemoveRobber(src, shopName)

    if not xPlayer then return end

    local reward = shopConfig.reward

    TriggerClientEvent('s_robbery:robberyComplete', src)

    if reward.money then xPlayer.addMoney(reward.money) end
    if reward.xp then TriggerEvent("gangs:AddXP", src, reward.xp, shopConfig.name) end

    if reward.item then
        for item, count in pairs(reward.item) do
            exports['s_inventory']:AddItem(src, item, count)
        end
    end
end

RegisterServerEvent('s_robbery:tooFars')
AddEventHandler('s_robbery:tooFars', function(shopName)
    local src = source
    local list = robbers[shopName]
    if not list then return end

    for i = 1, #list do
        if list[i] == src then
            RemoveRobber(src, shopName)
            TriggerClientEvent('s_robbery:tooFars', src)
            break
        end
    end
end)