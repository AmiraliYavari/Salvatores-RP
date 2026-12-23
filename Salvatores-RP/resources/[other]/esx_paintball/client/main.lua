local Keys = {
    ["ESC"] = 322,
    ["F1"] = 288,
    ["F2"] = 289,
    ["F3"] = 170,
    ["F5"] = 166,
    ["F6"] = 167,
    ["F7"] = 168,
    ["F8"] = 169,
    ["F9"] = 56,
    ["F10"] = 57,
    ["~"] = 243,
    ["1"] = 157,
    ["2"] = 158,
    ["3"] = 160,
    ["4"] = 164,
    ["5"] = 165,
    ["6"] = 159,
    ["7"] = 161,
    ["8"] = 162,
    ["9"] = 163,
    ["-"] = 84,
    ["="] = 83,
    ["BACKSPACE"] = 177,
    ["TAB"] = 37,
    ["Q"] = 44,
    ["W"] = 32,
    ["E"] = 38,
    ["R"] = 45,
    ["T"] = 245,
    ["Y"] = 246,
    ["U"] = 303,
    ["P"] = 199,
    ["["] = 39,
    ["]"] = 40,
    ["ENTER"] = 18,
    ["CAPS"] = 137,
    ["A"] = 34,
    ["S"] = 8,
    ["D"] = 9,
    ["F"] = 23,
    ["G"] = 47,
    ["H"] = 74,
    ["K"] = 311,
    ["L"] = 182,
    ["LEFTSHIFT"] = 21,
    ["Z"] = 20,
    ["X"] = 73,
    ["C"] = 26,
    ["V"] = 0,
    ["B"] = 29,
    ["N"] = 249,
    ["M"] = 244,
    [","] = 82,
    ["."] = 81,
    ["LEFTCTRL"] = 36,
    ["LEFTALT"] = 19,
    ["SPACE"] = 22,
    ["RIGHTCTRL"] = 70,
    ["HOME"] = 213,
    ["PAGEUP"] = 10,
    ["PAGEDOWN"] = 11,
    ["DELETE"] = 178,
    ["LEFT"] = 174,
    ["RIGHT"] = 175,
    ["TOP"] = 27,
    ["DOWN"] = 173,
    ["NENTER"] = 201,
    ["N4"] = 108,
    ["N5"] = 60,
    ["N6"] = 107,
    ["N+"] = 96,
    ["N-"] = 97,
    ["N7"] = 117,
    ["N8"] = 61,
    ["N9"] = 118
}

ESX = exports['essentialmode']:getSharedObject()
local PlayerData = {}
local lasthp, lastArmour = 0, 0
local inStartCode = false
map = nil
roundcount = 0

CreateThread(function()
    if not ESX or not ESX.GetPlayerData() then
        Wait(1000)
    end

    PlayerData = ESX.GetPlayerData()
end)

timer = 0
losehp = false
local kiri = false
local radius = 150.0
local markercoords = nil
local spectate      = false
function TimerThread()
    Citizen.CreateThread(function()
        while timer > 0 and kiri do
            Wait(1000)
            timer = timer - 1
        end
        Citizen.CreateThread(function()
            while kiri do
                Wait(1)
                local coords = GetEntityCoords(PlayerPedId())
                local distance = GetDistanceBetweenCoords(coords, markercoords)
                if distance > radius then
                    losehp = true
                else
                    losehp = false
                end
                DrawMarker(28, markercoords, 0, 0, 0, 0, 0, 0, radius, radius, radius, 255, 0, 0, 50, 0, 0, 0, 0, 0, 0, 0)
            end
        end)
        Citizen.CreateThread(function()
            while kiri do
                Wait(math.random(800, 1000))
                if losehp and not spectate then
                    ESX.SetEntityHealth(PlayerPedId(), GetEntityHealth(PlayerPedId()) - 1)
                end
            end
        end)
        while radius > 0 and kiri do
            Wait(100)
            radius = radius - 0.18
        end
    end)
