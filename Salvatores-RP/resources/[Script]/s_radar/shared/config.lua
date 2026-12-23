Config = {}
Config.Framework = 'esx' -- esx, oldesx, qb ,oldqb , standalone
Config.Mysql = "oxmysql" -- mysql-async, ghmattimysql, oxmysql
Config.DefaultImage = 'https://cdn.discordapp.com/attachments/983471660684423240/1142493143128870922/banshee.jpg'




Config.Radar = {
    enableCommand = true,
    command = "radar",
    event = "xRadar:ToggleRadar",
    openKey = {
        primary = 'numpad4',
    },
    fastActionsKey = {
        secondary = {
            key = 110, -- K
            label = "NUM 5"
        },
        cursorKey = {
            key = 107, -- L
            label = "NUM 6",
        },
    }
}

Config.Tablet = {
    enableCommand = true,
    command = "radartablet",
    event = "xRadar:OpenTablet",
    openKey = {
        primary = {
            key = 'numpad8', -- CTRL
            label = "NUM 8"
        },
    },

}


Config.Acces = {
    ['police'] = true,
    ['shriff'] = true
}


function GetName(source)
    if Config.Framework == "oldesx" or Config.Framework == "esx" then
        local xPlayer = frameworkObject.GetPlayerFromId(tonumber(source))
        if xPlayer then
            return xPlayer.fullname
        else
            return "0"
        end
    elseif Config.Framework == 'qb' or Config.Framework == 'oldqb' then
        local Player = frameworkObject.Functions.GetPlayer(tonumber(source))
        if Player then
            return Player.PlayerData.charinfo.firstname .. ' ' .. Player.PlayerData.charinfo.lastname
        else
            return "0"
        end
    end
end
