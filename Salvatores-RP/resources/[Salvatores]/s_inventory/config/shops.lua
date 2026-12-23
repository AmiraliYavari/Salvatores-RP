local ItemsOrgan = {
    ["1"] = { name = "pistol_ammo", price = 75, grade = 1 },
    ["2"] = { name = "rifle_ammo", price = 200, grade = 1 },
    ["3"] = { name = "smg_ammo", price = 180, grade = 1 },
    ["4"] = { name = "shotgun_ammo", price = 220, grade = 1 },
    ["5"] = { name = "suppressor_attachment", price = 2500, grade = 1 },
    ["6"] = { name = "flashlight_attachment", price = 800, grade = 1 },
    ["7"] = { name = "clip_attachment", price = 1800, grade = 1 },
    ["8"] = { name = "drum_attachment", price = 4000, grade = 1 },
    ["9"] = { name = "smallscope_attachment", price = 2200, grade = 1 },
    ["10"] = { name = "grip_attachment", price = 1600, grade = 1 },
    ["11"] = { name = "handcuff", price = 500, grade = 1 },
    ["12"] = { name = "handcuffkey", price = 500, grade = 1 },
    -- Weapon
    ["13"] = { name = "weapon_carbinerifle", price = 3000, grade = 1 },
    ["14"] = { name = "weapon_combatpdw", price = 3000, grade = 1 },
    ["15"] = { name = "weapon_combatpistol", price = 1800, grade = 1 },
    ["16"] = { name = "weapon_heavypistol", price = 2500, grade = 1 },
    ["17"] = { name = "weapon_stungun", price = 1000, grade = 1 },
    ["18"] = { name = "weapon_specialcarbine", price = 4000, grade = 1 },
    ["19"] = { name = "weapon_smg_mk2", price = 4000, grade = 1 },
    ["20"] = { name = "weapon_specialcarbine_mk2", price = 5000, grade = 1 },
    ["21"] = { name = "radio", price = 2500, grade = 1 },
}

local ShopDigital = {
    ["1"] = { name = "phone", price = 2000 },
    ["2"] = { name = "tablet", price = 10000 },
    ["3"] = { name = "radio", price = 2500 },
    ["4"] = { name = "chargingcable", price = 1500 },
    ["5"] = { name = "boombox", price = 10000000 },
}

local MedicalShop = {
    ["1"] = { name = "medikit", price = 10, grade = 1 },
    ["2"] = { name = "bandage", price = 5, grade = 1 },
}

local MechanicShop = {
    ["1"] = { name = "repairkit", price = 50, grade = 1 },
    ["2"] = { name = "car_engine", price = 100000, grade = 1 },
}

local Alcohol = {
    ["1"] = { name = "sojo", price = 4000, grade = 1 },
    ["2"] = { name = "whiskey", price = 3000, grade = 1 },
    ["3"] = { name = "beer", price = 2000, grade = 1 },
    ["4"] = { name = "champagne", price = 1000, grade = 1 },
}

