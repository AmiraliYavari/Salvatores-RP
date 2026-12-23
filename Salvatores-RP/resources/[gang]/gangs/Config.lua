Config                          = {}
Config.ESX                      = 'esx:getSharedObject'
Config.inventoryimg             = "nui://s_inventory/html/itemimages"
Config.permission               = 17
---
Config.OPENPANELCMD             = 'opengangpanel'
Config.ADDXPCMD                 = 'addgangxp'
Config.REMOVEXPCMD              = 'removegangxp'
----
Config.Skin                     = 'esx_skin'
Config.skinchanger              = 'skinchanger'
Config.SteamWebApiKey           = '7BEB1E3FE35BFD2162006E94D3F4E979'
Config.DefaultAvatar            = "img/gangicon.png"
Config.MenuSkintrigger          = 'esx_skin:openRestrictedMenu'
--- chatMessage event / showNotification event
Config.chatMessage              = 'chatMessage'
Config.showNotification         = 'esx:showNotification'
Config.showAdvancedNotification = 'esx:showAdvancedNotification'
---- inventory
Config.OpenInventory            = 'esx_inventoryhud:openGangInventory'
Config.TakeItemEvent            = 'gangs:getFromInventory'
Config.AddItemToInventory       = 'gangs:addToInventory'
----
Config.TimeToPay                = 15 -- min
----

