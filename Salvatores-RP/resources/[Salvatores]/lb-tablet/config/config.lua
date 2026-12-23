Config = {}
Config.Debug = false -- Set to true to enable debug mode

Config.DatabaseChecker = {}
Config.DatabaseChecker.Enabled = true -- if true, the tablet will check the database for any issues and fix them if possible
Config.DatabaseChecker.AutoFix = true -- if true, the tablet will automatically fix any issues & add new tables if needed

Config.LBPhone = true               -- Set to false if you don't want to link lb-phone to lb-tablet

Config.OpenCommand = "tablet"         -- the command to open the tablet. can be set to false to disable

Config.Logs = {}
Config.Logs.Enabled = false
Config.Logs.Service = "discord" -- fivemanage, discord or ox_lib. if discord, set your webhook in server/apiKeys.lua
Config.Logs.Avatar = false      -- attempt to get the player's avatar for discord logging?
Config.Logs.Dataset = "default" -- fivemanage dataset
Config.Logs.Actions = {
    TakePhoto = true,
    Police = true,
    Ambulance = true,
    Dispatch = true
}

--[[ FRAMEWORK OPTIONS ]] --
Config.Framework = "esx"
--[[
    Supported frameworks:
        * esx: es_extended, https://github.com/esx-framework/esx-legacy
        * qb: qb-core, https://github.com/qbcore-framework/qb-core
        * qbox: qbox, https://github.com/Qbox-project/qbx_core
        * standalone: no framework, standalone framework using the registration database by default
]]

Config.BillingScript = false --[[
    Supported options:
        * auto
        * framework
        * vivum
]]

Config.RegistrationApp = false                          -- add an app that lets players create their own characters, vehicles etc? useful for standalone servers

Config.HousingScript = false
Config.JailScript = false
--[[
    Supported jail scripts:
        * auto: automatically detect the jail script (recommended)
        * qalle: esx-qalle-jail https://github.com/qalle-git/esx-qalle-jail
        * esx: esx_jail https://github.com/esx-community/esx_jail
        * pickle: pickle_prisons https://github.com/PickleModifications/pickle_prisons
        * qb: qb-prison https://github.com/qbcore-framework/qb-prison
        * xt: xt-prison
        * qbox: qbx_prison
        * rcore: rcore_prison
]]

Config.Genders = "auto"
-- Config.Genders = {
--     {
--         label = "Male",
--         value = "m"
--     },
--     {
--         label = "Female",
--         value = "f"
--     }
-- }

Config.Item = {}
Config.Item.Require = true        -- require a tablet item to use the tablet
Config.Item.Name = "tablet"        -- name of the tablet item
Config.Item.Inventory = "auto"
Config.RequireItemDutyBlips = false -- require a tablet item to be shown on duty blips?
Config.DutyBlipOptions = {
    Show = false,                   -- show blips for players on duty on the in-game map?
    Category = 7,
    Sprite = 1,
    Color = 0,
    FriendIndicator = true,
    Outline = false,
    OutlineColour = { 93, 182, 229 },
    Scale = 0.9,
    ShortRange = true,
    ShowHeading = true,
    Name = "{name} - {callsign}",
    VehicleTypes = {
        car = 56,
        bike = 226,
        heli = 64,
        boat = 455,
        plane = 423,
    }
}

Config.AutoCreateEmail = false
Config.EmailDomain = "salvatoresrp.ir"
Config.DobFormat = "YYYY-MM-DD"   -- default for qb-core

--[[ LANGUAGE OPTIONS ]]    --
Config.DefaultLocale = "en"
Config.DateLocale = "en-US"                     -- https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/Intl/DateTimeFormat/DateTimeFormat
Config.DateFormat = "auto"  -- auto: use the date format from the locale, or set a custom format (e.g. "DDDD, MMMM DD")
Config.CurrencyFormat = "$%s"

--[[ VOICE OPTIONS ]]                              --
Config.Voice = {}
Config.Voice.RecordNearby = true                   -- Should video & audio recording include nearby players?

--[[ ENTITY OPTIONS ]]                             --
Config.TabletModel = `lb_tablet_prop`                                   -- the prop of the tablet, if you want to use a custom tablet model, you can change this here
Config.TabletRotation = vector3(0.0, 180.0, 0.0)   -- the rotation of the tablet when attached to a player
Config.TabletOffset = vector3(0.05, -0.005, -0.04) -- the offset of the tablet when attached to a player
Config.ServerSideSpawn = false                     -- should the tablet entity be spawned on the server?

--[[ MISC OPTIONS ]]                               --
Config.KeepInput = true                            -- keep input when nui is focused (meaning you can walk around etc)
Config.DisableFocusTalking = true                  -- disable the focus key (default ALT) when talking in-game? Potentially fixes issues with PTT getting stuck (open mic)
Config.SyncFlashlight = true                       -- should flashlight be synced between players?
Config.AutoDeleteNotifications = true              -- true = delete 1 week old notifications, false = keep all notifications. you can also set to a number (in hours) to delete after that time
Config.FadeOutsideTablet = true                    -- should the tablet fade when the cursor is outside of the tablet?
Config.EvidenceStash = false                        -- allow players to store evidence for cases in the tablet?
Config.DutyBlipInterval = 5000                     -- how often should duty blips update? in milliseconds

Config.RequireDutyMDT = false                       -- require being on duty to be able to use work apps?

