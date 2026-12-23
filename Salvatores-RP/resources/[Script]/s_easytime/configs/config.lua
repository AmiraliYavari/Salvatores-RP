Config = {}

Config.Framework = 'esx'

Config.FrameworkTriggers = {
    esx = {
        resource_name = 'es_extended',
        main = 'esx:getSharedObject',
        load = 'esx:playerLoaded'
    },
}

Config.Debug = false                 -- Set to true to enable debug prints for troubleshooting.
Config.APIKey =
'CHANGE_ME'                          --You need this when using real time or weather. Get your free API key from https://openweathermap.org/api.

Config.ConsolePrints = true          --Do you want the console to print the weather changes?
Config.VehicleBlackoutEffect = false --Do you want the lights on vehicles to be turned off during blackouts?

Config.TsunamiWarning = {
    ENABLE = true, --Do you want to enable the tsunami warning countdown just before a server restart?
    time = 5       --(in minutes) How long the tsunami warning should last. Read the docs for more info.
}

Config.Weather = {
    METHOD = 'game',                                               --Choose between 'game' (GTA weather) or 'real' (real-world weather).

    GameWeather = {                                                --If you chose 'game', you have the following configurable options:
        dynamic_weather_time = 30,                                 --How often (in minutes) should the weather change?
        rain_chance = 35,                                          --Chance of rain (0-100%) if the rain WeatherGroup is randomly selected.
        thunder_chance = 30,                                       --Chance of thunder during rain (0-100%).
        fog_chance = 10,                                           --Chance of fog (0-100%) if the fog WeatherGroup is randomly selected.
        snow_chance = 10,                                           --Chance of snow (0-100%) if the rain WeatherGroup is randomly selected.
        WeatherGroups = {                                          --Different weather groups to cycle through.
            [1] = { 'CLEAR', 'CLOUDS', 'EXTRASUNNY', 'OVERCAST' }, --Clear weather
            [2] = { 'CLEARING', 'RAIN', 'THUNDER' },    --Rainy weather 'NEUTRAL',
            [3] = { 'SMOG', 'FOGGY' },                             --Foggy weather
            [4] = { 'SNOWLIGHT', 'SNOW', 'BLIZZARD', 'XMAS' }      --Snowy weather
        }
    },

    RealWeather = {                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   --If you chose 'real', you have the following configurable options:
        city = 'London',                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              --The city from which you want to fetch the weather, e.g., London, Miami, Dubai, or Paris.
        weather_check = 30,                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           --How often (in minutes) to check for weather changes.
        weather_types = { ['CLEAR'] = { 802 }, ['CLOUDS'] = { 803 }, ['EXTRASUNNY'] = { 800, 801 }, ['OVERCAST'] = { 804 }, ['CLEARING'] = { 300, 301, 310, 311, 313, 321 }, ['RAIN'] = { 501, 502, 503, 504, 511, 522, 531 }, ['NEUTRAL'] = { 302, 312, 314, 500, 520, 521 }, ['THUNDER'] = { 200, 201, 202, 210, 211, 212, 221, 230, 231, 232 }, ['SMOG'] = { 701, 711, 721, 731, 771 }, ['FOGGY'] = { 741, 751, 761, 762, 781 }, ['SNOWLIGHT'] = { 611, 615, 616 }, ['SNOW'] = { 600, 620 }, ['BLIZZARD'] = { 612, 613, 620, 621, 622 }, ['XMAS'] = { 601, 602 } } --Weather types and their codes (do not change this).
    }
}

Config.Time = {
    METHOD = 'game',         --Choose between 'game' (GTA time) or 'real' (real-world time).

    GameTime = {             --If you chose 'game', you have the following configurable options:
        time_cycle_speed = 5 --How long a full day/night cycle lasts. 1 = 24 mins, 2 = 48 mins, 3 = 72 mins, etc. 2 is the default same as GTA.
    },

    RealTime = {               --If you chose 'real', you have the following configurable options:
        city = 'London',       --The city from which you want to fetch the time, e.g., London, Miami, Dubai, or Paris.
        manual_UTC_offset = 0, --Manually set the time zone offset (in hours) if automatic detection is inaccurate. For example, use 3 for UTC+3 or -2 for UTC-2. Set to nil to disable this feature.
        transition_speed = 10  --The speed at which time transitions occur to ensure smooth minute-to-minute changes (in seconds).
    }
}

if Config.Framework == 'esx' or Config.Framework == 'qbcore' or Config.Framework == 'qbox' then
    for c, d in pairs(Config.FrameworkTriggers[Config.Framework]) do
        Config.FrameworkTriggers[c] = d
    end
    Config.FrameworkTriggers.esx = nil
end

Config.Time.GameTime.time_cycle_speed = math.ceil(Config.Time.GameTime.time_cycle_speed) --this value can not be a float.
