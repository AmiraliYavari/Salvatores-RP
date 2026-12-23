UI = {
    open = false
}

RegisterNUICallback("stateChanged", function(state, cb)
    UI.open = state
    cb({})
end)

function UI.sendMessage(action, data)
    SendNUIMessage({
        action = action,
        data = data
    })
end

RegisterNUICallback("hideUI", function(_, cb)
    SetNuiFocus(false, false)
    cb({})
end)

local initState = GetResourceKvpInt("init")

if initState == 0 then
    SetResourceKvpInt("darkMode", 1)
    SetResourceKvpInt("duty", 1)
    SetResourceKvpInt("init", 1)
end

RegisterNUICallback("setDarkMode", function(value, cb)
    SetResourceKvpInt("darkMode", value)
    cb({})
end)

RegisterNUICallback("setDuty", function(value, cb)
    SetResourceKvpInt("duty", value)
    cb({})
end)

RegisterNUICallback("getSettings", function(_, cb)
    local locales = Locales
    local categories = Config.categories

    local darkMode = GetResourceKvpInt("darkMode") == 1
    local duty = GetResourceKvpInt("duty") == 1

    local playerName = GetPlayerName(cache.playerId)

    cb({
        locales,
        categories,
        darkMode,
        duty,
        playerName
    })
end)