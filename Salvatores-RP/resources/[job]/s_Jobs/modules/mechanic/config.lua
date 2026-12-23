Shared.mechanic            = {
    label = 'Mechanic'
}

Shared.mechanic.Locale     = 'mechanic'

Shared.mechanic.config     = {
    customPlate = true,
    platePrefix = 'MC',

    objects = {
        { label = 'Roadcane', model = 'prop_roadcone02a',  grade = 13, freeze = true },
        { label = 'Toolbox',  model = 'prop_toolchest_01', grade = 13 },
    },
}

Shared.mechanic.menu       = {
    {
        label = function()
            local tedad = ESX.AwaitServerCallback('request_mechanicjob:list')
            return 'Request List(' .. (tedad or 0) .. ')'
        end,
        cb = function()
            TriggerEvent('request_mechanicjob:openreqs')
        end
    },
    { label = 'Repair',       cb = mechanicRepairVehicle },
    { label = 'Fix Engine',   cb = mechanicFixEngine },
    { label = 'Flip',         cb = mechanicFlip },
    { label = 'Flatbed',      cb = mechanicFlatbed },
    { label = 'Clean',        cb = cleanvehicles },
    { label = 'Impound',      cb = mechanicImpound },
    { label = 'Hajack',       cb = hajack },
    {
		label = 'Ghayegh Badi',
		cb = function()
			exports['esx_customItems']:GhayeghBadi(true, { color1 = 126, color2 = 126 })
		end
	},
    { label = 'Spawn Object', cb = openSpawnObject },
}

Shared.mechanic.zones      = {
    bossAction = {
        vec(836.12, -934.01, 31.71), -- ST 1
        vec(1227.81, 2734.44, 38.22), -- sandy
    },

    locker = {
        vec(827.68, -939.12, 22.09), -- ST 1
        vec(1228.6, 2740.67, 38.22),  -- mc sandy
    },

    cloakroom = {
        vec(827.97, -956.24, 22.09),             -- ST 1
        vec(1232.012573, 2737.503174, 38.221050), -- sandy
    },

    vehicles = {
        { -- ST 1
            spawner    = vec(827.74, -992.09, 26.5),
            spawnPoint = vec(858.24, -917.24, 25.9, 88.54),
        },
        { -- St Sandy
            spawner    = vec(1234.205811, 2721.906494, 38.006222),
            spawnPoint = vec(1225.583252, 2706.332520, 38.008026, 176.98),
        },
        { -- St Plaeto
            spawner    = vec(115.08, 6625.78, 31.79),
            spawnPoint = vec(118.93, 6599.34, 32.02, 270.87),
        },
        { -- air palane custom
            spawner    = vec(-1247.91, -2248.93, 13.94),
            spawnPoint = vec(-1237.47, -2253.65, 13.94, 150.7),
        },
    },

    vehicleDeleter = {
        vec(812.67, -917.15, 25.59),             -- ST 1
        vec(857.46, -892.53, 25.44),             -- ST 1 Heli
        vec(1226.383301, 2714.773438, 38.003830), -- sandy
        vec(1228.39, 2734.09, 42.06),             -- sandy heli
        vec(-1237.47, -2253.65, 13.94)            -- air palane custom
    },

    helicopters = {
        { -- ST 1
            spawner    = vec(819.28, -992.03, 26.5),
            spawnPoint = vec(857.46, -892.53, 25.44, 179.15),
        },
        { -- sandy
            spawner    = vec(1223.68, 2742.87, 42.07),
            spawnPoint = vec(1228.39, 2734.09, 42.06, 178.37),
        },
    },
}

Shared.mechanic.zonefixloc = {
    vec(822.87, -968.25, 26.5, 90),               -- mc 1
    vec(1226.229980, 2713.165283, 38.007790, 70),   -- mc 2
    vec(-1239.041260, -2275.976562, 13.944552, 30), -- mc sandy
}