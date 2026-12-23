local ESX = exports['essentialmode']:getSharedObject()
local needRegister, uiReady, uiOpen, playerLoaded, firstSpawn
local gender = 0

RegisterNetEvent('s_loading:showRegister', function(state, cmd)
    needRegister = state
    if state and cmd then
        ShowUI(true)
    end
end)

RegisterNUICallback('ready', function(data, cb)
    uiReady = true
end)

local function ShowLoadingPromt(label, time)
    Citizen.CreateThread(function()
        BeginTextCommandBusyString(tostring(label))
        EndTextCommandBusyString(3)
        Citizen.Wait(time)
        RemoveLoadingPrompt()
    end)
end

local function startThread()
    CreateThread(function()
        while uiOpen do
            Wait(0)
            DisableControlAction(0, 1, true)   -- LookLeftRight
            DisableControlAction(0, 2, true)   -- LookUpDown
            DisableControlAction(0, 106, true) -- VehicleMouseControlOverride
            DisableControlAction(0, 142, true) -- MeleeAttackAlternate
            DisableControlAction(0, 30, true)  -- MoveLeftRight
            DisableControlAction(0, 31, true)  -- MoveUpDown
            DisableControlAction(0, 21, true)  -- disable sprint
            DisableControlAction(0, 24, true)  -- disable attack
            DisableControlAction(0, 25, true)  -- disable aim
            DisableControlAction(0, 47, true)  -- disable weapon
            DisableControlAction(0, 58, true)  -- disable weapon
            DisableControlAction(0, 263, true) -- disable melee
            DisableControlAction(0, 264, true) -- disable melee
            DisableControlAction(0, 257, true) -- disable melee
            DisableControlAction(0, 140, true) -- disable melee
            DisableControlAction(0, 141, true) -- disable melee
            DisableControlAction(0, 143, true) -- disable melee
            DisableControlAction(0, 75, true)  -- disable exit vehicle
            DisableControlAction(27, 75, true) -- disable exit vehicle
        end
    end)
end

function ShowUI(state)
    while not uiReady do
        Wait(100)
    end
    SetNuiFocus(state, state)
    uiOpen = state
    if uiOpen then
        startThread()
    end
    if Config.EnableBlur then
        if state then
            SetTimecycleModifier("hud_def_blur")
        else
            ClearTimecycleModifier()
        end
    end
    SendNUIMessage({
        type = "enableui",
        enable = state,
    })
end

local function loadToGround()
    uiOpen = true
    startThread()
    SwitchInPlayer(PlayerPedId())
    SetEntityVisible(PlayerPedId(), true, 0)
    while not HasCollisionLoadedAroundEntity(PlayerPedId()) do
        Wait(1000)
    end
    TriggerEvent('s_loading:Loaded')
    TriggerEvent('esx_status:setLastStats')
    TriggerEvent('es_admin:freezePlayer', false)
    Wait(5000)
    TriggerEvent('es_admin:freezePlayer', false)
    uiOpen = false
    ESX.SetPlayerData('IsLoaded', true)
end

Citizen.CreateThread(function()
    while not ESX do Wait(1000) end
    if not IsPlayerSwitchInProgress() then
        SetEntityVisible(PlayerPedId(), false, 0)
        SwitchOutPlayer(PlayerPedId(), 32, 2)
    end
    while GetPlayerSwitchState() ~= 5 do
        Citizen.Wait(0)
    end
    ShutdownLoadingScreen()
    ShutdownLoadingScreenNui()
    ShowLoadingPromt("PCARD_JOIN_GAME", 500000)
    while needRegister == nil do
        Wait(5000)
    end
    if needRegister then
        Wait(10000)
        ShowLoadingPromt("PCARD_JOIN_GAME", 0)
        ShowUI(true)
    else
        Wait(10000)
        ShowLoadingPromt("PCARD_JOIN_GAME", 0)
        loadToGround()
    end
end)

local function formatName(name)
    local loweredName = string.lower(name)
    local formattedName = loweredName:gsub("^%l", string.upper)
    return formattedName
end

RegisterNUICallback('register', function(data, cb)
    ESX.TriggerServerCallback('vms_identity:registerIdentity', function(callback)
        if callback == true then
            SendNUIMessage({ type = "clearInputs" })
            Config.Notification('Registration Successful')
            if data.sex == 'f' then
                gender = 1
            else
                gender = 0
            end
            ESX.TriggerServerEvent('db:updateUser', { firstname = formatName(data.firstname), lastname = formatName(data.lastname), gender = gender })
            ESX.TriggerServerEvent('es:newName', formatName(data.firstname), formatName(data.lastname))
            ShowUI(false)
            needRegister = false
            Wait(500)
            loadToGround()
        end
    end, data)
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function()
    playerLoaded = true
end)

AddEventHandler('playerSpawned', function()
    Citizen.CreateThread(function()
        while not playerLoaded do
            Citizen.Wait(100)
        end
        if not firstSpawn then
            firstSpawn = true
            ESX.TriggerServerCallback('getSkin', function(skin)
                if skin then
                    while state ~= 12 do
                        state = GetPlayerSwitchState()
                        Wait(1000)
                    end
                    TriggerEvent('s_hud:show/hide', 'show')
                    ExecuteCommand('reload')
                    ExecuteCommand('restnpckiri')
                else
                    while state ~= 12 do
                        state = GetPlayerSwitchState()
                        Wait(1000)
                    end
                    ExecuteCommand('reload')
                    ExecuteCommand('restnpckiri')
                    TriggerEvent('skinchanger:loadSkin', { sex = gender }, function()
                        ResetEntityAlpha(PlayerPedId())
                        SetPedAoBlobRendering(PlayerPedId(), true)
                        TriggerEvent('vms_charcreator:openCreator')
                    end)
                end
            end)
        end
    end)
end)
