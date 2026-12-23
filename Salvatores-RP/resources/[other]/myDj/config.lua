-- Leaked By: Leaking Hub | J. Snow | leakinghub.com
Config = {}
Translation = {}

Translation = {
    ['de'] = {
        ['DJ_interact'] = 'Drücke ~g~E~s~, um auf das DJ Pult zuzugreifen',
        ['title_does_not_exist'] = '~r~Dieser Titel existiert nicht!',
    },

    ['en'] = {
        ['DJ_interact'] = 'Dokme ~g~E~s~, Baraye Baz Shodan Pannel DJ',
        ['title_does_not_exist'] = '~r~This title does not exist!',
    }
}

Config.Locale = 'en'

Config.useESX = true -- can not be disabled without changing the callbacks
Config.enableCommand = false

Config.enableMarker = true -- purple marker at the DJ stations

Config.DJPositions = {
    {
        name = 'Ocean Club', -- OCLUB 1
        pos = vec3(-1802.823242, -1210.153687, 14.252095),
        requiredJob = "oclub",
        range = 50.0,
        volume = 1.0
    },
    {
        name = 'Ocean Club', -- OCLUB 2
        pos = vec(-2094.929932, -1011.760376, 8.98046),
        requiredJob = "oclub",
        range = 100.0,
        volume = 1.0
    },
    {
        name = 'Bahamas',
        pos = vec(-1389.6, -605.87, 31.52),
        requiredJob = "bahamas",
        range = 60.0,
        volume = 1.0
    },
    {
        name = 'Vanilla',
        pos = vec(120.63, -1281.42, 29.48),
        requiredJob = "vanilla",
        range = 50.0,
        volume = 1.0
    },
    {
        name = 'Hookah Launge',
        pos = vec(97.27, 203.73, 108.37),
        requiredJob = "hookah",
        range = 50.0,
        volume = 1.0
    },
    {
        name = 'Tequilala',
        pos = vec(-561.88, 281.15, 85.58),
        requiredJob = "tequilala",
        range = 50.0,
        volume = 1.0
    },
    {
        name = 'Lost',
        pos = vec(2512.31, 4083.5, 38.89),
        requiredJob = "lost",
        range = 50.0,
        volume = 1.0
    },
}