function GetAdminName(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    return xPlayer.fullname
end

function GetAdminRank(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    local GetRankLabeL = {
        [1] = "Helper",
        [2] = "Supporter",
        [3] = "Admin",
        [4] = "Head Admin",
        [5] = "Moderator",
        [6] = "Supervisor",
        [7] = "Administrator",
        [8] = "Manager",
        [9] = "Management",
        [10] = "Developer",
        [11] = "Sponser",
        [12] = "Ceo",
        [13] = "Game Master",
    }
    local RankName = GetRankLabeL[xPlayer.permission_level] or 'GAMEMASTER'
    return RankName
end

function Notifiaction(text)
    ESX.ShowNotification(text)
end

Config.DefaultRanks = {
    {
        Grade = 1,
        Label = 'Rookie',
        Name  = 'Rank1'
    },
    {
        Grade = 2,
        Label = 'Hustler',
        Name  = 'Rank2'
    },
    {
        Grade = 3,
        Label = 'Soldier',
        Name  = 'Rank3'
    },
    {
        Grade = 4,
        Label = 'Enforcer',
        Name  = 'Rank4'
    },
    {
        Grade = 5,
        Label = 'Lieutenant',
        Name  = 'Rank5'
    },
    {
        Grade = 6,
        Label = 'Capo',
        Name  = 'Rank6'
    },
    {
        Grade = 7,
        Label = 'Underboss',
        Name  = 'Rank7'
    },
    {
        Grade = 8,
        Label = 'Consigliere',
        Name  = 'Rank8'
    },
    {
        Grade = 9,
        Label = 'Boss',
        Name  = 'Rank9'
    },
    {
        Grade = 10,
        Label = 'KingPin',
        Name  = 'Rank10'
    },

}
Config.markers = {
    [0] = 0,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    21,
    22,
    23,
    24,
    25,
    26,
    27,
    28,
    29,
    30,
    31,
    32,
    33,
    34,
    35,
    36,
    37,
    38,
    39,
    40,
    41,
    42,
    43
}
Config.peds = {
    [0] = 'a_m_m_beach_01',
    'cs_dreyfuss',
    'csb_jackhowitzer',
    'g_m_y_ballaorig_01',
    'g_m_y_ballasout_01',
    'g_m_y_famca_01',
    'g_m_y_famdnf_01',
    'g_m_y_salvagoon_01',
}
Config.blip = {
    [0] = 40,
    84,
    303,
    439,
}
Config.object = {
    [0] = 'imp_prop_impexp_boxpile_02',
    'imp_prop_impexp_boxwood_01',
    'prop_box_ammo03a_set2',
    'prop_box_wood02a_mws',
    'prop_box_wood02a_pu',
    'prop_toolchest_04',
    'xm_prop_crates_weapon_mix_01a',
    'gr_prop_gr_bench_04b',
    'bkr_prop_biker_garage_locker_01',


}
Config.flag = {
    [0] = 'prop_flag_us',
    'prop_flag_japan',
    'prop_flag_lsservices',
}


Config.DefaultEvents = {
    ['Search'] = 'search',
    ['Cuff'] = 'cuff',
    ['UnCuff'] = 'uncuff',
    ['Drag'] = 'drag',
    ['PutInVeh'] = 'PutInVeh',
    ['PutOutVeh'] = 'PutOutVeh',
    ['LockPick'] = 'For5M:LockPick',
    ['confiscatePlayerItem'] = 'esx:confiscatePlayerItem',
    ['onPlayerDeath'] = 'esx:onPlayerDeath',
    ['playerSpawned'] = 'playerSpawned',
    ['playerLoaded'] = 'esx:playerLoaded',
    ['setGang'] = 'esx:setGang',
    ['DataCard'] = 'esx:getOtherPlayerDataCard',
}
Config.Packs = {

    ['pistolpack'] = {
        --- Name
        ['weapon_pistol'] = { Count = 10, ammo = 250 },
        ['weapon_snspistol'] = { Count = 5, ammo = 250 },
    },

    ['riflepack'] = {
        --- Name
        ['weapon_smg'] = { Count = 3, ammo = 250 },
        ['weapon_assaultrifle'] = { Count = 7, ammo = 250 },
    },
    ['moneypack'] = 1000000, -- > Add To Boss Action

    ['xppack'] = 20000,

    ['itempack'] = {
        ['iron'] = 10,
        ['gold'] = 20,
    },

    ['attchmentpack'] = {
        --- Name   , count
        ['grip_attachment'] = 10,
        -- ['clip'] = 20,

    },

}


function getVehicleCategory(vehicle)
    if not vehicle or vehicle == nil then
        return "car"
    end
    local model = GetEntityModel(vehicle)
    local modelName = GetDisplayNameFromVehicleModel(model)
    local class = GetVehicleClass(vehicle)
    if class == 14 then     -- HELICOPTERS
        return "heli"
    elseif class == 15 then -- PLANES
        return "heli"
    elseif class == 8 then  -- BOATS
        return "boat"
    else
        return "car"
    end
end

Config.GangLeveL = {
    [0] = 0,
    [1] = 1000,
    [2] = 2000,
    [3] = 3000,
    [4] = 4000,
    [5] = 5000,
    [6] = 6000,
    [7] = 7000,
    [8] = 8000,
    [9] = 9000,
    [10] = 10000,
    [11] = 11000,
    [12] = 12000,
    [13] = 13000,
    [14] = 14000,
    [15] = 15000,
    [16] = 16000,
    [17] = 17000,
    [18] = 18000,
    [19] = 19000,
    [20] = 20000,
    [21] = 21000,
    [22] = 22000,
    [23] = 23000,
    [24] = 24000,
    [25] = 25000,
    [26] = 26000,
    [27] = 27000,
    [28] = 28000,
    [29] = 29000,
    [30] = 30000,
    [31] = 31000,
    [32] = 32000,
    [33] = 33000,
    [34] = 34000,
    [35] = 35000,
    [36] = 36000,
    [37] = 37000,
    [38] = 38000,
    [39] = 39000,
    [40] = 40000,
    [41] = 41000,
    [42] = 42000,
    [43] = 43000,
    [44] = 44000,
    [45] = 45000,
    [46] = 46000,
    [47] = 47000,
    [48] = 48000,
    [49] = 49000,
    [50] = 50000,
    [51] = 51000,
    [52] = 52000,
    [53] = 53000,
    [54] = 54000,
    [55] = 55000,
    [56] = 56000,
    [57] = 57000,
    [58] = 58000,
    [59] = 59000,
    [60] = 60000,
    [61] = 61000,
    [62] = 62000,
    [63] = 63000,
    [64] = 64000,
    [65] = 65000,
    [66] = 66000,
    [67] = 67000,
    [68] = 68000,
    [69] = 69000,
    [70] = 70000,
    [71] = 71000,
    [72] = 72000,
    [73] = 73000,
    [74] = 74000,
    [75] = 75000,
    [76] = 76000,
    [77] = 77000,
    [78] = 78000,
    [79] = 79000,
    [80] = 80000,
    [81] = 81000,
    [82] = 82000,
    [83] = 83000,
    [84] = 84000,
    [85] = 85000,
    [86] = 86000,
    [87] = 87000,
    [88] = 88000,
    [89] = 89000,
    [90] = 90000,
    [91] = 91000,
    [92] = 92000,
    [93] = 93000,
    [94] = 94000,
    [95] = 95000,
    [96] = 96000,
    [97] = 97000,
    [98] = 98000,
    [99] = 99000,
    [100] = 100000
}
