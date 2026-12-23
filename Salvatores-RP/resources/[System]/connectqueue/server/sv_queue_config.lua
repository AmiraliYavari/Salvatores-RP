Config = {}

-- priority list can be any identifier. (hex steamid, steamid32, ip) Integer = power over other people with priority
-- a lot of the steamid converting websites are broken rn and give you the wrong steamid. I use https://steamid.xyz/ with no problems.
-- you can also give priority through the API, read the examples/readme.
Config.Priority = {
    ["steam:11000015ab2cb19"] = 100,
    ["vmp:2953"] = 100,
}

-- require people to run steam
Config.RequireSteam = true

-- "whitelist" only server
Config.PriorityOnly = false

-- disables hardcap, should keep this true
Config.DisableHardCap = true

-- will remove players from connecting if they don't load within: __ seconds; May need to increase this if you have a lot of downloads.
-- i have yet to find an easy way to determine whether they are still connecting and downloading content or are hanging in the loadscreen.
-- This may cause session provider errors if it is too low because the removed player may still be connecting, and will let the next person through...
-- even if the server is full. 10 minutes should be enough
Config.ConnectTimeOut = 600

-- will remove players from queue if the server doesn't recieve a message from them within: __ seconds
Config.QueueTimeOut = 120

-- will give players temporary priority when they disconnect and when they start loading in
Config.EnableGrace = true
-- how much priority power grace time will give
Config.GracePower = 15
-- how long grace time lasts in seconds
Config.GraceTime = 300

Config.AntiSpam = true
Config.AntiSpamTimer = 15
Config.PleaseWait = "Please wait %d seconds. The connection will start automatically!"

-- on resource start, players can join the queue but will not let them join for __ milliseconds
-- this will let the queue settle and lets other resources finish initializing
Config.JoinDelay = 30000

-- will show how many people have temporary priority in the connection message
Config.ShowTemp = true

-- simple localization
Config.Language = {
    joining = "🎉 Joining...",
    connecting = "⏳ Connecting...",
    idrr = "❗ [Queue] Error: Couldn't retrieve any of your id's, try restarting.",
    err = "❗ [Queue] There was an error",
    pos = "⏳ You are %d/%d in queue ⏱%s",
    connectingerr = "❗ [Queue] Error: Error adding you to connecting list",
    timedout = "❗ [Queue] Error: Timed out?",
    wlonly = "❗ [Queue] You must be whitelisted to join this server",
    steam = "❗ [Queue] Error: Steam must be running",
    stopForDebug = "❗ [Queue] Error: Stop For Debug",
    whitelist = {
        noDiscord = "❗ [Queue] Error: Discord Need to Run in Your System",
        noRole = "❗ [Queue] Error: Sorry, I didn't find you in whitelist Role.",
        checkingRoles = "⏳ Checking Your Rules...",
        checkingQueue = "🔍 Find Position For You..."
    }
}

Config.enableDiscordWhitelist = false -- For Enable Whitelist System
Config.discordBotToken = ""           -- Discord Token Bot - You Can Create at https://discord.com/developers/applications
Config.discordServerGuild = ""        -- Discord Server ID to check it if player is in the server


Config.Roles = {
    member = {
        roleID = "", -- Role ID
        point = 15,  -- Queue priority points (higher points move the player up in the queue)
    },
    vip = {
        roleID = "", -- Role ID
        point = 20,  -- Queue priority points (higher points move the player up in the queue)
    },
}
