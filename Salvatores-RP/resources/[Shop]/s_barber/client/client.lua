local ESX = exports["essentialmode"]:getSharedObject()
local CURRENT_BARBER, CURRENT_CHAIR
local barberId, chairId
local PlayerData = {}
local Ped = nil
local heading = 0.0
local savedMask = nil
local savedHat = nil

Citizen.CreateThread(function()
    for k, v in pairs(Config.Barbers) do
        local blip = AddBlipForCoord(v.position)
        SetBlipSprite(blip, Config.Blip.Sprite)
        SetBlipDisplay(blip, Config.Blip.Display)
        SetBlipScale(blip, Config.Blip.Scale)
        SetBlipColour(blip, Config.Blip.Colour)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(Config.Translate[Config.Lang]["barber_blip"])
        EndTextCommandSetBlipName(blip)
    end
end)

function loadAnimDict(dict)
    while (not HasAnimDictLoaded(dict)) do
        RequestAnimDict(dict)
        Citizen.Wait(5)
    end
end

function loadPedModel(model)
    if not HasModelLoaded(model) then
        RequestModel(model)
        Citizen.Wait(2)
    end
end

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    PlayerData = xPlayer
end)

RegisterNetEvent("esx:setJob")
AddEventHandler("esx:setJob", function(job)
    PlayerData.job = job
end)

Citizen.CreateThread(function()
    local inRange = false
    local shown = false
    while true do
        inRange = false
        local myPed = PlayerPedId()
        local myCoords = GetEntityCoords(myPed)
        local sleep = 2000
        for k, v in pairs(Config.Barbers) do
            for k2, v2 in pairs(Config.Barbers[k].Chairs) do
                local distance = #(myCoords - v2.position)
                if distance < Config.DistanceView then
                    sleep = 2
                    if not v2.busy then
                        DrawMarker(21, v2.position.x, v2.position.y, v2.position.z + .75, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
                            0.25, 0.25, 0.25, v.takeSitMarker.FreeColor[1], v.takeSitMarker.FreeColor[2],
                            v.takeSitMarker.FreeColor[3], v.takeSitMarker.FreeColor[4], true, false, false, true)
                    else
                        if not v.business then
                            DrawMarker(21, v2.position.x, v2.position.y, v2.position.z + .75, 0.0, 0.0, 0.0, 0.0, 0.0,
                                0.0, 0.25, 0.25, 0.25, v.takeSitMarker.BusyColor[1], v.takeSitMarker.BusyColor[2],
                                v.takeSitMarker.BusyColor[3], v.takeSitMarker.BusyColor[4], true, false, false, true)
                        else
                            if PlayerData.job ~= nil and PlayerData.job.name == v.ownerJob then
                                DrawMarker(21, v2.position.x, v2.position.y, v2.position.z + .75, 0.0, 0.0, 0.0, 0.0, 0.0,
                                    0.0, 0.25, 0.25, 0.25, 255, v.takeSitMarker.BusyColor[2],
                                    v.takeSitMarker.BusyColor[3], v.takeSitMarker.BusyColor[4], true, false, false, true)
                            end
                        end
                    end
                end
                if distance < Config.DistanceAccess and not CURRENT_CHAIR then
                    if not v.business then
                        if Config.TextUI_Enabled then
                            inRange = Config.Translate[Config.Lang]["take_a_sit"]
                        else
                            ESX.ShowHelpNotification(Config.Translate[Config.Lang]["take_a_sit"])
                        end
                        if IsControlJustPressed(0, 38) then
                            inRange = false
                            barberId, chairId = k, k2
                            readyCutHair(v2)
                            createBarber(v, v2)
                            TriggerServerEvent("vms_barber:sv:setBusyChair", barberId, chairId, true)
                        end
                    else
                        if v2.busy then
                            if PlayerData.job ~= nil and PlayerData.job.name == v.ownerJob then
                                if Config.TextUI_Enabled then
                                    inRange = Config.Translate[Config.Lang]["open_barber"]
                                else
                                    ESX.ShowHelpNotification(Config.Translate[Config.Lang]["open_barber"])
                                end
                            end
                        else
                            if Config.TextUI_Enabled then
                                inRange = Config.Translate[Config.Lang]["take_a_sit"]
                            else
                                ESX.ShowHelpNotification(Config.Translate[Config.Lang]["take_a_sit"])
                            end
                        end
                        if IsControlJustPressed(0, 38) then
                            if PlayerData.job ~= nil and PlayerData.job.name == v.ownerJob and v2.busy then
                                inRange = false
                                TriggerServerEvent("vms_barber:getClientSkin", v2.busy)
                                TaskPedSlideToCoord(PlayerPedId(), v2.barberPos.x, v2.barberPos.y, v2.barberPos.z,
                                    v2.barberPos.w, 1.0)
                                Citizen.Wait(1200)
                                SetEntityCoords(PlayerPedId(), v2.barberPos.x, v2.barberPos.y, v2.barberPos.z)
                                SetEntityHeading(PlayerPedId(), v2.barberPos.w)
                            else
                                inRange = false
                                barberId, chairId = k, k2
                                readyCutHair(v2, true)
                                TriggerServerEvent("vms_barber:sv:setBusyChair", barberId, chairId, true)
                            end
                        end
                    end
                end
            end
        end
        if inRange and not shown then
            shown = true
            Config.TextUI_Open(inRange)
        elseif not inRange and shown then
            shown = false
            Config.TextUI_Close()
        end
        Citizen.Wait(sleep)
    end
end)