end

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    PlayerData.job = job
end)

RegisterNetEvent('esx:setGang')
AddEventHandler('esx:setGang', function(gang)
    PlayerData.gang = gang
end)

local MyTeam        = nil
local MatchId       = 0
local Teamate       = {}
local ShowText      = false
local NotifiText    = ""
local UIOpen        = false
local LocationIndex = 0
-- Register Events
local toggle        = false
local cangive       = false

RegisterNetEvent('esx:changeworld')
AddEventHandler('esx:changeworld', function(world)
    if world ~= 0 then
        cangive = true
    else
        cangive = false
    end
end)

local Weapon = nil
local disnext = false
local t1c = 0
local t2c = 0
local matchdata = nil
local selectedtime = 120
RegisterNetEvent('PaintBall:Start')
AddEventHandler('PaintBall:Start', function(Team, Map, weapon, Id, rc, t1, t2, data)
    TriggerEvent('esx_paintball:inPaintBall', true)
    TriggerEvent('safezone:active', false)
    inStartCode = true
    if lasthp == 0 then
        lasthp = GetEntityHealth(PlayerPedId())
        lastArmour = GetPedArmour(PlayerPedId())
    end
    TriggerEvent('medic:revive', true)
    if t1 then
        t1c = t1
        t2c = t2
    end
    if rc then
        roundcount = rc
    end
    timer = 0
    kiri = false
    if disnext then return end
    disnext = true
    Citizen.SetTimeout(5000, function()
        disnext = false
    end)
    TriggerEvent('esx_inventoryhud:br', true)
    exports['s_core']:whiteStuff2('spectate', true)
    exports['s_core']:whiteStuff2('invisible', true)
    PaintBallMenu(false)
    spectate = false
    Wait(500)
    map = Map
    radius = Config.Maps[Map][4]
    markercoords = Config.Maps[Map][3]
    local PlayerPed = PlayerPedId()
    Weapon = ('WEAPON_%s'):format(string.upper(weapon))
    MyTeam = nil
    Wait(10)
    MyTeam = Team
    MatchId = Id
    TriggerEvent('skinchanger:getSkin', function(skin)
        if tonumber(skin.sex) == 0 then
            TriggerEvent('skinchanger:loadClothes', skin, Config.Clothe[MyTeam].male)
        else
            TriggerEvent('skinchanger:loadClothes', skin, Config.Clothe[MyTeam].female)
        end
    end)
    TriggerDisableControl()
    Wait(500)
    TriggerEvent('event', true)
    RemoveAllPedWeapons(PlayerPed, false)
    RespawnPed(GetEntityCoords(PlayerPedId()), 206.36)
    NetworkSetInSpectatorMode(false, 0)
    if toggle then
        toggle = false
        local loc = 0
        if MyTeam == 1 then
            loc = 2
        else
            loc = 1
        end
        SetEntityCoords(PlayerPed, Config.Maps[Map][loc])
    else
        toggle = true
        SetEntityCoords(PlayerPed, Config.Maps[Map][MyTeam])
    end
    -- while not cangive do Wait(500) end
    TriggerEvent('es_admin:freezePlayer', true)
    Citizen.Wait(4000)
    TriggerEvent('es_admin:freezePlayer', false)
    Wait(1000)
    if IsPedDeadOrDying(PlayerPed, true) then
        TriggerEvent('medic:revive', true)
    end
    Wait(500)
    GiveWeaponToPed(PlayerPed, `WEAPON_KNIFE`, 250, false, true)
    GiveWeaponToPed(PlayerPed, Weapon, 250, false, true)
    Wait(1500)
    TriggerEvent('es_admin:freezePlayer', false)
    ESX.SetEntityHealth(PlayerPed, 200)
    SetCurrentPedWeapon(PlayerPed, Weapon, true)
    SetEntityVisible(PlayerPed, true)
    if data then
        matchdata = data
    end
    if matchdata then
        local armor = tonumber(matchdata["armor"])
        if armor > 98 then
            armor = 98
        end
        local head = tonumber(matchdata["head"])
        selectedtime = tonumber(matchdata["timer"])
        SetPedArmour(PlayerPedId(), armor)
        if head == 0 then
            -- SetPedSuffersCriticalHits(PlayerPed, false)
        end
    end
    losehp = false
    kiri = true
    timer = selectedtime
    TimerThread()
    PaintBallUI(true)
    if t1c ~= 0 then
        SendNUIMessage({
            type = 'updatealive1',
            t1 = t1c,
        })
        SendNUIMessage({
            type = 'updatealive2',
            t2 = t2c,
        })
    end
    inStartCode = false
end)

