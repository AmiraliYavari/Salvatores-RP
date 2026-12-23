Config = {}

-- We also recommend vms_charcreator, it fits perfectly with the style!

-- Trigger event to open Clothe Store:
-- From Client Side | TriggerEvent("vms_clothestore:open", 1) -- 1 = ID of clothe store from Config.Stores
-- From Server Side | TriggerClientEvent("vms_clothestore:open", source, 1) -- 1 = ID of clothe store from Config.Stores

-- ['helmet_1'] = {46, 100000},
-- ['mask_1'] = {},
-- ['tshirt_1'] = {10, 15, 16, 17, 18, 19, 20},
-- ['torso_1'] = {},
-- ['arms'] = {},
-- ['decals_1'] = {},
-- ['bproof_1'] = {},
-- ['pants_1'] = {},
-- ['shoes_1'] = {},
-- ['chain_1'] = {},
-- ['glasses_1'] = {},
-- ['watches_1'] = {},
-- ['bracelets_1'] = {},
-- ['ears_1'] = {},
-- ['bags_1'] = {},

-- Client export to open Wardrobe is:
-- exports['s_clothestore']:OpenWardrobe()

-- Client export to open Manage Clothes is:
-- exports['s_clothestore']:OpenManage()

local function BlockSet(data)
    local set = {}
    for _, v in ipairs(data) do
        if type(v) == "table" then
            local a, b = v[1], v[2]
            for i = a, b do
                table.insert(set, i)
            end
        else
            table.insert(set, v)
        end
    end
    return set
end

local M_BlockClothes = {
    ['tshirt_1'] = BlockSet({
        58, 122, 129, 130, { 153, 155 }, { 307, 352 },
    }),
    ['torso_1'] = BlockSet({
        { 1209, 1257 }
    }),
    ['decals_1'] = BlockSet({
        { 273, 308 }
    }),
    ['helmet_1'] = BlockSet({
        46, { 112, 119 }, { 122, 126 }, 205, { 252, 257 }
    }),
    ['bproof_1'] = BlockSet({
        { 53, 55 }, { 148, 224 },
    }),
    ['shoes_1'] = BlockSet({
        302, 303
    }),
    ['chain_1'] = BlockSet({
        { 125, 128 }, { 371, 430 }
    }),
    ['bags_1'] = BlockSet({
        { 170, 186 }
    }),
    ['pants_1'] = BlockSet({
        { 534, 542 }
    }),
}

Config.Core = "ESX"
Config.CoreExport = function()
    return exports['essentialmode']:getSharedObject()
end

Config.Hud = {
    Enable = function()
        TriggerEvent('s_hud:show/hide', 'show')
        DisplayRadar(true)
        ClotheOpen = false
    end,
    Disable = function()
        TriggerEvent('s_hud:show/hide', 'hide')
        DisplayRadar(false)
        ClotheOpen = true
        HidePlayers()
    end
}

-- @ Config.SkinManager - ESX: "esx_skin"
Config.SkinManager = "esx_skin"

-- @UseQSInventory - if you use qs-inventory and clothing options
Config.UseQSInventory = false
Config.QSInventoryName = 'qs-inventory'

-- @ Config.ChangeClothes - Menu for choosing whether to buy new clothes or change into your clothes
Config.ChangeClothes = true

-- @ Config.SaveClothesMenu - Clothes saving
Config.SaveClothesMenu = true

-- @ Config.Menu for ESX: "esx_menu_default"
Config.Menu = "esx_menu_default"
Config.ESXMenuDefault_Align = 'left' -- works only for esx_menu_default

Config.SoundsEffects = false          -- if you want to sound effects by clicks set true
Config.BlurBehindPlayer = true       -- to see it you need to have PostFX upper Very High or Ultra

Config.EnableHandsUpButtonUI = true  -- Is there to be a button to raise hands on the UI
Config.HandsUpKey = 'x'              -- Key JS (key.code) - https://www.toptal.com/developers/keycode
Config.HandsUpAnimation = { 'missminuteman_1ig_2', 'handsup_enter', 50 }

