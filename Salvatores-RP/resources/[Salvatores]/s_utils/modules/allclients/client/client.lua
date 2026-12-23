local requestedIpl = {
    "h4_mph4_terrain_01_grass_0",
    "h4_mph4_terrain_01_grass_1",
    "h4_mph4_terrain_02_grass_0",
    "h4_mph4_terrain_02_grass_1",
    "h4_mph4_terrain_02_grass_2",
    "h4_mph4_terrain_02_grass_3",
    "h4_mph4_terrain_04_grass_0",
    "h4_mph4_terrain_04_grass_1",
    "h4_mph4_terrain_05_grass_0",
    "h4_mph4_terrain_06_grass_0",
    "h4_islandx_terrain_01",
    "h4_islandx_terrain_01_lod",
    "h4_islandx_terrain_01_slod",
    "h4_islandx_terrain_02",
    "h4_islandx_terrain_02_lod",
    "h4_islandx_terrain_02_slod",
    "h4_islandx_terrain_03",
    "h4_islandx_terrain_03_lod",
    "h4_islandx_terrain_04",
    "h4_islandx_terrain_04_lod",
    "h4_islandx_terrain_04_slod",
    "h4_islandx_terrain_05",
    "h4_islandx_terrain_05_lod",
    "h4_islandx_terrain_05_slod",
    "h4_islandx_terrain_06",
    "h4_islandx_terrain_06_lod",
    "h4_islandx_terrain_06_slod",
    "h4_islandx_terrain_props_05_a",
    "h4_islandx_terrain_props_05_a_lod",
    "h4_islandx_terrain_props_05_b",
    "h4_islandx_terrain_props_05_b_lod",
    "h4_islandx_terrain_props_05_c",
    "h4_islandx_terrain_props_05_c_lod",
    "h4_islandx_terrain_props_05_d",
    "h4_islandx_terrain_props_05_d_lod",
    "h4_islandx_terrain_props_05_d_slod",
    "h4_islandx_terrain_props_05_e",
    "h4_islandx_terrain_props_05_e_lod",
    "h4_islandx_terrain_props_05_e_slod",
    "h4_islandx_terrain_props_05_f",
    "h4_islandx_terrain_props_05_f_lod",
    "h4_islandx_terrain_props_05_f_slod",
    "h4_islandx_terrain_props_06_a",
    "h4_islandx_terrain_props_06_a_lod",
    "h4_islandx_terrain_props_06_a_slod",
    "h4_islandx_terrain_props_06_b",
    "h4_islandx_terrain_props_06_b_lod",
    "h4_islandx_terrain_props_06_b_slod",
    "h4_islandx_terrain_props_06_c",
    "h4_islandx_terrain_props_06_c_lod",
    "h4_islandx_terrain_props_06_c_slod",
    "h4_mph4_terrain_01",
    "h4_mph4_terrain_01_long_0",
    "h4_mph4_terrain_02",
    "h4_mph4_terrain_03",
    "h4_mph4_terrain_04",
    "h4_mph4_terrain_05",
    "h4_mph4_terrain_06",
    "h4_mph4_terrain_06_strm_0",
    "h4_mph4_terrain_lod",
    "h4_mph4_terrain_occ_00",
    "h4_mph4_terrain_occ_01",
    "h4_mph4_terrain_occ_02",
    "h4_mph4_terrain_occ_03",
    "h4_mph4_terrain_occ_04",
    "h4_mph4_terrain_occ_05",
    "h4_mph4_terrain_occ_06",
    "h4_mph4_terrain_occ_07",
    "h4_mph4_terrain_occ_08",
    "h4_mph4_terrain_occ_09",
    "h4_boatblockers",
    "h4_islandx",
    "h4_islandx_disc_strandedshark",
    "h4_islandx_disc_strandedshark_lod",
    "h4_islandx_disc_strandedwhale",
    "h4_islandx_disc_strandedwhale_lod",
    "h4_islandx_props",
    "h4_islandx_props_lod",
    "h4_islandx_sea_mines",
    "h4_mph4_island",
    "h4_mph4_island_long_0",
    "h4_mph4_island_strm_0",
    "h4_aa_guns",
    "h4_aa_guns_lod",
    "h4_beach",
    "h4_beach_bar_props",
    "h4_beach_lod",
    "h4_beach_party",
    "h4_beach_party_lod",
    "h4_beach_props",
    "h4_beach_props_lod",
    "h4_beach_props_party",
    "h4_beach_props_slod",
    "h4_beach_slod",
    "h4_islandairstrip",
    "h4_islandairstrip_doorsclosed",
    "h4_islandairstrip_doorsclosed_lod",
    "h4_islandairstrip_doorsopen",
    "h4_islandairstrip_doorsopen_lod",
    "h4_islandairstrip_hangar_props",
    "h4_islandairstrip_hangar_props_lod",
    "h4_islandairstrip_hangar_props_slod",
    "h4_islandairstrip_lod",
    "h4_islandairstrip_props",
    "h4_islandairstrip_propsb",
    "h4_islandairstrip_propsb_lod",
    "h4_islandairstrip_propsb_slod",
    "h4_islandairstrip_props_lod",
    "h4_islandairstrip_props_slod",
    "h4_islandairstrip_slod",
    "h4_islandxcanal_props",
    "h4_islandxcanal_props_lod",
    "h4_islandxcanal_props_slod",
    "h4_islandxdock",
    "h4_islandxdock_lod",
    "h4_islandxdock_props",
    "h4_islandxdock_props_2",
    "h4_islandxdock_props_2_lod",
    "h4_islandxdock_props_2_slod",
    "h4_islandxdock_props_lod",
    "h4_islandxdock_props_slod",
    "h4_islandxdock_slod",
    "h4_islandxdock_water_hatch",
    "h4_islandxtower",
    "h4_islandxtower_lod",
    "h4_islandxtower_slod",
    "h4_islandxtower_veg",
    "h4_islandxtower_veg_lod",
    "h4_islandxtower_veg_slod",
    "h4_islandx_barrack_hatch",
    "h4_islandx_barrack_props",
    "h4_islandx_barrack_props_lod",
    "h4_islandx_barrack_props_slod",
    "h4_islandx_checkpoint",
    "h4_islandx_checkpoint_lod",
    "h4_islandx_checkpoint_props",
    "h4_islandx_checkpoint_props_lod",
    "h4_islandx_checkpoint_props_slod",
    "h4_islandx_maindock",
    "h4_islandx_maindock_lod",
    "h4_islandx_maindock_props",
    "h4_islandx_maindock_props_2",
    "h4_islandx_maindock_props_2_lod",
    "h4_islandx_maindock_props_2_slod",
    "h4_islandx_maindock_props_lod",
    "h4_islandx_maindock_props_slod",
    "h4_islandx_maindock_slod",
    "h4_islandx_mansion",
    "h4_islandx_mansion_b",
    "h4_islandx_mansion_b_lod",
    "h4_islandx_mansion_b_side_fence",
    "h4_islandx_mansion_b_slod",
    "h4_islandx_mansion_entrance_fence",
    "h4_islandx_mansion_guardfence",
    "h4_islandx_mansion_lights",
    "h4_islandx_mansion_lockup_01",
    "h4_islandx_mansion_lockup_01_lod",
    "h4_islandx_mansion_lockup_02",
    "h4_islandx_mansion_lockup_02_lod",
    "h4_islandx_mansion_lockup_03",
    "h4_islandx_mansion_lockup_03_lod",
    "h4_islandx_mansion_lod",
    "h4_islandx_mansion_office",
    "h4_islandx_mansion_office_lod",
    "h4_islandx_mansion_props",
    "h4_islandx_mansion_props_lod",
    "h4_islandx_mansion_props_slod",
    "h4_islandx_mansion_slod",
    "h4_islandx_mansion_vault",
    "h4_islandx_mansion_vault_lod",
    "h4_island_padlock_props",
    -- "h4_mansion_gate_broken",
    "h4_mansion_gate_closed",
    "h4_mansion_remains_cage",
    "h4_mph4_airstrip",
    "h4_mph4_airstrip_interior_0_airstrip_hanger",
    "h4_mph4_beach",
    "h4_mph4_dock",
    "h4_mph4_island_lod",
    "h4_mph4_island_ne_placement",
    "h4_mph4_island_nw_placement",
    "h4_mph4_island_se_placement",
    "h4_mph4_island_sw_placement",
    "h4_mph4_mansion",
    "h4_mph4_mansion_b",
    "h4_mph4_mansion_b_strm_0",
    "h4_mph4_mansion_strm_0",
    "h4_mph4_wtowers",
    "h4_ne_ipl_00",
    "h4_ne_ipl_00_lod",
    "h4_ne_ipl_00_slod",
    "h4_ne_ipl_01",
    "h4_ne_ipl_01_lod",
    "h4_ne_ipl_01_slod",
    "h4_ne_ipl_02",
    "h4_ne_ipl_02_lod",
    "h4_ne_ipl_02_slod",
    "h4_ne_ipl_03",
    "h4_ne_ipl_03_lod",
    "h4_ne_ipl_03_slod",
    "h4_ne_ipl_04",
    "h4_ne_ipl_04_lod",
    "h4_ne_ipl_04_slod",
    "h4_ne_ipl_05",
    "h4_ne_ipl_05_lod",
    "h4_ne_ipl_05_slod",
    "h4_ne_ipl_06",
    "h4_ne_ipl_06_lod",
    "h4_ne_ipl_06_slod",
    "h4_ne_ipl_07",
    "h4_ne_ipl_07_lod",
    "h4_ne_ipl_07_slod",
    "h4_ne_ipl_08",
    "h4_ne_ipl_08_lod",
    "h4_ne_ipl_08_slod",
    "h4_ne_ipl_09",
    "h4_ne_ipl_09_lod",
    "h4_ne_ipl_09_slod",
    "h4_nw_ipl_00",
    "h4_nw_ipl_00_lod",
    "h4_nw_ipl_00_slod",
    "h4_nw_ipl_01",
    "h4_nw_ipl_01_lod",
    "h4_nw_ipl_01_slod",
    "h4_nw_ipl_02",
    "h4_nw_ipl_02_lod",
    "h4_nw_ipl_02_slod",
    "h4_nw_ipl_03",
    "h4_nw_ipl_03_lod",
    "h4_nw_ipl_03_slod",
    "h4_nw_ipl_04",
    "h4_nw_ipl_04_lod",
    "h4_nw_ipl_04_slod",
    "h4_nw_ipl_05",
    "h4_nw_ipl_05_lod",
    "h4_nw_ipl_05_slod",
    "h4_nw_ipl_06",
    "h4_nw_ipl_06_lod",
    "h4_nw_ipl_06_slod",
    "h4_nw_ipl_07",
    "h4_nw_ipl_07_lod",
    "h4_nw_ipl_07_slod",
    "h4_nw_ipl_08",
    "h4_nw_ipl_08_lod",
    "h4_nw_ipl_08_slod",
    "h4_nw_ipl_09",
    "h4_nw_ipl_09_lod",
    "h4_nw_ipl_09_slod",
    "h4_se_ipl_00",
    "h4_se_ipl_00_lod",
    "h4_se_ipl_00_slod",
    "h4_se_ipl_01",
    "h4_se_ipl_01_lod",
    "h4_se_ipl_01_slod",
    "h4_se_ipl_02",
    "h4_se_ipl_02_lod",
    "h4_se_ipl_02_slod",
    "h4_se_ipl_03",
    "h4_se_ipl_03_lod",
    "h4_se_ipl_03_slod",
    "h4_se_ipl_04",
    "h4_se_ipl_04_lod",
    "h4_se_ipl_04_slod",
    "h4_se_ipl_05",
    "h4_se_ipl_05_lod",
    "h4_se_ipl_05_slod",
    "h4_se_ipl_06",
    "h4_se_ipl_06_lod",
    "h4_se_ipl_06_slod",
    "h4_se_ipl_07",
    "h4_se_ipl_07_lod",
    "h4_se_ipl_07_slod",
    "h4_se_ipl_08",
    "h4_se_ipl_08_lod",
    "h4_se_ipl_08_slod",
    "h4_se_ipl_09",
    "h4_se_ipl_09_lod",
    "h4_se_ipl_09_slod",
    "h4_sw_ipl_00",
    "h4_sw_ipl_00_lod",
    "h4_sw_ipl_00_slod",
    "h4_sw_ipl_01",
    "h4_sw_ipl_01_lod",
    "h4_sw_ipl_01_slod",
    "h4_sw_ipl_02",
    "h4_sw_ipl_02_lod",
    "h4_sw_ipl_02_slod",
    "h4_sw_ipl_03",
    "h4_sw_ipl_03_lod",
    "h4_sw_ipl_03_slod",
    "h4_sw_ipl_04",
    "h4_sw_ipl_04_lod",
    "h4_sw_ipl_04_slod",
    "h4_sw_ipl_05",
    "h4_sw_ipl_05_lod",
    "h4_sw_ipl_05_slod",
    "h4_sw_ipl_06",
    "h4_sw_ipl_06_lod",
    "h4_sw_ipl_06_slod",
    "h4_sw_ipl_07",
    "h4_sw_ipl_07_lod",
    "h4_sw_ipl_07_slod",
    "h4_sw_ipl_08",
    "h4_sw_ipl_08_lod",
    "h4_sw_ipl_08_slod",
    "h4_sw_ipl_09",
    "h4_sw_ipl_09_lod",
    "h4_sw_ipl_09_slod",
    "h4_underwater_gate_closed",
    "h4_islandx_placement_01",
    "h4_islandx_placement_02",
    "h4_islandx_placement_03",
    "h4_islandx_placement_04",
    "h4_islandx_placement_05",
    "h4_islandx_placement_06",
    "h4_islandx_placement_07",
    "h4_islandx_placement_08",
    "h4_islandx_placement_09",
    "h4_islandx_placement_10",
    "h4_mph4_island_placement"
}


