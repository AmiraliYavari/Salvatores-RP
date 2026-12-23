local ESX = exports['essentialmode']:getSharedObject()

local inzone = 0
local Disable = false

Citizen.CreateThread(function()
    while ESX == nil do
        Wait(1000)
    end
    while ESX.GetPlayerData().job == nil do
        Citizen.Wait(100)
    end
    PlayerLoaded = true
    ESX.PlayerData = ESX.GetPlayerData()
    if ESX.militaryJobs[ESX.PlayerData.job.name] then
        Disable = true
    end
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    ESX.PlayerData.job = job
    if ESX.militaryJobs[ESX.PlayerData.job.name] then
        Disable = true
    else
        Disable = false
    end
end)

local zones = {
    { coords = vec3(197.444748, -935.295105, 30.686810),    radius = 350.0, disableSpeedLimit = true,  mute = false }, -- Markazi
    { coords = vec3(603.35, -8.23, 101.25),                 radius = 70.0,  disableSpeedLimit = true,  mute = false }, -- Metropolitan
    { coords = vec(-1025.7, -416.75, 39.62),                radius = 80.0,  disableSpeedLimit = true,  mute = false }, -- Medic St1
    { coords = vec3(-253.565735, 6320.556152, 37.617245),   radius = 40.0,  disableSpeedLimit = true,  mute = false }, -- Medic St3
    { coords = vec3(1798.84, 3665.37, 34.28),               radius = 100.0, disableSpeedLimit = true,  mute = false }, -- Sheriff St1 & Medic St2
    { coords = vec3(-450.460602, 6000.324219, 31.340506),   radius = 80.0,  disableSpeedLimit = true,  mute = false }, -- Sheriff St2
    { coords = vec(-1077.44, -855.32, 5.04),                radius = 80.0,  disableSpeedLimit = true,  mute = false }, -- Police St2
    { coords = vec3(-802.345947, -1351.228516, 15.170021),  radius = 90.0,  disableSpeedLimit = true,  mute = false }, -- Taxi St1
    { coords = vec3(-375.591461, 6045.650391, 36.324200),   radius = 50.0,  disableSpeedLimit = true,  mute = false }, -- Taxi St2
    { coords = vec3(-586.64, -925.18, 36.83),               radius = 50.0,  disableSpeedLimit = true,  mute = false }, -- Weazel St1
    { coords = vec3(822.87, -968.25, 26.5),                 radius = 80.0,  disableSpeedLimit = false, mute = false }, -- Mechanic St1
    { coords = vec3(1235.007446, 2717.436523, 38.005783),   radius = 53.0,  disableSpeedLimit = true,  mute = false }, -- Mechanic St2
    { coords = vec3(-1238.553833, -2276.630859, 13.944566), radius = 53.0,  disableSpeedLimit = true,  mute = false }, -- Mechanic St3
    { coords = vec3(234.411880, -415.918610, 52.257938),    radius = 60.0,  disableSpeedLimit = true,  mute = false }, -- Government St1
    { coords = vec3(-551.334412, -193.451538, 38.219700),   radius = 60.0,  disableSpeedLimit = true,  mute = false }, -- Justice St1
    { coords = vec3(-2341.432129, 3264.653076, 32.827625),  radius = 50.0,  disableSpeedLimit = true,  mute = false }, -- Army
    { coords = vec3(-582.167480, -1063.372559, 22.347239),  radius = 60.0,  disableSpeedLimit = true,  mute = false }, -- CatCafe
    { coords = vec3(-1825.811035, -1208.326416, 13.051670), radius = 100.0, disableSpeedLimit = true,  mute = false }, -- OClub
    { coords = vec3(-1577.195923, 5160.574707, 19.764097),  radius = 100.0, disableSpeedLimit = true,  mute = false }, -- Pb
    { coords = vec3(501.775085, 5604.109863, 797.909424),   radius = 100.0, disableSpeedLimit = true,  mute = false }, -- MarketPlace
    { coords = vec3(-2036.35, -1033.87, 8.97),              radius = 80.0,  disableSpeedLimit = true,  mute = false }, -- Keshti
    { coords = vec3(-800.03, -222.59, 39.58),               radius = 35.0,  disableSpeedLimit = true,  mute = false }, -- Car Dealer
    { coords = vec3(-1171.06, -1570.95, 4.66),              radius = 50.0,  disableSpeedLimit = true,  mute = false }, -- White Widow
    { coords = vec3(2352.09, 3132.79, 48.21),               radius = 70.0,  disableSpeedLimit = true,  mute = false }, -- Chop Shop
    { coords = vec3(100.92, 209.05, 108.19),                radius = 50.0,  disableSpeedLimit = true,  mute = false }, -- Hokak
    { coords = vec3(-1388.17, -594.79, 30.21),              radius = 70.0,  disableSpeedLimit = true,  mute = false }, -- Bahamas
    { coords = vec3(128.43, -1297.89, 29.27),               radius = 70.0,  disableSpeedLimit = true,  mute = false }, -- Vanila
    { coords = vec3(-622.49, 237.15, 81.88),                radius = 50.0,  disableSpeedLimit = true,  mute = false }, -- BMachine
    { coords = vec3(2526.82, 4109.24, 38.58),               radius = 70.0,  disableSpeedLimit = true,  mute = false }, -- Lost Club
}