Config.ClothingPedAnimation = { "anim@heists@heist_corona@team_idles@male_a", "idle" } -- animation of the player during character creation

Config.DefaultCamDistance = 0.95                                                       -- camera distance from player location (during character creation)
Config.MaxDistance = 30


Config.CameraHeight = {
    ['masks'] = { z_height = 0.65, fov = 30.0 },
    ['hats'] = { z_height = 0.65, fov = 30.0 },
    ['torsos'] = { z_height = 0.15, fov = 75.0 },
    ['bproofs'] = { z_height = 0.15, fov = 75.0 },
    ['pants'] = { z_height = -0.3, fov = 75.0 },
    ['shoes'] = { z_height = -0.6, fov = 75.0 },
    ['chains'] = { z_height = 0.25, fov = 75.0 },
    ['glasses'] = { z_height = 0.65, fov = 30.0 },
    ['watches'] = { z_height = -0.025, fov = 75.0 },
    ['ears'] = { z_height = 0.65, fov = 30.0 },
    ['bags'] = { z_height = 0.15, fov = 75.0 },
}

Config.Translate = {
    ['blip.clothesstore'] = 'Clothing Store',
    ['blip.maskstore'] = 'Mask Shop',

    ['you_paid'] = 'You Paid %s$ For Clothes',
    ['saved_clothes'] = 'Shoma Yek Lebas Ba Esm %s Zakhire Kardid',
    ['removed_clothes'] = 'Yek Lebaz Az Komod Vardashti',
    ['enought_money'] = 'Poul Kafi Nadari',

    ['select_option'] = { name = 'Clothing Store', icon = 'fas fa-check-double' },
    ['manage_header'] = { name = 'Manage Lebas', icon = 'fas fa-tshirt' },
    ['wardrobe_header'] = { name = 'Komod Lebas', icon = 'fas fa-tshirt' },

    ['open_wardrobe'] = { name = 'Komod Lebas', icon = 'fas fa-shirt' },
    ['open_manage'] = { name = 'Manage Lebas', icon = 'fas fa-shirt' },
    ['open_store'] = { name = 'Clothing Store', icon = 'fas fa-bag-shopping' },

    ['menu:header'] = { name = 'Mikhay In Lebas Zakhire Koni ?', icon = 'fas fa-check-double' },
    ['menu:yes'] = { name = 'Yes', icon = 'fas fa-check-circle' },
    ['menu:no'] = { name = 'No', icon = 'fas fa-window-close' },

    ['title_remove'] = { name = 'Mikhay Lebas %s Ra Delete Koni ?', icon = 'fas fa-shirt' },
    ['remove_yes'] = { name = 'Yes', icon = 'fas fa-check' },
    ['remove_no'] = { name = 'No', icon = 'fas fa-xmark' },

    ['esx_menu_default:header'] = 'Name Lebas Ra Vared Konid ?',
}

