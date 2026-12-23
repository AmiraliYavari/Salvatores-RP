Config = {}

Config.MenuItems = {
    [1] = {
        id = 'citizen',
        title = 'Fast menu',
        icon = '#citizen',
        items = {
            {
                id          = 'nearplate',
                title       = 'Copy Near Vehicle Plate',
                icon        = '#vehicle',
                type        = 'client',
                event       = 'copynearplate',
                shouldClose = true,
            },
            {
                id          = 'HEX',
                title       = 'Copy Steam Hex',
                icon        = '#steam',
                type        = 'client',
                event       = 'copyhex',
                shouldClose = true,
            },

        }
    },


    [2] = {

        id = 'gps',
        title = 'GPS Menu',
        icon = '#map-location',
        items = {

            {

                id          = 'sendalert',
                title       = 'Send Alert',
                icon        = '#map-location-dot',
                type        = 'client',
                event       = 'sendalert',
                shouldClose = true,

            },
            {

                id          = 'sendlockme',
                title       = 'Send LocMe',
                icon        = '#location-pin',
                type        = 'client',
                event       = 'sendlockme',
                shouldClose = true,

            },


        },
    }

}
