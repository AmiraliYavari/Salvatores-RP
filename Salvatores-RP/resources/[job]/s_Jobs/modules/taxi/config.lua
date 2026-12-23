Shared.taxi = {
    label = 'Taxi'
}

Shared.taxi.config = {
    customPlate = true,
    platePrefix = 'TX',
    taxiJobCooldown = 600, -- sanie taxi bot
}

Shared.taxi.Locale = 'taxi'
Shared.taxi.lastRequestData = {}
Shared.taxi.menu = {
    {
        label = function()
			local tedad = ESX.AwaitServerCallback('request_taxijob:list')
            return 'Request List(' .. (tedad or 0) .. ')'
		end,
        cb = function()
            TriggerEvent('request_taxijob:openreqs')
        end
    },
    {
        label = function()
            return getTaxiTripState() and 'Payane safar' or 'Shorue safar'
        end,
        cb = startMeter
    },
	{
		label = 'Ghayegh Badi',
		cb = function()
			exports['esx_customItems']:GhayeghBadi(true, { color1 = 126, color2 = 126 })
		end
	},
    { label = 'license', cb = openLicenseMenu },
}


Shared.taxi.zones            = {
    bossAction = {
        vec(-813.22, -1347.34, 8.57), -- TX 1
        vec(1772.02, 3663.46, 40.40), -- TX Ad
        vec(-359.07, 6049.41, 31.44), -- TX Paleto
    },

    cloakroom = {
        vec(-786.94, -1352.02, 8.57), -- TX 1
        vec(1779.01, 3649.66, 35.64), -- TX AD
        vec(-363.05, 6046.06, 31.44), -- TX Paleto
    },

    locker = {
        vec(-797.435547, -1351.210938, 8.572279), -- TX 1
        vec(1776.74, 3646.91, 35.64),             -- TX Ad
    },

    vehicles = {
        { -- TX 1
            spawner    = vec(-814.08, -1333.85, 5.15),
            spawnPoint = vec(-812.49, -1326.95, 4.61, 260.38),
        },
        { -- TX AD
            spawner    = vec(1737.24, 3619.75, 35.13),
            spawnPoint = vec(1750.50, 3620.26, 34.94, 211.07),
        },
        { -- TX Paleto
            spawner    = vec(-389.09, 6053.66, 31.5),
            spawnPoint = vec(-395.37, 6055.0, 31.5, 134.69),
        },
    },

    helicopters = {
        { -- TX 1
            spawner    = vec(-814.53, -1404.13, 5.00),
            spawnPoint = vec(-814.34, -1415.61, 6.84, 170.94),
        },
        { -- TX AD
            spawner = vec(1736.37, 3641.23, 40.07),
            spawnPoint = vec(1747.59, 3642.61, 41.91, 300.54),
        },
        { -- TX Paleto
            spawner    = vec(-368.02, 6055.97, 31.5),
            spawnPoint = vec(-379.3, 6051.25, 38.18, 137.94),
        },
    },

    vehicleDeleter = {
        vec(-800.73, -1329.07, 5.0),  -- TX 1
        vec(-814.34, -1415.61, 6.84), -- TX 1 Heli
        vec(1757.48, 3624.18, 34.88), -- TX AD
        vec(1747.59, 3642.61, 41.91), -- TX AD Heli
        vec(-394.9, 6055.02, 31.5),   -- TX Paleto
        vec(-379.3, 6051.25, 38.18),  -- TX Paleto Heli
    },

    startTaxiJob = {
        {
            spawner = vec(-713.28, -1294.36, 5.1),
            spawnPoint = vec(-718.97, -1290.52, 5.0, 62.34)
        },
    },

    stopTaxiJob = {
        vec(-737.28, -1295.85, 4.61),
    },

}

Shared.taxi.EndJobMoney      = 2.5
Shared.taxi.TimeGenerator    = 150