RegisterNetEvent('PaintBall:MyTeamate')
AddEventHandler('PaintBall:MyTeamate', function(teamate)
    for player in pairs(teamate) do
        table.insert(Teamate, teamate[player].source)
    end
end)

RegisterNetEvent('PaintBall:startsp')
AddEventHandler('PaintBall:startsp', function(map, t1, t2, rc, data)
    if rc then
        roundcount = rc
    end
    if data then
        matchdata = data
    end
    selectedtime = tonumber(matchdata["timer"])
    local coords = vec(Config.Maps[map][3].x, Config.Maps[map][3].y, Config.Maps[map][3].z + 30)
    radius = Config.Maps[map][4]
    markercoords = Config.Maps[map][3]
    SetEntityCoords(PlayerPedId(), coords)
    exports['s_core']:whiteStuff2('spectate', true)
    exports['s_core']:whiteStuff2('invisible', true)
    SetEntityVisible(PlayerPedId(), false)
    TriggerEvent('es_admin:freezePlayer', true)
    PaintBallMenu(false)
    Wait(6000)
    spectate = true
    PaintBallUI(true)
    if t1 then
        t1c = t1
        t2c = t2
    end
    SendNUIMessage({
        type = 'updatealive1',
        t1 = t1c,
    })
    SendNUIMessage({
        type = 'updatealive2',
        t2 = t2c,
    })
    Wait(1000)
    SpectateCitizen()
    timer = 0
    kiri = false
    losehp = false
    Wait(1000)
    kiri = true
    timer = selectedtime
    TimerThread()
end)

RegisterNetEvent('Lobby:UpdatePlayer')
AddEventHandler('Lobby:UpdatePlayer', function(LobbyId, source, team, string)
    TriggerEvent('Lobby:UserLeftTeam', LobbyId, team, source)
    TriggerEvent('Lobby:UserJoinTeam', LobbyId, string, team)
end)

AddEventHandler('esx:onPlayerDeath', function(data)
    if MyTeam then
        TriggerServerEvent('PaintBall:OnPlayerDeath', MatchId, MyTeam, data)
        spectate = true
        SpectateCitizen()
    end
end)

RegisterNetEvent('Lobby:CloseLobby')
AddEventHandler('Lobby:CloseLobby', function()
    PaintBallMenu(false)
end)

RegisterNetEvent('PaintBall:SetTeamCount')
AddEventHandler('PaintBall:SetTeamCount', function(UTeam, Count)
    if MyTeam == UTeam then
        ESX.ShowNotification('Az Team Shoma ' .. Count .. ' Nafar Zende Ast')
    else
        ESX.ShowNotification('Az Team (' .. UTeam .. ') ' .. Count .. ' Nafar Zende Ast')
    end
    if UTeam == 1 then
        SendNUIMessage({
            type = 'updatealive1',
            t1 = Count,
        })
    else
        SendNUIMessage({
            type = 'updatealive2',
            t2 = Count,
        })
    end
end)

