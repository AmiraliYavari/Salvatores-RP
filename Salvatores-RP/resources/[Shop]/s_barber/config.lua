Config = {}
Config.DistanceView = 8
Config.DistanceAccess = 1.1

Config.AnimDict = "misshair_shop@barbers"
Config.Anim = "keeper_idle_b"

Config.CanMakeup = true -- if you want a player can buy makeup's set true
Config.CanOthers = false -- if you want a player can buy chest_hair's, set true 


Config.TextUI_Enabled = false

Config.TextUI_Open = function(msg)
    exports["interact"]:Open("E", msg)
end

Config.TextUI_Close = function()
    exports["interact"]:Close()
end

Config.Blip = {
    ["Sprite"] = 71,
    ["Scale"] = 0.6,
    ["Color"] = 3,
    ["Display"] = 4
}

Config.Prices = {
    ["hair"] = 50,
    ["beard"] = 25,
    ["eye"] = 1500,
    ["makeup"] = 100,
}

Config.CustomNames = {
}

Config.Barbers = {
    {
        business = false,
        barber = "s_f_m_fembarber",
        position = vector3(136.66, -1708.4, 28.29),
        barberSpawnPos = vector4(141.45, -1705.82, 28.29, 141.47),
        takeSitMarker = {
            FreeColor = {255, 9, 106, 125},
            BusyColor = {128, 0, 31, 110},
        },
        Chairs = {
            [1] = {
                position = vector3(136.8, -1709.88, 28.3),
                barberPos = vector4(137.68, -1709.84, 28.3, 224.61),
                chair_coord = vector4(137.77, -1710.67, 28.71, 229.93),
                busy = false,
            },
            [2] = {
                position = vector3(137.79, -1708.71, 28.3),
                barberPos = vector4(138.59, -1708.64, 28.3, 230.57),
                chair_coord = vector4(138.72, -1709.58, 28.64, 232.26),
                busy = false,
            },
            [3] = {
                position = vector3(138.7, -1707.5, 28.3),
                barberPos = vector4(139.35, -1707.5, 28.3, 223.69),
                chair_coord = vector4(139.66, -1708.47, 28.64, 222.14),
                busy = false,
            },
        }
    },
    {
        business = false,
        barber = "s_f_m_fembarber",
        position = vector3(-1282.39, -1117.32, 5.99),
        barberSpawnPos = vector4(-1278.26, -1119.28, 5.99, 84.21),
        takeSitMarker = {
            FreeColor = {255, 9, 106, 125},
            BusyColor = {128, 0, 31, 110},
        },
        Chairs = {
            [1] = {
                position = vector3(-1284.23, -1118.27, 6.0),
                barberPos = vector4(-1283.68, -1118.88, 6.0, 173.31),
                chair_coord = vector4(-1284.29, -1119.58, 6.32, 189.06),
                busy = false,
            },
            [2] = {
                position = vector3(-1282.81, -1118.26, 6.0),
                barberPos = vector4(-1282.18, -1119.05, 6.0, 168.95),
                chair_coord = vector4(-1282.83, -1119.58, 6.3, 182.93),
                busy = false,
            },
            [3] = {
                position = vector3(-1281.26, -1118.21, 6.0),
                barberPos = vector4(-1280.64, -1118.99, 6.0, 173.96),
                chair_coord = vector4(-1281.32, -1119.56, 6.34, 180.99),
                busy = false,
            },
        }
    },
    {
        business = false,
        barber = "s_f_m_fembarber",
        position = vector3(1213.42, -472.78, 65.21),
        barberSpawnPos = vector4(1216.58, -476.0, 65.21, 73.17),
        takeSitMarker = {
            FreeColor = {255, 9, 106, 125},
            BusyColor = {128, 0, 31, 110},
        },
        Chairs = {
            [1] = {
                position = vector3(1210.66, -473.39, 65.22),
                barberPos = vector4(1211.07, -474.24, 65.22, 161.51),
                chair_coord = vector4(1210.33, -474.67, 65.53, 163.11),
                busy = false,
            },
            [2] = {
                position = vector3(1212.04, -473.8, 65.22),
                barberPos = vector4(1212.56, -474.56, 65.22, 157.56),
                chair_coord = vector4(1211.72, -475.02, 65.55, 166.5),
                busy = false,
            },
            [3] = {
                position = vector3(1213.64, -474.13, 65.22),
                barberPos = vector4(1213.97, -475.06, 65.22, 162.07),
                chair_coord = vector4(1213.18, -475.36, 65.63, 160.01),
                busy = false,
            },
        }
    },
    { 
        business = false,
        barber = "s_f_m_fembarber",
        position = vector3(-277.79, 6227.79, 30.7),
        barberSpawnPos = vector4(-276.25, 6223.28, 30.7, 44.09),
        takeSitMarker = {
            FreeColor = {255, 9, 106, 125},
            BusyColor = {128, 0, 31, 110},
        },
        Chairs = {
            [1] = {
                position = vector3(-280.02, 6228.49, 30.71),
                barberPos = vector4(-280.08, 6227.54, 30.71, 130.38),
                chair_coord = vector4(-280.99, 6227.58, 31.02, 133.88),
                busy = false,
            },
            [2] = {
                position = vector3(-278.98, 6227.4, 30.71),
                barberPos = vector4(-279.01, 6226.51, 30.71, 134.92),
                chair_coord = vector4(-279.91, 6226.51, 31.01, 137.31),
                busy = false,
            },
            [3] = {
                position = vector3(-277.87, 6226.38, 30.71),
                barberPos = vector4(-277.97, 6225.36, 30.71, 128.69),
                chair_coord = vector4(-278.88, 6225.48, 31.01, 131.52),
                busy = false,
            },
        }
    },
    {
        business = false,
        barber = "s_f_m_fembarber",
        position = vector3(1931.31, 3730.76, 31.84),
        barberSpawnPos = vector4(1930.96, 3735.47, 31.84, 206.07),
        takeSitMarker = {
            FreeColor = {255, 9, 106, 125},
            BusyColor = {128, 0, 31, 110},
        },
        Chairs = {
            [1] = {
                position = vector3(1933.38, 3729.52, 31.85),
                barberPos = vector4(1933.68, 3730.4, 31.85, 290.18),
                chair_coord = vector4(1934.5, 3730.15, 32.17, 300.59),
                busy = false,
            },
            [2] = {
                position = vector3(1932.58, 3730.84, 31.85),
                barberPos = vector4(1932.93, 3731.7, 31.85, 286.74),
                chair_coord = vector4(1933.72, 3731.43, 32.21, 302.9),
                busy = false,
            },
            [3] = {
                position = vector3(1931.87, 3732.11, 31.85),
                barberPos = vector4(1932.19, 3733.02, 31.85, 287.76),
                chair_coord = vector4(1933.02, 3732.7, 32.17, 295.57),
                busy = false,
            },
        }
    },
        { 
        business = false,
        barber = "s_f_m_fembarber",
        position = vector3(-32.960236, -152.335724, 57.076492),
        barberSpawnPos = vector4(-36.339165, -156.043503, 57.076542, 335.56),
        takeSitMarker = {
            FreeColor = {255, 9, 106, 125},
            BusyColor = {128, 0, 31, 110},
        },
        Chairs = {
            [1] = {
                position = vector3(-33.448971, -150.634033, 56.086510),
                barberPos = vector4(-33.618042, -151.232513, 56.086510, 39.36),
                chair_coord = vector4(-34.692558, -150.158264, 56.386112, 71.39),
                busy = false,
            },
            
            [2] = {
                position = vector3(-34.002277, -152.046219, 56.086491),
                barberPos = vector4(-34.318806, -152.547012, 56.016502, 36.26),
                chair_coord = vector4(-35.149036, -151.597290, 56.386112, 66.26),
                busy = false,
            },
            [3] = {
                position = vector3(-34.512344, -153.460968, 56.086510),
                barberPos = vector4(-34.843464, -153.888794, 56.086506, 34.03),
                chair_coord = vector4(-35.723598, -152.925659, 56.386112, 68.28),
                busy = false,
            },
        }
    },
    {
        business = false,
        -- ownerJob = "barber1",
        barber = "s_m_m_hairdress_01",
        position = vector3(-814.58, -184.39, 36.57),
        barberSpawnPos = vector4(-808.27, -179.79, 36.57, 124.26),
        takeSitMarker = {
            FreeColor = {255, 9, 106, 125},
            BusyColor = {128, 0, 31, 110},
        },
        Chairs = {
            [1] = {
                position = vector3(-817.68, -184.44, 36.57),
                barberPos = vector4(-818.15, -184.76, 36.57, 344.45),
                chair_coord = vector4(-818.21, -183.57, 36.8, 27.48),
                busy = false,
            },
            [2] = {
                position = vector3(-815.9, -183.45, 36.57),
                barberPos = vector4(-816.43, -183.68, 36.57, 351.06),
                chair_coord = vector4(-816.46, -182.55, 36.8, 27.48),
                busy = false,
            },
            [3] = {
                position = vector3(-814.16, -182.53, 36.57),
                barberPos = vector4(-814.65, -182.68, 36.57, 355.75),
                chair_coord = vector4(-814.69, -181.53, 36.8, 33.27),
                busy = false,
            },
            [4] = {
                position = vector3(-812.44, -181.54, 36.57),
                barberPos = vector4(-813.22, -181.52, 36.57, 25.87),
                chair_coord = vector4(-812.97, -180.6, 36.85, 33.07),
                busy = false,
            },
        }
    },
}

Config.Lang = "EN"
Config.Translate = {
    ["EN"] = {
        ["barber_blip"] = "Barber Shop",
        ["take_a_sit"] = "Press ~INPUT_CONTEXT~ Take a sit", -- if textui is disabled then you will use ESX.ShowHelpNotification, set this:      "Press ~INPUT_CONTEXT~ to take a sit"
        ["open_barber"] = "Take care of the customer", -- if textui is disabled then you will use ESX.ShowHelpNotification, set this:      "Press ~INPUT_CONTEXT~ to open menu"
        ["get_up"] = "Press ~INPUT_VEH_DUCK~ to get up",
        ["paid"] = "You paid %s$ for a service.",
        ["nomoney"] = "Poul Kafi Nadari",
    },
}