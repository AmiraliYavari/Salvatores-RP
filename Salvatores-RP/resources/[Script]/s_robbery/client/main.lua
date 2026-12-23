ESX = nil
Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

local holdingup = false
local store = ""
local inPaintBall = false
local timerthread = nil
local activeblips = {}

AddEventHandler('event', function(state)
    inPaintBall = state
end)

RegisterNetEvent('s_robbery:currentlyRobbing')
AddEventHandler('s_robbery:currentlyRobbing', function(currentShop)
    holdingup = true
    store = currentShop
end)

RegisterNetEvent('s_robbery:killBlip')
AddEventHandler('s_robbery:killBlip', function(shopName)
    if activeblips[shopName] then
        RemoveBlip(activeblips[shopName])
        activeblips[shopName] = nil
    end
end)

RegisterNetEvent('s_robbery:setBlip')
AddEventHandler('s_robbery:setBlip', function(position, shopName)
    if activeblips[shopName] then
        RemoveBlip(activeblips[shopName])
    end

    local blip = AddBlipForCoord(position.x, position.y, position.z)
    SetBlipSprite(blip, 161)
    SetBlipScale(blip, 2.0)
    SetBlipColour(blip, 3)
    PulseBlip(blip)

    activeblips[shopName] = blip
end)

local function stopTimer()
    if timerthread then
        timerthread = nil
    end
end

RegisterNetEvent('s_robbery:startTimer')
AddEventHandler('s_robbery:startTimer', function(time)
    stopTimer()
    local timerv = time
    local timera = true

    timerthread = Citizen.CreateThread(function()
        while timerv > 0 and holdingup do
            Citizen.Wait(1000)
            if holdingup then
                timerv = timerv - 1
            else
                timera = false
                return
            end
        end
        timera = false
    end)

    Citizen.CreateThread(function()
        while timera and holdingup do
            Citizen.Wait(0)
            local minutes = math.floor(timerv / 60)
            local seconds = timerv % 60
            local text = string.format("%02d:%02d", minutes, seconds)
            SetTextFont(4)
            SetTextProportional(7)
            SetTextScale(0.8, 0.8)
            SetTextColour(255, 255, 255, 255)
            SetTextDropShadow(0, 0, 0, 0, 255)
            SetTextDropShadow()
            SetTextEdge(4, 0, 0, 0, 255)
            SetTextOutline()
            SetTextCentre(true)
            SetTextEntry("STRING")
            AddTextComponentString(text)
            DrawText(0.5, 0.92)
        end
    end)
end)

RegisterNetEvent('s_robbery:tooFars')
AddEventHandler('s_robbery:tooFars', function()
    holdingup = false
    store = ""
    stopTimer()
    ESX.ShowNotification('Robbery Cancelled')
end)

RegisterNetEvent('s_robbery:robberyComplete')
AddEventHandler('s_robbery:robberyComplete', function()
    holdingup = false
    store = ""
    stopTimer()
    ESX.ShowNotification('Robbery Completed Successfully')
end)

Citizen.CreateThread(function()
    if Shop then
        for k, v in pairs(Shop) do
            if v.blip and v.blip.enable then
                local blip = AddBlipForCoord(v.position.x, v.position.y, v.position.z)
                SetBlipSprite(blip, v.blip.sprite or 156)
                SetBlipScale(blip, v.blip.scale or 0.7)
                SetBlipColour(blip, v.blip.color or 1)
                SetBlipAsShortRange(blip, v.blip.shortRange ~= false)
                BeginTextCommandSetBlipName("STRING")
                AddTextComponentString(v.name)
                EndTextCommandSetBlipName(blip)
            end
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        local sleep = 500
        local Pos = GetEntityCoords(PlayerPedId(), true)
        if not holdingup then
            for k, v in pairs(Shop) do
                local distance = Vdist(Pos.x, Pos.y, Pos.z, v.position.x, v.position.y, v.position.z)
                if distance < 15.0 then
                    sleep = 1
                    if distance < Config.Marker.DrawDistance then
                        DrawMarker(Config.Marker.Type, v.position.x, v.position.y, v.position.z - 1, 0, 0, 0, 0, 0, 0, Config.Marker.x, Config.Marker.y, Config.Marker.z, Config.Marker.r, Config.Marker.g, Config.Marker.b, Config.Marker.a, false, false, 2, false, false, false, false)
                        if distance < 1.5 then
                            ESX.ShowHelpNotification('Press ~INPUT_CONTEXT~ To Start Robbery ' .. v.name)
                            if IsControlJustReleased(0, 38) then
                                if ESX.checkCooldown('spamrob', 5000) then
                                    if inPaintBall then
                                        ESX.ShowNotification("To PaintBall ?!")
                                        return
                                    end
                                    TriggerServerEvent('s_robbery:checkConditions', k)
                                end
                            end
                        end
                    end
                end
            end
        else
            sleep = 1
            if Shop[store] then
                local storepos = Shop[store].position
                local max = Shop[store].MaxDistance or 50
                if Vdist(Pos.x, Pos.y, Pos.z, storepos.x, storepos.y, storepos.z) > max then
                    TriggerServerEvent('s_robbery:tooFars', store)
                end
            end
        end
        Citizen.Wait(sleep)
    end
end)

RegisterNetEvent('s_robbery:conditionsMet')
AddEventHandler('s_robbery:conditionsMet', function(shopName)
    local shopConfig = Shop[shopName]
    if shopConfig and shopConfig.hack then
        shopConfig.hack(function(success)
            if success then
                Wait(math.random(50, 100))
                ESX.TriggerServerEvent('s_robbery:robberyStarted', shopName)
            end
        end)
    else
        TriggerServerEvent('s_robbery:robberyStarted', shopName)
    end
end)
