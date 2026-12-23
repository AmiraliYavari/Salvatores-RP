Custom.DiscordLog = function(title, message, source, webHook)
    exports["DiscordLogs"]:CreateLog({
        category = "doors",
        title = title,
        color = "green",
        players = {
            { id = source, role = "Player" },
        },
        info = {
            { name = "Massage",    value = tostring(message or "Unknown") },
        },
    })
end