CreateThread(function()
    for i = #requestedIpl, 1, -1 do
        RequestIpl(requestedIpl[i])
        requestedIpl[i] = nil
    end
    requestedIpl = nil
end)

Citizen.CreateThread(function()
    SetDeepOceanScaler(0.0)
    local islandLoaded = false
    local islandCoords = vector3(4840.571, -5174.425, 2.0)
    while true do
        local pCoords = GetEntityCoords(PlayerPedId())
        if #(pCoords - islandCoords) < 2000.0 then
            if not islandLoaded then
                islandLoaded = true
                Citizen.InvokeNative(0x9A9D1BA639675CF1, "HeistIsland", 1)
                Citizen.InvokeNative(0xF74B1FFA4A15FBEA, 1)
                SetScenarioGroupEnabled('Heist_Island_Peds', 1)
                SetAmbientZoneListStatePersistent('AZL_DLC_Hei4_Island_Zones', 1, 1)
                SetAmbientZoneListStatePersistent('AZL_DLC_Hei4_Island_Disabled_Zones', 0, 1)
            end
        else
            if islandLoaded then
                islandLoaded = false
                Citizen.InvokeNative(0x9A9D1BA639675CF1, "HeistIsland", 0)
                Citizen.InvokeNative(0xF74B1FFA4A15FBEA, 0)
                SetScenarioGroupEnabled('Heist_Island_Peds', 0)
                SetAmbientZoneListStatePersistent('AZL_DLC_Hei4_Island_Zones', 0, 0)
                SetAmbientZoneListStatePersistent('AZL_DLC_Hei4_Island_Disabled_Zones', 1, 0)
            end
        end
        Citizen.Wait(5000)
    end
end)

