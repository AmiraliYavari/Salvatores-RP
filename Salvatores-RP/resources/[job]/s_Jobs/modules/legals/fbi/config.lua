Shared.fbi = {
    label = 'FBI'
}

Shared.fbi.config = {
    customPlate = false,
    platePrefix = 'FBI',

    objects = {
        { label = 'cone',              model = 'prop_mp_cone_01',               grade = 5, freeze = true },
        { label = 'Road Barrier',      model = 'prop_mp_barrier_02b',           grade = 5, freeze = true },
        { label = 'Crosswalk Barrier', model = 'prop_barrier_work05',           grade = 5 },
        { label = 'Pointer Barrie',    model = 'prop_mp_arrow_barrier_01',      grade = 5, freeze = true },
        { label = 'spikestrips',       model = 'p_ld_stinger_s',                grade = 5, freeze = true },
        { label = 'box of cash',       model = 'hei_prop_cash_crate_half_full', grade = 5 },
        { label = 'air conelight',     model = 'prop_air_conelight',            grade = 5, freeze = true },
        { label = 'air lights',        model = 'prop_air_lights_04a',           grade = 5, freeze = true },
        { label = 'bollard',           model = 'prop_bollard_01b',              grade = 5, freeze = true },
    },
}

Shared.fbi.Locale = 'police'

Shared.fbi.menu = {
    { label = 'Citizen Interaction', cb = openPoliceCitizenInteractionMenu },
    { label = 'Vehicle Interaction', cb = openPoliceVehicleInteractionMenu },
    {
        label = "Jail",
        cb = function()
           TriggerEvent('esx_jail:openmenu')
        end
    },
    {
		label = 'Ghayegh Badi',
		cb = function()
			exports['esx_customItems']:GhayeghBadi(true, { color1 = 0,color2 = 0 })
		end
	},
    { label = 'Spawn Object', cb = openSpawnObject },
    { label = 'license',      cb = openLicenseMenu },
}

Shared.fbi.zones = {
    cloakroom = {
        vec(144.36, -761.77, 242.15),  -- fbi 1
        vec(2523.98, -332.91, 94.09),  -- fbi 2
        vec(2516.57, -339.44, 101.89), -- fbi 2
    },

    locker = {
        vec(141.87, -769.44, 242.15),  -- fbi 1
        vec(2486.94, -376.96, 82.69),  -- fbi 2
        vec(2525.81, -342.34, 101.89), -- fbi 2
    },

    vehicles = {
        { -- fbi 1
            spawner    = vec(58.41, -750.64, 44.24),
            spawnPoint = vec(56.99, -743.95, 44.12, 338.58),
        },
        { -- fbi 2
            spawner    = vec(2536.250977, -355.580292, 93.141266),
            spawnPoint = vec(2547.977295, -368.558289, 92.993584, 270.578766),
        },
    },

    helicopters = {
        { -- fbi 1
            spawner    = vec(134.51, -734.69, 262.84),
            spawnPoint = vec(122.65, -742.26, 262.55, 159.09),
        },
        { -- fbi 2
            spawner    = vec(2505.86, -346.96, 118.02),
            spawnPoint = vec(2510.7, -342.06, 118.19, 225.72),
        },
        { -- fbi 2
            spawner    = vec(2516.87, -421.65, 118.23),
            spawnPoint = vec(2511.13, -426.64, 118.33, 44.46),
        },
    },

    vehicleDeleter = {
        vec(63.23, -728.9, 44.12),                -- fbi 1
        vec(2541.230469, -366.640869, 92.993507), -- fbi 2
        vec(122.65, -742.26, 262.55),             -- fbi 1  		 heli
        vec(2511.13, -426.64, 118.33),            -- fbi 2  		 heli
        vec(2510.7, -342.06, 118.19),             -- fbi 2  		 heli
    },

    bossAction = {
        vec(149.58, -758.36, 242.15),                         -- fbi 1
        vec(2512.83, -447.37, 106.91),                        -- fbi 2
    },
}
