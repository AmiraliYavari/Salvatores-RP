Shared.army = {
    label = 'Army'
}

Shared.army.config = {
    customPlate = true,
    platePrefix = 'AR',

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

Shared.army.Locale = 'army'

Shared.army.menu = {

    { label = 'Citizen Interaction', cb = openPoliceCitizenInteractionMenu },
    { label = 'Vehicle Interaction', cb = openPoliceVehicleInteractionMenu },
    { label = 'Spawn Object', cb = openSpawnObject },
    {
		label = 'Ghayegh Badi',
		cb = function()
			exports['esx_customItems']:GhayeghBadi(true, { color1 = 98, color2 = 98 })
		end
	},
    { label = 'license',      cb = openLicenseMenu },
}

Shared.army.zones = {

    cloakroom = {
        vec(-2357.966064, 3255.158691, 32.810722),
    },

    locker = {
        vec(-2350.080322, 3266.303223, 32.810760), 
    },

    vehicles = {
        {
            spawner    = vec(-2172.588379, 3255.953125, 32.810280),
            spawnPoint = vec(-2140.986572, 3251.773926, 32.810307, 150.058685),
        },
    },

    helicopters = {
        {
            spawner    = vec(-1869.57, 2960.11, 32.81),
            spawnPoint = vec(-1836.24, 2979.89, 33.58, 60.18),
        },
    },

    vehicleDeleter = {
        vec(-1836.24, 2979.89, 33.58),
    },

    bossAction = {
        vec(-2357.949951, 3252.063721, 101.450798),
    },
}

