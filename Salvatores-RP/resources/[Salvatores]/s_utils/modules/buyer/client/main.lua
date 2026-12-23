local function openSellMenu(k)
    local options = {}
    for k, v in pairs(buyerConfig[k].buyItems) do
        if ESX.DoesHaveItem(v.name, 1) then
            table.insert(options, { label = ('%s x%s $%s'):format((ESX.GetItem(v.name).label or ''), ESX.GetItemCount(v.name), ESX.Math.GroupDigits(v.price)), icon = ('nui://s_inventory/html/itemimages/%s.png'):format(v.name), args = v.name })
        end
    end
    if #options == 0 then
        table.insert(options, { label = 'Itemi Baraye Forush Nadarid' })
    end
    lib.registerMenu({
        id = 'buyerMenu1',
        title = 'Forush',
        options = options,
    }, function(selected, scrollIndex, args)
        local input = lib.inputDialog('Foroush Item', {
            { type = 'number', label = 'Tedad', icon = 'hashtag', min = 1, max = ESX.GetItemCount(args), required = true },
        })
        if input and input[1] then
            if input[1] > ESX.GetItemCount(args) then
                input[1] = ESX.GetItemCount(args)
            end
            ESX.TriggerServerEvent('buyer:sell', k, args, input[1])
        end
    end)
    lib.showMenu('buyerMenu1')
end

local function openBuyMenu(k)
    local options = {}
    for k, v in pairs(buyerConfig[k].sellItem) do
        table.insert(options, { label = ('%s $%s'):format((ESX.GetItem(v.name).label or ''), ESX.Math.GroupDigits(v.price)), icon = ('nui://s_inventory/html/itemimages/%s.png'):format(v.name), args = v.name })
    end
    lib.registerMenu({
        id = 'buyerMenu2',
        title = 'Kharid Item',
        options = options,
    }, function(selected, scrollIndex, args)
        local count = 1
        -- if not args:find('weapon_') then
            local input = lib.inputDialog('Kharid Item', {
                { type = 'number', label = 'Tedad', icon = 'hashtag', min = 1, required = true },
            })
            count = input[1]
        -- end
        if count then
            ESX.TriggerServerEvent('buyer:buy', k, args, count)
        end
    end)
    lib.showMenu('buyerMenu2')
end

local createPed = function(hash, coords)
    while not HasModelLoaded(hash) do
        Wait(0)
        RequestModel(hash)
    end

    local ped = CreatePed(4, hash, coords.x, coords.y, coords.z, coords.w, false, false)
    SetEntityAsMissionEntity(ped, true, true)
    SetEntityInvincible(ped, true)
    SetPedHearingRange(ped, 0.0)
    SetPedSeeingRange(ped, 0.0)
    SetPedAlertness(ped, 0.0)
    SetBlockingOfNonTemporaryEvents(ped, true)
    SetPedCombatAttributes(ped, 46, true)
    SetPedFleeAttributes(ped, 0, 0)
    FreezeEntityPosition(ped, true)
    return ped
end

CreateThread(function()
    waitForLoad()
    for k, v in pairs(buyerConfig) do
        for k2, v2 in pairs(v.coords) do
            local ped = createPed(v.model, v2 - vec(0, 0, 1, 0))
            local options = {}
            if v.buyItems then
                table.insert(options, {
                    label = 'Sell',
                    icon = 'fa-solid fa-sack-dollar',
                    distance = 3.0,
                    onSelect = function()
                        openSellMenu(k)
                        ESX.RegisterExitPoint(5, function()
                            lib.hideMenu()
                        end)
                    end,
                })
            end
            if v.sellItem then
                table.insert(options, {
                    label = 'Buy',
                    icon = 'fa-solid fa-cart-shopping',
                    distance = 3.0,
                    onSelect = function()
                        openBuyMenu(k)
                        ESX.RegisterExitPoint(5, function()
                            lib.hideMenu()
                        end)
                    end,
                })
            end
            exports['ox_target']:addLocalEntity(ped, options)
        end
    end
end)