---------------------------------------

-- Citizen.CreateThread(function()
--     local zones = {
--         { coords = vector3(-205.457184, -1298.223511, 31.295959),              radius = 2800.0 },
--         { coords = vector3(1842.5057373047, 3702.7497558594, 34.015357971191), radius = 600.0 },
--         { coords = vector3(-132.49996948242, 6208.0, 31.216102600098),         radius = 1000.0 },
--         { coords = vector3(761.625793, 2698.600342, 40.120220),                radius = 600.0 },
--         { coords = vector3(1927.904541, 4879.668457, 46.874603),               radius = 400.0 },
--     }
--     for _, zoneData in ipairs(zones) do
--         local blip = AddBlipForRadius(zoneData.coords, zoneData.radius)
--         SetBlipAlpha(blip, 80)
--         SetBlipColour(blip, 2)
--     end
-- end)

---------------------------------------

local HUD_ELEMENTS = {
    HUD = { id = 0, hidden = true },
    HUD_WANTED_STARS = { id = 1, hidden = true },
    HUD_WEAPON_ICON = { id = 2, hidden = true },
    HUD_CASH = { id = 3, hidden = true },
    HUD_MP_CASH = { id = 4, hidden = true },
    HUD_MP_MESSAGE = { id = 5, hidden = true },
    HUD_VEHICLE_NAME = { id = 6, hidden = true },
    HUD_AREA_NAME = { id = 7, hidden = true },
    HUD_VEHICLE_CLASS = { id = 8, hidden = true },
    HUD_STREET_NAME = { id = 9, hidden = true },
    HUD_FLOATING_HELP_TEXT_1 = { id = 11, hidden = false },
    HUD_FLOATING_HELP_TEXT_2 = { id = 12, hidden = false },
    HUD_CASH_CHANGE = { id = 13, hidden = true },
    HUD_SUBTITLE_TEXT = { id = 15, hidden = false },
    HUD_SAVING_GAME = { id = 17, hidden = false },
    HUD_GAME_STREAM = { id = 18, hidden = false },
    HUD_WEAPON_WHEEL = { id = 19, hidden = true },
    HUD_WEAPON_WHEEL_STATS = { id = 20, hidden = true },
    MAX_HUD_COMPONENTS = { id = 21, hidden = true },
    MAX_HUD_WEAPONS = { id = 22, hidden = true },
    MAX_SCRIPTED_HUD_COMPONENTS = { id = 141, hidden = false }
}

