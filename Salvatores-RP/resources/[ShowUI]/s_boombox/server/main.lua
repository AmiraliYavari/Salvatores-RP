ESX = exports["essentialmode"]:getSharedObject()
local BoomBoxes = {}
local PlayerCooldowns = {}

local Cooldowns = {
    playback = 3,
    volume   = 3,
    range    = 8,
    seek     = 28
}

local function CheckCooldown(source, actionType)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return false end

    local identifier = xPlayer.identifier
    local cooldownTime = Cooldowns[actionType]

    if not cooldownTime then return false end

    if not PlayerCooldowns[identifier] then
        PlayerCooldowns[identifier] = {}
    end

    local lastActionTime = PlayerCooldowns[identifier][actionType] or 0
    local currentTime = os.time()
    local timeDiff = currentTime - lastActionTime

    if timeDiff >= cooldownTime then
        PlayerCooldowns[identifier][actionType] = currentTime
        return true
    else
        return false
    end
end


local function GetSyncTime(boombox)
    if not boombox.startTime or boombox.startTime == 0 then
        return 0
    end
    if boombox.isPlaying then
        local elapsed = os.time() - boombox.startTime
        return elapsed
    else
        return boombox.pauseTime or 0
    end
end

local function SyncBoomBoxes()
    TriggerClientEvent('s_boombox:resyncBoomBoxes', -1, BoomBoxes)
end

RegisterNetEvent('s_boombox:register', function(netId)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if not xPlayer then return end

    BoomBoxes[netId] = {
        object = netId,
        src = src,
        owner = xPlayer.identifier,
        url = nil,
        volume = Config.DefaultVolume,
        distance = Config.Distance,
        isPlaying = false,
        startTime = 0,
        pauseTime = 0
    }
    SyncBoomBoxes()
    -- print("^2[BoomBox] Boombox Create: " .. netId .. " By " .. xPlayer.identifier .. "^7")
end)

RegisterNetEvent('s_boombox:requestBoomBoxesResync', function()
    local src = source
    TriggerClientEvent('s_boombox:resyncBoomBoxes', src, BoomBoxes)
end)

RegisterNetEvent('s_boombox:play', function(id, url)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if BoomBoxes[id] and xPlayer then
        if BoomBoxes[id].owner == xPlayer.identifier then
            if CheckCooldown(src, 'playback') then
                BoomBoxes[id].url = url
                BoomBoxes[id].isPlaying = true
                BoomBoxes[id].startTime = os.time()
                BoomBoxes[id].pauseTime = 0
                SyncBoomBoxes()
            end
        else
            -- print("^3[BoomBox] KosKesh Cheate " .. src .. "^7")
        end
    end
end)

RegisterNetEvent('s_boombox:resume', function(id, url, time)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if BoomBoxes[id] and xPlayer then
        if BoomBoxes[id].owner == xPlayer.identifier then
            if CheckCooldown(src, 'playback') then
                BoomBoxes[id].url = url
                BoomBoxes[id].isPlaying = true
                BoomBoxes[id].startTime = os.time() - time
                BoomBoxes[id].pauseTime = 0
                SyncBoomBoxes()
            end
        end
    end
end)

RegisterNetEvent('s_boombox:pause', function(id)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if BoomBoxes[id] and xPlayer then
        if BoomBoxes[id].owner == xPlayer.identifier then
            if CheckCooldown(src, 'playback') then
                BoomBoxes[id].isPlaying = false
                BoomBoxes[id].pauseTime = GetSyncTime(BoomBoxes[id])
                SyncBoomBoxes()
                TriggerClientEvent('s_boombox:pause', -1, id)
            end
        end
    end
end)

RegisterNetEvent('s_boombox:stop', function(id)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if BoomBoxes[id] and xPlayer then
        if BoomBoxes[id].owner == xPlayer.identifier then
            BoomBoxes[id].url = nil
            BoomBoxes[id].isPlaying = false
            BoomBoxes[id].startTime = 0
            BoomBoxes[id].pauseTime = 0
            SyncBoomBoxes()
        end
    end
end)

RegisterNetEvent('s_boombox:setVolume', function(id, volume)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if BoomBoxes[id] and xPlayer then
        if BoomBoxes[id].owner == xPlayer.identifier then
            if CheckCooldown(src, 'volume') then
                if volume and volume >= 10 and volume <= 100 then
                    BoomBoxes[id].volume = volume
                    SyncBoomBoxes()
                end
            end
        end
    end
end)

RegisterNetEvent('s_boombox:setRange', function(id, range)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if BoomBoxes[id] and xPlayer then
        if BoomBoxes[id].owner == xPlayer.identifier then
            if CheckCooldown(src, 'range') then
                if range and range >= 10 and range <= 50 then
                    BoomBoxes[id].distance = range
                    SyncBoomBoxes()
                end
            end
        end
    end
end)

RegisterNetEvent('s_boombox:seek', function(id, time)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if BoomBoxes[id] and xPlayer then
        if BoomBoxes[id].owner == xPlayer.identifier then
            if CheckCooldown(src, 'seek') then
                if time and time >= 0 then
                    BoomBoxes[id].startTime = os.time() - time
                    SyncBoomBoxes()
                end
            end
        end
    end
end)

RegisterNetEvent('s_boombox:pickup', function(id)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if BoomBoxes[id] and xPlayer then
        if BoomBoxes[id].owner == xPlayer.identifier then
            BoomBoxes[id] = nil
            PlayerCooldowns[xPlayer.identifier] = nil
            SyncBoomBoxes()
            -- print("^2[BoomBox] Boombox Picked Up: " .. id .. "^7")
        end
    end
end)

ESX.RegisterUsableItem(Config.itemName, function(source)
    TriggerClientEvent('s_boombox:place', source)
end)

AddEventHandler('esx:playerDropped', function(source, xPlayer)
    if xPlayer then
        for id, data in pairs(BoomBoxes) do
            if data.owner == xPlayer.identifier then
                BoomBoxes[id] = nil
                -- print("^3[BoomBox] Player Dropped. Removing boombox: " .. id .. "^7")
            end
        end
        PlayerCooldowns[xPlayer.identifier] = nil
        SyncBoomBoxes()
    end
end)
