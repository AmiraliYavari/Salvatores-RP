Config = {}
Config.Framework = 'esx'                -- esx, oldesx, qb, oldqb or autodetect
Config.InteractionHandler = 'ox_target' -- drawtext, ox_target, qb_target, qb_textui, esx_textui, codem_textui

Config.Rent = {
    {
        coords = vector4(-245.170929, -992.914551, 29.289024, 250.808105),
        pedModel = 's_m_m_autoshop_01',
        returnVehArea = {
            marker = {
                color = { 255, 0, 0 },
                type = 24,
                size = 2.0
            },
            coords = vector3(-252.516388, -1006.234680, 29.002144)
        },
        spawncoords = {
            vector4(-258.100128, -996.046997, 29.822069, 248.309540),
            vector4(-271.132660, -991.834229, 30.984667, 248.414352),
            vector4(-292.592865, -983.719299, 31.080622, 245.768250),
        }
    },
    {
        coords = vec4(1852.103027, 2582.235107, 45.672058, 276.518921),
        pedModel = 's_m_m_autoshop_01',
        returnVehArea = {
            marker = {
                color = { 255, 0, 0 },
                type = 24,
                size = 2.0
            },
            coords = vec3(1862.385376, 2575.043701, 45.672058)
        },
        spawncoords = {
            vec4(1855.483765, 2578.779541, 45.185970, 268.646637),
            vec4(1855.555298, 2575.099609, 45.185940, 268.242859),
            vec4(1855.406982, 2571.313721, 45.185951, 269.229248),
        }
    },
}
Config.Blip = {
    name   = 'Car Rental',
    show   = true, -- if you want to disable the blip, set this to false
    sprite = 67,
    color  = 42,
    scale  = 0.5,
}

Config.Categories = {
    {
        name = 'sedan',
        label = 'SEDAN',
        icon = 'sedan.svg',
    },
    {
        name = 'muscle',
        label = 'MUSCLE',
        icon = 'muscle.svg',
    },
    {
        name = 'suv',
        label = 'SUV',
        icon = 'suv.svg',
    },
    {
        name = 'sport',
        label = 'SPORT',
        icon = 'sport.svg',
    },
    {
        name = 'classic',
        label = 'CLASSIC',
        icon = 'classic.svg',
    },

}
Config.Vehicles = {
    ["sedan"] = {
        {
            name = 'revolter',
            label = 'Revolter',
            image = 'Revolter.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["1"] = {
                    label = '1m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'asea',
            label = 'Asea',
            image = 'Asea.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'fugitive',
            label = 'Fugitive',
            image = 'Fugitive.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'intruder',
            label = 'Intruder',
            image = 'Intruder.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
    },
    ["muscle"] = {
        {
            name = 'chino',
            label = 'Chino',
            image = 'Chino.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'gauntlet',
            label = 'Gauntlet',
            image = 'Gauntlet.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'imperator',
            label = 'Imperator',
            image = 'Imperator.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
    },
    ["suv"] = {
        {
            name = 'baller2',
            label = 'Baller2',
            image = 'Baller2.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'seminole',
            label = 'Seminole',
            image = 'Seminole.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'gresley',
            label = 'Gresley',
            image = 'Gresley.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
    },
    ["sport"] = {
        {
            name = 'banshee',
            label = 'Banshee',
            image = 'Banshee.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'futo',
            label = 'Futo',
            image = 'Futo.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'coquette',
            label = 'Coquette',
            image = 'Coquette.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },

    },
    ["classic"] = {
        {
            name = 'dynasty',
            label = 'Dynasty',
            image = 'Dynasty.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'gt500',
            label = 'GT500',
            image = 'Gt500.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'nebula',
            label = 'Nebula',
            image = 'Nebula.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
    },
    ["motorcycle"] = {
        {
            name = 'esskey',
            label = 'Esskey',
            image = 'Esskey.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'double',
            label = 'Double',
            image = 'Double.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
        {
            name = 'avarus',
            label = 'Avarus',
            image = 'Avarus.png',
            speed = 5,
            handling = 3,
            acceleration = 4,
            deposit = 30,
            price = {
                ["10"] = {
                    label = '10m',
                    cash = 10,
                    bank = 20,
                    selected = true,
                },
                ["20"] = {
                    label = '20m',
                    cash = 30,
                    bank = 50,
                    selected = false,
                },
                ["30"] = {
                    label = '30m',
                    cash = 40,
                    bank = 60,
                    selected = false,
                },
                ["60"] = {
                    label = '60m',
                    cash = 70,
                    bank = 90,
                    selected = false,
                },
            }
        },
    },
}

Config.Notify = function(message)
    if Config.Framework == 'esx' or Config.Framework == 'oldesx' then
        TriggerEvent("esx:showNotification", message)
    else
        TriggerEvent('QBCore:Notify', message, "info", 1500)
    end
end

Config.Vehiclekey = true                   -- Do NOT Touch if you have any car lock system
Config.VehicleKeySystem = "qs-vehiclekeys" -- cd_garage / qs-vehiclekeys / wasabi-carlock / qb-vehiclekeys
Config.VehicleRemovekey = true             -- Do NOT Touch if you have any car lock system
function GiveVehicleKeys(plate, vehicle)
    if Config.Vehiclekey then
        TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)), GetVehicleNumberPlateText(vehicle))
    end
end
