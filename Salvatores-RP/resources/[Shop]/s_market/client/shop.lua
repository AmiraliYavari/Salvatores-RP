--[[ Check what to do ]] --
function OpenShopUi(number)
    local data = {}
    local data2 = {}
    ESX.TriggerServerCallback('s_market:getShopItemPrices', function(shop)
        ESX.TriggerServerCallback('s_market:GetStatus', function(datas)
            for k, v in pairs(shop.items) do
                table.insert(data,
                    { itemName = k, name = v.label, itemPrice = v.price, itemImage = k, itemCategories = v.Categories })
            end
            for k, v in pairs(shop.bestsellers) do
                table.insert(data2,
                    { itemName = k, name = v.label, itemPrice = v.price, itemImage = k, itemCategories = v.Categories })
            end
            local saat = GetClockHours()

            SetNuiFocus(true, true)
            SendNUIMessage({
                type = "OPEN_MARKET",
                items = data,
                bestsellers = data2,
                name = datas.name,
                logo = '724',
                saat = saat,
                Number = number,
            })
            TriggerEvent('s_hud:show/hide', 'hide')
            DisplayRadar(false)
        end, number)
    end)
end

RegisterNUICallback("close", function()
    SetNuiFocus(false, false)
    TriggerEvent('s_hud:show/hide', 'show')
    DisplayRadar(true)
end)


RegisterNetEvent('s_market:refresharea')
AddEventHandler('s_market:refresharea', function()
    SendNUIMessage({
        type = "REFRESH",
    })
end)


RegisterNUICallback('buyitem', function(data)
    for k, v in pairs(data.buyitem) do
        if tonumber(data.Number) == 0 then
            ESX.TriggerServerCallback('s_market:buyStock', function(success)
                if success then
                    ESX.ShowNotification("~h~You have sussecfully buy ~o~x" ..
                        success.count .. " " .. success.item .. "~w~ as price : ~g~$" .. success.price)
                end
            end, { item = v.buyItemName, count = v.count, data.paytype })
        else
            TriggerServerEvent("s_market:buyItem", v.buyItemName, v.count, tonumber(data.Number), data.paytype)
        end
    end
end)
