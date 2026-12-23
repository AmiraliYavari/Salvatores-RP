Shared.mt = {
    label = 'MT'
}

Shared.mt.config = {
    customPlate = true,
    platePrefix = 'MT',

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

Shared.mt.Locale = 'MT'

Shared.mt.menu = {
    { label = 'Citizen Interaction', cb = openPoliceCitizenInteractionMenu },
    { label = 'Vehicle Interaction', cb = openPoliceVehicleInteractionMenu },
    { label = 'Spawn Object',        cb = openSpawnObject },
    {
        label = "Jail",
        cb = function()
            TriggerEvent('esx_jail:openmenu')
        end
    },
    {
		label = 'Ghayegh Badi',
		cb = function()
			exports['esx_customItems']:GhayeghBadi(true, { color1 = 98, color2 = 98 })
		end
	},
    { label = 'Menu Ekhtar', cb = MenuEkhtar },
}

Shared.mt.zones = {
    cloakroom = {
        vec(608.32, 10.50, 87.80), -- 1
    },

    locker = {
        vec(604.60, 7.56, 87.80), -- 1
    },

    vehicles = {
        { -- 1
            spawner    = vec(598.09, -5.21, 74.00),
            spawnPoint = vec(592.57, -1.17, 73.93, 344.56),
        },
    },

    helicopters = {
        { -- 1
            spawner    = vec(603.66, -10.29, 101.25),
            spawnPoint = vec4(603.91, 4.57, 101.25, 76.02),
        },
    },

    vehicleDeleter = {
        vec3(588.06, -13.34, 73.93), --  1
        vec3(621.52, 26.34, 88.37), --  1
        vec(603.91, 4.57, 101.25), -- 1 Heli
    },

    bossAction = {
        vec(634.35, -10.04, 87.80), -- 1
    },
}
