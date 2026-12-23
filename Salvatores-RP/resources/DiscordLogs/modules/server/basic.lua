RegisterServerEvent('DiscordLogs:ToDiscord_cl')
AddEventHandler('DiscordLogs:ToDiscord_cl', function(webhook, title, action, color, data)
	local src = source
    exports[GetCurrentResourceName()]:CreateLog({
        category = webhook,
        title = title,
        action = action,
        color = color,
        players = {
            { id = src or 0, role = "Player"},
        },
        info = data
    })
end)


-- Resource Started
AddEventHandler('onResourceStart', function(resourceName)
    exports[GetCurrentResourceName()]:CreateLog({
        category = "resources",
        title = "Resource Logs",
        action = "Resource Started",
        color = "green",
        info = {
            { name = "Resource Name", value = resourceName },
        },
    })
end)

-- Resource Stopped
AddEventHandler('onResourceStop', function(resourceName)
    exports[GetCurrentResourceName()]:CreateLog({
        category = "resources",
        title = "Resource Logs",
        action = "Resource Stopped",
        color = "red",
        info = {
            { name = "Resource Name", value = resourceName },
        },
    })
end)
  
