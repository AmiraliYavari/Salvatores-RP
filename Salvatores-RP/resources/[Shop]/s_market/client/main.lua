--[[ Gets the ESX library ]] --
ESX                           = nil

Keys                          = { ["E"] = 38, ["L"] = 182, ["G"] = 47 }

local HasAlreadyEnteredMarker = false
local LastZone                = nil
local CurrentAction           = nil
local CurrentActionMsg        = ''
local CurrentActionData       = {}


Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end


    for i, v in ipairs(Locations) do
        v.Neshan = AddBlipForCoord(v.blip.x, v.blip.y, v.blip.z)
        SetBlipSprite(v.Neshan, 52)
        SetBlipDisplay(v.Neshan, 4)
        SetBlipScale(v.Neshan, 0.5)
        SetBlipColour(v.Neshan, 2)
        SetBlipAsShortRange(v.Neshan, true)
        BeginTextCommandSetBlipName("shopblip")
        AddTextEntry("shopblip", "SuperMarket")
        EndTextCommandSetBlipName(v.Neshan)
    end

    local Marketblip = AddBlipForCoord(Config.buy.x, Config.buy.y, Config.buy.z)
    SetBlipSprite(Marketblip, 272)
    SetBlipDisplay(Marketblip, 4)
    SetBlipScale(Marketblip, 0.7)
    SetBlipColour(Marketblip, 1)
    SetBlipAsShortRange(Marketblip, true)
    BeginTextCommandSetBlipName("itemsblip")
    AddTextEntry("itemsblip", 'Market')
    EndTextCommandSetBlipName(Marketblip)
end)

function DrawText3D(x, y, z, text)
    local onScreen, x, y = World3dToScreen2d(x, y, z)
    local factor = #text / 370

    if onScreen then
        SetTextScale(0.35, 0.35)
        SetTextFont(4)
        SetTextProportional(1)
        SetTextColour(255, 255, 255, 215)
        SetTextEntry("STRING")
        SetTextCentre(1)
        AddTextComponentString(text)
        DrawText(x, y)
        DrawRect(x, y + 0.0125, 0.015 + factor, 0.03, 68, 68, 68, 200)
    end
end

DeletePedMarket = function()
    for i = 1, #Locations do
        local Ped = Locations[i]["Ped"]
        if DoesEntityExist(Ped["entity"]) then
            DeletePed(Ped["entity"])
            SetPedAsNoLongerNeeded(Ped["entity"])
        end
    end
end

RegisterNetEvent('s_market:passTheShops')
AddEventHandler('s_market:passTheShops', function(ownedShops)
    for i = 1, #ownedShops, 1 do
        Locations[ownedShops[i]].boss.owner = true
    end
end)

RegisterNetEvent('s_market:clChangedata')
AddEventHandler('s_market:clChangedata', function(shopNumber, data)
    Locations[shopNumber].identifier = data.identifier
    Locations[shopNumber].name = data.name
    if data.id == GetPlayerServerId(PlayerId()) then
        Locations[shopNumber].boss.owner = true
    else
        Locations[shopNumber].boss.owner = false
    end
end)

Citizen.CreateThread(function()
    local defaultHash = 416176080
    for i = 1, #Locations do
        local Ped = Locations[i]["Ped"]
        if Ped then
            local hash = Ped.hash or defaultHash
            RequestModel(hash)
            while not HasModelLoaded(hash) do
                Wait(0)
            end
            Ped["entity"] = CreatePed(4, hash, Ped.coords.x, Ped.coords.y, Ped.coords.z, Ped.coords.w)
            SetEntityAsMissionEntity(Ped["entity"])
            SetBlockingOfNonTemporaryEvents(Ped["entity"], true)
            FreezeEntityPosition(Ped["entity"], true)
            SetEntityInvincible(Ped["entity"], true)
            SetModelAsNoLongerNeeded(hash)
            exports.ox_target:addLocalEntity(Ped["entity"], {
                {
                    name = 'shop_' .. i,
                    shop = i,
                    label = 'سوپر مارکت',
                    icon = 'fa-solid fa-shop',
                    distance = 1.5,
                    onSelect = function(data)
                        OpenShopUi(data.shop)
                    end
                }
            })
            local cboss = Locations[i]["boss"]
            if cboss then
                local options = {
                    coords = vec3(cboss.coords.x, cboss.coords.y, cboss.coords.z),
                    distance = 1.5,
                    rotation = 0.0,
                    options = {
                        {
                            icon = 'fa-solid fa-building-columns',
                            shop = i,
                            label = 'Manage Shop',
                            distance = 1.5,
                            canInteract = function()
                                return Locations[i].boss.owner
                            end,
                            onSelect = function(data)
                                OpenBossAction(data.shop)
                            end
                        },
                    },
                }
                exports.ox_target:addBoxZone(options)
            end
            local cboss = Locations[i]["boss"]
            if cboss then
                local options = {
                    coords = vec3(cboss.coords.x, cboss.coords.y, cboss.coords.z),
                    distance = 1.5,
                    rotation = 0.0,
                    options = {
                        {
                            icon = 'fa-solid fa-building-columns',
                            shop = i,
                            label = 'Manage Shop',
                            distance = 1.5,
                            canInteract = function()
                                return Locations[i].boss.owner
                            end,
                            onSelect = function(data)
                                OpenBossAction(data.shop)
                            end
                        },
                    },
                }
                exports.ox_target:addBoxZone(options)
            end
        end
    end
end)


Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        local coords = GetEntityCoords(PlayerPedId())
        local canSleep = true
        for i, v in ipairs(Locations) do
            if v.boss.owner then
                if GetDistanceBetweenCoords(coords, Config.buy.x, Config.buy.y, Config.buy.z, true) < 15 then
                    canSleep = false
                    DrawMarker(22, Config.buy.x, Config.buy.y, Config.buy.z + 1.0, 0, 0, 0, 0, 0, 0, 1.2, 1.2, 1.2, 255, 0, 0, 165, 1, 0, 0, 1)
                end
            end
        end
        if canSleep then
            Citizen.Wait(500)
        end
    end
