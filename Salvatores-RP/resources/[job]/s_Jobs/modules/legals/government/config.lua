Shared.government = {
    label = 'government'
}

Shared.government.config = {
    customPlate = true,
    platePrefix = 'GOV',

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

Shared.government.Locale = 'police'

Shared.government.menu = {
    { label = 'Citizen Interaction', cb = openPoliceCitizenInteractionMenu },
    { label = 'Vehicle Interaction', cb = openPoliceVehicleInteractionMenu },
    {
		label = 'Ghayegh Badi',
		cb = function()
			exports['esx_customItems']:GhayeghBadi(true, { color1 = 0,color2 = 0 })
		end
	},
    { label = 'Spawn Object',        cb = openSpawnObject },
}

Shared.government.zones = {
    cloakroom = {
        vec(209.07, -431.07, 54.65), -- Gov 1
    },

    locker = {
        vec(215.32, -414.93, 54.65), -- Gov 1
    },

    vehicles = {
        { -- Gov 1
            spawner    = vec(170.91, -435.93, 41.06),
            spawnPoint = vec(160.78, -437.73, 41.03, 340.19),
        },
    },

    helicopters = {
        { -- Gov 1
            spawner    = vec(244.83, -409.14, 141.44),
            spawnPoint = vec(233.32, -417.62, 141.11, 159.74),
        },
    },

    vehicleDeleter = {
        vec(160.78, -437.73, 41.03), -- Gov 1
        vec(233.32, -417.62, 141.11), -- Gov 1 Heli
    },

    bossAction = {
        vec(209.70, -413.86, 54.65), -- Gov 1
    },
}