local canCancel
function readyCutHair(v2, isBusiness)
    TaskPedSlideToCoord(PlayerPedId(), v2.chair_coord.x, v2.chair_coord.y, v2.chair_coord.z, v2.chair_coord.w)
    DoScreenFadeOut(1000)
    while not IsScreenFadedOut() do
        Citizen.Wait(0)
    end
    SetEntityCoords(PlayerPedId(), v2.chair_coord.x, v2.chair_coord.y, v2.chair_coord.z)
    SetEntityHeading(PlayerPedId(), v2.chair_coord.w)
    BehindPlayer = GetOffsetFromEntityInWorldCoords(PlayerPedId(), 0.0, 0 - 0.5, -0.5);
    TaskStartScenarioAtPosition(GetPlayerPed(-1), "PROP_HUMAN_SEAT_CHAIR_MP_PLAYER", BehindPlayer['x'], BehindPlayer
    ['y'], BehindPlayer['z'], GetEntityHeading(PlayerPedId()), 0, 1, false)
    FreezeEntityPosition(PlayerPedId(), true)
    Citizen.Wait(1300)
    DoScreenFadeIn(5000)
    if isBusiness then
        CancelingThread(true)
    end
end

function CancelingThread(start)
    Citizen.CreateThread(function()
        canCancel = start
        while canCancel do
            Citizen.Wait(1)
            ESX.ShowHelpNotification(Config.Translate[Config.Lang]["get_up"])
            if IsControlJustPressed(0, 73) then
                DeleteSkinCam(true)
                break
            end
        end
    end)
end

function createBarber(v, v2)
    CURRENT_BARBER = v
    if not v.business and v.barber then
        local barber = GetHashKey(v.barber)
        loadPedModel(barber)
        Ped = CreatePed(1, barber, v.barberSpawnPos.x, v.barberSpawnPos.y, v.barberSpawnPos.z, v.barberSpawnPos.w, false, true)
        SetEntityHeading(Ped, v.barberSpawnPos.w)
        SetEntityInvincible(Ped, true)
        SetBlockingOfNonTemporaryEvents(Ped, true)
        TaskPedSlideToCoord(Ped, v2.position.x, v2.position.y, v2.position.z, v2.position.w, 1.0)
    end
    Citizen.Wait(5000)
    TaskPedSlideToCoord(Ped, v2.barberPos.x, v2.barberPos.y, v2.barberPos.z, v2.barberPos.w, 1.0)
    Citizen.Wait(1000)
    SetEntityCoords(Ped, v2.barberPos.x, v2.barberPos.y, v2.barberPos.z)
    SetEntityHeading(Ped, v2.barberPos.w)
    FreezeEntityPosition(Ped, true)
    started = true
    local data = {}
    TriggerEvent('skinchanger:getData', function(components, maxVals)
        for i = 1, #components, 1 do
            data[components[i].name] = {
                value = components[i].value,
                min = components[i].min,
            }
            for k, v in pairs(maxVals) do
                if k == components[i].name then
                    data[k].max = v
                    break
                end
            end
        end
    end)

    TriggerEvent('skinchanger:getSkin', function(skin)
        savedMask = skin.mask_1
        savedHat = skin.helmet_1

        local remove = {
            ['mask_1'] = -1,
            ['mask_2'] = 0,
            ['helmet_1'] = -1,
            ['helmet_2'] = 0
        }
        TriggerEvent('skinchanger:loadClothes', skin, remove)

        SendNUIMessage({
            action = "show",
            data = data,
            Makeup = Config.CanMakeup,
            Others = Config.CanOthers,
            CustomNames = Config.CustomNames,
            prices = Config.Prices
        })
        CreateSkinCam()
    end)
end

