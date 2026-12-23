Config = {
    Core = 'ESX',         -- 'ESX' / 'QBCORE' | Other core setting on the 'core' folder.
    TextUI = 'ox_lib',    -- 'ox_lib' / 'okokTextUI' / 'ESXTextUI' / 'QBDrawText' // Custom can be add in the cl_utils.lua!!!
    SteamName = true,     -- true = Steam name | false = character name
    Marker = { use = true, marker = 20, bobUpAndDown = true, rotate = false, size = { 0.3, 0.2, 0.2 }, rgb = { 15, 100, 210 } },
    DisableControls = { 22 },
    DemageModifier = { Use = false, Basic = 0.25, Glove = 0.15 },
    TimeToBet = 30,

    Areas = {
        ['TEQUILA BOXING'] = {
            Time = 60,
            Start = vec3(-562.26, 290.50, 77.68),
            Player1 = vec4(-553.73, 286.19, 78.53, 126.58),
            Player2 = vec4(-559.37, 281.85, 78.53, 311.28),
        },

        ['BEACH BOXING'] = {
            Time = 60,
            Start = vec3(1619.54, 4833.99, 27.00),
            Player1 = vec4(1618.95, 4841.30, 23.72, 324.61),
            Player2 = vec4(1627.12, 4852.37, 23.68, 141.74),
        },
    },

    -----------------------------------------------------------
    -----------------------| TRANSLATE |-----------------------
    -----------------------------------------------------------

    MoneyForm = '$', -- Money form

    Locales = {
        Male = 'Male',
        Female = 'Female',
    },

    MenuOpen = { '[E] - Boxing Menu', 38 }, -- Label, control1

    -- Notify function EDITABLE >> cl_utils.lua
    Notify = {
        [1] = { "Boxing", "You're already joined!", 5000, "error" },
        [2] = { "Boxing", "The opponent has left the party.", 5000, "info" },
        [3] = { "Boxing", "You already bet!", 5000, "error" },
        [4] = { "Boxing", "You have made a successful bet: <b>", 5000, "success" },
        [5] = { "Boxing", "You got back the bet amount:", 5000, "info" },
        [6] = { "Boxing", "You do not have enough money.", 5000, "error" },
        [7] = { "Boxing", "You got:", 5000, "success" },
        [8] = { "Boxing", "You didn't win.", 5000, "error" },
    }
}