Citizen.CreateThread(function()
    while true do
        for key, val in pairs(HUD_ELEMENTS) do
            if val.hidden then
                HideHudComponentThisFrame(val.id)
            else
                ShowHudComponentThisFrame(val.id)
            end
        end
        Citizen.Wait(1)
    end
end)

-- Citizen.CreateThread(function()
--     SetPlayerCanUseCover(PlayerId(), false)
--     while true do
--         Citizen.Wait(1)
--         DisableControlAction(1, 140, true)
--         DisableControlAction(1, 44, true)
--     end
-- end)

Citizen.CreateThread(function()
    SetPlayerCanUseCover(PlayerId(), false)
    StartAudioScene("CHARACTER_CHANGE_IN_SKY_SCENE")
    for i = 1, 15 do
        EnableDispatchService(i, false)
    end
end)

Citizen.CreateThread(function()
    while true do
        local ped = PlayerPedId()
        if IsPedUsingActionMode(ped) then
            SetPedUsingActionMode(ped, -1, -1, 1)
        end
        Citizen.Wait(1000)
    end
end)

Citizen.CreateThread(function()
    while true do
        InvalidateIdleCam()
        N_0x9e4cfff989258472()
        Wait(10000)
    end
end)

Citizen.CreateThread(function()
    NetworkSetFriendlyFireOption(true)
    SetCanAttackFriendly(PlayerPedId(), true, true)
end)