RegisterNetEvent('PaintBall:RoundWinner')
AddEventHandler('PaintBall:RoundWinner', function(MyTeam, Winner)
    if MyTeam == Winner then
        ShowText   = true
        NotifiText = "~g~You Won This Round~s~"
    else
        ShowText   = true
        NotifiText = ("~r~Team %s Won Round~s~"):format(Winner)
    end
    Wait(5000)
    ShowText = false
end)

RegisterNetEvent('Lobby:UserJoinTeam')
AddEventHandler('Lobby:UserJoinTeam', function(lobby, value, team)
    SendNUIMessage({
        action = 'JoinTeam',
        team = team,
        value = value
    })
end)

RegisterNetEvent('Lobby:UserLeftTeam')
AddEventHandler('Lobby:UserLeftTeam', function(lobby, team, player)
    SendNUIMessage({
        action = 'LeftTeam',
        team = team,
        player = player
    })
end)

RegisterNetEvent('PaintBall:End')
AddEventHandler('PaintBall:End', function(myTeam, Winner, tamam)
    while inStartCode do Wait(100) end
    local disableAll = true
    Citizen.CreateThread(function()
        while disableAll do
            Wait(0)
            DisableAllControlActions(0)
        end
    end)
    SetTimeout(10000, function()
        disableAll = false
    end)
    FreezeEntityPosition(PlayerPedId(), false)
    -- SetPedSuffersCriticalHits(PlayerPedId(), true)
    matchdata = nil
    SetPedArmour(PlayerPedId(), 0)
    if not spectate then
        TriggerEvent('es_admin:freezePlayer', false)
    else
        SetTimeout(3000, function()
            TriggerEvent('es_admin:freezePlayer', false)
        end)
    end
    Teamate  = {}
    MatchId  = 0
    ShowText = true
    timer    = 0
    kiri     = false
    if myTeam == Winner then
        NotifiText = "~g~You Won This Match~s~"
    else
        NotifiText = ("~r~Team %s Won Match~s~"):format(Winner)
    end
    Wait(500)
    RespawnPed(GetEntityCoords(PlayerPedId()), 206.36)
    TriggerEvent('medic:revive', true)
    NetworkSetInSpectatorMode(false, 0)
    Wait(500)
    local PlayerPed = PlayerPedId()
    TriggerEvent('event', false)
    SendNUIMessage({
        type = 'show',
        show = false
    })
    MyTeam = nil
    Wait(500)
    RemoveAllPedWeapons(PlayerPed, false)
    Wait(1500)
    SetEntityCoords(PlayerPed, Config.Join[LocationIndex].coords.x, Config.Join[LocationIndex].coords.y, Config.Join[LocationIndex].coords.z + 3.0)
    TriggerEvent('esx_skin:reloadMe')
    Wait(5000)
    ShowText = false
    exports['s_core']:whiteStuff2('spectate', false)
    exports['s_core']:whiteStuff2('invisible', false)
    SetEntityVisible(PlayerPed, true)
    TriggerEvent('esx_inventoryhud:br', false)
    TriggerServerEvent('backme')
    toggle = false
    Wait(1500)
    losehp = false
    kiri = false
    NetworkSetInSpectatorMode(false, 0)
    PaintBallUI(false)
    if tamam and lasthp ~= 0 then
        ESX.SetEntityHealth(PlayerPedId(), lasthp)
        SetPedArmour(PlayerPedId(), lastArmour)
        lasthp, lastArmour = 0, 0
    end
    TriggerEvent('esx_paintball:inPaintBall', false)
    TriggerEvent('safezone:active', true)
end)

-- Register NUI Callbacks
RegisterNUICallback('CreateLobby', function(data, cb)
    ESX.TriggerServerCallback('PaintBall:CreateLobby', function(lobid)
        cb(lobid)
    end, data)
end)