Config.LiveEdit = {}
Config.LiveEdit.Enabled = false
Config.LiveEdit.UpdateInterval = 250  -- how often (in ms) to update the live edit state?

--[[ DISPATCH OPTIONS ]]              --
Config.RequireDutyDispatch = true     -- require being on duty to see dispatch notifications?

Config.DispatchEnabled = false         -- enable dispatch?
Config.DispatchVisible = false         -- should the dispatch be visible? If false, you will only see dispatch in the MDT apps
Config.DispatchPosition = "right"     -- position of the dispatch notifications (left / right)
Config.DispatchCompatibility = true   -- add dispatch exports & events from other dispatch/mdt scripts? (note: this may not work with all scripts, we strongly recommend using the lb-tablet exports directly)
Config.AllowClientDispatch = false     -- add client-sided exports for dispatch? (note: this allows modders to trigger dispatches, but may be needed for some scripts)
Config.ShowDispatchWithoutItem = false -- show dispatch even if the player doesn't have a tablet item?
Config.DispatchUpdateZIndex = true    -- set the z-index to 99 when a dispatch comes in? this makes the dispatch appear over other UIs.
Config.HideDispatchWhenDead = true
Config.DispatchBlip = {
    Enabled = false,                 -- allow creating blips for dispatches
    Default = {
        Enabled = false,             -- automatically create a blip for dispatches if one has not been provided?
        Sprite = 161,               -- https://docs.fivem.net/docs/game-references/blips/#blips
        Color = 1,                  -- https://docs.fivem.net/docs/game-references/blips/#blip-colors
        Size = 1.5,
        ShortRange = false,         -- show blip only when close to it?
        Label = "{dispatch_title}", -- Available placeholders: {dispatch_title}, {id}, {priority}
    }
}

Config.BaseDispatch = {}
Config.BaseDispatch.Enabled = false        -- enable the base dispatch system? calls for e.g. hijacking, shooting, etc
Config.BaseDispatch.Debug = true         -- draw a line to the witness?
Config.BaseDispatch.RequireWitness = false -- require a witness (NPC) to trigger dispatch?
Config.BaseDispatch.RequireLos = false     -- require line of sight from the witness to the player to trigger dispatch?
Config.BaseDispatch.MaxDistance = 100     -- maximum distance from the player to the witness to trigger dispatch
Config.BaseDispatch.CallPolice = false     -- should a nearby NPC call the police when a dispatch is triggered?
Config.BaseDispatch.Chance = 100          -- chance of a dispatch being triggered (0-100)
Config.BaseDispatch.IgnorePolice = true   -- don't add dispatches if a police caused them?
Config.BaseDispatch.Actions = {
    --[[
        To disable an action, set it to false.
        Options:
            - police: boolean -- should the police be notified?
            - ambulance: boolean -- should the ambulance be notified?
            - chance: number -- chance of the action being triggered (0-100)
            - cooldown: number -- how often this action can be triggered by each player
            - serverCooldown: number -- how often this action can be triggered (server-wide cooldown)
            - dispatch
                - priority: "low" | "medium" | "high"
                - time: number -- how long the dispatch should be visible (in seconds)
                - sound: string
    ]]
    CarJacking = {
        police = true,
        ambulance = false,
        cooldown = 0,
        serverCooldown = 0,
        dispatch = {
            priority = "medium",
            time = 120,
        },
    },
    VehicleTheft = {
        police = true,
        ambulance = false,
        cooldown = 0,
        serverCooldown = 0,
        dispatch = {
            priority = "medium",
            time = 120,
        },
    },
    Explosion = {
        police = true,
        ambulance = true,
        serverCooldown = 10,
        ignoredExplosions = { -- https://docs.fivem.net/natives/?_0xE3AD2BDBAEE269AC
            11, 12, 13, 14, 18, 19, 20, 21, 22, 23, 24, 25, 38, 39, 77,
        },
        dispatch = {
            priority = "medium",
            time = 180,
        },
    },
    Gunshot = {
        police = true,
        ambulance = true,
        cooldown = 60,
        serverCooldown = 60,
        ignoredWeaponGroups = { -- https://docs.fivem.net/natives/?_0xC3287EE3050FB74C
            "DIGISCANNER",
            "FIREEXTINGUISHER",
            "HACKINGDEVICE",
            "METALDETECTOR",
            "NIGHTVISION",
            "PARACHUTE",
            "PETROLCAN",
            "STUNGUN",
            "TRANQILIZER",
            "UNARMED",
            "UNKNOWN"
        },
        dispatch = {
            priority = "high",
            time = 300,
        },
    },
    Armed = {
        police = true,
        ambulance = false,
        cooldown = 120,
        serverCooldown = 0,
        ignoredWeaponGroups = { -- https://docs.fivem.net/natives/?_0xC3287EE3050FB74C
            "DIGISCANNER",
            "FIREEXTINGUISHER",
            "HACKINGDEVICE",
            "METALDETECTOR",
            "NIGHTVISION",
            "PARACHUTE",
            "PETROLCAN",
            "STUNGUN",
            "TRANQILIZER",
            "UNARMED",
            "UNKNOWN"
        },
        dispatch = {
            priority = "medium",
            time = 120,
        },
    },
}

Config.RealTime = true              -- if true, the time will use real life time depending on where the user lives, if false, the time will be the ingame time.
Config.CustomTime = false           -- NOTE: set Config.RealTime to false if using this. you can set this to a function that returns custom time, as a table: { hour = 0-23, minute = 0-59 }