local pickupList = {
	"PICKUP_AMMO_BULLET_MP",
	"PICKUP_AMMO_FIREWORK",
	"PICKUP_AMMO_FLAREGUN",
	"PICKUP_AMMO_GRENADELAUNCHER",
	"PICKUP_AMMO_GRENADELAUNCHER_MP",
	"PICKUP_AMMO_HOMINGLAUNCHER",
	"PICKUP_AMMO_MG",
	"PICKUP_AMMO_MINIGUN",
	"PICKUP_AMMO_MISSILE_MP",
	"PICKUP_AMMO_PISTOL",
	"PICKUP_AMMO_RIFLE",
	"PICKUP_AMMO_RPG",
	"PICKUP_AMMO_SHOTGUN",
	"PICKUP_AMMO_SMG",
	"PICKUP_AMMO_SNIPER",
	"PICKUP_ARMOUR_STANDARD",
	"PICKUP_CAMERA",
	"PICKUP_CUSTOM_SCRIPT",
	"PICKUP_GANG_ATTACK_MONEY",
	"PICKUP_HEALTH_SNACK",
	"PICKUP_HEALTH_STANDARD",
	"PICKUP_MONEY_CASE",
	"PICKUP_MONEY_DEP_BAG",
	"PICKUP_MONEY_MED_BAG",
	"PICKUP_MONEY_PAPER_BAG",
	"PICKUP_MONEY_PURSE",
	"PICKUP_MONEY_SECURITY_CASE",
	"PICKUP_MONEY_VARIABLE",
	"PICKUP_MONEY_WALLET",
	"PICKUP_PARACHUTE",
	"PICKUP_PORTABLE_CRATE_FIXED_INCAR",
	"PICKUP_PORTABLE_CRATE_UNFIXED",
	"PICKUP_PORTABLE_CRATE_UNFIXED_INCAR",
	"PICKUP_PORTABLE_CRATE_UNFIXED_INCAR_SMALL",
	"PICKUP_PORTABLE_CRATE_UNFIXED_LOW_GLOW",
	"PICKUP_PORTABLE_DLC_VEHICLE_PACKAGE",
	"PICKUP_PORTABLE_PACKAGE",
	"PICKUP_SUBMARINE",
	"PICKUP_VEHICLE_ARMOUR_STANDARD",
	"PICKUP_VEHICLE_CUSTOM_SCRIPT",
	"PICKUP_VEHICLE_CUSTOM_SCRIPT_LOW_GLOW",
	"PICKUP_VEHICLE_HEALTH_STANDARD",
	"PICKUP_VEHICLE_HEALTH_STANDARD_LOW_GLOW",
	"PICKUP_VEHICLE_MONEY_VARIABLE",
	"PICKUP_VEHICLE_WEAPON_APPISTOL",
	"PICKUP_VEHICLE_WEAPON_ASSAULTSMG",
	"PICKUP_VEHICLE_WEAPON_COMBATPISTOL",
	"PICKUP_VEHICLE_WEAPON_GRENADE",
	"PICKUP_VEHICLE_WEAPON_MICROSMG",
	"PICKUP_VEHICLE_WEAPON_MOLOTOV",
	"PICKUP_VEHICLE_WEAPON_PISTOL",
	"PICKUP_VEHICLE_WEAPON_PISTOL50",
	"PICKUP_VEHICLE_WEAPON_SAWNOFF",
	"PICKUP_VEHICLE_WEAPON_SMG",
	"PICKUP_VEHICLE_WEAPON_SMOKEGRENADE",
	"PICKUP_VEHICLE_WEAPON_STICKYBOMB",
	"PICKUP_WEAPON_ADVANCEDRIFLE",
	"PICKUP_WEAPON_APPISTOL",
	"PICKUP_WEAPON_ASSAULTRIFLE",
	"PICKUP_WEAPON_ASSAULTSHOTGUN",
	"PICKUP_WEAPON_ASSAULTSMG",
	"PICKUP_WEAPON_AUTOSHOTGUN",
	"PICKUP_WEAPON_BAT",
	"PICKUP_WEAPON_BATTLEAXE",
	"PICKUP_WEAPON_BOTTLE",
	"PICKUP_WEAPON_BULLPUPRIFLE",
	"PICKUP_WEAPON_BULLPUPSHOTGUN",
	"PICKUP_WEAPON_CARBINERIFLE",
	"PICKUP_WEAPON_COMBATMG",
	"PICKUP_WEAPON_COMBATPDW",
	"PICKUP_WEAPON_COMBATPISTOL",
	"PICKUP_WEAPON_COMPACTLAUNCHER",
	"PICKUP_WEAPON_COMPACTRIFLE",
	"PICKUP_WEAPON_CROWBAR",
	"PICKUP_WEAPON_DAGGER",
	"PICKUP_WEAPON_DBSHOTGUN",
	"PICKUP_WEAPON_FIREWORK",
	"PICKUP_WEAPON_FLAREGUN",
	"PICKUP_WEAPON_FLASHLIGHT",
	"PICKUP_WEAPON_GRENADE",
	"PICKUP_WEAPON_GRENADELAUNCHER",
	"PICKUP_WEAPON_GUSENBERG",
	"PICKUP_WEAPON_GOLFCLUB",
	"PICKUP_WEAPON_HAMMER",
	"PICKUP_WEAPON_HATCHET",
	"PICKUP_WEAPON_HEAVYPISTOL",
	"PICKUP_WEAPON_HEAVYSHOTGUN",
	"PICKUP_WEAPON_HEAVYSNIPER",
	"PICKUP_WEAPON_HOMINGLAUNCHER",
	"PICKUP_WEAPON_KNIFE",
	"PICKUP_WEAPON_KNUCKLE",
	"PICKUP_WEAPON_MACHETE",
	"PICKUP_WEAPON_MACHINEPISTOL",
	"PICKUP_WEAPON_MARKSMANPISTOL",
	"PICKUP_WEAPON_MARKSMANRIFLE",
	"PICKUP_WEAPON_MG",
	"PICKUP_WEAPON_MICROSMG",
	"PICKUP_WEAPON_MINIGUN",
	"PICKUP_WEAPON_MINISMG",
	"PICKUP_WEAPON_MOLOTOV",
	"PICKUP_WEAPON_MUSKET",
	"PICKUP_WEAPON_NIGHTSTICK",
	"PICKUP_WEAPON_PETROLCAN",
	"PICKUP_WEAPON_PIPEBOMB",
	"PICKUP_WEAPON_PISTOL",
	"PICKUP_WEAPON_PISTOL50",
	"PICKUP_WEAPON_POOLCUE",
	"PICKUP_WEAPON_PROXMINE",
	"PICKUP_WEAPON_PUMPSHOTGUN",
	"PICKUP_WEAPON_RAILGUN",
	"PICKUP_WEAPON_REVOLVER",
	"PICKUP_WEAPON_RPG",
	"PICKUP_WEAPON_SAWNOFFSHOTGUN",
	"PICKUP_WEAPON_SMG",
	"PICKUP_WEAPON_SMOKEGRENADE",
	"PICKUP_WEAPON_SNIPERRIFLE",
	"PICKUP_WEAPON_SNSPISTOL",
	"PICKUP_WEAPON_SPECIALCARBINE",
	"PICKUP_WEAPON_STICKYBOMB",
	"PICKUP_WEAPON_STUNGUN",
	"PICKUP_WEAPON_SWITCHBLADE",
	"PICKUP_WEAPON_VINTAGEPISTOL",
	"PICKUP_WEAPON_WRENCH",
	"PICKUP_WEAPON_RAYCARBINE",
	"PICKUP_AMMO_FIREWORK_MP"
}

