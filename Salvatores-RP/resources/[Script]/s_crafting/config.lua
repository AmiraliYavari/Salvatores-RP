local RecipesAllCafe = {
    -------------------------------------------------------------------------
    ['cutted_strawberry'] = {
        Category = 'items4',
        Level = 0,
        Time = 5,
        Amount = 1,
        Ingredients = { ['strawberry'] = 1, },
    },
    ['cutted_mango'] = {
        Category = 'items4',
        Level = 0,
        Time = 5,
        Amount = 1,
        Ingredients = { ['mango'] = 1, },
    },
    ['cutted_orange'] = {
        Category = 'items4',
        Level = 0,
        Time = 5,
        Amount = 1,
        Ingredients = { ['orange'] = 1, },
    },
    ['cutted_tomato'] = {
        Category = 'items4',
        Level = 0,
        Time = 5,
        Amount = 1,
        Ingredients = { ['tomato'] = 1, },
    },
    ['cutted_lettuce'] = {
        Category = 'items4',
        Level = 0,
        Time = 5,
        Amount = 1,
        Ingredients = { ['lettuce'] = 1, },
    },
    -------------------------------------------------------------------------
    ['hookah'] = {
        Category = 'items5',
        Level = 0,
        Time = 30,
        Amount = 1,
        Ingredients = { ['packaged_plank'] = 5, ['iron'] = 3, ['essence'] = 2, },
        access = { ['hookah'] = true }
    },
    ['mixberry'] = {
        Category = 'items5',
        Level = 0,
        Time = 15,
        Amount = 1,
        Ingredients = { ['cutted_strawberry'] = 1, ['grape'] = 1, ['milk'] = 1, },
    },
    ['fruitjuicemango'] = {
        Category = 'items5',
        Level = 0,
        Time = 15,
        Amount = 1,
        Ingredients = { ['cutted_mango'] = 1, ['cutted_orange'] = 1,
        },
    },
    ['tg_martini'] = {
        Category = 'items5',
        Level = 0,
        Time = 15,
        Amount = 1,
        Ingredients = { ['soda_water'] = 1, ['cutted_orange'] = 1, },
    },
    ['cake_redvelvet'] = {
        Category = 'items5',
        Level = 0,
        Time = 15,
        Amount = 1,
        Ingredients = { ['cutted_strawberry'] = 2, ['cream'] = 1, ['flour'] = 1, ['egg'] = 1, },
    },
    ['c_brownies'] = {
        Category = 'items5',
        Level = 0,
        Time = 10,
        Amount = 1,
        Ingredients = { ['flour'] = 1, ['chocolate'] = 2, ['soda_water'] = 1, ['egg'] = 1, },
    },
    ['grilled_wrap'] = {
        Category = 'items5',
        Level = 0,
        Time = 10,
        Amount = 1,
        Ingredients = { ['gezelmahi'] = 1, ['bread'] = 1, ['cutted_lettuce'] = 1, ['cutted_tomato'] = 1, },
    },
    ['donut_sby'] = {
        Category = 'items5',
        Level = 0,
        Time = 15,
        Amount = 1,
        Ingredients = { ['cutted_strawberry'] = 2, ['flour'] = 1, ['egg'] = 1, },
    },
    ['donut_chc'] = {
        Category = 'items5',
        Level = 0,
        Time = 10,
        Amount = 1,
        Ingredients = { ['chocolate'] = 2, ['flour'] = 1, ['egg'] = 1, },
    },
    ['tune_toast'] = {
        Category = 'items5',
        Level = 0,
        Time = 10,
        Amount = 1,
        Ingredients = { ['salmonmahi'] = 1, ['bread'] = 1, ['cutted_lettuce'] = 1, ['cutted_tomato'] = 1, },
    },
}