function CreateSkinCam()
    if not DoesCamExist(cam) then
        cam = CreateCam('DEFAULT_SCRIPTED_CAMERA', true)
    end
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    heading = GetEntityHeading(playerPed) - 225.0
    SetCamActive(cam, true)
    RenderScriptCams(true, true, 500, true, true)
    SetNuiFocus(true, true)
    changeCam(playerCoords)
end

function DeleteSkinCam(isOwnerBarber)
    SetCamActive(cam, false)
    RenderScriptCams(false, true, 500, true, true)
    cam = nil
    PlaySoundFrontend(-1, "NAV_UP_DOWN", "HUD_FREEMODE_SOUNDSET", true)
    if not isOwnerBarber then
        SetNuiFocus(false, false)
        SendNUIMessage({ action = "hide" })
        DeletePed(Ped)
        Ped = nil
    end
    if isOwnerBarber then
        local coords = Config.Barbers[barberId].Chairs[chairId].position
        SetEntityCoords(PlayerPedId(), coords.x, coords.y, coords.z)
    end
    heading = 0.0
    TriggerServerEvent("vms_barber:sv:setBusyChair", barberId, chairId, false)
    FreezeEntityPosition(PlayerPedId(), false)
    ClearPedTasks(PlayerPedId())
end

RegisterNUICallback("switchCategory", function(data)
    if data.clientId then
        TriggerServerEvent("vms_barber:sv:loadPlayerSkin", data.clientId)
    else
        ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
            TriggerEvent('skinchanger:loadSkin', skin)
        end)
    end
    PlaySoundFrontend(-1, "NAV_UP_DOWN", "HUD_FREEMODE_SOUNDSET", true)
end)

RegisterNUICallback("change", function(data)
    if data.clientId then
        TriggerServerEvent("vms_barber:sv:updateClientSkin", data.clientId, data.type, data.new)
    else
        TriggerEvent('skinchanger:change', data.type, data.new)

        TriggerEvent('skinchanger:getSkin', function(skin)
            local remove = {
                ['mask_1'] = -1,
                ['mask_2'] = 0,
                ['helmet_1'] = -1,
                ['helmet_2'] = 0
            }
            TriggerEvent('skinchanger:loadClothes', skin, remove)
        end)
    end

    PlaySoundFrontend(-1, "NAV_LEFT_RIGHT", "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
end)

RegisterNUICallback("cam", function(data)
    if data.clientId then
        TriggerServerEvent("vms_barber:sv:updateCam", data.clientId)
        PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
    else
        local playerPed = PlayerPedId()
        local playerCoords = GetEntityCoords(playerPed)
        ShakeCam(cam, "SMALL_EXPLOSION_SHAKE", 0.05)
        PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
        changeCam(playerCoords)
    end
end)

RegisterNUICallback("buy", function(data)
    if data.clientId then
        SendNUIMessage({ action = "hide" })
        SetNuiFocus(true, false)
        TriggerServerEvent("vms_barber:sv:buyClient", data.clientId)
        ESX.ShowNotification("You're cutting the customer hair", "success")
        Citizen.Wait(11500)
        SendNUIMessage({ action = "openAgain" })
        SetNuiFocus(true, true)
    else
        local crntItem = tostring(data.currentItem)
        if crntItem then
            ESX.TriggerServerCallback("vms_barber:getMoney", function(callback)
                if callback then
                    FreezeEntityPosition(Ped, false)
                    SendNUIMessage({ action = "hide" })
                    loadAnimDict(Config.AnimDict)
                    TaskPlayAnim(Ped, Config.AnimDict, Config.Anim, 8.0, 8.0, 15000, 0, 0, -1, -1, -1)
                    Citizen.Wait(11500)

                    TriggerEvent('skinchanger:getSkin', function(skin)
                        local restore = {
                            ['mask_1'] = savedMask,
                            ['mask_2'] = 0,
                            ['helmet_1'] = savedHat,
                            ['helmet_2'] = 0
                        }
                        TriggerEvent('skinchanger:loadClothes', skin, restore)

                        Citizen.Wait(100)
                        TriggerEvent('skinchanger:getSkin', function(updatedSkin)
                            TriggerServerEvent('esx_skin:save', updatedSkin)
                        end)
                    end)

                    SendNUIMessage({ action = "openAgain" })
                    FreezeEntityPosition(Ped, true)
                end
            end, crntItem)
        end
    end
end)


RegisterNUICallback("hide", function(data)
    if data.clientId then
        TriggerServerEvent("vms_barber:sv:closeCam", data.clientId)
        SetNuiFocus(false, false)
        SendNUIMessage({ action = "hide" })
    else
        DeleteSkinCam()
        ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
            TriggerEvent('skinchanger:loadSkin', skin)

            local restore = {
                ['mask_1'] = savedMask,
                ['mask_2'] = 0,
                ['helmet_1'] = savedHat,
                ['helmet_2'] = 0
            }
            TriggerEvent('skinchanger:loadClothes', skin, restore)
        end)
    end
end)