Citizen.CreateThread(function()     
    for _, pickup in pairs(pickupList) do
		N_0x616093ec6b139dd9(PlayerId(), GetHashKey(pickup), false)
	end
end)

Citizen.CreateThread(function()
    while true do
        Wait(0)
        DisablePlayerVehicleRewards(PlayerId())
    end
end)

-- Drive
local passengerDriveBy = true
Citizen.CreateThread(function()
    while true do
        local playerPed = PlayerPedId()
        local car = GetVehiclePedIsIn(playerPed, false)
        if car then
            if GetPedInVehicleSeat(car, -1) == playerPed then
                if GetEntitySpeed(car) * 3.6 > 70 then
                    SetPlayerCanDoDriveBy(PlayerId(), false)
                else
                    SetPlayerCanDoDriveBy(PlayerId(), true)
                end
            elseif passengerDriveBy then
                SetPlayerCanDoDriveBy(PlayerId(), true)
            else
                SetPlayerCanDoDriveBy(PlayerId(), false)
            end
        end
        Citizen.Wait(1000)
    end
end)

--No R Key
local isAiming = false
Citizen.CreateThread(function()
    while true do
        Citizen.Wait(5)
        if isAiming then
            DisableControlAction(1, 141, true)
            DisableControlAction(1, 142, true)
        else
            Citizen.Wait(500)
        end
        if GetPedStealthMovement(PlayerPedId()) then
			SetPedStealthMovement(PlayerPedId(), false, 'DEFAULT_ACTION')
		end
    end
end)

