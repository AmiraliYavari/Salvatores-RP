Config = {}

Config.OpenKey = 'f10'

Config.PoliceJobs = { 'police', 'sheriff', 'mt' }

Config.Jobs = {
    { name = "police",     label = "POLICE",       icon = "fa-shield-halved",    color = "#3b82f6" },
    { name = "sheriff",    label = "SHERIFF",      icon = "fa-star",             color = "#eb8525" },
    { name = "mt",         label = "METROPOLITAN", icon = "fa-shield-halved",    color = "#eb8525" },
    { name = "ambulance",  label = "EMS",          icon = "fa-heart-pulse",      color = "#ec4899" },
    { name = "mechanic",   label = "MECHANIC",     icon = "fa-wrench",           color = "#f97316" },
    { name = "taxi",       label = "TAXI",         icon = "fa-taxi",             color = "#eab308" },
    { name = "realstate",  label = "REAL ESTATE",  icon = "fa-building",         color = "#22c55e" },
    { name = "army",       label = "NATIONAL GUARD",icon = "fa-flag-usa",         color = "#0ea5e9" },
    { name = "weazel",     label = "WEAZEL NEWS",  icon = "fa-newspaper",        color = "#f87171" },
    { name = "fbi",        label = "FBI",          icon = "fa-user-secret",      color = "#1e40af" },
    { name = "justice",    label = "JUSTICE",      icon = "fa-scale-balanced",   color = "#facc15" },
    { name = "government", label = "GOVERNMENT",   icon = "fa-building-columns", color = "#FFA8A8A8" },
}

Config.Robs = {
    { id = 'shop',             label = 'Shop',               description = 'Store Robbery',              requiredPolice = 2 },
    { id = 'digital',          label = 'Digital',            description = 'Digital Robbery',            requiredPolice = 3 },
    { id = 'bime',             label = 'Bime',               description = 'Bime Robbery',               requiredPolice = 6 },
    { id = 'blainecountybank', label = 'Maze Robbery',       description = 'Maze Robbery',               requiredPolice = 8 },
    { id = 'jewelry',          label = 'Jewelry',            description = 'Jewelry Robbery',            requiredPolice = 4 },
    { id = 'jewelry2',         label = 'Jewelry Shams',      description = 'Jewelry Shams Robbery',      requiredPolice = 5 },
    { id = 'jewelry3',         label = 'Jewelry Flat',       description = 'Flat Robbery',               requiredPolice = 8 },
    { id = 'fleeca',           label = 'Fleeca Bank',        description = 'Small Bank Robbery',         requiredPolice = 4 },
    { id = 'maze',             label = 'Blaine County Bank', description = 'Blaine County Bank Robbery', requiredPolice = 6 },
    { id = 'pacific',          label = 'Pacific Bank',       description = 'Big Bank Robbery',           requiredPolice = 9 },
    { id = 'mythic',           label = 'Mythic',             description = 'Mythic Robbery',             requiredPolice = 9 },
    { id = 'shipment',         label = 'ShipMent',           description = 'ShipMent Robbery',           requiredPolice = 11 },
}

Config.Businesses = {
    catcafe = {
        id          = 'catcafe',
        label       = 'Cat Cafe',
        description = 'Cafe',
        job         = 'catcafe',
        coords      = vector3(-579.40, -1060.20, 22.40)
    },
    oclub = {
        id          = 'oclub',
        label       = 'Ocean Club',
        description = 'Club',
        job         = 'oclub',
        coords      = vector3(-1837.39, -1185.49, 13.52)
    },
    bahamas = {
        id          = 'bahamas',
        label       = 'Bahamas',
        description = 'Club',
        job         = 'bahamas',
        coords      = vec3(-1390.63, -604.27, 30.21)
    },
    bmachine = {
        id          = 'bmachine',
        label       = 'Bean Machine',
        description = 'Club',
        job         = 'machine',
        coords      = vec3(-621.10, 235.72, 81.88)
    },
    casino = {
        id          = 'casino',
        label       = 'Casino',
        description = 'Club',
        job         = 'casino',
        coords      = vec3(925.78, 47.35, 81.11)
    },
    hookah = {
        id          = 'hookah',
        label       = 'Hookah',
        description = 'Club',
        job         = 'hookah',
        coords      = vec3(99.76, 205.49, 108.37)
    },
    lost = {
        id          = 'lost',
        label       = 'Lost',
        description = 'Club',
        job         = 'lost',
        coords      = vec3(1983.71, 3049.81, 47.21)
    },
    tequilala = {
        id          = 'tequilala',
        label       = 'Tequilala',
        description = 'Club',
        job         = 'tequilala',
        coords      = vec3(-552.10, 278.21, 82.18)
    },
    vanilla = {
        id          = 'vanilla',
        label       = 'Vanilla',
        description = 'Club',
        job         = 'vanilla',
        coords      = vec3(94.31, -1292.76, 29.26)
    },
    secret = {
        id          = 'secret',
        label       = 'Secret',
        description = 'Club',
        job         = 'secret',
        coords      = vec(-45.55, -1290.09, 29.22)
    },
    mexico = {
        id          = 'mexico',
        label       = 'Mexico',
        description = 'Cafe',
        job         = 'mexico',
        coords      = vec(373.02, -345.7, 46.78)
    },
    cardealer = {
        id          = 'cardealer',
        label       = 'Car Dealer',
        description = 'Car',
        job         = 'cardealer',
        coords      = vec(-799.0, -221.28, 37.25)
    },
}
