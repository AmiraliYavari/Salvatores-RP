Shared.sheriff = {
    label = 'sheriff'
}

Shared.sheriff.config = {
    customPlate = true,
    platePrefix = 'SF',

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

Shared.sheriff.Locale = 'sheriff'


Shared.sheriff.menu = {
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
			exports['esx_customItems']:GhayeghBadi(true, { color1 = 98, color2 = 98 })
		end
	},
    { label = 'Menu Ekhtar',  cb = MenuEkhtar },
}


Shared.sheriff.zones = {

    cloakroom = {
        vec(1838.47, 3678.73, 38.94),  -- shsandy
        vec(-439.239594, 6011.263672, 36.995678), -- shpalate
    },

    locker = {
        vec(1837.10, 3682.89, 38.93), -- shsandy
        vec(-445.645905, 6018.193848, 36.995678), -- shpalate
    },

    vehicles = {
        { -- shsandy
            spawner    = vec(1848.96, 3700.07, 34.27),
            spawnPoint = vec(1858.69, 3695.80, 33.81, 211.64),
        },
        { -- shpalate
            spawner    = vec(-468.782532, 6006.547363, 31.490009),
            spawnPoint = vec(-470.349579, 6011.308105, 31.340378, 316.11),
        },
    },

    helicopters = {
        { -- shsandy
            spawner    = vec(1833.62, 3679.19, 38.93),
            spawnPoint = vec(1833.51, 3668.94, 38.93, 213.46),
        },
        { -- shpalate
            spawner    = vec(-455.829742, 5986.710938, 31.287674),
            spawnPoint = vec(-475.369324, 5988.529785, 31.336493, 317.76),
        },
    },

    vehicleDeleter = {
        vec(1861.28, 3688.35, 33.81), -- shsandy
        vec(1833.51, 3668.94, 38.93), -- shsandy heli
        vec(-462.765533, 6018.965820, 31.340397), -- shpalate
        vec(-475.369324, 5988.529785, 31.336493), -- shpalate heli
    },

    bossAction = {
        vec(1843.86, 3684.36, 38.93),  -- shsandy
        vec(-433.009705, 6006.285645, 36.995678), -- shpalate
    },
}