Config.FrameColor = "#ffffff"       -- This is the color of the tablet frame. Default (#39334d) is purple.
Config.AllowFrameColorChange = true -- Allow players to change the color of their tablet frame?

Config.AllowExternal = {            -- allow people to upload external images? (note: this means they can upload nsfw/gore etc)
    Police = true,
    Ambulance = true,
    Registration = true,
    Gallery = true,
    Mail = false,
    Other = false,
}

-- Blacklisted domains for external images. You will not be able to upload from these domains.
Config.ExternalBlacklistedDomains = {
    "imgur.com",
    "discord.com",
    "discordapp.com",
}

-- Whitelisted domains for external images. If this is not empty/nil/false, you will only be able to upload images from these domains.
Config.ExternalWhitelistedDomains = {
    -- "fivemanage.com",
    -- "fmfile.com",
}

-- Set to false/empty to disable
Config.UploadWhitelistedDomains = { -- domains that are allowed to upload images to the phone (prevent using devtools to upload images)
    "fivemanage.com",
    "fmfile.com",
    "cfx.re", -- lb-upload
    "salvatoresrp.ir"
}

Config.ShowLocationsInDispatch = true -- show locations in the police & ambulance dispatches?
Config.Locations = {                  -- Locations that'll appear in the maps app
    {
        position = vector2(428.9, -984.5),
        name = "LSPD",
        description = "Los Santos Police Department",
        icon = "https://cdn-icons-png.flaticon.com/512/7211/7211100.png",
    },
    {
        position = vector2(304.2, -587.0),
        name = "Pillbox",
        description = "Pillbox Medical Hospital",
        icon = "https://cdn-icons-png.flaticon.com/128/1032/1032989.png",
    },
}

Config.Locales = { -- If your desired language isn't here, you may contribute at https://github.com/lbphone/lb-tablet-locales
    {
        locale = "en",
        name = "English"
    },
    {
        locale = "ar",
        name = "عربي"
    },
    {
        locale = "tr",
        name = "Türkçe"
    },
}

-- See https://docs.lbscripts.com/tablet/script-integration/custom-apps/
-- Required fields:
--  identifier: The identifier of the app (string)
--  name: The name of the app (string)
-- Optional fields:
--  description: The description of the app (string)
--  icon: The icon of the app (string)
--  price: The price of the app (number)
--  images: An array of images for the app (string[])
--  developer: The developer of the app (string)
--  size: The size of the app, in kB (number)
--  ui: The URL of the app (string)
--  defaultApp: Whether the app is a default app (boolean)
-- Actions:
--  onInstall: A function that is called when the app is installed
--  onOpen: A function that is called when the app is opened
--  onClose: A function that is called when the app is closed
--  onUninstall: A function that is called when the app is uninstalled
Config.CustomApps = {}

--[[ SERVICES APP OPTIONS ]]               --
Config.Services = {}
Config.Services.MessageOffline = false      -- if true, players can message companies even if no one in the company is online
Config.Services.SeeEmployees = "everyone"                                 -- who should be able to see employees? they will see name, online status & phone number. options are: "everyone", "employees" or "none"
Config.Services.DeleteConversations = false -- allow employees to delete conversations?
Config.Services.Management = {
    Enabled = false, -- if true, employees & the boss can manage the companyW
    Duty = false,    -- if true, employees can go on/off duty
    -- Boss actions
    Deposit = false,  -- if true, the boss can deposit money into the company
    Withdraw = false, -- if true, the boss can withdraw money from the company
    Hire = false,     -- if true, the boss can hire employees
    Fire = false,     -- if true, the boss can fire employees
    Promote = false,  -- if true, the boss can promote employees
}

Config.Services.Companies = { -- the companies that are shown in the app
}

--[[ POLICE APP OPTIONS ]] --
Config.Police = {}

Config.Police.DutyBlips = false -- show blips for police officers on duty?

Config.Police.Callsign = {}
Config.Police.Callsign.AutoGenerate = true -- should a callsign be automatically generated when a police profile is created? please note that if you enable this after profiles have been created, the callsigns will not be updated
Config.Police.Callsign.Format = "Aa-1111" --[[
    Callsign format:
        * 1: number 0-9
        * A: uppercase letter A-Z
        * a: lowercase letter a-z
        * ^: escape character
]]
Config.Police.Callsign.RequireTemplate = true -- Require users to follow the format of the callsign template?
Config.Police.Callsign.AllowChange = false

Config.Police.Jail = {}
Config.Police.Jail.Refresh = false         -- should jail_time be updated by the tablet script? Set to false if you've fully configured your jail script to work with lb-tablet
Config.Police.Jail.Interval = 60          -- how often (in seconds) to update the jail time
Config.Police.Jail.CanUnjail = "auto"     -- auto: true if supported jail script, otherwise false
Config.Police.Jail.AllowJailJailed = false -- allow police to jail players that are already jailed? (meaning they exist in lbtablet_police_jail)

Config.Police.Charges = {}
Config.Police.Charges.CountMethod = "highest"                                     -- stack / highest, Should the charges stack or use the highest fine & jail amount?

Config.Police.Triangulation = {}
Config.Police.Triangulation.RequireCall = false   -- require the phone number being triangulated to be in a call?
Config.Police.Triangulation.CellTowerTime = 500   -- how many milliseconds between each cell tower when searching?
Config.Police.Triangulation.SuccessRate = 50      -- how many % that the phone number will be found
Config.Police.Triangulation.RangeMultiplier = 1.0 -- how much to multiply the cell tower range by when searching?

Config.Police.PhoneUnlock = {}
Config.Police.PhoneUnlock.Time = { 120, 240 } -- how many minutes should it take to unlock a phone? This is a range, randomized
Config.Police.PhoneUnlock.Chance = 50         -- how many % that the phone will be unlocked
Config.Police.PhoneUnlock.Attempts = 2        -- how many attempts should the police have to unlock a phone, in total?

Config.Police.Wiretapping = {}
Config.Police.Wiretapping.MinimumCallDuration = 0 -- how many seconds the call must be active before it can be listened to?

Config.Police.Profile = {}
Config.Police.Profile.Fields = {
    dob = true,
    phoneNumber = true,
    gender = true,
    job = true,
    identifier = true,
    fingerprint = false,
}

Config.Police.Profile.Involvement = {
    report = {
        officer = true,
        civilian = true,
        suspect = true
    },
    case = {
        officer = true,
        civilian = true,
        criminal = true
    }
}

-- Here you can add custom fields that will be shown in profiles in the police app.
-- You can either edit the `Queries.Users.FetchProfile` query to return the data, or you can modify the `GetCustomFields` function
Config.Police.Profile.CustomFields = {
    -- {
    --     label = "DNA",
    --     value = "dna"
    -- }
}

Config.Police.Vehicle = {}
Config.Police.Vehicle.Fields = {
    model = true,
    plate = true,
    color = true,
    location = false,
    owner = true,
}

-- Here you can add custom fields that will be shown in vehicles in the police app.
-- You can modify the `GetCustomFields` function to return the data
Config.Police.Vehicle.CustomFields = {
    -- {
    --     label = "Insurance",
    --     value = "insurance"
    -- }
}

Config.Police.AutoRegisterWeapons = {}
Config.Police.AutoRegisterWeapons.Enabled = false         -- automatically register weapons? this required a supported inventory (ox_inventory). Can be modified in server/custom/functions/registerWeapon.lua
Config.Police.AutoRegisterWeapons.AddUnregistered = false -- add unregistered weapons to the database?
Config.Police.AutoRegisterWeapons.IgnoreList = {
    "WEAPON_PETROLCAN"
}

Config.Police.Notifications = {
    NewBulletin = false,
    NewCase = false,
    NewReport = false,
    NewWarrant = false,
    NewChat = false,
    ChatMessage = false,
}

--[[
    Here you can set the offence classes & their color. Please note that you need to set the name of the class in the locales, e.g. in config/locales/en.json
    Available colors:
        grey    - #8e8e93
        blue    - #0a84ff
        green   - #32d74b
        red     - #ff3b30
        orange  - #ff9d0a
        yellow  - #cca250
        pink    - #ff3b30
        purple  - #af52de
        brown   - #a2845e
        navy    - #0a84ff
        cyan    - 5ac8fa
--]]

Config.Police.OffenceClasses = {
    infraction = "green",
    misdemeanor = "orange",
    felony = "red"
}

Config.Police.AdminPermissions = {
    logs = {
        view = true
    },
    bulletin = {
        pin = true,
        delete = true
    },
    case = {
        delete = true
    },
    warrant = {
        delete = true
    },
    report = {
        delete = true
    }
}

Config.Police.Permissions = {
    ["police"] = {
        home = {
            view = 0,
        },
        dispatch = {
            view = 0,
            delete = 7,
        },
        unit = {
            view = 0,
            edit = 6,
            create = 8,
            delete = 8,
        },
        profile = {
            edit = 4,
            view = 0,
        },
        vehicle = {
            edit = 4,
            view = 0
        },
        property = {
            edit = 16,
            view = 20,
        },
        weapon = {
            create = 16,
            delete = 16,
            edit = 16,
            view = 20,
        },
        report = {
            create = 4,
            edit = 10,
            delete = 20,
            view = 0
        },
        case = {
            create = 4,
            edit = 10,
            delete = 20,
            view = 0,
            fine = 20,
        },
        warrant = {
            create = 4,
            edit = 10,
            delete = 20,
            view = 0
        },
        offence = {
            create = 20,
            edit = 20,
            delete = 20,
            view = 20
        },
        employee = {
            view = 12,
        },
        chat = {
            create = 16,
            edit = 16,
            kick = 16,
            invite = 16,
            view = 20
        },
        jail = {
            create = 16,
            edit = 16,
            unjail = 16,
            view = 20
        },
        phone = {
            view = 20,
            triangulate = 20,
            unlock = 20,
            createWiretap = 20,
            removeWiretap = 20, -- you can always remove your own wiretaps
            listenWiretap = 20,
            callHistory = 20,
        },
        logs = {
            view = 10,
        },
        tag = {
            create = 20,
            delete = 20,
        },
        license = {
            revoke = 20,
            add = 20,
            view = 0
        },
        bulletin = {
            create = 20,
            pin = 20,
            delete = 20, -- you are always able to delete your own bulletins
            edit = 20,   -- you can always edit your own bulletins
            view = 0
        },
        stash = {
            view = 2,
        }
    },
    ["mt"] = {
        home = {
            view = 0,
        },
        dispatch = {
            view = 0,
            delete = 7,
        },
        unit = {
            view = 0,
            edit = 4,
            create = 2,
            delete = 4,
        },
        profile = {
            edit = 8,
            view = 0,
        },
        vehicle = {
            edit = 8,
            view = 0
        },
        property = {
            edit = 16,
            view = 20,
        },
        weapon = {
            create = 16,
            delete = 16,
            edit = 16,
            view = 20,
        },
        report = {
            create = 5,
            edit = 5,
            delete = 20,
            view = 0
        },
        case = {
            create = 9,
            edit = 9,
            delete = 20,
            view = 0,
            fine = 20,
        },
        warrant = {
            create = 5,
            edit = 8,
            delete = 20,
            view = 0
        },
        offence = {
            create = 20,
            edit = 20,
            delete = 20,
            view = 20
        },
        employee = {
            view = 12,
        },
        chat = {
            create = 16,
            edit = 16,
            kick = 16,
            invite = 16,
            view = 20
        },
        jail = {
            create = 16,
            edit = 16,
            unjail = 16,
            view = 20
        },
        phone = {
            view = 20,
            triangulate = 20,
            unlock = 20,
            createWiretap = 20,
            removeWiretap = 20, -- you can always remove your own wiretaps
            listenWiretap = 20,
            callHistory = 20,
        },
        logs = {
            view = 12,
        },
        tag = {
            create = 20,
            delete = 20,
        },
        license = {
            revoke = 20,
            add = 20,
            view = 0
        },
        bulletin = {
            create = 20,
            pin = 20,
            delete = 20, -- you are always able to delete your own bulletins
            edit = 20,   -- you can always edit your own bulletins
            view = 0
        },
        stash = {
            view = 2,
        }
    },
    ["sheriff"] = {
        home = {
            view = 0,
        },
        dispatch = {
            view = 0,
            delete = 8,
        },
        unit = {
            view = 0,
            edit = 6,
            create = 8,
            delete = 8,
        },
        profile = {
            edit = 4,
            view = 0,
        },
        vehicle = {
            edit = 4,
            view = 0
        },
        property = {
            edit = 16,
            view = 20,
        },
        weapon = {
            create = 16,
            delete = 16,
            edit = 16,
            view = 20,
        },
        report = {
            create = 4,
            edit = 10,
            delete = 20,
            view = 0
        },
        case = {
            create = 7,
            edit = 10,
            delete = 20,
            view = 0,
            fine = 20,
        },
        warrant = {
            create = 7,
            edit = 10,
            delete = 20,
            view = 0
        },
        offence = {
            create = 20,
            edit = 20,
            delete = 20,
            view = 20
        },
        employee = {
            view = 10,
        },
        chat = {
            create = 16,
            edit = 16,
            kick = 16,
            invite = 16,
            view = 20
        },
        jail = {
            create = 16,
            edit = 16,
            unjail = 16,
            view = 20
        },
        phone = {
            view = 20,
            triangulate = 20,
            unlock = 20,
            createWiretap = 20,
            removeWiretap = 20, -- you can always remove your own wiretaps
            listenWiretap = 20,
            callHistory = 20,
        },
        logs = {
            view = 10,
        },
        tag = {
            create = 20,
            delete = 20,
        },
        license = {
            revoke = 20,
            add = 20,
            view = 0
        },
        bulletin = {
            create = 20,
            pin = 20,
            delete = 20, -- you are always able to delete your own bulletins
            edit = 20,   -- you can always edit your own bulletins
            view = 0
        },
        stash = {
            view = 2,
        }
    },
    ["justice"] = {
        home = {
            view = 0,
        },
        dispatch = {
            view = 0,
            delete = 20,
        },
        unit = {
            view = 0,
            edit = 20,
            create = 20,
            delete = 20,
        },
        profile = {
            edit = 4,
            view = 0,
        },
        vehicle = {
            edit = 4,
            view = 0
        },
        property = {
            edit = 16,
            view = 20,
        },
        weapon = {
            create = 16,
            delete = 16,
            edit = 16,
            view = 20,
        },
        report = {
            create = 1,
            edit = 4,
            delete = 4,
            view = 0
        },
        case = {
            create = 2,
            edit = 4,
            delete = 4,
            view = 0,
            fine = 20,
        },
        warrant = {
            create = 2,
            edit = 4,
            delete = 4,
            view = 0
        },
        offence = {
            create = 20,
            edit = 20,
            delete = 20,
            view = 20
        },
        employee = {
            view = 10,
        },
        chat = {
            create = 16,
            edit = 16,
            kick = 16,
            invite = 16,
            view = 20
        },
        jail = {
            create = 16,
            edit = 16,
            unjail = 16,
            view = 20
        },
        phone = {
            view = 6,
            triangulate = 6,
            unlock = 6,
            createWiretap = 6,
            removeWiretap = 6, -- you can always remove your own wiretaps
            listenWiretap = 6,
            callHistory = 6,
        },
        logs = {
            view = 12,
        },
        tag = {
            create = 12,
            delete = 12,
        },
        license = {
            revoke = 20,
            add = 20,
            view = 0
        },
        bulletin = {
            create = 12,
            pin = 12,
            delete = 12, -- you are always able to delete your own bulletins
            edit = 12,   -- you can always edit your own bulletins
            view = 0
        },
        stash = {
            view = 2,
        }
    },
    ["fbi"] = {
        home = {
            view = 0,
        },
        dispatch = {
            view = 0,
            delete = 20,
        },
        unit = {
            view = 0,
            edit = 20,
            create = 20,
            delete = 20,
        },
        profile = {
            edit = 4,
            view = 0,
        },
        vehicle = {
            edit = 4,
            view = 0
        },
        property = {
            edit = 16,
            view = 20,
        },
        weapon = {
            create = 16,
            delete = 16,
            edit = 16,
            view = 20,
        },
        report = {
            create = 3,
            edit = 20,
            delete = 20,
            view = 0
        },
        case = {
            create = 3,
            edit = 20,
            delete = 20,
            view = 0,
            fine = 20,
        },
        warrant = {
            create = 3,
            edit = 20,
            delete = 20,
            view = 0
        },
        offence = {
            create = 20,
            edit = 20,
            delete = 20,
            view = 20
        },
        employee = {
            view = 5,
        },
        chat = {
            create = 16,
            edit = 16,
            kick = 16,
            invite = 16,
            view = 20
        },
        jail = {
            create = 16,
            edit = 16,
            unjail = 16,
            view = 20
        },
        phone = {
            view = 4,
            triangulate = 4,
            unlock = 4,
            createWiretap = 4,
            removeWiretap = 4, -- you can always remove your own wiretaps
            listenWiretap = 4,
            callHistory = 4,
        },
        logs = {
            view = 5,
        },
        tag = {
            create = 20,
            delete = 20,
        },
        license = {
            revoke = 20,
            add = 20,
            view = 0
        },
        bulletin = {
            create = 10,
            pin = 10,
            delete = 10, -- you are always able to delete your own bulletins
            edit = 10,   -- you can always edit your own bulletins
            view = 0
        },
        stash = {
            view = 2,
        }
    },
    ["government"] = {
        home = {
            view = 0,
        },
        dispatch = {
            view = 0,
            delete = 2,
        },
        unit = {
            view = 0,
            edit = 2,
            create = 2,
            delete = 2,
        },
        profile = {
            edit = 2,
            view = 0,
        },
        vehicle = {
            edit = 2,
            view = 0
        },
        property = {
            edit = 16,
            view = 20,
        },
        weapon = {
            create = 16,
            delete = 16,
            edit = 16,
            view = 20,
        },
        report = {
            create = 2,
            edit = 2,
            delete = 2,
            view = 0
        },
        case = {
            create = 2,
            edit = 2,
            delete = 2,
            view = 0,
            fine = 20,
        },
        warrant = {
            create = 2,
            edit = 2,
            delete = 2,
            view = 0
        },
        offence = {
            create = 20,
            edit = 20,
            delete = 20,
            view = 20
        },
        employee = {
            view = 2,
        },
        chat = {
            create = 16,
            edit = 16,
            kick = 16,
            invite = 16,
            view = 20
        },
        jail = {
            create = 16,
            edit = 16,
            unjail = 16,
            view = 20
        },
        phone = {
            view = 2,
            triangulate = 2,
            unlock = 2,
            createWiretap = 2,
            removeWiretap = 2, -- you can always remove your own wiretaps
            listenWiretap = 2,
            callHistory = 2,
        },
        logs = {
            view = 2,
        },
        tag = {
            create = 3,
            delete = 3,
        },
        license = {
            revoke = 20,
            add = 20,
            view = 0
        },
        bulletin = {
            create = 3,
            pin = 3,
            delete = 3, -- you are always able to delete your own bulletins
            edit = 3,   -- you can always edit your own bulletins
            view = 0
        },
        stash = {
            view = 2,
        }
    },
}

Config.Police.Header = {
    Logo = "./assets/img/icons/police/logo.png",
    Title = "Los Santos Police Department",
    Subtitle = "Mobile Police Terminal"
}

Config.Police.ReportTypes = {
    "Assault",
    "Robbery",
    "Burglary",
    "Theft",
    "Fraud",
    "Homicide",
    "Kidnapping",
    "Arson",
    "Vandalism",
    "Drug Offense",
    "Traffic Violation",
    "Domestic Violence",
    "Cybercrime",
    "Weapons Violation",
    "Public Disturbance",
    "Trespassing",
    "Harassment",
    "Missing Person",
    "Extortion",
    "Identity Theft",
    "Interrogation",
    "Other"
}

Config.Police.WarrantTypes = {
    "Arrest Warrant",
    "Search Warrant",
    "Bench Warrant",
    "Extradition Warrant",
    "Probation Violation Warrant",
    "Material Witness Warrant",
    "Execution Warrant",
    "Parole Violation Warrant"
}

Config.Police.WarrantStatuses = {
    active = {
        color = "red",
        label = "Active"
    },
    cancelled = {
        color = "orange",
        label = "Cancelled"
    },
    expired = {
        color = "red",
        label = "Expired"
    },
}

Config.Police.DefaultUnitStatus = "available"
Config.Police.UnitStatuses = {
    available = {
        label = "Available",
        color = "green",
    },
    busy = {
        label = "Busy",
        color = "red",
    },
    at_station = {
        label = "At Station",
        color = "blue",
    },
    on_call = {
        label = "On Call",
        color = "yellow",
    }
}

Config.Police.DefaultUnits = {
    -- {
    --     name = "Unit 1",
    --     status = "available",
    -- },
}

Config.Police.Templates = {
    Report = "# Report template\n\n**Date:**\n**Reported By:** (Name & Callsign / Badge number)\n\n**Incident Details:**\n**Evidence Collected:**\n**Actions Taken:**\n\n**Additional Notes:**",
    Case = "# Case template\n\n**Date Opened:**\n**Filed by:** (Name & Callsign / Badge number)\n\n**Incident Details:**\n**Key Evidence:**\n**Investigation Progress:**\n\n**Additional Notes:**",
    Warrant = "# Warrant template\n\n**Date Issued:**\n**Requested By:** (Name & Callsign / Badge number)\n\n**Reason:**\n**Location / Target:**\n**Execution Details:**\n\n**Additional Notes:**"
}

--[[ AMBULANCE APP OPTIONS ]] --
Config.Ambulance = {}

Config.Ambulance.DutyBlips = false -- show blips for ambulance/doctors that are on duty?

Config.Ambulance.Header = {
    Logo = "./assets/img/icons/ambulance/logo.png",
    Title = " Santos Medical Services",
    Subtitle = "Mobile Database Terminal"
}

Config.Ambulance.Profile = {}
Config.Ambulance.Profile.Fields = {
    dob = true,
    phoneNumber = true,
    gender = true,
    height = true,
    bloodType = true,
    identifier = false,
    fingerprint = false,
}

Config.Ambulance.Callsign = {}
Config.Ambulance.Callsign.AutoGenerate = true -- should a callsign be automatically generated when a Ambulance profile is created? please note that if you enable this after profiles have been created, the callsigns will not be updated
Config.Ambulance.Callsign.Format = "Aa-1111" --[[
    Callsign format:
        * 1: number 0-9
        * A: uppercase letter A-Z
        * a: lowercase letter a-z
        * ^: escape character
]]
Config.Ambulance.Callsign.RequireTemplate = true -- Require users to follow the format of the callsign template?
Config.Ambulance.Callsign.AllowChange = false

Config.Ambulance.Notifications = {
    NewBulletin = false,
    NewChat = false,
    NewReport = false,
    ChatMessage = false,
}

Config.Ambulance.ReportTypes = {
    "Injury",
    "Illness",
    "Vehicle Accident",
    "Overdose",
    "Cardiac Arrest",
    "Stroke",
    "Respiratory Distress",
    "Burn Injury",
    "Fall Injury",
    "Drowning",
    "Poisoning",
    "Seizure",
    "Trauma",
    "Allergic Reaction",
    "Shock",
    "Heatstroke",
    "Hypothermia",
    "Labor and Delivery",
    "Mental Health Crisis",
    "Other"
}

Config.Ambulance.DefaultUnitStatus = "available"
Config.Ambulance.UnitStatuses = {
    available = {
        label = "Available",
        color = "green",
    },
    busy = {
        label = "Busy",
        color = "red",
    },
    at_station = {
        label = "At Station",
        color = "blue",
    },
    on_call = {
        label = "On Call",
        color = "yellow",
    }
}

Config.Ambulance.DefaultUnits = {
    -- {
    --     name = "Unit 1",
    --     status = "available",
    -- },
}

Config.Ambulance.Templates = {
    Report = "Report template\n\nDate:\nReported By: (Name & Callsign)\n\nReport Details:\nInjuries:\nActions Taken:\n\nAdditional Notes:",
}

--[[
    Here you can set the severities & their color. Please note that you need to set the name of the severity in the locales, e.g. in config/locales/en.json
    Available colors:
        grey    - #8e8e93
        blue    - #0a84ff
        green   - #32d74b
        red     - #ff3b30
        orange  - #ff9d0a
        yellow  - #cca250
        pink    - #ff3b30
        purple  - #af52de
        brown   - #a2845e
        navy    - #0a84ff
        cyan    - 5ac8fa
--]]

Config.Ambulance.Severities = {
    minor = "green",
    moderate = "orange",
    severe = "red",
    critical = "red"
}

Config.Ambulance.AdminPermissions = {
    report = {
        delete = true
    },
    tag = {
        delete = true
    },
    chat = {
        kick = true
    },
    bulletin = {
        pin = true,
        delete = true
    },
    condition = {
        create = true,
        edit = true,
        delete = true
    },
    logs = {
        view = true
    },
}

Config.Ambulance.Permissions = {
}

--[[ Browser App Options ]] --
Config.Browser = {}
Config.Browser.DefaultBookmarks = {
    {
        title = "SL",
        url = "https://salvatoresrp.ir/",
        icon = "https://s6.uupload.ir/files/logosl_sa1d.png"
    }
}

Config.Browser.WhitelistedDomains = {
    -- "lbscripts.com",
}

Config.Browser.BlacklistedDomains = {
    -- "example.com",
}

--[[ KEY BINDINGS ]] --
Config.KeyBinds = {  -- https://docs.fivem.net/docs/game-references/input-mapper-parameter-ids/keyboard/
    -- Open = {
    --     bind = "F5",
    --     description = "Open your tablet"
    -- },
    Focus = {
        bind = "LMENU", -- ALT
        description = "Toggle cursor on your tablet"
    },
    Opacity = {
        bind = "LMENU",
        description = "Toggle tablet transparency"
    },

    -- Dispatch
    NotificationUp = {
        bind = "UP",
        description = "Go up in the dispatch list"
    },
    NotificationDown = {
        bind = "DOWN",
        description = "Go down in the dispatch list"
    },
    NotificationDismiss = {
        bind = "O",
        description = "Dismiss the current dispatch"
    },
    NotificationView = {
        bind = "G",
        description = "View the current dispatch"
    },
    NotificationRespond = {
        bind = "Z",
        description = "Respond to the current dispatch"
    },
    NotificationExpand = {
        bind = "J",
        description = "Expand to the current dispatch"
    },

    -- Camera
    FlipCamera = {
        bind = "UP",
        description = "Flip camera"
    },
    TakePhoto = {
        bind = "RETURN",
        description = "Take a photo/video"
    },
    ToggleFlash = {
        bind = "E",
        description = "Toggle flash"
    },
    LeftMode = {
        bind = "LEFT",
        description = "Change mode"
    },
    RightMode = {
        bind = "RIGHT",
        description = "Change mode"
    },
    RollLeft = {
        bind = "Z",
        description = "Roll camera to the left"
    },
    RollRight = {
        bind = "C",
        description = "Roll camera to the right"
    },
    FreezeCamera = {
        bind = "X",
        description = "Freeze camera"
    },
    ToggleCameraTip = {
        bind = "H",
        description = "Toggle camera tip"
    },
    UnlockTablet = {
        bind = "SPACE",
        description = "Unlock your tablet",
    },
}

-- You can customize the function in lb-phone/server/custom/functions/webrtc.lua
-- You can set your api key in lb-phone/server/apiKeys.lua
Config.DynamicWebRTC = {}
Config.DynamicWebRTC.Enabled = false        -- enable dynamic WebRTC? (this will allow you to generate new WebRTC credentials for each user)
Config.DynamicWebRTC.Service = "cloudflare" -- supported by default: cloudflare
Config.DynamicWebRTC.RemoveStun = false     -- remove the stun servers?

-- ICE Servers for WebRTC (ig live, live video). If you don't know what you're doing, leave this as it is.
-- see https://developer.mozilla.org/en-US/docs/Web/API/RTCPeerConnection/RTCPeerConnection
-- Config.RTCConfig = {
--     iceServers = {
--         { urls = "stun:stun.l.google.com:19302" },
--     }
-- }

--[[ PHOTO / VIDEO OPTIONS ]] --
Config.Camera = {}
Config.Camera.ShowTip = true  -- show a tip in the top-left of key binds for the camera?
Config.Camera.Roll = true     -- allow rolling the camera to the left & right?
Config.Camera.AllowRunning = true
Config.Camera.MaxFOV = 60.0   -- higher = zoomed out (ultrawide)
Config.Camera.MinFOV = 10.0   -- lower = zoomed in (telephoto)
Config.Camera.MaxLookUp = 80.0
Config.Camera.MaxLookDown = -80.0

Config.Camera.Vehicle = {}
Config.Camera.Vehicle.Zoom = true -- allow zooming in vehicles?
Config.Camera.Vehicle.MaxFOV = 80.0
Config.Camera.Vehicle.MinFOV = 10.0
Config.Camera.Vehicle.MaxLookUp = 50.0
Config.Camera.Vehicle.MaxLookDown = -30.0
Config.Camera.Vehicle.MaxLeftRight = 120.0
Config.Camera.Vehicle.MinLeftRight = -120.0

Config.Camera.Selfie = {}
Config.Camera.Selfie.Offset = vector3(0.04, 0.48, 0.42)
Config.Camera.Selfie.Rotation = vector3(40.0, 0.0, -180.0)
Config.Camera.Selfie.MaxFov = 90.0
Config.Camera.Selfie.MinFov = 50.0

Config.Camera.Freeze = {}
Config.Camera.Freeze.Enabled = true     -- allow players to freeze the camera when taking photos? (this will make it so they can take photos in 3rd person)
Config.Camera.Freeze.MaxDistance = 10.0 -- max distance the camera can be from the player when frozen
Config.Camera.Freeze.MaxTime = 60       -- max time the camera can be frozen for (in seconds)

-- Set your api keys in lb-tablet/server/apiKeys.lua
Config.UploadMethod = {}
-- You can edit the upload methods in lb-tablet/config/upload.lua
-- We recommend Fivemanage, https://fivemanage.com
-- Use code LBPHONE10 for 10% off on Fivemanage
-- A video tutorial for how to set up Fivemanage can be found here: https://www.youtube.com/watch?v=y3bCaHS6Moc
-- If you want to host uploads yourself, you can use LBUpload: https://github.com/lbphone/lb-upload
Config.UploadMethod.Video = "LBUpload" -- "Fivemanage" or "LBUpload" or "Imgur"
Config.UploadMethod.Image = "LBUpload" -- "Fivemanage" or "LBUpload" or "Imgur"
Config.UploadMethod.Audio = "LBUpload" -- "Fivemanage" or "LBUpload"

Config.Video = {}
Config.Video.Bitrate = 400    -- video bitrate (kbps), increase to improve quality, at the cost of file size
Config.Video.FrameRate = 24   -- video framerate (fps), 24 fps is a good mix between quality and file size used in most movies
Config.Video.MaxSize = 25     -- max video size (MB)
Config.Video.MaxDuration = 60 -- max video duration (seconds)

Config.Image = {}
Config.Image.Mime = "image/webp"
Config.Image.Quality = 0.95

if Config.UploadMethod.Image == "Imgur" then
    Config.Image.Mime = "image/png"
    Config.Image.Quality = 1.0
end