function Checkncz()
    local coords = GetEntityCoords(PlayerPedId())
    for k, v in pairs(zones) do
        local distance = GetDistanceBetweenCoords(coords, v.coords)
        if distance <= v.radius then
            return true
        end
    end
    return false
end

exports('Checkncz', Checkncz)

Citizen.CreateThread(function()
    for _, zone in pairs(zones) do
        local blip = AddBlipForRadius(zone.coords, zone.radius)
        SetBlipAlpha(blip, 80)
        SetBlipColour(blip, 82)
    end
end)

Citizen.CreateThread(function()
    while not NetworkIsPlayerActive(PlayerId()) do
        Citizen.Wait(0)
    end
    while true do
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        for k = 1, #zones, 1 do
            local distance = #(coords - zones[k].coords)
            if distance < zones[k].radius and inzone == 0 then
                inzone = k
                ESX.SetPlayerData('inNCZ', true)
                if zones[k].mute then
                    TriggerServerEvent('pma-voice:mutePlayer', true)
                end
            elseif inzone == k and (distance > zones[k].radius) then
                endzone()
                inzone = 0
                ESX.SetPlayerData('inNCZ', false)
                if zones[k].mute then
                    TriggerServerEvent('pma-voice:mutePlayer', false)
                end
            end
            Wait(10)
        end

        Wait(1000)
    end
end)

local active = true
AddEventHandler('safezone:active', function(state)
    active = state
end)

Citizen.CreateThread(function()
    local tazer = `WEAPON_STUNGUN`
    local petrol = `WEAPON_PETROLCAN`
    while true do
        if inzone ~= 0 then
            Wait(1)
            if GetSelectedPedWeapon(PlayerPedId()) ~= tazer and GetSelectedPedWeapon(PlayerPedId()) ~= petrol and active then
                DisableControlAction(0, 45, true)
                DisableControlAction(0, 24, true) -- Attack
                DisableControlAction(0, 257, true) -- Attack 2
                DisableControlAction(0, 25, true) -- Right click
                DisableControlAction(0, 264, true) -- Disable melee
                DisableControlAction(0, 257, true) -- Disable melee
                DisableControlAction(0, 140, true) -- Disable melee
                DisableControlAction(0, 141, true) -- Disable melee
                DisableControlAction(0, 142, true) -- Disable melee
                DisableControlAction(0, 143, true) -- Disable melee
                DisableControlAction(0, 263, true) -- Melee Attack 1
                DisableControlAction(0, 170, true) -- Melee Attack 1
                DisableControlAction(0, 69, true) -- Melee Attack 1
                DisableControlAction(0, 70, true)
                DisableControlAction(0, 92, true)
                if GetSelectedPedWeapon(PlayerPedId()) ~= GetHashKey("WEAPON_UNARMED") and GetSelectedPedWeapon(PlayerPedId()) ~= `OBJECT` then
                    SetCurrentPedWeapon(PlayerPedId(), GetHashKey("WEAPON_UNARMED"), true)
                end
                if GetVehiclePedIsIn(PlayerPedId()) ~= 0 and GetEntitySpeed(GetVehiclePedIsIn(PlayerPedId())) > 10.0 and not IsPedInAnyHeli(PlayerPedId()) and not (zones[inzone] and zones[inzone].disableSpeedLimit) then
                    if inzone ~= 0 then
                        exports['s_utils']:setVehicleTempSpeed('safezone', 10.0)
                    end
                end
            end
        else
            Wait(1000)
        end
    end
end)


function endzone()
    inzone = 0
    Wait(1000)
    if GetVehiclePedIsIn(PlayerPedId()) ~= 0 then
        exports['s_utils']:setVehicleTempSpeed('safezone', nil)
    end
end
