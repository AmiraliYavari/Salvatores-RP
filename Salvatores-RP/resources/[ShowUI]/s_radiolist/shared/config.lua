Config = {}

Config.UseRPName = true                                 -- If set to true, it uses either esx-legacy or qb-core built-in function to get players' RP name

Config.LetPlayersChangeVisibilityOfRadioList = true     -- Let players to toggle visibility of the list
Config.RadioListVisibilityCommand = "radiolist"         -- Only works if Config.LetPlayersChangeVisibilityOfRadioList is set to true
Config.HideRadioListVisibilityByDefault = false         -- If set to true and a player joins the server, don't show the radio list until the player execute the Config.RadioListVisibilityCommand command

Config.LetPlayersSetTheirOwnNameInRadio = false          -- Let players to customize how their name is displayed on the list
Config.RadioListChangeNameCommand = "nameinradio"       -- Only works if Config.LetPlayersSetTheirOwnNameInRadio is set to true
Config.ResetPlayersCustomizedNameOnExit = false          -- Resets customized name players set for themselves on their server exit

Config.LetPlayersChangeRadioChannelsName = false         -- Let players to change the name of the radio channels **they are currently joined in**
Config.ModifyRadioChannelNameCommand = "nameofradio"    -- Changes the name of the radio channel **that the player is currently joined in** => this is a validation to prevent normal players from modifying the name of the restricted channels they don't have access to(such as police, & etc)

Config.ShowPlayersServerIdNextToTheirName = true        -- Shows the players' server id next to their name on the radio list
Config.PlayerServerIdPosition = "left"                 -- Position of player's server id next to their name on the radio list ("right" or "left") => Only works if Config.ShowPlayersServerIdNextToTheirName is set to true

Config.RadioListOnlyShowsToGroupsWithAccess = false     -- If true, the radio list only shows to Config.GroupsWithAccessToTheRadioList
Config.GroupsWithAccessToTheRadioList = {               -- For ESX it checks if the players' job name matches with any of these groups - For a2 it checks if the players' gang name matches and/or if the players' job name matches and they are onduty...
    ["police"] = true,
    ["sheriff"] = true,
    ["ambulance"] = true,
    ["judge"] = true,
}

Config.JobsWithCallsign = {                             -- It only detects callsign if the framework is "a2"
    ["police"] = true,
    ["ambulance"] = true,
    ["sheriff"] = true,
}

Config.LetPlayersOverrideRadioChannelsWithName = false  -- Let players change the name of radio channels that are in Config.RadioChannelsWithName => Only works if Config.LetPlayersChangeRadioChannelsName is set to true

Config.RadioChannelsWithName = {
    -- Police
    ["1"] = "Police",
    ["2"] = "Police",
    ["3"] = "Police",
    ["4"] = "Police",
    ["5"] = "Police",
    ["6"] = "Police",
    ["7"] = "Police",
    ["8"] = "Police",
    ["9"] = "Police",
    ["10"] = "Police",

    -- Sheriff
    ["11"] = "Sheriff",
    ["12"] = "Sheriff",
    ["13"] = "Sheriff",
    ["14"] = "Sheriff",
    ["15"] = "Sheriff",
    ["16"] = "Sheriff",
    ["17"] = "Sheriff",
    ["18"] = "Sheriff",
    ["19"] = "Sheriff",
    ["20"] = "Sheriff",

    -- Army
    ["21"] = "Army",
    ["22"] = "Army",
    ["23"] = "Army",
    ["24"] = "Army",
    ["25"] = "Army",
    ["26"] = "Army",
    ["27"] = "Army",
    ["28"] = "Army",
    ["29"] = "Army",
    ["30"] = "Army",

    -- Ambulance
    ["31"] = "Ambulance",
    ["32"] = "Ambulance",
    ["33"] = "Ambulance",
    ["34"] = "Ambulance",
    ["35"] = "Ambulance",

    -- Weazel News
    ["36"] = "Weazel News",
    ["37"] = "Weazel News",
    ["38"] = "Weazel News",
    ["39"] = "Weazel News",
    
    -- Mechanic
    ["40"] = "Mechanic",
    ["41"] = "Mechanic",
    ["42"] = "Mechanic",
    ["43"] = "Mechanic",
    ["44"] = "Mechanic",
    ["45"] = "Mechanic",

    -- FBI
    ["51"] = "FBI",
    ["52"] = "FBI",
    ["53"] = "FBI",
    ["54"] = "FBI",
    ["55"] = "FBI",

    -- Justice
    ["56"] = "Justice",
    ["57"] = "Justice",
    ["58"] = "Justice",
    ["59"] = "Justice",
    ["60"] = "Justice",

    -- Government
    ["61"] = "Government",
    ["62"] = "Government",
    ["63"] = "Government",
    ["64"] = "Government",
    ["65"] = "Government",

    -- Taxi
    ["66"] = "Taxi",
    ["67"] = "Taxi",
    ["68"] = "Taxi",
    ["69"] = "Taxi",
    ["70"] = "Taxi",

    -- MetroPolitan
    ["71"] = "MetroPolitan",
    ["72"] = "MetroPolitan",
    ["73"] = "MetroPolitan",
    ["74"] = "MetroPolitan",
    ["75"] = "MetroPolitan",
    ["76"] = "MetroPolitan",
    ["77"] = "MetroPolitan",
    ["78"] = "MetroPolitan",
    ["79"] = "MetroPolitan",
    ["80"] = "MetroPolitan",
    
    -- Emergency
    ["91"] = "Emergency",
    ["92"] = "Emergency",
    ["93"] = "Emergency",
    ["94"] = "Emergency",
    ["95"] = "Emergency",
}

Config.Notification = function(source, message, type)
    TriggerClientEvent("esx:showNotification", source, message)
end