RegisterNUICallback('JoinLobby', function(data, cb)
    ESX.TriggerServerCallback('Lobby:GetLobbyPlayers', function(Team)
        local newData = {
            LobbyId = data.LobbyId,
            Source = GetPlayerServerId(PlayerId()),
            Name = GetPlayerName(PlayerId()),
            Team = 0
        }
        TriggerServerEvent('Lobby:JoinLobby', newData)
        local element = {
            [0] = {},
            [1] = {},
            [2] = {}
        };
        for k, v in pairs(Team) do
            for k2, v2 in pairs(v) do
                table.insert(element[k], { id = v2.source, value = v2.value })
            end
        end
        cb(json.encode(element))
    end, data.LobbyId)
end)

RegisterNUICallback('LobbyList', function(data, cb)
    ESX.TriggerServerCallback('Lobby:GetActiveLobbies', function(lbs)
        cb(json.encode(lbs))
    end)
end)

RegisterNUICallback('GetLobbyPassword', function(data, cb)
    local lobbyid = data.LobbyId
    local pass = 1111111111
    ESX.TriggerServerCallback('Lobby:GetActiveLobbies', function(lobbies)
        for k, v in ipairs(lobbies) do
            if tonumber(v.LobbyId) == tonumber(lobbyid) then
                pass = v.pass
                break
            end
        end
        cb(pass)
    end)
end)

RegisterNUICallback('ToggleReadyPlayer', function(data, cb)
    TriggerServerEvent('Lobby:Ready', data)
end)

RegisterNUICallback('SwitchTeam', function(data, cb)
    ESX.TriggerServerCallback('Lobby:SwitchTeamCheck', function(limited)
        if not limited then
            cb(true)
            TriggerServerEvent('Lobby:SwitchTeam', data)
        end
    end, data)
end)

RegisterNUICallback('StartMatch', function(data)
    TriggerServerEvent('Lobby:StartMatch', { LobbyId = data.LobbyId })
end)

RegisterNUICallback('QuitLobby', function(data)
    TriggerServerEvent('Lobby:QuitLobby', data)
    PaintBallMenu(false)
end)

RegisterNetEvent('QuitLobby')
AddEventHandler('QuitLobby', function()
    PaintBallMenu(false)
end)

RegisterNUICallback('QuitFromMenu', function(data)
    PaintBallMenu(false)
end)

function Initialize(scale, text)
    local scaleform = RequestScaleformMovie(scale)
    while not HasScaleformMovieLoaded(scaleform) do
        Citizen.Wait(0)
    end
    PushScaleformMovieFunction(scaleform, "SHOW_SHARD_WASTED_MP_MESSAGE")
    PushScaleformMovieFunctionParameterString(text)
    PopScaleformMovieFunctionVoid()
    return scaleform
end

lastcoords = {}
function TriggerDisableControl()
    Citizen.CreateThread(function()
        while MyTeam do
            Citizen.Wait(0)
            DisableControlAction(2, Keys['F2'], true) -- HandsUP
            DisableControlAction(2, Keys['F6'], true) -- HandsUP
            DisableControlAction(2, Keys['G'], true) -- HandsUP
            DisableControlAction(2, Keys['E'], true) -- HandsUP
            DisableControlAction(2, Keys['K'], true) -- HandsUP
            DisableControlAction(2, Keys['PAGEUP'], true) -- HandsUP
            if not HasPedGotWeapon(PlayerPedId(), GetHashKey("WEAPON_KNIFE")) and not IsPedDeadOrDying(PlayerPedId(), true) then
                GiveWeaponToPed(PlayerPedId(), `WEAPON_KNIFE`, 250, false, true)
                GiveWeaponToPed(PlayerPedId(), Weapon, 250, false, true)
            end
        end
    end)

    Citizen.CreateThread(function()
        while MyTeam do
            Citizen.Wait(0)
            if ShowText then
                local scaleform = Initialize("mp_big_message_freemode", NotifiText)
                DrawScaleformMovieFullscreen(scaleform, 255, 255, 255, 255, 0)
            end
        end
    end)

    Citizen.CreateThread(function()
        while MyTeam do
            Citizen.Wait(1000)
            if GetDistanceBetweenCoords(GetEntityCoords(PlayerPedId()), Config.Maps[map][3], false) > Config.Maps[map][4] then
                if lastcoords ~= {} then
                    SetEntityCoords(PlayerPedId(), lastcoords)
                end
            else
                lastcoords = GetEntityCoords(PlayerPedId())
            end
        end
    end)