Config = {
    BlipSprite = 237,
    BlipColor = 26,
    BlipText = 'Crafting',
    CraftingStopWithDistance = true, -- Crafting will stop when not near workbench
    Workbenches = {
        -- Oclub
        {
            coords = {
                vec3(-1857.031128, -1199.083252, 13.970535),
                vec3(300.522430, -567.754211, 43.438812)
            },
            category = {
                ['items4'] = {
                    Label = 'Item Haye Khorde Shode',
                    Image = 'items4',
                    Access = { ['oclub'] = true }
                },
                ['items5'] = {
                    Label = 'Creaft Item',
                    Image = 'items4',
                    Access = { ['oclub'] = true }
                },
            },
            recipes = {
                -------------------------------------------------------------------------
                ['cutted_lemon'] = {
                    Category = 'items4',
                    Level = 0,
                    Time = 5,
                    Amount = 1,
                    Ingredients = {
                        ['lemon'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['cutted_mango'] = {
                    Category = 'items4',
                    Level = 0,
                    Time = 5,
                    Amount = 1,
                    Ingredients = {
                        ['mango'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['cutted_orange'] = {
                    Category = 'items4',
                    Level = 0,
                    Time = 5,
                    Amount = 1,
                    Ingredients = {
                        ['orange'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['cutted_potato'] = {
                    Category = 'items4',
                    Level = 0,
                    Time = 5,
                    Amount = 1,
                    Ingredients = {
                        ['potato'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['cutted_strawberry'] = {
                    Category = 'items4',
                    Level = 0,
                    Time = 5,
                    Amount = 1,
                    Ingredients = {
                        ['strawberry'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                -------------------------------------------------------------------------
                ['fries'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['cutted_potato'] = 2,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['cb_milkshake'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['milk'] = 1,
                        ['chocolate'] = 2,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['coffee_amrcno'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['coffee_black'] = 1,
                        ['water'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['coffee_black'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['chocolate'] = 2,
                        ['water'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['coffee_cpcno'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['coffee_black'] = 1,
                        ['milk'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['greenicetea'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['soda_water'] = 1,
                        ['cutted_lemon'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['fruitjuicemango'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['cutted_mango'] = 1,
                        ['cutted_orange'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['cheesecake'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['egg'] = 1,
                        ['cheese'] = 1,
                        ['cream'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['cherrytarte'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['cutted_strawberry'] = 1,
                        ['flour'] = 1,
                        ['cream'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['cakeicecream'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['chocolate'] = 1,
                        ['flour'] = 1,
                        ['cream'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['tg_martini'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['soda_water'] = 1,
                        ['cutted_orange'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
                ['icecream_strawberry'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['cream'] = 1,
                        ['cutted_strawberry'] = 1,
                        ['milk'] = 1,
                    },
                    access = {
                        ['oclub'] = true,
                    }
                },
            },
            access = { ['oclub'] = true },
            blip = false,
            radius = 2.0
        },
        -- Cat Cafe
        {
            coords = {
                vec(-590.630310, -1059.174072, 22.630836)
            },
            category = {
                ['items4'] = {
                    Label = 'Item Haye Khorde Shode',
                    Image = 'items4',
                    Access = { ['catcafe'] = true }
                },
                ['items5'] = {
                    Label = 'Creaft Item',
                    Image = 'items4',
                    Access = { ['catcafe'] = true }
                },
            },
            recipes = {
                -------------------------------------------------------------------------
                ['cutted_strawberry'] = {
                    Category = 'items4',
                    Level = 0,
                    Time = 5,
                    Amount = 1,
                    Ingredients = {
                        ['strawberry'] = 1,
                    },
                    access = {
                        ['catcafe'] = true,
                    }
                },
                -------------------------------------------------------------------------
                ['bubbletea'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 15,
                    Amount = 1,
                    Ingredients = {
                        ['bubble'] = 1,
                        ['milk'] = 1,
                    },
                    access = {
                        ['catcafe'] = true,
                    }
                },
                ['latte'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 15,
                    Amount = 1,
                    Ingredients = {
                        ['milk'] = 1,
                        ['chocolate'] = 2,
                    },
                    access = {
                        ['catcafe'] = true,
                    }
                },
                ['matcha'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 15,
                    Amount = 1,
                    Ingredients = {
                        ['milk'] = 1,
                        ['pmatcha'] = 1,
                    },
                    access = {
                        ['catcafe'] = true,
                    }
                },
                ['mixberry'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 15,
                    Amount = 1,
                    Ingredients = {
                        ['cutted_strawberry'] = 1,
                        ['grape'] = 1,
                        ['milk'] = 1,
                    },
                    access = {
                        ['catcafe'] = true,
                    }
                },
                ['cookie'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['flour'] = 1,
                        ['chocolate'] = 2,
                        ['water'] = 1,
                    },
                    access = {
                        ['catcafe'] = true,
                    }
                },
                ['pancake'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 10,
                    Amount = 1,
                    Ingredients = {
                        ['flour'] = 1,
                        ['chocolate'] = 2,
                        ['water'] = 1,
                        ['cutted_strawberry'] = 1,
                    },
                    access = {
                        ['catcafe'] = true,
                    }
                },
                ['chomochi'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 15,
                    Amount = 1,
                    Ingredients = {
                        ['flour'] = 1,
                        ['chocolate'] = 2,
                        ['milk'] = 1,
                    },
                    access = {
                        ['catcafe'] = true,
                    }
                },
                ['strawberrymochi'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 15,
                    Amount = 1,
                    Ingredients = {
                        ['flour'] = 1,
                        ['cutted_strawberry'] = 2,
                        ['milk'] = 1,
                    },
                    access = {
                        ['catcafe'] = true,
                    }
                },
                ['icecream_strawberry'] = {
                    Category = 'items5',
                    Level = 0,
                    Time = 15,
                    Amount = 1,
                    Ingredients = {
                        ['cream'] = 1,
                        ['cutted_strawberry'] = 1,
                        ['milk'] = 1,
                    },
                    access = {
                        ['catcafe'] = true,
                    }
                },
            },
            access = { ['catcafe'] = true },
            blip = false,
            radius = 2.0
        },
        -- Bahamas
        {
            coords = {
                vec(-1379.536621, -591.696594, 30.316402)
            },
            category = {
                ['items4'] = {
                    Label = 'Item Haye Khorde Shode',
                    Image = 'items4',
                    Access = { ['bahamas'] = true }
                },
                ['items5'] = {
                    Label = 'Creaft Item',
                    Image = 'items4',
                    Access = { ['bahamas'] = true }
                },
            },
            recipes = RecipesAllCafe,
            access = { ['bahamas'] = true },
            blip = false,
            radius = 2.0
        },
        -- Bean Machine
        {
            coords = {
                vec(-635.465027, 236.305374, 82.213020)
            },
            category = {
                ['items4'] = {
                    Label = 'Item Haye Khorde Shode',
                    Image = 'items4',
                    Access = { ['bmachine'] = true }
                },
                ['items5'] = {
                    Label = 'Creaft Item',
                    Image = 'items4',
                    Access = { ['bmachine'] = true }
                },
            },
            recipes = RecipesAllCafe,
            access = { ['bmachine'] = true },
            blip = false,
            radius = 2.0
        },
        -- Tequilala
        {
            coords = {
                vec(-563.012634, 285.620453, 82.276169)
            },
            category = {
                ['items4'] = {
                    Label = 'Item Haye Khorde Shode',
                    Image = 'items4',
                    Access = { ['tequilala'] = true }
                },
                ['items5'] = {
                    Label = 'Creaft Item',
                    Image = 'items4',
                    Access = { ['tequilala'] = true }
                },
            },
            recipes = RecipesAllCafe,
            access = { ['tequilala'] = true },
            blip = false,
            radius = 2.0
        },
        -- Vanilla
        {
            coords = {
                vec(128.239578, -1282.978027, 29.308918)
            },
            category = {
                ['items4'] = {
                    Label = 'Item Haye Khorde Shode',
                    Image = 'items4',
                    Access = { ['vanilla'] = true }
                },
                ['items5'] = {
                    Label = 'Creaft Item',
                    Image = 'items4',
                    Access = { ['vanilla'] = true }
                },
            },
            recipes = RecipesAllCafe,
            access = { ['vanilla'] = true },
            blip = false,
            radius = 2.0
        },
        -- Casino
        {
            coords = {
                vec(314.751160, 119.920769, 104.186035)
            },
            category = {
                ['items4'] = {
                    Label = 'Item Haye Khorde Shode',
                    Image = 'items4',
                    Access = { ['casino'] = true }
                },
                ['items5'] = {
                    Label = 'Creaft Item',
                    Image = 'items4',
                    Access = { ['casino'] = true }
                },
            },
            recipes = RecipesAllCafe,
            access = { ['casino'] = true },
            blip = false,
            radius = 2.0
        },
        -- Lost
        {
            coords = {
                vec(2513.452148, 4099.135254, 38.878754)
            },
            category = {
                ['items4'] = {
                    Label = 'Item Haye Khorde Shode',
                    Image = 'items4',
                    Access = { ['lost'] = true }
                },
                ['items5'] = {
                    Label = 'Creaft Item',
                    Image = 'items4',
                    Access = { ['lost'] = true }
                },
            },
            recipes = RecipesAllCafe,
            access = { ['lost'] = true },
            blip = false,
            radius = 2.0
        },
        -- Hookah
        {
            coords = {
                vec(96.791267, 200.172470, 108.478210)
            },
            category = {
                ['items4'] = {
                    Label = 'Item Haye Khorde Shode',
                    Image = 'items4',
                    Access = { ['hookah'] = true }
                },
                ['items5'] = {
                    Label = 'Creaft Item',
                    Image = 'items4',
                    Access = { ['hookah'] = true }
                },
            },
            recipes = RecipesAllCafe,
            access = { ['hookah'] = true },
            blip = false,
            radius = 2.0
        },
        -- Secret
        {
            coords = {
                vec(-1583.105225, -3014.646973, -75.843285)
            },
            category = {
                ['items4'] = {
                    Label = 'Item Haye Khorde Shode',
                    Image = 'items4',
                    Access = { ['secret'] = true }
                },
                ['items5'] = {
                    Label = 'Creaft Item',
                    Image = 'items4',
                    Access = { ['secret'] = true }
                },
            },
            recipes = RecipesAllCafe,
            access = { ['secret'] = true },
            blip = false,
            radius = 2.0
        },
        -- Mexico
        {
            coords = {
                vec(363.015961, -347.566162, 46.889259)
            },
            category = {
                ['items4'] = {
                    Label = 'Item Haye Khorde Shode',
                    Image = 'items4',
                    Access = { ['mexico'] = true }
                },
                ['items5'] = {
                    Label = 'Creaft Item',
                    Image = 'items4',
                    Access = { ['mexico'] = true }
                },
            },
            recipes = RecipesAllCafe,
            access = { ['mexico'] = true },
            blip = false,
            radius = 2.0
        },
        -- Drugs
        {
            coords = {
                vec(1407.329102, 3656.132080, 34.437408)
            },
            category = {
                ['drugs'] = {
                    Label = 'Drugs',
                    Image = 'items3',
                },
            },
            recipes = {
                -------------------------------------------------------------------------
                ['marijuanapack'] = {
                    Category = 'drugs',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['marijuana'] = 15, },
                },
                ['mushroom2pack'] = {
                    Category = 'drugs',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['mushroom2'] = 15, },
                },
                ['cocainepack'] = {
                    Category = 'drugs',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['cocaine'] = 15, },
                },
                ['heroinpack'] = {
                    Category = 'drugs',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['heroin'] = 15, },
                },
                ['amphetaminepack'] = {
                    Category = 'drugs',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['amphetamine'] = 15, },
                },
            },
            blip = false,
            radius = 2.0
        },
        -- Cutted 
        {
            coords = {
                vec(-453.030945, 6336.610840, 13.502509),
                vec(1416.902832, 6344.140137, 24.369711)
            },
            category = {
                ['cutted'] = {
                    Label = 'Cutted',
                    Image = 'items4',
                },
            },
            recipes = {
                -------------------------------------------------------------------------
                ['cutted_strawberry'] = {
                    Category = 'cutted',
                    Level = 0,
                    Time = 5,
                    Amount = 5,
                    Ingredients = { ['strawberry'] = 5, },
                },
                ['cutted_potato'] = {
                    Category = 'cutted',
                    Level = 0,
                    Time = 5,
                    Amount = 5,
                    Ingredients = { ['potato'] = 5, },
                },
                ['cutted_lemon'] = {
                    Category = 'cutted',
                    Level = 0,
                    Time = 5,
                    Amount = 5,
                    Ingredients = { ['lemon'] = 5, },
                },
                ['cutted_orange'] = {
                    Category = 'cutted',
                    Level = 0,
                    Time = 5,
                    Amount = 5,
                    Ingredients = { ['orange'] = 5, },
                },
            },
            blip = false,
            radius = 2.0
        },
        -- Drugs Cartel
        {
            coords = {
                vec(1510.708252, 6325.833496, 24.980417)
            },
            category = {
                ['drugs'] = {
                    Label = 'Drugs',
                    Image = 'items3',
                },
            },
            recipes = {
                -------------------------------------------------------------------------
                ['marijuanapack2'] = {
                    Category = 'drugs',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['marijuana'] = 15, },
                },
                ['mushroom2pack2'] = {
                    Category = 'drugs',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['mushroom2'] = 15, },
                },
                ['cocainepack2'] = {
                    Category = 'drugs',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['cocaine'] = 15, },
                },
                ['heroinpack2'] = {
                    Category = 'drugs',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['heroin'] = 15, },
                },
                ['amphetaminepack2'] = {
                    Category = 'drugs',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['amphetamine'] = 15, },
                },
            },
            blip = false,
            radius = 2.0
        },
        -- Pharmacy
        {
            coords = {
                vec3(-399.788574, 6377.408691, 14.135513)
            },
            category = {
                ['pharmacy'] = {
                    Label = 'Pharmacy',
                    Image = 'items3',
                },
            },
            recipes = {
                -------------------------------------------------------------------------
                ['epinephrine'] = {
                    Category = 'pharmacy',
                    Level = 0,
                    Time = 180,
                    Amount = 1,
                    Ingredients = { ['amphetaminepack'] = 3, ['heroinpack'] = 3, ['cutted_strawberry'] = 20, ['cutted_potato'] = 20, ['cocainepack'] = 1, },
                },
                ['erythropoietin'] = {
                    Category = 'pharmacy',
                    Level = 0,
                    Time = 120,
                    Amount = 1,
                    Ingredients = { ['mushroom2pack'] = 2, ['marijuanapack'] = 1, ['heroinpack'] = 2, ['cutted_lemon'] = 20, ['cutted_orange'] = 20, },
                },
                ['gelophen'] = {
                    Category = 'pharmacy',
                    Level = 0,
                    Time = 60,
                    Amount = 1,
                    Ingredients = { ['marijuanapack'] = 4, ['heroinpack'] = 1, ['cutted_lemon'] = 5, ['cutted_orange'] = 15, },
                },
                ['acetaminophen'] = {
                    Category = 'pharmacy',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['cocainepack'] = 1, ['marijuanapack'] = 1, ['cutted_potato'] = 10, ['cutted_strawberry'] = 3, },
                },
            },
            blip = false,
            radius = 2.0
        },
        -- Pharmacy Cartel
        {
            coords = {
                 vec(1442.603149, 6331.419434, 24.072432)
            },
            category = {
                ['pharmacy2'] = {
                    Label = 'Pharmacy Cartel',
                    Image = 'items3',
                },
            },
            recipes = {
                -------------------------------------------------------------------------
                ['epinephrine'] = {
                    Category = 'pharmacy2',
                    Level = 0,
                    Time = 180,
                    Amount = 1,
                    Ingredients = { ['amphetaminepack2'] = 3, ['heroinpack'] = 3, ['cutted_strawberry'] = 20, ['cutted_potato'] = 20, ['cocainepack'] = 1, },
                },
                ['erythropoietin'] = {
                    Category = 'pharmacy2',
                    Level = 0,
                    Time = 120,
                    Amount = 1,
                    Ingredients = { ['mushroom2pack2'] = 2, ['marijuanapack'] = 1, ['heroinpack'] = 2, ['cutted_lemon'] = 20, ['cutted_orange'] = 20, },
                },
                ['gelophen'] = {
                    Category = 'pharmacy2',
                    Level = 0,
                    Time = 60,
                    Amount = 1,
                    Ingredients = { ['marijuanapack2'] = 4, ['heroinpack'] = 1, ['cutted_lemon'] = 5, ['cutted_orange'] = 15, },
                },
                ['acetaminophen'] = {
                    Category = 'pharmacy2',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['cocainepack2'] = 1, ['marijuanapack'] = 1, ['cutted_potato'] = 10, ['cutted_strawberry'] = 3, },
                },
            },
            blip = false,
            radius = 2.0
        },
        -- Cartel
        {
            coords = {
                vec3(1488.933350, 1128.283081, 114.138771)
            },
            category = {
                ['cartel'] = {
                    Label = 'Cartel',
                    Image = 'items3',
                    Access = { ['cartel'] = true }
                },
            },
            recipes = {
                -------------------------------------------------------------------------
                ['caffeine'] = {
                    Category = 'cartel',
                    Level = 0,
                    Time = 60,
                    Amount = 1,
                    Ingredients = { ['marijuanapack'] = 1, ['mushroom2pack'] = 1, ['cocainepack'] = 1, ['heroinpack'] = 1, ['amphetaminepack'] = 2, },
                    access = {
                        ['cartel'] = true,
                    }
                },
            },
            access = { ['cartel'] = true },
            blip = false,
            radius = 2.0
        },
        -- Weapon Craft
        {
            coords = {
                vec3(1321.781250, 4314.409668, 38.309536)
            },
            category = {
                ['weapon'] = {
                    Label = 'Weapon',
                    Image = 'weapon1',
                },
            },
            recipes = {
                -------------------------------------------------------------------------
                ['vest50'] = {
                    Category = 'weapon',
                    Level = 1,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 2, ['clothe'] = 2, ['fabric'] = 6, ['copper'] = 8, },
                },
                ['vest75'] = {
                    Category = 'weapon',
                    Level = 10,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 4, ['clothe'] = 3, ['fabric'] = 8, ['copper'] = 10, },
                },
                ['vest100'] = {
                    Category = 'weapon',
                    Level = 25,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 6, ['clothe'] = 5, ['fabric'] = 12, ['copper'] = 12, },
                },
                ['weapon_snspistol'] = {
                    Category = 'weapon',
                    Level = 1,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 1, ['fabric'] = 4, ['essence'] = 2, ['iron'] = 4, ['copper'] = 6, },
                },
                ['weapon_assaultrifle'] = {
                    Category = 'weapon',
                    Level = 5,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 5, ['essence'] = 4, ['iron'] = 8, ['gold'] = 1, ['copper'] = 10, },
                },
                ['weapon_pistol'] = {
                    Category = 'weapon',
                    Level = 8,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 2, ['fabric'] = 5, ['essence'] = 3, ['iron'] = 6, ['copper'] = 8, },
                },
                ['weapon_smg'] = {
                    Category = 'weapon',
                    Level = 2,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 2, ['fabric'] = 6, ['essence'] = 4, ['iron'] = 8, ['gold'] = 1, ['copper'] = 12, },
                },
                ['weapon_assaultsmg'] = {
                    Category = 'weapon',
                    Level = 20,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 7, ['essence'] = 5, ['iron'] = 10, ['gold'] = 1, ['copper'] = 14, },
                },
                ['weapon_advancedrifle'] = {
                    Category = 'weapon',
                    Level = 30,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 8, ['essence'] = 6, ['iron'] = 12, ['gold'] = 2, ['diamond'] = 1, ['copper'] = 16, },
                },
                ['weapon_pistol_mk2'] = {
                    Category = 'weapon',
                    Level = 15,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 8, ['essence'] = 5, ['iron'] = 10, ['gold'] = 2, ['copper'] = 14, },
                },
                ['weapon_snspistol_mk2'] = {
                    Category = 'weapon',
                    Level = 35,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 8, ['essence'] = 5, ['iron'] = 10, ['gold'] = 2, ['copper'] = 15, },
                },
                ['weapon_bullpuprifle'] = {
                    Category = 'weapon',
                    Level = 40,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 8, ['essence'] = 6, ['iron'] = 12, ['gold'] = 2, ['diamond'] = 6, ['copper'] = 17, },
                },
            },
            blip = false,
            radius = 2.0
        },
        -- Weapon Craft Mafia
        {
            coords = {
                vec3(-1543.526733, 79.930656, 56.939049)
            },
            category = {
                ['weapon'] = {
                    Label = 'Weapon',
                    Image = 'weapon1',
                    Access = { ['mafia'] = true }
                },
            },
            recipes = {
                -------------------------------------------------------------------------
                ['vest50'] = {
                    Category = 'weapon',
                    Level = 1,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 2, ['clothe'] = 2, ['fabric'] = 6, ['copper'] = 8, },
                },
                ['vest75'] = {
                    Category = 'weapon',
                    Level = 10,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 4, ['clothe'] = 3, ['fabric'] = 8, ['copper'] = 10, },
                },
                ['vest100'] = {
                    Category = 'weapon',
                    Level = 25,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 6, ['clothe'] = 5, ['fabric'] = 12, ['copper'] = 12, },
                },
                ['weapon_snspistol'] = {
                    Category = 'weapon',
                    Level = 1,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 1, ['fabric'] = 4, ['essence'] = 2, ['iron'] = 4, ['copper'] = 6, },
                },
                ['weapon_assaultrifle'] = {
                    Category = 'weapon',
                    Level = 5,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 5, ['essence'] = 4, ['iron'] = 8, ['gold'] = 1, ['copper'] = 10, },
                },
                ['weapon_pistol'] = {
                    Category = 'weapon',
                    Level = 8,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 2, ['fabric'] = 5, ['essence'] = 3, ['iron'] = 6, ['copper'] = 8, },
                },
                ['weapon_smg'] = {
                    Category = 'weapon',
                    Level = 2,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 2, ['fabric'] = 6, ['essence'] = 4, ['iron'] = 8, ['gold'] = 1, ['copper'] = 12, },
                },
                ['weapon_assaultsmg'] = {
                    Category = 'weapon',
                    Level = 20,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 7, ['essence'] = 5, ['iron'] = 10, ['gold'] = 1, ['copper'] = 14, },
                },
                ['weapon_advancedrifle'] = {
                    Category = 'weapon',
                    Level = 30,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 8, ['essence'] = 6, ['iron'] = 12, ['gold'] = 2, ['diamond'] = 1, ['copper'] = 16, },
                },
                ['weapon_pistol_mk2'] = {
                    Category = 'weapon',
                    Level = 15,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 8, ['essence'] = 5, ['iron'] = 10, ['gold'] = 2, ['copper'] = 14, },
                },
                ['weapon_snspistol_mk2'] = {
                    Category = 'weapon',
                    Level = 35,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 8, ['essence'] = 5, ['iron'] = 10, ['gold'] = 2, ['copper'] = 15, },
                },
                ['weapon_bullpuprifle'] = {
                    Category = 'weapon',
                    Level = 40,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 8, ['essence'] = 6, ['iron'] = 12, ['gold'] = 2, ['diamond'] = 6, ['copper'] = 17, },
                },
                ['weapon_assaultrifle_mk2'] = {
                    Category = 'weapon',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 8, ['essence'] = 6, ['iron'] = 12, ['gold'] = 2, ['diamond'] = 6, ['copper'] = 17, },
                },
                ['weapon_ceramicpistol'] = {
                    Category = 'weapon',
                    Level = 0,
                    Time = 30,
                    Amount = 1,
                    Ingredients = { ['packaged_plank'] = 3, ['fabric'] = 8, ['essence'] = 6, ['iron'] = 11, ['gold'] = 2, ['diamond'] = 5, ['copper'] = 16, },
                },
            },
            access = { ['mafia'] = true },
            blip = false,
            radius = 2.0
        },
    },
}