Citizen.CreateThread(function()
	while true do
		Citizen.Wait(5)
		DisableControlAction(1, 140, true)
		if not IsPlayerTargettingAnything(PlayerId()) then
			DisableControlAction(1, 24, true)
			DisableControlAction(1, 141, true)
			DisableControlAction(1, 142, true)
		end
	end
end)

function checkArmed()
    isAiming = IsPedArmed(PlayerPedId(), 4)
    SetTimeout(500, checkArmed)
end
checkArmed()

local holdingRight = false
AddEventHandler("onKeyDown", function(key)
    if key == "mouse_right" then
        holdingRight = true
    elseif key == "mouse_left" or key == "r" then
        if not holdingRight then
            DisableControlAction(2, 263, true) -- R attack
            DisableControlAction(2, 257, true) -- Left click mouse attack
            DisableControlAction(0, 264, true) -- Disable melee
            DisableControlAction(0, 257, true) -- Disable melee
            DisableControlAction(0, 140, true) -- Disable melee
            DisableControlAction(0, 141, true) -- Disable melee
            DisableControlAction(0, 142, true) -- Disable melee
            DisableControlAction(0, 143, true) -- Disable melee
        end
    end
end)

AddEventHandler("onKeyUP", function(key)
    if key == "mouse_right" then
        holdingRight = false
    end
end)

local vdmCount = 0
local timeout = nil
local timeoutVDM = {}

local function GetPlayerByEntityID(id)
    for i = 0, 255 do
        if NetworkIsPlayerActive(i) and GetPlayerPed(i) == id then
            return i
        end
    end
    return nil
end

