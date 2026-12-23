Configfirework = {}

Configfirework.Debug = false

Configfirework.Core = "ESX"

if Configfirework.Core == "ESX" then
    ESX = exports['essentialmode']:getSharedObject()
end

Configfirework.Notification = function(message, time, type)
    if type == "success" then
        TriggerEvent('esx:showNotification', message) --[ ESX ]
    elseif type == "error" then
        TriggerEvent('esx:showNotification', message) --[ ESX ]
    end
end

Configfirework.Translate = {
    ['CANNOT_START'] = "You can't set off several fireworks at once, wait until the current one goes off", -- Only if: Configfirework.DisableMultiplyFireworks = true
    ['NEED_LIGHTER'] = "Shoma Be Fandak Niyaz Darid!",                                                           -- Only if: Configfirework.NeedLighter = true
    ['YOU_PLACE_FIREWORK'] = "You place the firework!",
}

Configfirework.Enable3DText = true                                              -- 3DText on fireworks, shows the time to go off

Configfirework.PlacingAnimation = { 'anim@mp_fireworks', 'place_firework_3_box' } -- Animation of placing firework

Configfirework.DisableMultiplyFireworks = false                                 -- if you set it true, the player will be able to place one firework, the next one only after he finishes shooting

Configfirework.NeedLighter = true
Configfirework.LighterItem = 'lighter'


Configfirework.Fireworks = {
    [1] = {
        item = 'firework1',  -- name or nil
        itemRemovable = true, -- if it is on the item, is it to be removed after use
        command = '',   -- name of command or nil
        shoots = 1,          -- count of shots
        prop = "ind_prop_firework_01",
        timeToStart = 5000,   -- +/- 5000 == 5 seconds
        timeBetweenShoots = 1000,
        particles = {
            { name = "scr_indep_fireworks", effect = "scr_indep_firework_starburst", scale = 2.0, plusHeight = 50.0, randomizeXY = true, timeToNextShoot = 120 },
            { name = "proj_indep_firework", effect = "scr_indep_firework_grd_burst", scale = 2.0, plusHeight = 50.0, randomizeXY = true, timeToNextShoot = 300 },
            { name = "proj_indep_firework", effect = "scr_indep_firework_air_burst", scale = 2.0, plusHeight = 50.0, randomizeXY = true, timeToNextShoot = 600 },
        },
    },
    [2] = {
        item = 'firework2',
        itemRemovable = true,
        command = '',
        shoots = 5,
        prop = "ind_prop_firework_02",
        timeToStart = 5000,
        timeBetweenShoots = 1500,
        particles = {
            { name = "scr_indep_fireworks",    effect = "scr_indep_firework_trailburst",    scale = 2.0, plusHeight = 10.0, randomizeXY = true, timeToNextShoot = 125 },
            { name = "proj_indep_firework_v2", effect = "scr_firework_indep_burst_rwb",     scale = 1.0, plusHeight = 50.0, randomizeXY = true, timeToNextShoot = 125 },
            { name = "proj_xmas_firework",     effect = "scr_firework_xmas_ring_burst_rgw", scale = 1.0, plusHeight = 50.0, randomizeXY = true, timeToNextShoot = 125 },
        },
    },
    [3] = {
        item = 'firework3',
        itemRemovable = true,
        command = '',
        shoots = 20,
        prop = "ind_prop_firework_03",
        timeToStart = 5000,
        timeBetweenShoots = 1000,
        particles = {
            { name = "proj_indep_firework",    effect = "scr_indep_firework_air_burst",        scale = 1.0, plusHeight = 50.0, randomizeXY = true, timeToNextShoot = 125 },
            { name = "proj_indep_firework_v2", effect = "scr_firework_indep_spiral_burst_rwb", scale = 1.0, plusHeight = 50.0, randomizeXY = true, timeToNextShoot = 125 },
            { name = "proj_indep_firework_v2", effect = "scr_firework_indep_repeat_burst_rwb", scale = 1.0, plusHeight = 50.0, randomizeXY = true, timeToNextShoot = 125 },
            { name = "scr_indep_fireworks",    effect = "scr_indep_firework_starburst",        scale = 1.0, plusHeight = 50.0, randomizeXY = true, timeToNextShoot = 125 },
        },
    },
    [4] = {
        item = 'firework4',
        itemRemovable = true,
        command = '',
        shoots = 20,
        prop = "ind_prop_firework_04",
        timeToStart = 5000,
        timeBetweenShoots = 1000,
        particles = {
            { name = "scr_indep_fireworks", effect = "scr_indep_firework_trailburst", scale = 4.0, plusHeight = 50.0, randomizeXY = true, timeToNextShoot = 10 },
        },
    },
    [5] = {
        item = 'firework5',
        itemRemovable = false,
        command = '',
        shoots = 80,
        prop = "ind_prop_firework_04",
        timeToStart = 3500,
        timeBetweenShoots = 700,
        particles = {
            { name = "scr_indep_fireworks", effect = "scr_indep_firework_fountain", scale = 0.25, plusHeight = 0.25, randomizeXY = false, timeToNextShoot = 500 },
        },
    },
}