Config.Shops = {
    ["alcoholshop"] = {
        label = "Alcohol Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["bahamas"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
            },
            ["bmachine"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
            },
            ["casino"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
            },
            ["catcafe"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
            },
            ["hookah"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
            },
            ["lost"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
            },
            ["oclub"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
            },
            ["tequilala"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
            },
            ["vanilla"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
            },
        },
        items = Alcohol,
        coords = vec3(5131.72, -4619.17, 2.10)
    },
    ["digitalmarket1"] = {
        label = "Digital Den",
        job = 'all',
        items = ShopDigital,
        coords = vec3(-1531.616455, -401.644745, 35.453838),
        Blip = {
            enable = true, -- show blip = true  -- hide blip false
            id = 521,
            scale = 0.5,
            color = 27,
        },
    },
    ["digitalmarket2"] = {
        label = "Digital Den",
        job = 'all',
        items = ShopDigital,
        coords = vec3(-665.385864, -879.498840, 24.472294),
        Blip = {
            enable = true, -- show blip = true  -- hide blip false
            id = 521,
            scale = 0.5,
            color = 27,
        },
    },
    ["digitalmarket3"] = {
        label = "Digital Den",
        job = 'all',
        items = ShopDigital,
        coords = vec3(156.171890, 247.045654, 106.879570),
        Blip = {
            enable = true, -- show blip = true  -- hide blip false
            id = 521,
            scale = 0.5,
            color = 27,
        },
    },
    ["digitalmarket4"] = {
        label = "Digital Den",
        job = 'all',
        items = ShopDigital,
        coords = vec3(236.730438, -1485.560913, 29.152580),
        Blip = {
            enable = true, -- show blip = true  -- hide blip false
            id = 521,
            scale = 0.5,
            color = 27,
        },
    },
    ["digitalmarket5"] = {
        label = "Digital Den",
        job = 'all',
        items = ShopDigital,
        coords = vec3(383.987427, -825.543579, 29.167885),
        Blip = {
            enable = true, -- show blip = true  -- hide blip false
            id = 521,
            scale = 0.5,
            color = 27,
        },
    },
    ["fbishop"] = {
        label = "FBI Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["fbi"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = {
            ["1"] = { name = "pistol_ammo", price = 25, grade = 1 },
            ["2"] = { name = "rifle_ammo", price = 100, grade = 1 },
            ["3"] = { name = "smg_ammo", price = 60, grade = 1 },
            ["4"] = { name = "shotgun_ammo", price = 200, grade = 1 },
            ["5"] = { name = "suppressor_attachment", price = 500, grade = 1 },
            ["6"] = { name = "flashlight_attachment", price = 700, grade = 1 },
            ["7"] = { name = "clip_attachment", price = 500, grade = 1 },
            ["8"] = { name = "drum_attachment", price = 1000, grade = 1 },
            ["9"] = { name = "smallscope_attachment", price = 1000, grade = 1 },
            ["10"] = { name = "grip_attachment", price = 500, grade = 1 },
            ["11"] = { name = "handcuff", price = 250, grade = 1 },
            ["12"] = { name = "handcuffkey", price = 250, grade = 1 },
            -- Weapon
            ["13"] = { name = "weapon_carbinerifle", price = 1500, grade = 1 },
            ["14"] = { name = "weapon_combatpdw", price = 1500, grade = 1 },
            ["15"] = { name = "weapon_combatpistol", price = 900, grade = 1 },
            ["16"] = { name = "weapon_heavypistol", price = 1250, grade = 1 },
            ["17"] = { name = "weapon_stungun", price = 500, grade = 1 },
            ["18"] = { name = "weapon_specialcarbine", price = 2000, grade = 1 },
            ["19"] = { name = "weapon_smg_mk2", price = 2000, grade = 1 },
            ["20"] = { name = "weapon_specialcarbine_mk2", price = 2500, grade = 1 },
        },
        coords = vec3(2539.924561, -335.264313, 94.136200)
    },
    ["medicshop"] = {
        label = "Medical Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["ambulance"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = MedicalShop,
        coords = vec3(-1030.956299, -441.932159, 39.894489)
    },
    ["medicshop2"] = {
        label = "Medical Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["ambulance"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = MedicalShop,
        coords = vec3(1771.996826, 3664.974854, 36.786404)
    },
    ["medicshop3"] = {
        label = "Medical Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["ambulance"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = MedicalShop,
        coords = vec3(-254.814606, 6326.771973, 32.581238)
    },
    ["mechanicshop"] = {
        label = "Mechanic Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["mechanic"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = MechanicShop,
        coords = vec3(816.657959, -956.862976, 22.112314)
    },
    ["mechanicshop2"] = {
        label = "Mechanic Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["mechanic"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = MechanicShop,
        coords = vec3(1223.031128, 2732.215332, 37.759666)
    },
	["cerberusshop"] = {
		label = "Cerberus Shop",
		Blip = {
			enable = false, -- show blip = true  -- hide blip false
			id = 1,
			scale = 0.5,
			color = 5,
		},
		job = {
			["cerberus"] = {
	            [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
			}
		},
		items = {
			["1"] = { name = "tablet", price = 2000 },
		},
		coords = vec3(-139.652145, -611.344360, 41.457222)
	},
    ["policeshop"] = {
        label = "Police Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["police"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = ItemsOrgan,
        coords = vec3(459.957825, -978.731506, 30.578861)
    },
    ["policeshop2"] = {
        label = "Police Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["police"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = ItemsOrgan,
        coords = vec3(-1092.114136, -838.544373, 3.828994)
    },
    ["sheriffshop"] = {
        label = "Sheriff Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["sheriff"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = ItemsOrgan,
        coords = vec3(1835.964966, 3685.374512, 39.062576)
    },
    ["mtshop"] = {
        label = "Metropolitan Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["mt"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = ItemsOrgan,
        coords = vec3(603.473511, 2.144414, 88.051437)
    },
    ["armyshop"] = {
        label = "Army Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["army"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = ItemsOrgan,
        coords = vec3(-2349.907959, 3268.440674, 32.759407)
    },
    ["dojshop"] = {
        label = "Justice Shop",
        Blip = {
            enable = false, -- show blip = true  -- hide blip false
            id = 1,
            scale = 0.5,
            color = 5,
        },
        job = {
            ["justice"] = {
                [1] = true,
                [2] = true,
                [3] = true,
                [4] = true,
                [5] = true,
                [6] = true,
                [7] = true,
                [8] = true,
                [9] = true,
                [10] = true,
                [11] = true,
                [12] = true,
                [13] = true,
                [16] = true,
            }
        },
        items = {
            ["1"] = { name = "pistol_ammo", price = 75, grade = 1 },
            ["2"] = { name = "rifle_ammo", price = 200, grade = 1 },
            ["3"] = { name = "smg_ammo", price = 180, grade = 1 },
            ["4"] = { name = "shotgun_ammo", price = 220, grade = 1 },
            ["5"] = { name = "suppressor_attachment", price = 2500, grade = 1 },
            ["6"] = { name = "flashlight_attachment", price = 800, grade = 1 },
            ["7"] = { name = "clip_attachment", price = 1800, grade = 1 },
            ["8"] = { name = "drum_attachment", price = 4000, grade = 1 },
            ["9"] = { name = "smallscope_attachment", price = 2200, grade = 1 },
            ["10"] = { name = "grip_attachment", price = 1600, grade = 1 },
            ["11"] = { name = "handcuff", price = 500, grade = 1 },
            ["12"] = { name = "handcuffkey", price = 500, grade = 1 },
            ["13"] = { name = "id_card", price = 85, grade = 1 },
            -- Weapon
            ["14"] = { name = "weapon_stungun", price = 1000, grade = 1 },
            ["15"] = { name = "weapon_combatpistol", price = 3500, grade = 1 },
            ["16"] = { name = "weapon_smg", price = 4000, grade = 1 },
            ["17"] = { name = "weapon_carbinerifle", price = 5000, grade = 1 },
            ["18"] = { name = "weapon_specialcarbine", price = 8000, grade = 1 },
        },
        coords = vec3(-575.144043, -197.745850, 42.43733)
    }
    -- ["market"] = {
    --     label = "Market",
    --     job = 'all',
    --     items = ShopItems,
    --     coords = vector3(25.65, -1346.6, 29.5),
    --     Blip = {
    --         enable = true, -- show blip = true  -- hide blip false
    --         id = 52,
    --         scale = 0.5,
    --         color = 5,
    --     },
    -- },
}