AddEventHandler('gameEventTriggered', function(name, data)
    if name == 'CEventNetworkEntityDamage' then
        local hash = data[7]
        local victim = data[1]
        local attacker = data[2]
        local ped = PlayerPedId()
        if GetEntityType(attacker) == 1 and GetEntityType(victim) == 1 then
            if GetPlayerServerId(PlayerId()) == GetPlayerServerId(GetPlayerByEntityID(attacker)) then
                if GetPlayerServerId(PlayerId()) ~= GetPlayerServerId(GetPlayerByEntityID(victim)) then
                    TriggerEvent('InteractSound_CL:PlayOnOne', 'hit', 0.55)
                end
            end
        end
        -- if IsPedAPlayer(victim) and victim == ped then
        --     local success, bone = GetPedLastDamageBone(victim)

        --     if success then
        --         if bone == 31086 then -- Headshot
        --             TriggerEvent('test_khalas_event', victim)
        --         elseif bone == 24817 or bone == 11816 then
        --             if GetEntityHealth(victim) < 30 then
        --                 TriggerEvent('test_khalas_event', victim)
        --             end
        --         end
        --     end
        -- end
        if hash == -1553120962 then
            if attacker == PlayerPedId() and GetEntityType(attacker) == 1 and GetEntityType(victim) == 1 and
                IsPedAPlayer(attacker) and IsPedAPlayer(victim) then
                local vehicle = GetVehiclePedIsIn(attacker)
                local plate = GetVehicleNumberPlateText(vehicle)
                local victimID = NetworkGetPlayerIndexFromPed(victim)
                local attackerid = NetworkGetPlayerIndexFromPed(attacker)
                local serverID = GetPlayerServerId(victimID)
                if plate and GetPedInVehicleSeat(vehicle, -1) == PlayerPedId() and not timeoutVDM[serverID] and
                    (GetEntitySpeed(vehicle) * 3.6) > 10.0 then
                    timeoutVDM[serverID] = true
                    ESX.SetTimeout(3000, function()
                        timeoutVDM[serverID] = nil
                    end)
                    if vdmCount == 0 then
                        timeout = ESX.SetTimeout(30000, function()
                            vdmCount = 0
                            timeout = nil
                        end)
                    end
                    vdmCount = vdmCount + 1
                    ESX.ShowNotification("VDM Warning: " .. vdmCount .. "/2 (Timeout 30 Seconds)", "error")
                    if vdmCount == 2 then
                        ESX.Game.DeleteVehicle(vehicle)
                        ESX.chatMessage("Mashin Shoma Be Dalil VDM Kardan Bish Az Had Paak Shod")
                        vdmCount = 0
                        if timeout then
                            ESX.ClearTimeout(timeout)
                            timeout = nil
                        end
                    end
                    local coords = ESX.GetCoordsString()
                    local serverid = GetPlayerServerId(attackerid)
                    local vehname = 'Not found'
                    if DoesEntityExist(vehicle) then
                        vehname = GetDisplayNameFromVehicleModel(GetEntityModel(vehicle))
                    end
                    TriggerServerEvent('DiscordLogs:ToDiscord_cl', 'vdm', 'Vdm', nil, 'red',
                        {
                            { name = "Target",       value = GetPlayerServerId(victimID) },
                            { name = "Target Name",  value = GetPlayerName(victimID) },
                            { name = "Plate",        value = plate },
                            { name = "Vehicle Name", value = vehname },
                            { name = "Coords",       value = coords },
                        })
                end
            end
        end
        if data[2] == ped and DoesEntityExist(data[1]) and GetEntityType(data[1]) == 2 and GetVehiclePedIsIn(ped) ~= data[1] then
            local vehicle = data[1]
            local vehname = 'Not found'
            local plate = GetVehicleNumberPlateText(vehicle)
            if DoesEntityExist(vehicle) then
                vehname = GetDisplayNameFromVehicleModel(GetEntityModel(vehicle))
            end
            local Type = {
                [93] = "Tire",
                [116] = "Badane",
                [122] = "Shishe Jelo",
                [120] = "Shishe Kenar",
                [121] = "Shishe Aghab"
            }
            local test = Type[data[13]] or (tostring(data[13]))
            TriggerServerEvent('DiscordLogs:ToDiscord_cl', 'tirelog', 'Vehicle Damage', test, 'red',
                {
                    { name = "Plate",          value = plate },
                    { name = "Vehicle Name",   value = vehname },
                    { name = "Vehicle Coords", value = GetEntityCoords(vehicle) },
                })
        end
    end
end)

local loggedPlates = {}
local currentPlate = nil
AddEventHandler('enterVehicle', function(vehicle, bDriver)
    if bDriver and DoesEntityExist(vehicle) then
        local plate = GetVehicleNumberPlateText(vehicle)
        if loggedPlates[plate] then return end
        loggedPlates[plate] = true
        currentPlate = plate
        local coords = ESX.GetCoordsString()
        local vehname = GetDisplayNameFromVehicleModel(GetEntityModel(vehicle))
        TriggerServerEvent('DiscordLogs:ToDiscord_cl', 'entervehicle', 'Enter Car', nil, 'green',
            {
                { name = "Plate",        value = plate },
                { name = "Vehicle Name", value = vehname },
                { name = "Coords",       value = coords },
            })
    end
end)

AddEventHandler('exitVehicle', function(vehicle, bDriver)
    if bDriver then
        local vehicle = vehicle
        local plate = GetVehicleNumberPlateText(vehicle)
        if plate then
            if currentPlate then
                loggedPlates[currentPlate] = nil
                currentPlate = nil
            end
            local coords = ESX.GetCoordsString()
            local vehname = 'Not found'
            if DoesEntityExist(vehicle) then
                vehname = GetDisplayNameFromVehicleModel(GetEntityModel(vehicle))
            end
            TriggerServerEvent('DiscordLogs:ToDiscord_cl', 'exitvehicle', 'Exit Car', nil, 'red',
                {
                    { name = "Plate",        value = plate },
                    { name = "Vehicle Name", value = vehname },
                    { name = "Coords",       value = coords },
                })
        end
    end
end)

-- local lastMapChangeTime = 0
-- local spamCooldown = 2000
-- AddEventHandler('onKeyDown', function(key)
--     if key == 'z' then
--         local currentTime = GetGameTimer()
--         if currentTime - lastMapChangeTime >= spamCooldown then
--             if bigmap then
--                 bigmap = false
--                 ESX.ShowNotification("~h~~g~Small Map Fa`al Shod")
--                 SetBigmapActive(false, false)
--             else
--                 bigmap = true
--                 ESX.ShowNotification("~h~~g~Big Map Fa`al Shod")
--                 SetBigmapActive(true, false)
--             end

--             lastMapChangeTime = currentTime
--         else
--             ESX.ShowNotification("~r~Spam Nakon :(")
--         end
--     end
-- end)
