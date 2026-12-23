Config              = {}
Config.DrawDistance = 10
Config.Size         = { x = 0.6, y = 0.6, z = 0.6 }
Config.Color        = { r = 255, g = 0, b = 0 }
Config.Type         = 21
Config.Locale       = 'en'

Config.Zones        = {
    GunShop = {
        Legal = true,
        Items = {},
        Locations = {
            vector4(-662.1, -935.3, 21.8, 0.0),
            vector4(810.2, -2157.3, 29.6, 0.0),
            vector4(1693.4, 3759.5, 34.7, 0.0),
            vector4(-330.2, 6083.8, 31.4, 0.0),
            vector4(252.3, -50.0, 69.9, 0.0),
            vector4(22.0, -1107.2, 29.8, 0.0),
            vector4(2567.6, 294.3, 108.7, 0.0),
            vector4(-1117.5, 2698.6, 18.5, 0.0),
            vector4(842.4, -1033.4, 28.1, 0.0),
            vector4(-1306.2, -394.0, 36.6, 0.0)
        }
    },
}

Config.Locations    = {
    vector4(-662.1, -935.3, 21.8, 0.0),
    vector4(810.2, -2157.3, 29.6, 0.0),
    vector4(1693.4, 3759.5, 34.7, 0.0),
    vector4(-330.2, 6083.8, 31.4, 0.0),
    vector4(252.3, -50.0, 69.9, 0.0),
    vector4(22.0, -1107.2, 29.8, 0.0),
    vector4(2567.6, 294.3, 108.7, 0.0),
    vector4(-1117.5, 2698.6, 18.5, 0.0),
    vector4(842.4, -1033.4, 28.1, 0.0),
    vector4(-1306.2, -394.0, 36.6, 0.0)
}

Config.DefaultAmmo  = 250

Config.WeaponTints = {
    ["Normal"] = {
        [0] = {
            label = "Default/Black",
            price = 0,
            value = 0,
        },
        [1] = {
            label = "Green",
            price = 2500,
            value = 1,
        },
        [2] = {
            label = "Gold",
            price = 10000,
            value = 2,
        },
        [3] = {
            label = "Pink",
            price = 5000,
            value = 3,
        },
        [4] = {
            label = "Army",
            price = 4000,
            value = 4,
        },
        [5] = {
            label = "LSPD",
            price = 3000,
            value = 5,
        },
        [6] = {
            label = "Orange",
            price = 5000,
            value = 6,
        },
        [7] = {
            label = "Platinum",
            price = 3500,
            value = 7,
        },
    },
    ["MK2"] = {
        [0] = {
            label = "Classic Black",
            price = 0,
            value = 0,
        },
        [1] = {
            label = "Classic Gray",
            price = 2500,
        },
        [2] = {
            label = "Classic Two-Tone",
            price = 2500,
        },
        [3] = {
            label = "Classic White",
            price = 2500,
        },
        [4] = {
            label = "Classic Beige",
            price = 2500,
        },
        [5] = {
            label = "Classic Green",
            price = 2500,
        },
        [6] = {
            label = "Classic Blue",
            price = 2500,
        },
        [7] = {
            label = "Classic Earth",
            price = 2500,
        },
        [8] = {
            label = "Classic Brown & Black",
            price = 2500,
        },
        [9] = {
            label = "Red Contrast",
            price = 2500,
        },
        [10] = {
            label = "Blue Contrast",
            price = 2500,
        },

        [11] = {
            label = "Yellow Contrast",
            price = 2500,
        },
        [12] = {
            label = "Orange Contrast",
            price = 2500,
        },

        [13] = {
            label = "Bold Pink",
            price = 2500,
        },
        [14] = {
            label = "Bold Purple & Yellow",
            price = 2500,
        },
        [15] = {
            label = "Bold Orange",
            price = 2500,
        },
        [16] = {
            label = "Bold Green & Purple",
            price = 2500,
        },
        [17] = {
            label = "Bold Red Features",
            price = 2500,
        },

        [18] = {
            label = "Bold Green Features",
            price = 2500,
        },
        [19] = {
            label = "Bold Cyan Features",
            price = 2500,
        },
        [20] = {
            label = "Bold Yellow Features",
            price = 2500,
        },
        [21] = {
            label = "Bold Red & White",
            price = 2500,
        },
        [22] = {
            label = "Bold Blue & White",
            price = 2500,
        },
        [23] = {
            label = "Metallic Gold",
            price = 2500,
        },
        [24] = {
            label = "Metallic Platinum",
            price = 2500,
        },

        [25] = {
            label = "Metallic Gray & Lilac",
            price = 2500,
        },
        [26] = {
            label = "Metallic Purple & Lime",
            price = 2500,
        },
        [27] = {
            label = "Metallic Red",
            price = 2500,
        },
        [28] = {
            label = "Metallic Green",
            price = 2500,
        },
        [29] = {
            label = "Metallic Blue",
            price = 2500,
        },
        [30] = {
            label = "Metallic White & Aqua",
            price = 2500,
        },
        [31] = {
            label = "Metallic Red & Yellow",
            price = 2500,
        },
    }
}
Config.WeaponTypes = {
    ["Pistols"] = {
        ["Pistol"] = {
            hash = "weapon_pistol",
            label = "Pistol",
            rateoffire = 40,
            accuracy = 40,
            range = 25,
            price = 6000,
            description =
            "A standard sidearm known for its reliability and simplicity. Commonly used by civilians and law enforcement alike for basic protection.",
            attachments = {
                ["suppressor"] = {
                    component = "suppressor_attachment",
                    label = "Suppressor",
                    price = 6000,
                },
                ["extendedclip"] = {
                    component = "clip_attachment",
                    label = "Extended Magazine",
                    price = 3000,
                },
                ["flashlight"] = {
                    component = "flashlight_attachment",
                    label = "Flashlight",
                    price = 1500,
                },
            },
            tints = {
                ["COMPONENT_PISTOL_VARMOD_LUXE"] = { label = "Yusuf Amir Luxury Finish", price = 5000 },
            }
        },
        ["SNS Pistol"] = {
            hash = "weapon_snspistol",
            label = "SNS Pistol",
            rateoffire = 40,
            accuracy = 40,
            range = 20,
            price = 5000,
            description =
            "A compact and lightweight pistol favored for its concealability. Ideal for close-range engagements and stealthy operations.",
            attachments = {
                ["extendedclip"] = {
                    component = "clip_attachment",
                    label = "Extended Magazine",
                    price = 3000,
                }
            },
            tints = {
                ["COMPONENT_SNSPISTOL_VARMOD_LOWRIDER"] = { label = "Etched Wood Grip Finish", price = 4000 },
            }
        },
    },
    ["Melee"] = {
        ["Knife"] = {
            hash = "weapon_knife",
            label = "Knife",
            rateoffire = 20,
            accuracy = 0,
            range = 1,
            price = 7000,
            description = "A basic melee weapon useful for close combat and stealth attacks.",
        },
    },
}
