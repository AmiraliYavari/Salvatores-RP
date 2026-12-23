Config = Config or {}

Config.AllowOverdraft = false
Config.OverdraftLimit = 1000
Config.GlobalSearchAllowed = false
Config.PersonalAcceptFirst = true
Config.PersonalTaxPercentage = 10
Config.RecentPayments = 25
Config.SocietyFilters = {
    {
        value = 'all',
        label = 'All',
    },
    {
        value = 'byMe',
        label = 'Created By Me',
    },
    {
        value = 'received',
        label = 'Received',
    },
    {
        value = 'police',
        label = 'Police Services',
    },

    {
        value = 'ambulance',
        label = 'Medical Services',
    },
    {
        value = 'mechanic',
        label = 'Mechanic Services',
    },
    {
        value = 'taxi',
        label = 'Taxi Services',
    },
    {
        value = 'realestateagent',
        label = 'Real Estate',
    },
}
