Config = {}
ESX = exports['essentialmode']:getSharedObject()


Config.TokenItem = "gametoken"
Config.TokenPrice = "15"
Config.PaymentType = "cash" -- cash, bank


Config.shops = {
    {
        model = 'ig_jimmydisanto',
        coords = vec4(-1848.371582, -1235.757324, 12.051677, 319.23),
        scenario = 'WORLD_HUMAN_CLIPBOARD',
        icon = 'fas fa-cart-shopping'
    }
}


Config.games = {
    {
        label = "Pacman",
        args = "http://slvcollective.ir/arcade/PACMAN/",
        object = { 'ch_prop_arcade_street_01d', 'ch_prop_arcade_street_01b', 'ch_prop_arcade_street_01c', 'ch_prop_arcade_street_01a' }
    },
    {
        label = "Tetris",
        args = "http://slvcollective.ir/arcade/TetrisGL/",
        object = { 'ch_prop_arcade_wizard_01a' }
    },
    {
        label = "Nintendo",
        args = "http://slvcollective.ir/arcade/Nintendo/",
        object = { 'ch_prop_arcade_invade_01a' }
    },
    {
        label = "FlappyParrot",
        args = "http://slvcollective.ir/arcade/FlappyParrot/",
        object = { 'ch_prop_arcade_space_01a' }
    },
    {
        label = 'Sega',
        args = ' http://slvcollective.ir/arcade/Sega/',
        object = { 'ch_prop_arcade_degenatron_01a' }
    },
}

Config.hacks = {
    {
        label = "Lockpick",
        icon = 'fa-regular fa-circle',
        action = function()
            exports['ps-ui']:Circle(function(success)
                if success then
                    QBCore.Functions.Notify("You opened the lock", "success")
                else
                    QBCore.Functions.Notify("You closed the lock", "error")
                end
            end, 2, 20) -- NumberOfCircles, MS
        end
    },
}
