Shared.police = {
    label = 'Police'
}

Shared.police.config = {
    customPlate = true,
    platePrefix = 'PD',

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

Shared.police.Locale = 'police'

Shared.police.menu = {

    { label = 'Citizen Interaction', cb = openPoliceCitizenInteractionMenu },
    { label = 'Vehicle Interaction', cb = openPoliceVehicleInteractionMenu },
    {
        label = "Jail",
        cb = function()
            TriggerEvent('esx_jail:openmenu')
        end
    },
    { label = 'Spawn Object', cb = openSpawnObject },
    { label = 'license',      cb = openLicenseMenu },
    {
		label = 'Ghayegh Badi',
		cb = function()
			exports['esx_customItems']:GhayeghBadi(true, { color1 = 73,color2 = 73 })
		end
	},
    { label = 'Menu Ekhtar',  cb = MenuEkhtar },

}

Shared.police.zones = {

    cloakroom = {
        -- vec(450.03, -991.90, 30.69), -- St 1
        vec(-1077.71, -818.73, 19.33), -- St 2
    },

    locker = {
        -- vec(461.23, -982.38, 30.69), -- St 1
        vec(-1095.67, -837.9, 3.68), -- St 2
    },

    vehicles = {
        -- { -- St 1
        --     spawner    = vec(459.27, -1008.01, 28.26),
        --     spawnPoint = vec(444.94, -1019.92, 28.58, 90.59),
        -- },
        { -- St 2
            spawner    = vec(-1087.57, -847.59, 2.07),
            spawnPoint = vec(-1083.68, -837.94, 3.68, 224.54),
        },
    },

    helicopters = {
        -- { -- St 1
        --     spawner    = vec(462.99, -980.54, 43.69),
        --     spawnPoint = vec4(449.23, -981.22, 43.69, 91.56),
        -- },
        { -- St 2
            spawner    = vec(-1091.91, -843.54, 38.87),
            spawnPoint = vec(-1100.52, -836.87, 38.87, 129.87),
        },
    },

    vehicleDeleter = {
        -- vec(455.07, -1017.52, 28.42),  -- St 1
        -- vec(449.23, -981.22, 43.69), -- Heli St 1
        vec(-1069.58, -854.97, 4.87),  -- St 2
        vec(-1100.52, -836.87, 38.87), -- Heli St 2
    },

    bossAction = {
        -- vec(463.76, -1008.44, 35.93), -- St 1
        vec(-1089.01, -838.04, 31.06), -- St 2
    },
}
