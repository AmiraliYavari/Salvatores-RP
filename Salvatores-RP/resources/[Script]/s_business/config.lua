Config = {}

Config.Businesses = {
    ["oclub"] = {
        name = "Ocean Club",
        usePed = false, -- Change this to false if you want to use a prop
        -- pedModel = "a_m_m_business_01",                                -- Replace with the desired ped model
        -- coords = vec4(-1855.755859, -1195.827148, 14.200129, 159.898575), -- Replace with the actual coordinates
        menuImage = "oclub.png",                                  -- The image file in the html folder
        propCoords = vec3(-1855.755859, -1195.827148, 14.200129), -- Prop location
        distance = 2.0,                                           -- Prop location
    },
    ["catcafe"] = {
        name = "Cat Cafe",
        usePed = false,
        menuImage = "catcafe.png",
        propCoords = vec3(-583.892273, -1061.483154, 22.378920),
        distance = 2.0,
    },
    ["vanilla"] = {
        name = "Vanilla",
        usePed = false,
        menuImage = "vanilla.png",
        propCoords = vec3(128.420883, -1283.568604, 29.503910),
        distance = 2.5,
    },
    ["hookah"] = {
        name = "Hookah",
        usePed = false,
        menuImage = "hookah.png",
        propCoords = vec3(94.555664, 201.381180, 108.92752),
        distance = 2.5,
    },
    ["bahamas"] = {
        name = "Bahamas",
        usePed = false,
        menuImage = "bahamas.png",
        propCoords = vec3(-1380.799561, -597.362061, 30.435045),
        distance = 2.5,
    },
    ["lost"] = {
        name = "Lost",
        usePed = false,
        menuImage = "lost.png",
        propCoords = vec3(2513.355225, 4098.416016, 38.688663),
        distance = 2.5,
    },
    ["hookah"] = {
        name = "Hookah",
        usePed = false,
        menuImage = "hookah.png",
        propCoords = vec3(94.553444, 201.381989, 108.897552),
        distance = 2.5,
    },
    ["tequilala"] = {
        name = "tequilala",
        usePed = false,
        menuImage = "tequilala.png",
        propCoords = vec3(-560.967712, 283.725464, 82.857773),
        distance = 2.5,
    },

    -- For Adding more Businesses follow the below method
    --[[   ["burger_shot"] = {
        name = "BurgerShot",
        usePed = true,  -- Change this to false if you want to use a prop
        pedModel = 'a_m_m_business_01',  -- Example ped model
        coords = vector3(123.0, -456.0, 78.0),  -- Ped location
        menuImage = "uwu.png",  -- Image for the menu
        propModel = "prop_bahammenu",  -- Prop model to be used if usePed is false
        propCoords = vector3(124.0, -455.0, 78.0),  -- Prop location
    }, ]]
    -- Add more businesses as needed
}
