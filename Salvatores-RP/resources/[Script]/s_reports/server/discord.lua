local requestCache = {}

local function getDiscordId(playerId)
    local identifier = GetPlayerIdentifierByType(playerId, "discord")
    if not identifier then return nil end
    local colonIndex = identifier:find(":")
    if colonIndex then
        return identifier:sub(colonIndex + 1)
    end

    return identifier
end

lib.callback.register("s_reports:getDiscordIcon", function(source)
    -- local token = SvConfig.discordBotToken
    -- if not token or token == "TOKEN_HERE" then
    --     warn("Discord bot token missing.")
    --     return
    -- end
    -- if requestCache[source] then
    --     return
    -- end
    -- requestCache[source] = true

    -- local discordId = getDiscordId(source)
    -- if not discordId then
    --     return
    -- end

    -- local endpoint = ("users/%s"):format(discordId)
    -- local requestPromise = promise.new()
    -- PerformHttpRequest("https://discord.com/api/" .. endpoint, function(statusCode, responseData, responseHeaders)
    --       requestPromise:resolve({
    --           code = statusCode,
    --           data = responseData,
    --           headers = responseHeaders
    --       })
    --     end, "GET", "",
    --     {
    --         ["Content-Type"] = "application/json",
    --         ["Authorization"] = "Bot " .. token
    --     })

    -- local response = Citizen.Await(requestPromise)
    -- if response.code == 200 then
    --     local decoded = json.decode(response.data)
    --     local avatarHash = decoded.avatar
    --     local avatarUrl = ("https://cdn.discordapp.com/avatars/%s/%s.png"):format(discordId, avatarHash)
    --     return avatarUrl
    -- else
    --     warn(("Couldn't fetch discord user data: HTTP %s"):format(tostring(response.code)))
    -- end
    return false
end)