Shared.taxi.JobLocations     = {
    { start_loc = { coords = vec(64.120, -735.250, 43.190), heading = 72.710 },   end_loc = { coords = vec(-617.940, 4.2700, 40.720) } },
    { start_loc = { coords = vec(-237.19, 0 - 985.91, 28.29), heading = 254.98 }, end_loc = { coords = vec(-808.790, -227.240, 36.1) } },
    { start_loc = { coords = vec(130.30, -200.790, 53.510), heading = 352.31 },   end_loc = { coords = vec(-1322.44, -1288.78, 3.89) } },
    { start_loc = { coords = vec(412.00, -983.540, 28.420), heading = 81.820 },   end_loc = { coords = vec(294.210, 176.10, 103.090) } },
    { start_loc = { coords = vec(294.210, 176.10, 103.090), heading = 156.93 },   end_loc = { coords = vec(-619.04, -924.84, 21.950) } },
    { start_loc = { coords = vec(-342.170, -181.13, 37.67), heading = 196.29 },   end_loc = { coords = vec(104.35, -1323.770, 28.30) } },
    { start_loc = { coords = vec(788.080, -2123.72, 28.14), heading = 78.310 },   end_loc = { coords = vec(-68.55, -1744.10, 28.340) } },
    { start_loc = { coords = vec(267.410, -354.890, 43.80), heading = 154.62 },   end_loc = { coords = vec(219.69, -1414.18, 28.260) } },
    { start_loc = { coords = vec(275.87, -591.710, 42.280), heading = 75.270 },   end_loc = { coords = vec(-1514.41, -452.34, 34.39) } },
    { start_loc = { coords = vec(214.40, -851.510, 29.250), heading = 337.99 },   end_loc = { coords = vec(-645.70, -1262.12, 9.510) } },
    { start_loc = { coords = vec(232.71, -858.260, 28.790), heading = 344.73 },   end_loc = { coords = vec(1860.55, 3674.07, 32.740) } },
    { start_loc = { coords = vec(285.14, -1034.60, 28.210), heading = 179.45 },   end_loc = { coords = vec(-424.57, 6030.67, 30.280) } },
    { start_loc = { coords = vec(-596.58, -304.906, 33.96), heading = 216.84 },   end_loc = { coords = vec(1200.4, -328.490, 67.970) } },
    { start_loc = { coords = vec(194.99, -845.940, 29.890), heading = 340.59 },   end_loc = { coords = vec(-1510.1, -379.13, 40.370) } },
    { start_loc = { coords = vec(-617.16, -920.170, 22.40), heading = 97.200 },   end_loc = { coords = vec(228.15, -367.340, 43.140) } },
    { start_loc = { coords = vec(14.91, -1375.260, 28.400), heading = 358.91 },   end_loc = { coords = vec(-772.83, 292.210, 84.680) } },
    { start_loc = { coords = vec(-1295.21, -1118.15, 5.61), heading = 175.62 },   end_loc = { coords = vec(267.02, -332.560, 43.920) } },
    { start_loc = { coords = vec(-1621.77, -531.00, 33.50), heading = 216.42 },   end_loc = { coords = vec(404.23, -982.650, 28.310) } },
    { start_loc = { coords = vec(405.88, -1016.80, 28.390), heading = 88.550 },   end_loc = { coords = vec(1853.34, 3676.67, 32.79) } },
    { start_loc = { coords = vec(392.88, -990.860, 28.420), heading = 271.61 },   end_loc = { coords = vec(229.640, -54.870, 68.250) } },
    { start_loc = { coords = vec(229.640, -54.870, 68.250), heading = 158.48 },   end_loc = { coords = vec(16.02, -1123.520, 27.850) } },
    { start_loc = { coords = vec(-251.750, 275.030, 90.71), heading = 172.63 },   end_loc = { coords = vec(293.50, -590.200, 40.700) } },
}

Shared.taxi.tripPrice        = 5250
Shared.taxi.tripPriceMethod2 = 7500
Shared.taxi.tripStartPrice   = 5000

Shared.taxi.TaxiJobPeds      = {
    'ig_abigail',
    'ig_amandatownley',
    'cs_amandatownley',
    'csb_anita',
    'cs_ashley',
    's_f_y_bartender_01',
    's_f_y_baywatch_01',
    'a_f_m_beach_01',
    'a_f_y_beach_01',
    'a_f_m_bevhills_02',
    'a_f_y_bevhills_01',
    'a_f_y_bevhills_03',
    'a_f_y_bevhills_02',
    'u_f_y_bikerchic',
    'a_f_y_bevhills_04',
    'mp_f_boatstaff_01',
    'ig_bride',
    'csb_bride',
    'a_f_y_business_01',
    'a_f_m_business_02',
    'cs_debra',
    'mp_f_deadhooker',
    'a_f_y_eastsa_02',
    'a_f_y_epsilon_01',
    'a_f_m_fatcult_01',
    'a_f_m_fatbla_01',
    's_f_m_fembarber',
    'a_f_y_golfer_01',
    'cs_gurk',
    'a_f_y_hiker_01',
    'a_m_m_hillbilly_01',
    'a_f_y_hipster_01',
    'a_f_y_hipster_03',
    's_f_y_hooker_01',
    'a_m_y_jetski_01',
    'a_f_y_juggalo_01',
    'ig_kerrymcintosh',
    'a_f_o_ktown_01',
    'g_f_y_lost_01',
    'cs_maryann',
    'ig_michelle',
    'cs_movpremf_01',
    's_f_y_movprem_01',
    'cs_mrsphillips',
    'a_m_y_musclbeac_02',
    'ig_patricia',
    'a_f_y_runner_01',
    'a_m_y_surfer_01',
    's_f_y_sweatshop_01',
    'u_m_m_streetart_01'
}