end

function SpectateCitizen()
    local currect = 1
    local Target  = GetPlayerFromServerId(Teamate[currect])
    local TPed    = GetPlayerPed(Target)

    local function spec()
        NetworkSetInSpectatorMode(false, 0)
        NetworkSetInSpectatorMode(true, TPed)
    end

    local function increase()
        currect = currect + 1
        if currect > #Teamate then
            currect = 1
        end
        Target = GetPlayerFromServerId(Teamate[currect])
        TPed = GetPlayerPed(Target)
        spec()
    end

    local function decrease()
        currect = currect - 1
        if currect > #Teamate then
            currect = #Teamate
        end
        Target = GetPlayerFromServerId(Teamate[currect])
        TPed = GetPlayerPed(Target)
        spec()
    end

    local function alowToSpec()
        return NetworkIsPlayerActive(Target) and not IsPedDeadOrDying(TPed, true) and not (Target == PlayerId())
    end

    local function GetAlivePlayers()
        local count = 0
        for _, p in pairs(Teamate) do
            local Target = GetPlayerFromServerId(p)
            local TPed   = GetPlayerPed(Target)
            if NetworkIsPlayerActive(Target) and not IsPedDeadOrDying(TPed, true) and Target ~= PlayerId() then
                count = count + 1
            end
        end
        return count
    end

    Citizen.CreateThread(function()
        spec()
        while spectate and GetAlivePlayers() > 0 do
            DisableControlAction(0, 37, true)
            Wait(0)
            if not alowToSpec() then
                increase()
            end
            if IsControlJustPressed(1, 40) then
                increase()
            elseif IsControlJustPressed(1, 39) then
                decrease()
            end
            if DoesEntityExist(TPed) then
                local text = {}
                table.insert(text, "ID: " .. GetPlayerServerId(Target))
                table.insert(text, "Steam Name: " .. GetPlayerName(Target))
                table.insert(text, "Health: " .. (GetEntityHealth(TPed) - 100) .. "/" .. (GetEntityMaxHealth(TPed) - 100))
                table.insert(text, "Armor: " .. GetPedArmour(TPed))
                for i, theText in pairs(text) do
                    SetTextFont(0)
                    SetTextProportional(1)
                    SetTextScale(0.0, 0.30)
                    SetTextDropshadow(0, 0, 0, 0, 255)
                    SetTextEdge(1, 0, 0, 0, 255)
                    SetTextDropShadow()
                    SetTextOutline()
                    SetTextEntry("STRING")
                    AddTextComponentString(theText)
                    EndTextCommandDisplayText(0.03, 0.4 + (i / 30))
                end
            end
        end
    end)
end

function PaintBallMenu(display)
    MenuOpen = display
    SetNuiFocus(display, display)
    SendNUIMessage({
        type = 'show',
        show = display,
        create = true
    })
end

function PaintBallUI(display)
    if display then
        SendNUIMessage({
            type = 'start',
            time = selectedtime,
            round = roundcount,
        })
    else
        SendNUIMessage({
            type = 'stop'
        })
    end
end

function UITIME()
    SendNUIMessage({
        type = 'time',
        time = selectedtime
    })
end

RegisterNetEvent('PaintBall:setteamwin')
AddEventHandler('PaintBall:setteamwin', function(t1, t2)
    Wait(3000)
    SendNUIMessage({
        type = 'update',
        t1 = t1,
        t2 = t2,
    })
end)

