local ESX = nil

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
    while ESX.GetPlayerData().job == nil do
        Citizen.Wait(100)
    end
    ESX.PlayerData = ESX.GetPlayerData()
end)


RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    ESX.PlayerData = xPlayer
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    ESX.PlayerData.job = job
end)

RegisterNetEvent('esx:setGang')
AddEventHandler('esx:setGang', function(gang)
    ESX.PlayerData.gang = gang
end)


local isUIOpen = false
local textUIShown = false

local function Teleport(pos)
    if not pos then return end
    DoScreenFadeOut(500)
    while not IsScreenFadedOut() do
        Wait(0)
    end

    RequestCollisionAtCoord(pos.x, pos.y, pos.z)
    NewLoadSceneStart(pos.x, pos.y, pos.z, pos.x, pos.y, pos.z, 50.0, 0)
    local timeout = GetGameTimer() + 2000
    while not IsNewLoadSceneLoaded() and GetGameTimer() < timeout do
        Wait(0)
    end

    if IsPedOnFoot(cache.ped) then
        SetEntityCoords(cache.ped, pos.x, pos.y, pos.z, false, false, false, false)
    else
        SetPedCoordsKeepVehicle(cache.ped, pos.x, pos.y, pos.z)
    end

    timeout = GetGameTimer() + 2000
    while not HasCollisionLoadedAroundEntity(cache.ped) and GetGameTimer() < timeout do
        Wait(0)
    end

    if IsPedOnFoot(cache.ped) then
        SetEntityCoords(cache.ped, pos.x, pos.y, pos.z, false, false, false, false)
    else
        SetPedCoordsKeepVehicle(cache.ped, pos.x, pos.y, pos.z)
    end

    NewLoadSceneStop()
    NetworkFadeInEntity(cache.ped, true)
    exports['s_core']:whiteStuff2('invisible', false)
    DoScreenFadeIn(500)
    while not IsScreenFadedIn() do
        Wait(0)
    end
end

local function OpenUI(currentFloor, floors)
    if isUIOpen then return end
    isUIOpen = true
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = 'SHOW_UI',
        current = currentFloor,
        floors = floors,
        playerData = {
            job = ESX.PlayerData.job.name,
            jobGrade = ESX.PlayerData.job.grade,
            gang = ESX.PlayerData.gang.name,
            gangGrade = ESX.PlayerData.gang.grade
        }
    })
    if textUIShown then
        lib.hideTextUI()
        textUIShown = false
    end
end

local function CloseUI()
    if not isUIOpen then return end
    isUIOpen = false
    SetNuiFocus(false, false)
end

RegisterNUICallback('CLOSE_UI', function(data, cb)
    CloseUI()
    cb('ok')
end)

RegisterNUICallback('TELEPORT', function(data, cb)
    if data.pos then
        Teleport(data.pos)
    end
    cb('ok')
end)

RegisterNUICallback('USE_ELEVATOR', function(data, cb)
    exports['s_core']:whiteStuff2('invisible', true)
    NetworkFadeOutEntity(cache.ped, true, false)
    DoScreenFadeOut(1000)
    cb('ok')
end)

local function SetupElevatorPoints()
    for k, v in pairs(Config.Setting.elevators) do
        for _, floor in ipairs(v) do
            local point = lib.points.new({
                coords = floor.pos,
                distance = Config.Setting.interact_dist,
                floorNumber = floor.number,
                elevatorFloors = v,
                elevatorName = k
            })

            function point:onEnter()
                if not isUIOpen then
                    lib.showTextUI(Config.Setting.texts.open, {
                        position = "left-center",
                        icon = 'elevator'
                    })
                    textUIShown = true
                end
            end

            function point:onExit()
                if textUIShown then
                    lib.hideTextUI()
                    textUIShown = false
                end
            end

            function point:nearby()
                if self.currentDistance < Config.Setting.interact_dist then
                    if IsControlJustReleased(0, Config.Setting.key) and not isUIOpen then
                        if LocalPlayer.state.blockTeleporter then return end
                        OpenUI(self.floorNumber, self.elevatorFloors)
                    end
                end
            end
        end
    end
end

CreateThread(function()
    SetupElevatorPoints()
end)

AddEventHandler('onResourceStop', function(resourceName)
    if cache.ped ~= resourceName then return end
    if textUIShown then lib.hideTextUI() end
    if isUIOpen then CloseUI() end
end)
