Config                      = {}
Config.Locale               = 'en'

Config.Accounts             = { 'bank', 'black_money' }
Config.AccountLabels        = { bank = _U('bank'), black_money = _U('black_money') }
Config.TargetDistance       = 5

Config.EnableSocietyPayouts = false -- pay from the society account that the player is employed at? Requirement: esx_society
Config.ShowDotAbovePlayer   = false
Config.DisableWantedLevel   = true
Config.EnableHud            = false -- enable the default hud? Display current job and accounts (black, bank & cash)

Config.PaycheckInterval     = 20 * 60000
Config.MaxPlayers           = GetConvarInt('sv_maxclients', 1024)

Config.EnableDebug          = false


Config.Locations = {
    { name = "jc",         title = "job center",    coords = vector3(-293.58, -966.72, 31.21) },
    { name = "mc",         title = "mechanic",      coords = vector3(131.168228, -1772.104126, 29.717775) },
    { name = "md",         title = "medical",       coords = vector3(243.48, -566.35, 43.28) },
    { name = "tx",         title = "taxi",          coords = vector3(-785.254333, -1352.823486, 5.150491) },
    { name = "ss",         title = "sandy Shore",   coords = vector3(1730.72, 3709.05, 34.18) },
    { name = "pb",         title = "paleto Bay",    coords = vector3(109.19, 6600.69, 32.06) },
    { name = "markazi",    title = "markazi grage", coords = vector3(242.542374, -758.032227, 30.826441) },
    { name = "pd",         title = "police",        coords = vector3(381.24, -999.03, 29.44) },
    { name = "army",       title = "army",          coords = vector3(-1961.28, 3016.41, 32.81) },
    { name = "painetball", title = "painetball",    coords = vector3(-1572.585571, 5170.068359, 19.559278) },
}