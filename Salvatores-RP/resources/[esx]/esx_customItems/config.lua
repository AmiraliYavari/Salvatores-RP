Config = {}

Config.Item = {
    cocacola = {
        status = { thirst = 150000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = {
            model = 'prop_ecola_can',
            pos = vec3(0.0, 0.0, 0.0),
            rot = vec3(0.0, 0.0, -40.0000)
        },
        time = 5000,
    },
    fanta = {
        status = { thirst = 150000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = {
            model = 'prop_ecola_can',
            pos = vec3(0.0, 0.0, 0.0),
            rot = vec3(0.0, 0.0, -40.0000)
        },
        time = 5000,
    },
    sprite = {
        status = { thirst = 150000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = {
            model = 'ng_proc_sodacan_01b',
            pos = vec3(0.0, 0.0, 0.0),
            rot = vec3(0.0, 0.0, -40.0000)
        },
        time = 5000,
    },
    water = {
        status = { thirst = 150000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = {
            bone = 60309,
            model = 'vw_prop_casino_water_bottle_01a',
            pos = vec3(0.0080, 0.0, -0.0500),
            rot = vec3(0.0, 0.0, -40.0000)
        },
        time = 5000,
    },
    milk = {
        status = { thirst = 150000 },
        anim = { dict = 'smo@milkshake_idle', clip = 'milkshake_idle_clip' },
        prop = {
            bone = 28422,
            model = 'rpemotesreborn_soda03',
            pos = vec3(0.0470, 0.0040, -0.0600),
            rot = vec3(-88.0263, -25.0367, -27.3898)
        },
        time = 5000,
    },
    soda_water = {
        status = { thirst = 150000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = {
            bone = 60309,
            model = 'vw_prop_casino_water_bottle_01a',
            pos = vec3(0.0080, 0.0, -0.0500),
            rot = vec3(0.0, 0.0, -40.0000)
        },
        time = 5000,
    },
    pizza = {
        status = { hunger = 150000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 60309,
            model = 'knjgh_pizzaslice2',
            pos = vec3(0.0500, -0.0200, -0.0200),
            rot = vec3(73.6928, -66.7427, 68.3677)
        },
        time = 5000,
    },
    burger = {
        status = { hunger = 150000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 60309,
            model = 'prop_cs_burger_01',
            pos = vec3(0.0000, 0.0000, -0.0200),
            rot = vec3(30.0000, 0.0000, 0.0000)
        },
        time = 5000,
    },
    bread = {
        status = { hunger = 150000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 60309,
            model = 'prop_cs_burger_01',
            pos = vec3(0.0000, 0.0000, -0.0200),
            rot = vec3(30.0000, 0.0000, 0.0000)
        },
        time = 5000,
    },
    sandwitch = {
        status = { hunger = 150000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 18905,
            model = 'prop_sandwich_01',
            pos = vec3(0.13, 0.05, 0.02),
            rot = vec3(-50.0, 16.0, 60.0)
        },
        time = 5000,
    },
    coffee_amrcno = {
        status = { thirst = 600000 },
        anim = { dict = 'amb@world_human_drinking@coffee@male@idle_a', clip = 'idle_c' },
        prop = {
            bone = 28422,
            model = 'p_amb_coffeecup_01',
            pos = vec3(0.0, 0.0, 0.0),
            rot = vec3(0.0, 0.0, 0.0)
        },
        time = 12000,
    },
    coffee_black = {
        status = { thirst = 600000 },
        anim = { dict = 'amb@world_human_drinking@coffee@male@idle_a', clip = 'idle_c' },
        prop = {
            bone = 28422,
            model = 'prop_plastic_cup_02',
            pos = vec3(0.0, 0.0, 0.0),
            rot = vec3(0.0, 0.0, 0.0)
        },
        time = 12000,
    },
    coffee_cpcno = {
        status = { thirst = 600000 },
        anim = { dict = 'amb@world_human_drinking@coffee@male@idle_a', clip = 'idle_c' },
        prop = {
            bone = 28422,
            model = 'p_amb_coffeecup_01',
            pos = vec3(0.0, 0.0, 0.0),
            rot = vec3(0.0, 0.0, 0.0)
        },
        time = 12000,
    },
    mixberry = {
        status = { thirst = 600000 },
        anim = { dict = 'amb@world_human_drinking@coffee@male@idle_a', clip = 'idle_c' },
        prop = {
            bone = 28422,
            model = 'scully_boba3',
            pos = vec3(0.0, 0.0, 0.0),
            rot = vec3(0.0, 0.0, 0.0)
        },
        time = 12000,
    },
    tg_martini = {
        status = { thirst = 600000 },
        anim = { dict = 'amb@world_human_drinking@coffee@male@idle_a', clip = 'idle_c' },
        masti = function(source)
            local chance = math.random(1, 100)
            if chance <= 1 then
                TriggerClientEvent('es_admin:kill', source)
            end
            TriggerClientEvent('esx_customItems:UseAlcohol', source, 1, 1)
        end,
        prop = {
            bone = 57005,
            model = 'prop_tequila',
            pos = vec3(0.16, -0.12, -0.06),
            rot = vec3(280.00, 90.00, 0.00)
        },
        time = 12000,
    },
    champagne = {
        status = { thirst = 600000 },
        anim = { dict = 'amb@world_human_drinking@coffee@male@idle_a', clip = 'idle_c' },
        masti = function(source)
            local chance = math.random(1, 100)
            if chance <= 1 then
                TriggerClientEvent('es_admin:kill', source)
            end
            TriggerClientEvent('esx_customItems:UseAlcohol', source, 1, 1)
        end,
        prop = {
            bone = 57005,
            model = 'prop_drink_champ',
            pos = vec3(0.16, -0.19, -0.06),
            rot = vec3(270.00, 0.00, 0.00)
        },
        time = 12000,
    },
    tomcollins = {
        status = { thirst = 600000 },
        anim = { dict = 'amb@world_human_drinking@coffee@male@idle_a', clip = 'idle_c' },
        prop = {
            bone = 57005,
            model = 'prop_tequsunrise',
            pos = vec3(0.16, -0.1, -0.05),
            rot = vec3(270.00, 0.00, 0.00)
        },
        time = 12000,
    },
    matcha = {
        status = { thirst = 600000 },
        anim = { dict = 'amb@world_human_drinking@coffee@male@idle_a', clip = 'idle_c' },
        prop = {
            bone = 57005,
            model = 'prop_mojito',
            pos = vec3(0.16, -0.1, -0.05),
            rot = vec3(270.00, 0.00, 0.00)
        },
        time = 12000,
    },
    maitai = {
        status = { thirst = 600000 },
        anim = { dict = 'amb@world_human_drinking@coffee@male@idle_a', clip = 'idle_c' },
        prop = {
            bone = 57005,
            model = 'prop_tequsunrise',
            pos = vec3(0.16, -0.1, -0.05),
            rot = vec3(270.00, 0.00, 0.00)
        },
        time = 12000,
    },
    fruitjuicemango = {
        status = { thirst = 600000 },
        anim = { dict = 'amb@world_human_drinking@coffee@male@idle_a', clip = 'idle_c' },
        prop = {
            bone = 57005,
            model = 'prop_tequsunrise',
            pos = vec3(0.16, -0.1, -0.05),
            rot = vec3(270.00, 0.00, 0.00)
        },
        time = 12000,
    },
    greenicetea = {
        status = { thirst = 600000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = {
            bone = 18905,
            model = 'bzzz_food_xmas_mug_a',
            pos = vec3(0.09, -0.01, 0.08),
            rot = vec3(-44.0, 137.0, 9.0)
        },
        time = 12000,
    },
    latte = {
        status = { thirst = 600000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = {
            bone = 18905,
            model = 'bzzz_food_xmas_mug_a',
            pos = vec3(0.09, -0.01, 0.08),
            rot = vec3(-44.0, 137.0, 9.0)
        },
        time = 12000,
    },
    cakeicecream = {
        status = { hunger = 600000 },
        anim = { dict = 'anim@scripted@island@special_peds@pavel@hs4_pavel_ig5_caviar_p1', clip = 'base_idle' },
        prop = {
            {
                bone = 60309,
                model = 'pata_christmasfood7',
                pos = vec3(-0.0460, 0.0000, -0.0300),
                rot = vec3(0.0, 0.0, -50.0000)
            },
            {
                bone = 28422,
                model = 'h4_prop_h4_coke_spoon_01',
                pos = vec3(0.0, 0.0, 0.0),
                rot = vec3(0.0, 20.0, 0.0)
            },
        },
        time = 25000,
    },
    cheesecake = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 60309,
            model = 'pata_christmasfood6',
            pos = vec3(0.0100, 0.0200, -0.0100),
            rot = vec3(-170.1788, 87.6716, 30.0540)
        },
        time = 12000,
    },
    cherrytarte = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 60309,
            model = 'pata_christmasfood8',
            pos = vec3(0.0200, 0.0, -0.0100),
            rot = vec3(9.3608, -90.1809, 66.3689)
        },
        time = 12000,
    },
    fries = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = {
            bone = 60309,
            model = 'prop_food_chips',
            pos = vec3(-0.01, 0.0, -0.02),
            rot = vec3(0.0, 0.0, -45.0)
        },
        time = 12000,
    },
    icecream_strawberry = {
        status = { thirst = 300000, hunger = 350000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 18905,
            model = 'bzzz_icecream_strawberry',
            pos = vec3(0.14, 0.03, 0.01),
            rot = vec3(85.0, 70.0, -203.0)
        },
        time = 12000,
    },
    pancake = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 60309,
            model = 'pata_christmasfood2',
            pos = vec3(0.0200, -0.0500, 0.0200),
            rot = vec3(0.0, 0.0, 0.0)
        },
        time = 12000,
    },
    cookie = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 18905,
            model = 'bzzz_food_xmas_gingerbread_a',
            pos = vec3(0.16, 0.04, 0.03),
            rot = vec3(18.0, 164.0, -5.0)
        },
        time = 12000,
    },
    chomochi = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 60309,
            model = 'bzzz_foodpack_croissant001',
            pos = vec3(0.0000, 0.0000, -0.0100),
            rot = vec3(0.0000, 0.0000, 90.0000)
        },
        time = 12000,
    },
    strawberrymochi = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 60309,
            model = 'bzzz_foodpack_croissant001',
            pos = vec3(0.0000, 0.0000, -0.0100),
            rot = vec3(0.0000, 0.0000, 90.0000)
        },
        time = 12000,
    },
    pastille = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@pnq', clip = 'loop' },
        prop = {
            bone = 60309,
            model = 'prop_candy_pqs',
            pos = vec3(-0.0300, 0.0180, 0.0),
            rot = vec3(180.0, 180.0, -88.099)
        },
        time = 12000,
    },
    cb_milkshake = {
        status = { hunger = 350000, thirst = 300000 },
        anim = { dict = 'smo@milkshake_idle', clip = 'milkshake_idle_clip' },
        prop = {
            bone = 28422,
            model = 'brum_cherryshake_chocolate',
            pos = vec3(0.0850, 0.0670, -0.0350),
            rot = vec3(-115.0862, -165.7841, 24.1318)
        },
        time = 12000,
    },
    bubbletea = {
        status = { hunger = 350000, thirst = 300000 },
        anim = { dict = 'smo@milkshake_idle', clip = 'milkshake_idle_clip' },
        prop = {
            bone = 28422,
            model = 'brum_cherryshake_raspberry',
            pos = vec3(0.0850, 0.0670, -0.0350),
            rot = vec3(-115.0862, -165.7841, 24.1318)
        },
        time = 12000,
    },
    chips = {
        status = { hunger = 100000 },
        anim = { dict = 'mp_player_intdrink', clip = 'loop_bottle' },
        prop = {
            model = 'prop_food_chips',
            pos = vec3(-0.01, 0.0, -0.02),
            rot = vec3(0.0, 0.0, -45.0)
        },
        time = 10000,
    },
    chocolate = {
        status = { hunger = 100000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 60309,
            model = 'prop_choc_ego',
            pos = vec3(0.0, 0.0, 0.0),
            rot = vec3(0.0, 0.0, 0.0)
        },
        time = 10000,
    },
    cake_redvelvet = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 60309,
            model = 'pata_christmasfood6',
            pos = vec3(0.0100, 0.0200, -0.0100),
            rot = vec3(-170.1788, 87.6716, 30.0540)
        },
        time = 12000,
    },
    c_brownies = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 60309,
            model = 'pata_christmasfood6',
            pos = vec3(0.0100, 0.0200, -0.0100),
            rot = vec3(-170.1788, 87.6716, 30.0540)
        },
        time = 12000,
    },
    grilled_wrap = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 18905,
            model = 'prop_sandwich_01',
            pos = vec3(0.13, 0.05, 0.02),
            rot = vec3(-50.0, 16.0, 60.0)
        },
        time = 12000,
    },
    donut_sby = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 18905,
            model = 'bzzz_foodpack_donut001',
            pos = vec3(0.13, 0.050, 0.020),
            rot = vec3(-50.0, 100.0, 270.0)
        },
        time = 12000,
    },
    donut_chc = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 18905,
            model = 'bzzz_foodpack_donut002',
            pos = vec3(0.13, 0.050, 0.020),
            rot = vec3(-50.0, 100.0, 270.0)
        },
        time = 12000,
    },
    tune_toast = {
        status = { hunger = 600000 },
        anim = { dict = 'mp_player_inteat@burger', clip = 'mp_player_int_eat_burger' },
        prop = {
            bone = 18905,
            model = 'prop_sandwich_01',
            pos = vec3(0.13, 0.05, 0.02),
            rot = vec3(-50.0, 16.0, 60.0)
        },
        time = 12000,
    },
    -- Alcohol
    vodka = {
        status = { thirst = 400000 },
        anim = { dict = 'amb@world_human_drinking@beer@male@idle_a', clip = 'idle_c' },
        masti = function(source)
            local chance = math.random(1, 100)
            if chance <= 15 then
                TriggerClientEvent('es_admin:kill', source)
            end
            TriggerClientEvent('esx_customItems:UseAlcohol', source, 3, 7)
        end,
        prop = {
            bone = 28422,
            model = 'prop_amb_beer_bottle',
            pos = vec3(0.0, 0.0, 0.06),
            rot = vec3(0.0, 15.0, 0.0)
        },
        time = 10000,
    },
    beer = {
        status = { thirst = 400000 },
        anim = { dict = 'amb@world_human_drinking@beer@male@idle_a', clip = 'idle_c' },
        masti = function(source)
            local chance = math.random(1, 100)
            if chance <= 5 then
                TriggerClientEvent('es_admin:kill', source)
            end
            TriggerClientEvent('esx_customItems:UseAlcohol', source, 1, 5)
        end,
        prop = {
            bone = 28422,
            model = 'prop_amb_beer_bottle',
            pos = vec3(0.0, 0.0, 0.06),
            rot = vec3(0.0, 15.0, 0.0)
        },
        time = 10000,
    },
    whiskey = {
        status = { thirst = 400000 },
        anim = { dict = 'amb@world_human_drinking@beer@male@idle_a', clip = 'idle_c' },
        masti = function(source)
            local chance = math.random(1, 100)
            if chance <= 20 then
                TriggerClientEvent('es_admin:kill', source)
            end
            TriggerClientEvent('esx_customItems:UseAlcohol', source, 3, 12)
        end,
        prop = {
            bone = 28422,
            model = 'ba_prop_battle_whiskey_opaque_s',
            pos = vec3(0.0, 0.0, 0.06),
            rot = vec3(0.0, 15.0, 0.0)
        },
        time = 10000,
    },
    wine = {
        status = { thirst = 400000 },
        anim = { dict = 'amb@world_human_drinking@beer@male@idle_a', clip = 'idle_c' },
        masti = function(source)
            local chance = math.random(1, 100)
            if chance <= 2 then
                TriggerClientEvent('es_admin:kill', source)
            end
            TriggerClientEvent('esx_customItems:UseAlcohol', source, 2, 9)
        end,
        prop = {
            bone = 28422,
            model = 'prop_amb_beer_bottle',
            pos = vec3(0.0, 0.0, 0.06),
            rot = vec3(0.0, 15.0, 0.0)
        },
        time = 10000,
    },
    sojo = {
        status = { thirst = 400000 },
        anim = { dict = 'amb@world_human_drinking@beer@male@idle_a', clip = 'idle_c' },
        masti = function(source)
            local chance = math.random(1, 100)
            if chance <= 40 then
                TriggerClientEvent('es_admin:kill', source)
            end
            TriggerClientEvent('esx_customItems:UseAlcohol', source, 3, 15)
        end,
        prop = {
            bone = 28422,
            model = 'bzzz_food_xmas_mulled_wine_a',
            pos = vec3(0.0, 0.0, 0.06),
            rot = vec3(0.0, 15.0, 0.0)
        },
        time = 10000,
    },
}
