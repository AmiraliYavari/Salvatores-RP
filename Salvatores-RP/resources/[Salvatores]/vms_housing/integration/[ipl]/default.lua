local ipls = {
    -- https://wiki.rage.mp/wiki/Interiors_and_Locations#Online_Apartments
    ['apa_v_mp_h_01_a'] = {
        label = 'Modern Apartment',
        tags = { 'furnished', 'apartment' },
        rooms = 1,
        doors = { x = -781.82, y = 317.9, z = 217.1, heading = 1.66 },
        images = {
            'ipl/apa_v_mp_h_01_a-1.png',
            'ipl/apa_v_mp_h_01_a-2.png',
            'ipl/apa_v_mp_h_01_a-3.png',
            'ipl/apa_v_mp_h_01_a-4.png',
            'ipl/apa_v_mp_h_01_a-5.png',
            'ipl/apa_v_mp_h_01_a-6.png',
        },
        settings = {
            Themes = {
                ['modern'] = {
                    label = 'Modern',
                    price = 10000,
                    image = 'ipl/themes/apa_v_mp_h_01_a-theme_modern.png'
                },
                ['moody'] = {
                    label = 'Moody',
                    price = 10000,
                    image = 'ipl/themes/apa_v_mp_h_01_a-theme_moody.png'
                },
                ['vibrant'] = {
                    label = 'Vibrant',
                    price = 10000,
                    image = 'ipl/themes/apa_v_mp_h_01_a-theme_vibrant.png'
                },
                ['sharp'] = {
                    label = 'Sharp',
                    price = 10000,
                    image = 'ipl/themes/apa_v_mp_h_01_a-theme_sharp.png'
                },
                ['monochrome'] = {
                    label = 'Monochrome',
                    price = 10000,
                    image = 'ipl/themes/apa_v_mp_h_01_a-theme_monochrome.png'
                },
                ['seductive'] = {
                    label = 'Seductive',
                    price = 10000,
                    image = 'ipl/themes/apa_v_mp_h_01_a-theme_seductive.png'
                },
                ['regal'] = {
                    label = 'Regal',
                    price = 10000,
                    image = 'ipl/themes/apa_v_mp_h_01_a-theme_regal.png'
                },
                ['aqua'] = {
                    label = 'Aqua',
                    price = 10000,
                    image = 'ipl/themes/apa_v_mp_h_01_a-theme_aqua.png'
                },
            },
            options = {
                Strip = { A = true, B = true, C = true },
                Booze = { A = true, B = true, C = true },
            },

            GetInteriorExport = 'GetExecApartment1Object',
        },
        interactable = {                                                        -- Define functional items inside the shell (e.g. sinks, appliances, etc.)
            {
                target = vec4(-804.820557, 331.787872, 220.336639, 178.232712), -- Position and rotation of the interactable target box
                targetSize = vector3(0.9, 0.8, 2.0),                            -- Size of the target interaction box
                options = {
                    {
                        timeUsage = 7000,                                                      -- Time in milliseconds to perform the action
                        targetIcon = "fa-solid fa-sink",                                       -- FontAwesome icon for UI
                        type = 'sink',                                                         -- Used to determine the type of interaction
                        waterUsage = 5000,                                                     -- Water usage in milliliters
                        billType = 'water',                                                    -- Type of utility to bill
                        coords = {
                            particles = vec4(-804.819031, 331.647400, 220.456635, 164.650604), -- Particle spawn position
                            player = vec4(-804.845276, 332.257141, 219.438431, 177.676346),    -- Where the player stands during the action
                        },
                    },
                    {
                        timeUsage = 5000,
                        targetIcon = "fa-solid fa-glass-water-droplet",
                        type = 'sink_drink',
                        waterUsage = 300,
                        billType = 'water',
                        coords = {
                            particles = vec4(-804.819031, 331.647400, 220.456635, 164.650604),
                            player = vec4(-804.845276, 332.257141, 219.438431, 177.676346),
                        },
                    },
                }
            },
            {
                target = vec4(-806.284851, 331.886230, 220.336639, 191.432327), -- Position and rotation of the interactable target box
                targetSize = vector3(0.9, 0.8, 2.0),                            -- Size of the target interaction box
                options = {
                    {
                        timeUsage = 7000,                                                      -- Time in milliseconds to perform the action
                        targetIcon = "fa-solid fa-sink",                                       -- FontAwesome icon for UI
                        type = 'sink',                                                         -- Used to determine the type of interaction
                        waterUsage = 5000,                                                     -- Water usage in milliliters
                        billType = 'water',                                                    -- Type of utility to bill
                        coords = {
                            particles = vec4(-806.246338, 331.650055, 220.456635, 180.660599), -- Particle spawn position
                            player = vec4(-806.278503, 332.315033, 219.438385, 177.955795),    -- Where the player stands during the action
                        },
                    },
                    {
                        timeUsage = 5000,
                        targetIcon = "fa-solid fa-glass-water-droplet",
                        type = 'sink_drink',
                        waterUsage = 300,
                        billType = 'water',
                        coords = {
                            particles = vec4(-806.246338, 331.650055, 220.456635, 180.660599),
                            player = vec4(-806.278503, 332.315033, 219.438385, 177.955795),
                        },
                    },
                }
            },
            {
                target = vec4(-803.360107, 335.691437, 220.936844, 182.209518), -- Position and rotation of the interactable target box
                targetSize = vector3(2.0, 1.1, 3.3),                            -- Size of the target interaction box
                options = {
                    {
                        timeUsage = 10000,                                                    -- Time in milliseconds to perform the action
                        targetIcon = "fa-solid fa-shower",                                    -- FontAwesome icon for UI
                        type = 'shower',                                                      -- Used to determine the type of interaction
                        waterUsage = 120000,                                                  -- Water usage in milliliters
                        billType = 'water',                                                   -- Type of utility to bill
                        coords = {
                            particles = vec4(-803.777344, 335.689484, 221.828308, 95.019890), -- Particle spawn position
                            player = vec4(-803.831726, 335.855713, 219.475296, 92.638733),    -- Where the player stands during the action
                        },
                    },
                }
            },
        },
    },

    -- https://wiki.rage.mp/wiki/Interiors_and_Locations#Arcadius_Business_Centre
    ['ex_dt1_02_office_02b'] = { -- Vector3(-141.1987, -620.913, 168.8205);
        label = 'Executive Rich',
        tags = { 'furnished', 'office' },
        rooms = 0,
        doors = { x = -139.17, y = -620.64, z = 168.3, heading = 96.3 },
        images = {
            'ipl/ex_dt1_02_office_02b-1.png',
            'ipl/ex_dt1_02_office_02b-2.png',
            'ipl/ex_dt1_02_office_02b-3.png',
            'ipl/ex_dt1_02_office_02b-4.png',
        },
        settings = {
            Themes = {
                ['warm'] = {
                    label = 'Warm',
                    price = 10000,
                    image = 'ipl/themes/ex_dt1_02_office_02b-theme_warm.png'
                },
                ['classical'] = {
                    label = 'Classical',
                    price = 10000,
                    image = 'ipl/themes/ex_dt1_02_office_02b-theme_classical.png'
                },
                ['vintage'] = {
                    label = 'Vintage',
                    price = 10000,
                    image = 'ipl/themes/ex_dt1_02_office_02b-theme_vintage.png'
                },
                ['contrast'] = {
                    label = 'Contrast',
                    price = 10000,
                    image = 'ipl/themes/ex_dt1_02_office_02b-theme_contrast.png'
                },
                ['rich'] = {
                    label = 'Rich',
                    price = 10000,
                    image = 'ipl/themes/ex_dt1_02_office_02b-theme_rich.png'
                },
                ['cool'] = {
                    label = 'Cool',
                    price = 10000,
                    image = 'ipl/themes/ex_dt1_02_office_02b-theme_cool.png'
                },
                -- ['ice'] = {
                --     label = 'Ice',
                --     price = 10000,
                --     image = 'ipl/themes/ex_dt1_02_office_02b-theme_ice.png'
                -- },
                -- ['conservative'] = {
                --     label = 'Conservative',
                --     price = 10000,
                --     image = 'ipl/themes/ex_dt1_02_office_02b-theme_conservative.png'
                -- },
                -- ['polished'] = {
                --     label = 'Polished',
                --     price = 10000,
                --     image = 'ipl/themes/ex_dt1_02_office_02b-theme_polished.png'
                -- },
            },
            options = {
                Cash = {
                    A = false,
                    B = false,
                    C = false,
                    D = false,
                    E = false,
                    F = false,
                    G = false,
                    H = false,
                    I = false,
                    J = false,
                    K = false,
                    L = false,
                    M = false,
                    N = false,
                    O = false,
                    P = false,
                    Q = false,
                    R = false,
                    S = false,
                    T = false,
                    U = false,
                    V = false,
                    W = false,
                    X = false
                },
                BoozeCigs = { A = true, B = true, C = true },
                Counterfeit = { A = true, B = true, C = true },
                DrugBags = { A = true, B = true, C = true },
                DrugStatue = { A = true, B = true, C = true },
                Electronic = { A = true, B = true, C = true },
                FurCoats = { A = true, B = true, C = true },
                Gems = { A = true, B = true, C = true },
                Guns = { A = true, B = true, C = true },
                Ivory = { A = true, B = true, C = true },
                Jewel = { A = true, B = true, C = true },
                Med = { A = true, B = true, C = true },
                Painting = { A = true, B = true, C = true },
                Pills = { A = true, B = true, C = true },
                Silver = { A = true, B = true, C = true },
            },
            Chairs = true,
            Booze = true,
            SafeLeft = false,
            SafeRight = false,

            GetInteriorExport = 'GetFinanceOffice1Object',
        },
        interactable = {                                                         -- Define functional items inside the shell (e.g. sinks, appliances, etc.)
            {
                target = vec4(-130.188477, -632.892151, 168.719025, 281.662476), -- Position and rotation of the interactable target box
                targetSize = vector3(0.9, 0.8, 2.0),                             -- Size of the target interaction box
                options = {
                    {
                        timeUsage = 7000,                                                       -- Time in milliseconds to perform the action
                        targetIcon = "fa-solid fa-sink",                                        -- FontAwesome icon for UI
                        type = 'sink',                                                          -- Used to determine the type of interaction
                        waterUsage = 5000,                                                      -- Water usage in milliliters
                        billType = 'water',                                                     -- Type of utility to bill
                        coords = {
                            particles = vec4(-130.058823, -632.887878, 168.869019, 280.121460), -- Particle spawn position
                            player = vec4(-130.660919, -632.992004, 167.820572, 279.842621),    -- Where the player stands during the action
                        },
                    },
                    {
                        timeUsage = 5000,
                        targetIcon = "fa-solid fa-glass-water-droplet",
                        type = 'sink_drink',
                        waterUsage = 300,
                        billType = 'water',
                        coords = {
                            particles = vec4(-130.058823, -632.887878, 168.869019, 280.121460),
                            player = vec4(-130.660919, -632.992004, 167.820572, 279.842621),
                        },
                    },
                }
            },
            {
                target = vec4(-130.033691, -634.325439, 168.719025, 276.688110), -- Position and rotation of the interactable target box
                targetSize = vector3(0.9, 0.8, 2.0),                             -- Size of the target interaction box
                options = {
                    {
                        timeUsage = 7000,                                                       -- Time in milliseconds to perform the action
                        targetIcon = "fa-solid fa-sink",                                        -- FontAwesome icon for UI
                        type = 'sink',                                                          -- Used to determine the type of interaction
                        waterUsage = 5000,                                                      -- Water usage in milliliters
                        billType = 'water',                                                     -- Type of utility to bill
                        coords = {
                            particles = vec4(-129.902008, -634.305908, 168.859024, 276.981659), -- Particle spawn position
                            player = vec4(-130.509995, -634.419617, 167.820557, 277.107574),    -- Where the player stands during the action
                        },
                    },
                    {
                        timeUsage = 5000,
                        targetIcon = "fa-solid fa-glass-water-droplet",
                        type = 'sink_drink',
                        waterUsage = 300,
                        billType = 'water',
                        coords = {
                            particles = vec4(-129.902008, -634.305908, 168.859024, 276.981659),
                            player = vec4(-130.509995, -634.419617, 167.820557, 277.107574),
                        },
                    },
                }
            },
            {
                target = vec4(-128.195999, -628.230957, 168.719025, 12.140463), -- Position and rotation of the interactable target box
                targetSize = vector3(0.9, 0.8, 2.0),                             -- Size of the target interaction box
                options = {
                    {
                        timeUsage = 7000,                                                       -- Time in milliseconds to perform the action
                        targetIcon = "fa-solid fa-sink",                                        -- FontAwesome icon for UI
                        type = 'sink',                                                          -- Used to determine the type of interaction
                        waterUsage = 5000,                                                      -- Water usage in milliliters
                        billType = 'water',                                                     -- Type of utility to bill
                        coords = {
                            particles = vec4(-128.208252, -628.070190, 168.869019, 10.599448), -- Particle spawn position
                            player = vec4(-128.087555, -628.703064, 167.820557, 9.146004),    -- Where the player stands during the action
                        },
                    },
                    {
                        timeUsage = 5000,
                        targetIcon = "fa-solid fa-glass-water-droplet",
                        type = 'sink_drink',
                        waterUsage = 300,
                        billType = 'water',
                        coords = {
                            particles = vec4(-128.208252, -628.070190, 168.869019, 10.599448),
                            player = vec4(-128.087555, -628.703064, 167.820557, 9.146004),
                        },
                    },
                }
            },
            {
                target = vec4(-132.770981, -627.720825, 169.261459, 10.937135), -- Position and rotation of the interactable target box
                targetSize = vector3(2.0, 1.1, 3.3),                            -- Size of the target interaction box
                options = {
                    {
                        timeUsage = 10000,                                                      -- Time in milliseconds to perform the action
                        targetIcon = "fa-solid fa-shower",                                      -- FontAwesome icon for UI
                        type = 'shower',                                                        -- Used to determine the type of interaction
                        waterUsage = 120000,                                                    -- Water usage in milliliters
                        billType = 'water',                                                     -- Type of utility to bill
                        coords = {
                            particles = vec4(-132.730484, -628.125061, 170.148148, 101.383339), -- Particle spawn position
                            player = vec4(-132.849182, -628.097961, 167.807968, 187.832413),    -- Where the player stands during the action
                        },
                    },
                }
            },
        },
    },
    ['mpbusiness_int_placement_interior_v_mp_apt_h_01_milo_'] = {
        label = 'HL Apartment',
        tags = { 'apartment', 'furnished' },
        rooms = 1,
        doors = { x = -1456.481445, y = -534.495300, z = 74.044525, heading = 42.026489 },
        images = {
            'ipl/v_mp_apt_h_01_milo/v_mp_apt_h_01_milo-1.png',
            'ipl/v_mp_apt_h_01_milo/v_mp_apt_h_01_milo-2.png',
            'ipl/v_mp_apt_h_01_milo/v_mp_apt_h_01_milo-3.png',
        },
        settings = {
            Themes = {},
            options = {
                Strip = { A = true, B = true, C = true },
                Booze = { A = true, B = true, C = true },
                Smoke = { A = true, B = true, C = true },
            },
            GetInteriorExport = 'GetHLApartment1Object',
        },
    },

}

addIPLS(ipls)
