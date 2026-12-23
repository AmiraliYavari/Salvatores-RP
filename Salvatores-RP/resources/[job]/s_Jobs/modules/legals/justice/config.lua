Shared.justice = {
    label = 'justice'
}

Shared.justice.config = {
    customPlate = false,
    platePrefix = 'JC',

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

Shared.justice.Locale = 'police'

Shared.justice.menu = {
    { label = _U(Shared.justice.Locale, 'citizen_interaction'), cb = openPoliceCitizenInteractionMenu },
    { label = _U(Shared.justice.Locale, 'vehicle_interaction'), cb = openPoliceVehicleInteractionMenu },
    {
        label = "Jail",
        cb = function()
            TriggerEvent('esx_jail:openmenu')
        end
    },
    { label = 'Spawn Object', cb = openSpawnObject },
    { label = 'License',      cb = openLicenseMenu },
    {
		label = 'Ghayegh Badi',
		cb = function()
			exports['esx_customItems']:GhayeghBadi(true, { color1 = 98, color2 = 98 })
		end
	},
    { label = 'Change Name',  cb = OpenChangeNameMenu2 },
}

Shared.justice.zones = {
    cloakroom = {
        vec(-572.451477, -202.462830, 42.704376), -- justice 1
    },

    locker = {
        vec(-573.607910, -200.395081, 42.703037), -- justice 1
    },

    vehicles = {
        { -- justice 1
            spawner    = vec(-572.183533, -253.358368, 35.802387),
            spawnPoint = vec(-578.787964, -248.534241, 35.800617, 30.395241),
        },
    },

    helicopters = {
        { -- justice 1
            spawner    = vec(-540.709412, -237.759659, 36.727238),
            spawnPoint = vec(-539.664185, -251.852509, 36.011417, 215.775803),
        },
    },

    vehicleDeleter = {
        vec(-578.787964, -248.534241, 35.800617), -- justice 1
        vec(-539.664185, -251.852509, 36.011417), -- justice heli 1
    },

    bossAction = {
        vec(-547.303101, -197.739777, 56.288052), -- justice 1
    },
}


Shared.justice.Bot = {
    NamePrice = 5000,
    Coords = {
        {
            ped = -1812018217,
            cs = vec4(-554.83, -192.22, 38.22, 211.59),
        }
    }
}