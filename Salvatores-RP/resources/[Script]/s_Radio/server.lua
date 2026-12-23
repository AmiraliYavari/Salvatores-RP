local ESX = nil
local channelSources = {}

TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)

CreateThread(function()
    RegisterNetEvent("setRadioChannel", function(data)
        local source = source
        local channel = tonumber(data)
        -- print("Debug: setRadioChannel triggered for source " .. source .. " with data: " .. tostring(data))

        local oldChannel = nil
        local oldMembers = {}

        for ch, sources in pairs(channelSources) do
            for i, s in ipairs(sources) do
                if s == source then
                    oldChannel = ch
                    for _, v in ipairs(sources) do
                        table.insert(oldMembers, v)
                    end
                    break
                end
            end
        end

        if oldChannel and oldChannel == channel then
            -- print("Debug: Same channel requested, refreshing list only")
            TriggerClientEvent("GetRadioPlayer", source, channelSources[channel] or {})
            return
        end

        if oldChannel then
            for ch, sources in pairs(channelSources) do
                for i, s in ipairs(sources) do
                    if s == source then
                        table.remove(sources, i)
                        break
                    end
                end
            end

            -- print("Debug: Removed " .. source .. " from old channel " .. oldChannel)

            for _, src in ipairs(oldMembers) do
                TriggerClientEvent('chatMessage', src, "[RADIO]", {255, 215, 0}, ("^0%s(%s) Az Ferequency Radio ^1Kharej^0 Shod"):format((ESX.GetPlayerFromId(source).fullname or GetPlayerName(source)), source))
            end

            local remaining = channelSources[oldChannel] or {}
            for _, src in ipairs(remaining) do
                TriggerClientEvent("GetRadioPlayer", src, remaining)
            end

            TriggerClientEvent("GetRadioPlayer", source, {})

            if #remaining == 0 then
                channelSources[oldChannel] = nil
                -- print("Debug: Removed empty channel " .. oldChannel)
            end
        end

        if not channel or channel <= 0 then
            -- print("Debug: Leaving radio (channel <= 0)")
            return
        end
        

        local members = channelSources[channel] or {}
        channelSources[channel] = members
        table.insert(members, source)

        -- print("Debug: Added " .. source .. " to channel " .. channel .. " → members: " .. #members)

        for _, src in ipairs(members) do
            TriggerClientEvent('chatMessage', src, "[RADIO]", {255, 215, 0}, ("^0%s(%s) Be Ferequency Radio ^2Join^0 Shod"):format((ESX.GetPlayerFromId(source).fullname or GetPlayerName(source)), source))
        end

        for _, src in ipairs(members) do
            TriggerClientEvent("GetRadioPlayer", src, members)
        end

        -- print("Debug: setRadioChannel completed")
    end)

    AddEventHandler("playerDropped", function()
        local source = source
        -- print("Debug: playerDropped triggered for source " .. source)

        local oldChannel = nil
        local remainingSources = {}

        for ch, sources in pairs(channelSources) do
            for i, src in ipairs(sources) do
                if src == source then
                    oldChannel = ch
                    table.remove(sources, i)
                    remainingSources = sources
                    break
                end
            end
        end

        if oldChannel then
            for _, other in ipairs(remainingSources) do
                TriggerClientEvent('chatMessage', other, "[RADIO]", {255, 215, 0},("^0%s(%s) Az Ferequency Radio ^1Kharej^0 Shod"):format( GetPlayerName(source), source))
            end

            for _, other in ipairs(remainingSources) do
                TriggerClientEvent("GetRadioPlayer", other, remainingSources)
            end

            if #remainingSources == 0 then
                channelSources[oldChannel] = nil
            end
        end
        -- print("Debug: playerDropped completed")
    end)

    if Settings.Framework == "ESX" or Settings.Framework == "NewESX" then
        ESX.RegisterUsableItem('radio', function(source)
            TriggerClientEvent("s_radio:useRadio", source, true)
        end)
    end
end)