end)

function OpenBossAction(shopNumber)
    ESX.TriggerServerCallback('s_market:GetStatus', function(data)
        ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'shop_boss_action', {
            title    = shopNumber .. " | Shop ",
            align    = 'top-left',
            elements = {
                { label = "See Products",                                                     value = "view" },
                { label = "Safe Box: <span style='color:green'>$" .. data.money .. "</span>", value = "deposit" }
            }
        }, function(data, menu)
            if data.current.value == 'view' then
                openInventoryShop(shopNumber)
            elseif data.current.value == 'deposit' then
                ESX.TriggerServerCallback('s_market:depositmoney', function(deposit)
                    if deposit then
                        ESX.ShowNotification("~h~You have Collected ~g~$" .. tostring(deposit) .. "~w~ From you Shop!")
                        menu.close()
                        OpenBossAction(shopNumber)
                    end
                end, shopNumber)
            end
        end, function(data, menu)
            menu.close()
            HasAlreadyEnteredMarker = false
        end)
    end, shopNumber)
end

function openInventoryShop(shopNumber)
    ESX.TriggerServerCallback('s_market:getinventory', function(inventory)
        if inventory then
            local elements = {}
            for k, v in pairs(inventory) do
                table.insert(elements, { label = v.count .. "x " .. v.label, value = k })
            end

            ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'shop_inventory', {
                title    = "Inventory",
                align    = 'top-left',
                elements = elements

            }, function(data2, menu2)
                ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'shop_putstock', {
                    title = "input value",
                }, function(data3, menu3)
                    local count = tonumber(data3.value)
                    if data3.value then
                        if count then
                            if count > 0 then
                                ESX.TriggerServerCallback('s_market:putStock', function(success)
                                    if success then
                                        ESX.ShowNotification("~h~You have add ~o~x" ..
                                            success.count .. " ~g~" .. success.item .. "~w~ To your shop!")
                                        menu3.close()
                                        menu2.close()
                                        openInventoryShop(shopNumber)
                                    end
                                end, shopNumber, { item = data2.current.value, count = count })
                            else
                                ESX.ShowNotification("~h~Number should more than 0", 'error')
                            end
                        else
                            ESX.ShowNotification("~h~You should just put number here", 'error')
                        end
                    else
                        ESX.ShowNotification("~h~You should just put number", 'error')
                    end
                end, function(data3, menu3)
                    menu3.close()
                end)
            end, function(data2, menu2)
                menu2.close()
            end)
        else
            ESX.ShowNotification("~h~Some thing went wrong!", 'error')
        end
    end, shopNumber)
end

function BuyShopItemsMenu()
    local data = {}
    local data2 = {}
    ESX.TriggerServerCallback('s_market:getbuyprices', function(items)
        ESX.TriggerServerCallback('esx:checkName', function(name)
            for k, v in pairs(items.items) do
                table.insert(data,
                    { itemName = k, name = v.label, itemPrice = v.price, itemImage = k, itemCategories = v.Categories })
            end
            for k, v in pairs(items.bestsellers) do
                table.insert(data2,
                    { itemName = k, name = v.label, itemPrice = v.price, itemImage = k, itemCategories = v.Categories })
            end
            local saat = GetClockHours()
            SetNuiFocus(true, true)
            SendNUIMessage({
                type = "OPEN_MARKET",
                items = data,
                bestsellers = data2,
                name = name,
                logo = '724',
                saat = saat,
                Number = 0,
            })
            TriggerEvent('s_hud:show/hide', 'hide')
            DisplayRadar(false)
        end)
    end)
end

AddEventHandler('onResourceStop', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        DeletePedMarket()
    end
end)