RegisterNetEvent("vms_barber:cl:setBusyChair")
AddEventHandler("vms_barber:cl:setBusyChair", function(barberId, chairId, toggle)
    Config.Barbers[barberId].Chairs[chairId].busy = toggle
end)

RegisterNetEvent("vms_barber:cl:updateClientSkin")
AddEventHandler("vms_barber:cl:updateClientSkin", function(type, new)
    TriggerEvent('skinchanger:change', type, new)
end)

RegisterNetEvent("vms_barber:cl:loadPlayerSkin")
AddEventHandler("vms_barber:cl:loadPlayerSkin", function(type, new)
    ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
        TriggerEvent('skinchanger:loadSkin', skin)
    end)
end)

RegisterNetEvent("vms_barber:cl:buyClient")
AddEventHandler("vms_barber:cl:buyClient", function()
    TriggerEvent('skinchanger:getSkin', function(skin)
        TriggerServerEvent('esx_skin:save', skin)
        ESX.ShowNotification("The hairdresser started cutting you", "success")
    end)
end)

RegisterNetEvent("vms_barber:cl:closeCam")
AddEventHandler("vms_barber:cl:closeCam", function()
    DeleteSkinCam(true)
    ESX.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
        TriggerEvent('skinchanger:loadSkin', skin)
    end)
end)

RegisterNetEvent("vms_barber:cl:updateCam")
AddEventHandler("vms_barber:cl:updateCam", function(clientId)
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    ShakeCam(cam, "SMALL_EXPLOSION_SHAKE", 0.05)
    PlaySoundFrontend(-1, "SELECT", "HUD_FRONTEND_DEFAULT_SOUNDSET", true)
    changeCam(playerCoords)
end)

RegisterNetEvent("vms_barber:cl:animation")
AddEventHandler("vms_barber:cl:animation", function()
    local myPed = PlayerPedId()
    loadAnimDict(Config.AnimDict)
    TaskPlayAnim(myPed, Config.AnimDict, Config.Anim, 8.0, 8.0, 15000, 0, 0, false, false, false)
end)

RegisterNetEvent("vms_barber:openBusiness")
AddEventHandler("vms_barber:openBusiness", function(data, clientId)
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = "show",
        data = data,
        Makeup = Config.CanMakeup,
        Others = Config.CanOthers,
        CustomNames = Config.CustomNames,
        clientId = clientId
    })
end)

RegisterNetEvent("vms_barber:getData")
AddEventHandler("vms_barber:getData", function(plBarberId)
    TriggerEvent('skinchanger:getData', function(components, maxVals)
        local data = {}
        for i = 1, #components, 1 do
            data[components[i].name] = {
                value = components[i].value,
                min = components[i].min,
            }
            for k, v in pairs(maxVals) do
                if k == components[i].name then
                    data[k].max = v
                    break
                end
            end
        end
        TriggerServerEvent("vms_barber:sendData", data, plBarberId)
    end)
    if not DoesCamExist(cam) then
        cam = CreateCam('DEFAULT_SCRIPTED_CAMERA', true)
    end
    local playerPed = PlayerPedId()
    local playerCoords = GetEntityCoords(playerPed)
    heading = GetEntityHeading(playerPed) - 225.0
    SetCamActive(cam, true)
    RenderScriptCams(true, true, 500, true, true)
    canCancel = false
    SetEntityHeading(playerPed, 0.0)
    changeCam(playerCoords)
end)

changeCam = function(playerCoords)
    local angle = 90.0
    if angle > 360 then
        angle = angle - 360
    end
    heading = heading - 45.0
    local angle = heading * math.pi / 180.0
    local theta = {
        x = math.cos(angle),
        y = math.sin(angle)
    }
    local pos = {
        x = playerCoords.x + (0.75 * theta.x),
        y = playerCoords.y + (0.75 * theta.y)
    }
    local angleToLook = heading - 140.0
    if angleToLook > 360 then
        angleToLook = angleToLook - 360
    elseif angleToLook < 0 then
        angleToLook = angleToLook + 360
    end
    angleToLook = angleToLook * math.pi / 180.0
    local thetaToLook = {
        x = math.cos(angleToLook),
        y = math.sin(angleToLook)
    }
    local posToLook = {
        x = playerCoords.x + (0.75 * thetaToLook.x),
        y = playerCoords.y + (0.75 * thetaToLook.y)
    }
    SetCamCoord(cam, pos.x, pos.y, playerCoords.z + 0.82)
    PointCamAtCoord(cam, posToLook.x, posToLook.y, playerCoords.z + 0.95)
end