Config.Stores = {
    [1] = {
        coords = vector4(-1336.6649169922, -1277.701171875, 4.8739085197449 - 0.99, 89.680641174316),
        ped = 'a_m_y_indian_01',
        type = "shop",
        price = 250,
        blip = {
            sprite = 362,
            display = 4,
            scale = 0.6,
            color = 5,
            name = Config.Translate['blip.maskstore'],
        },
        categories = {
            ['masks'] = true,
            ['hats'] = false,
            ['torsos'] = false,
            ['bproofs'] = false,
            ['pants'] = false,
            ['shoes'] = false,
            ['chains'] = false,
            ['glasses'] = false,
            ['watches'] = false,
            ['ears'] = false,
            ['bags'] = false,
        },
        -- @blockedClothes:
        --  For the clothing blockage to work correctly in the table, there must be at least two values. Only one value, for example {10}, cannot exist.
        --  To block only one value, you need to set the second value as a number that does not exist, for example {10, 100000}.
        blockedClothes = {
            ['male'] = {
            },
            ['female'] = {
            },
        }
    },

    [2] = {
        coords = vector4(-163.19187927246, -310.87667236328, 39.739967346191 - 0.99, 340.70),
        ped = 'a_m_y_business_03',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [3] = {
        coords = vector4(69.818932, -1400.332397, 29.383362 - 0.99, 315.16),
        ped = 's_m_m_lifeinvad_01',
        type = "shop",
        price = 150,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [4] = {
        coords = vector4(430.872711, -799.043762, 29.498720 - 0.99, 139.33),
        ped = 's_m_m_lifeinvad_01',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [5] = {
        coords = vector4(123.5231552124, -228.53494262695, 54.55782699585 - 0.99, 343.65396118164),
        ped = 'csb_ramp_hipster',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [6] = {
        coords = vector4(-716.01928710938, -147.84616088867, 37.415126800537 - 0.99, 203.34492492676),
        ped = 'a_m_y_business_03',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [7] = {
        coords = vector4(-1188.6520996094, -765.41796875, 17.319849014282 - 0.99, 122.6291809082),
        ped = 'csb_ramp_hipster',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [8] = {
        coords = vector4(-3173.1171875, 1039.2159423828, 20.863206863403 - 0.99, 335.92993164063),
        ped = 'csb_ramp_hipster',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [9] = {
        coords = vector4(614.36950683594, 2767.9543457031, 42.088138580322 - 0.99, 184.52507019043),
        ped = 'csb_ramp_hipster',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [10] = {
        coords = vector4(-1110.440552, 2709.674561, 19.115444 - 0.99, 263.65),
        ped = 's_m_m_lifeinvad_01',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [11] = {
        coords = vector4(1189.526855, 2715.464355, 38.230175 - 0.99, 224.96),
        ped = 's_m_m_lifeinvad_01',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [12] = {
        coords = vector4(1698.284668, 4830.690918, 42.070679 - 0.99, 147.47),
        ped = 's_m_m_lifeinvad_01',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [13] = {
        coords = vector4(13.760289, 6513.418945, 31.885427 - 0.99, 83.51),
        ped = 's_m_m_lifeinvad_01',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['hats'] = true,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    [14] = {
        coords = vector4(-831.287048, -1072.553345, 11.335697 - 0.99, 251.25),
        ped = 's_m_m_lifeinvad_01',
        type = "shop",
        price = 250,
        blip = {
            sprite = 73,
            display = 4,
            scale = 0.6,
            color = 47,
            name = Config.Translate['blip.clothesstore'],
        },
        categories = {
            ['masks'] = false,
            ['torsos'] = true,
            ['bproofs'] = true,
            ['pants'] = true,
            ['shoes'] = true,
            ['chains'] = true,
            ['glasses'] = true,
            ['watches'] = true,
            ['ears'] = true,
            ['bags'] = true,
            ['hats'] = true,
        },
        blockedClothes = {
            ['male'] = M_BlockClothes,
            ['female'] = {
            },
        }
    },
    -- [15] = {
    --     coords = vector4(-726.543701, -380.675415, 34.828316 - 0.99, 256.35),
    --     ped = 'a_m_y_business_03',
    --     type = "shop",
    --     price = 2500,
    --     blip = {
    --         sprite = 73,
    --         display = 4,
    --         scale = 0.6,
    --         color = 46,
    --         name = 'Clothing Store Vip',
    --     },
    --     categories = {
    --         ['masks'] = true,
    --         ['hats'] = true,
    --         ['torsos'] = true,
    --         ['bproofs'] = true,
    --         ['pants'] = true,
    --         ['shoes'] = true,
    --         ['chains'] = true,
    --         ['glasses'] = true,
    --         ['watches'] = true,
    --         ['ears'] = true,
    --         ['bags'] = true,
    --     },
    --     blockedClothes = {
    --         ['male'] = {
    --         },
    --         ['female'] = {
    --         },
    --     }
    -- },
}
