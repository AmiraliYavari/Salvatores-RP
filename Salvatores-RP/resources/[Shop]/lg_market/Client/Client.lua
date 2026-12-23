ESX = nil

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

local configurated = false
RegisterNetEvent("lg_market:OpenMarket")
AddEventHandler("lg_market:OpenMarket", function()
    if not configurated then
        SetConfig()
        configurated = true
    end

    if Config.Config_NPC.Enabled then
        local closest = false
        local pos = GetEntityCoords(PlayerPedId())
        for i, k in pairs(Config.Config_NPC.Coords) do
            if #(pos - k.coords) < 2.0 then
                closest = true
                break
            end
        end

        if not closest then
            return
        end
    end

    SendNUIMessage({
        open = true,
    })

    SetNuiFocus(true, true)
end)

RegisterNetEvent("lg_market:LoadedProducts", function(products, total_solds)
    SendNUIMessage({
        load_products = true,
        products = products,
        total_solds = total_solds,
    })
end)

RegisterNetEvent("lg_market:LoadedInventory", function(products)
    SendNUIMessage({
        load_inventory = true,
        products = products
    })
end)

RegisterNetEvent("lg_market:LoadedSolds", function(products, total_solds)
    SendNUIMessage({
        load_solds = true,
        products = products,
        total_solds = total_solds,
    })
end)

RegisterNetEvent("lg_market:LoadedMyAds", function(products)
    SendNUIMessage({
        load_ads = true,
        products = products
    })
end)

RegisterNetEvent("lg_market:FinishedTransaction", function()
    SendNUIMessage({
        finish_transaction = true
    })
end)

RegisterNetEvent("lg_market:Error", function(message)
    SendNUIMessage({
        error = true,
        error_text = message,
    })
end)

RegisterNUICallback("LoadProducts", function(data, cb)
    TriggerServerEvent("lg_market:LoadProducts")
    cb('ok')
end)

RegisterNUICallback("LoadInventory", function(data, cb)
    TriggerServerEvent("lg_market:LoadInventory")
    cb('ok')
end)

RegisterNUICallback("LoadSolds", function(data, cb)
    TriggerServerEvent("lg_market:LoadSolds")
    cb('ok')
end)

RegisterNUICallback("LoadMyAds", function(data, cb)
    TriggerServerEvent("lg_market:LoadMyAds")
    cb('ok')
end)

RegisterNUICallback("SellProduct", function(data, cb)
    TriggerServerEvent("lg_market:SellProduct", data)
    cb('ok')
end)

RegisterNUICallback("BuyProduct", function(data, cb)
    TriggerServerEvent("lg_market:BuyProduct", data)
    cb('ok')
end)

RegisterNUICallback("ReceiveItem", function(data, cb)
    TriggerServerEvent("lg_market:ReceiveItem", data)
    cb('ok')
end)

RegisterNUICallback("RemoveItem", function(data, cb)
    TriggerServerEvent("lg_market:RemoveItem", data)
    cb('ok')
end)

RegisterNUICallback('close', function(data, cb)
    SetNuiFocus(false, false)
    cb('ok')
end)

--------------- NPC

local one_time = false
local ped = 0

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function()
    Wait(3000)
    SetConfig()
end)


function SetConfig()
    SendNUIMessage({
        config = true,
        translate = Translate,
        application_fee = Config.Config_General.application_fee,
        name_resource = GetCurrentResourceName()
    })

    if Config.Config_NPC.Enabled and ped == 0 and not one_time then
        one_time = true
        RequestModel(GetHashKey(Config.Config_NPC.Model))
        while not HasModelLoaded(GetHashKey(Config.Config_NPC.Model)) do
            Wait(1)
        end

        for i, k in pairs(Config.Config_NPC.Coords) do
            ped = CreatePed(7, Config.Config_NPC.Model, k.coords.x, k.coords.y, k.coords.z, k.heading, false, false)
            SetEntityCoordsNoOffset(ped, k.coords.x, k.coords.y, k.coords.z)
            FreezeEntityPosition(ped, true)
            SetEntityInvincible(ped, true)
            SetBlockingOfNonTemporaryEvents(ped, true)
            TaskStartScenarioInPlace(ped, "WORLD_HUMAN_COP_IDLES", 0, true)
            Wait(500)

            exports.ox_target:addLocalEntity(ped, {
                {
                    name = 'lg_market_open',
                    label = 'Open Market',
                    icon = 'fa fa-shopping-cart',
                    onSelect = function()
                        TriggerEvent("lg_market:OpenMarket")
                    end,
                    distance = 2.0,
                }
            })

            if Config.Config_NPC.Animation then
                Anim()
            end

            if Config.Config_NPC.Enabled_Blip then
                local blip = AddBlipForCoord(k.coords.x, k.coords.y, k.coords.z)
                SetBlipSprite(blip, Config.Config_NPC.blip)
                SetBlipColour(blip, Config.Config_NPC.blip_color)
                SetBlipAsShortRange(blip, true)
                BeginTextCommandSetBlipName("STRING")
                AddTextComponentString(Config.Config_NPC.blip_name)
                EndTextCommandSetBlipName(blip)
            end
        end
    end
end

function Anim()
    while not HasAnimDictLoaded('amb@world_human_hang_out_street@male_c@idle_a') do
        RequestAnimDict('amb@world_human_hang_out_street@male_c@idle_a')
        Wait(10)
    end

    TaskPlayAnim(ped, 'amb@world_human_hang_out_street@male_c@idle_a', 'idle_b', 2.0, 2.0, -1, 51, 0, false, false, false)
    RemoveAnimDict('amb@world_human_hang_out_street@male_c@idle_a')
end

function StopAnim()
    ClearPedTasks(ped)
end