RegisterNetEvent('PaintBall:setteamwin2')
AddEventHandler('PaintBall:setteamwin2', function(t1, t2)
    PaintBallMenu(false)
    Wait(1000)
    PaintBallUI(true)
    Wait(3000)
    SendNUIMessage({
        type = 'update',
        t1 = t1,
        t2 = t2,
    })
    SendNUIMessage({
        type = 'updatealive1',
        t1 = t1c,
    })
    SendNUIMessage({
        type = 'updatealive2',
        t2 = t2c,
    })
    timer = 0
    kiri = false
    losehp = false
    Wait(1000)
    timer = 0
    kiri = false
    losehp = false
    Wait(1000)
    kiri = true
    timer = selectedtime
    TimerThread()
end)

Citizen.CreateThread(function()
    SetNuiFocus(false, false)
    NetworkSetInSpectatorMode(false, 0)
    while true do
        Wait(0)
        local sleep = true
        local PlayerPed = PlayerPedId()
        local coords    = GetEntityCoords(PlayerPed)
        for k, v in pairs(Config.Join) do
            if GetDistanceBetweenCoords(coords, v.coords, false) < 30.0 then
                sleep = false
                DrawMarker(1, v.coords, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0, 10.0, 10.0, 2.0, 0, 0, 0, 100, false, true, 2, false, false, false, false)
                if GetDistanceBetweenCoords(coords, v.coords, true) < 5.0 then
                    LocationIndex = k
                    if not UIOpen then
                        ESX.ShowHelpNotification('~INPUT_CONTEXT~ Baz Kardan Menu PaintBall')
                    end
                    if IsControlJustPressed(1, Keys['E']) then
                        if not ESX.isDead() then
                            local canOpen = false
                            if v.access['all'] then
                                canOpen = true
                            elseif v.access[PlayerData.job.name] then
                                if type(v.access[PlayerData.job.name]) == 'boolean' then
                                    canOpen = true
                                else
                                    local grade = v.access[PlayerData.job.name]
                                    if PlayerData.job.grade >= grade.grade then
                                        canOpen = true
                                    end
                                end
                            elseif v.access[PlayerData.gang.name] then
                                if type(v.access[PlayerData.gang.name]) == 'boolean' then
                                    canOpen = true
                                else
                                    local grade = v.access[PlayerData.gang.name]
                                    if PlayerData.gang.grade >= grade.grade then
                                        canOpen = true
                                    end
                                end
                            end
                            if canOpen then
                                if (not PlayerData.job.name:find('off') and PlayerData.job.name ~= 'nojob' and PlayerData.job.name ~= 'army' and PlayerData.job.name ~= 'fbi' and not ESX.BasicJobs[PlayerData.job.name]) and not v.access[PlayerData.job.name] then
                                    ESX.ShowNotification('Baraye Play Dar Paintball Bayad Dar Job Khodeton Off-Duty Konid')
                                else
                                    UIOpen = true
                                    PaintBallMenu(true)
                                end
                            end
                        end
                    end
                elseif UIOpen then
                    UIOpen = false
                    PaintBallMenu(false)
                end
            end
        end
        if sleep then Wait(750) end
    end
end)

function RespawnPed(coords, heading)
    local ped = PlayerPedId()
    SetEntityCoordsNoOffset(ped, coords.x, coords.y, coords.z, false, false, false, true)
    NetworkResurrectLocalPlayer(coords.x, coords.y, coords.z, heading, true, false)
    SetPlayerInvincible(ped, false)
    ESX.SetEntityHealth(ped, 200)
    SetPedArmour(ped, 0)
    TriggerEvent('playerSpawned', coords.x, coords.y, coords.z)
    ClearPedBloodDamage(ped)
    ESX.UI.Menu.CloseAll()
end