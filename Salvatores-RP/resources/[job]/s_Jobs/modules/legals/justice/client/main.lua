local createPed = function(hash, coords, heading, networked)
    while not HasModelLoaded(hash) do
        Wait(0)
        RequestModel(hash)
    end

    local ped = CreatePed(0, hash, coords.x, coords.y, coords.z, heading, networked, false)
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

local function OpenChangeNameMenu()
    ESX.UI.Menu.CloseAll()
    ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'change_name_first', {
        title = 'Frist Name'
    }, function(data, menu)
        local firstName = ESX.Math.Trim(data.value)
        if not firstName or firstName == '' then
            ESX.ShowNotification('Lotfan Frist Name Ra Vared Konid')
            return
        end
        menu.close()
        ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'change_name_last', {
            title = 'Last Name'
        }, function(data2, menu2)
            local lastName = ESX.Math.Trim(data2.value)
            if not lastName or lastName == '' then
                ESX.ShowNotification('Lotfan Last Name Ra Vared Konid')
                return
            end
            menu2.close()
            ESX.TriggerServerCallback('esx:nameAvalibity', function(is)
                if not is then
                    ESX.TriggerServerEvent('justice:ChangeName', firstName, lastName)
                else
                    ESX.ShowNotification('In Name Az Ghabel Vojud Jarad')
                end
            end, firstName, lastName)
        end, function(data2, menu2)
            menu2.close()
        end)
    end, function(data, menu)
        menu.close()
    end)
end

function OpenChangeNameMenu2()
    if ESX.PlayerData.job.grade >= 5 then
        ESX.UI.Menu.CloseAll()
        ESX.selectPlayerMenu(function(src)
            ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'change_name_first', {
                title = 'Frist Name'
            }, function(data, menu)
                local firstName = ESX.Math.Trim(data.value)
                if not firstName or firstName == '' then
                    ESX.ShowNotification('Lotfan Frist Name Ra Vared Konid')
                    return
                end
                menu.close()
                ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'change_name_last', {
                    title = 'Last Name'
                }, function(data2, menu2)
                    local lastName = ESX.Math.Trim(data2.value)
                    if not lastName or lastName == '' then
                        ESX.ShowNotification('Lotfan Last Name Ra Vared Konid')
                        return
                    end
                    menu2.close()
                    ESX.TriggerServerCallback('esx:nameAvalibity', function(is)
                        if not is then
                            ESX.TriggerServerEvent('justice:ChangeName2', src, firstName, lastName)
                        else
                            ESX.ShowNotification('In Name Az Ghabel Vojud Jarad')
                        end
                    end, firstName, lastName)
                end, function(data2, menu2)
                    menu2.close()
                end)
            end, function(data, menu)
                menu.close()
            end)
        end, 3.0)
    else
        ESX.ShowNotification('Shoma Dastresi Nadarid')
    end
end

local function BuyLicense(licenseType, type)
    local function Confirm(Type)
        ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'confirm_buy_license', {
            title = 'Aya Mikhahid Begired !?',
            align = 'right',
            elements = {
                { label = 'Yes', value = 'confirm' },
                { label = 'No',  value = 'cancel' }
            }
        }, function(data2, menu2)
            if data2.current.value == 'confirm' then
                menu2.close()
                ESX.TriggerServerEvent('justice:BuyLicense', Type)
            else
                menu2.close()
            end
        end, function(data2, menu2)
            menu2.close()
        end)
    end
    if type == 1 then
        ESX.TriggerServerCallback('s_jobs:hasItem', function(hasItem)
            if not hasItem then
                Confirm(licenseType)
            else
                ESX.ShowNotification('Shoma Az Ghabel ID Card Darid Darid')
            end
        end, GetPlayerServerId(PlayerId()), 'id_card', 1)
    end
end

local function OpenLicenseMenu()
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'justice_license', {
        title = 'Salvatores RolePlay',
        align = 'right',
        elements = {
            { label = 'Daryaft ID Card - $' .. Shared.justice.Bot.NamePrice, value = 'id_card', type = 1 },
        }
    }, function(data, menu)
        menu.close()
        local licenseType = data.current.value
        local type = data.current.type
        BuyLicense(licenseType, type)
    end, function(data, menu)
        menu.close()
    end)
end

local function OpenMainMenu()
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'justice_main', {
        title = 'Salvatores RolePlay',
        align = 'right',
        elements = {
            { label = 'Change Name', value = 'change_name' },
            { label = 'Get License', value = 'get_license' }
        }
    }, function(data, menu)
        menu.close()
        if data.current.value == 'change_name' then
            OpenChangeNameMenu()
        elseif data.current.value == 'get_license' then
            OpenLicenseMenu()
        end
    end, function(data, menu)
        menu.close()
    end)
end

local function OpenMenu()
    local justice = ESX.CountNearbyJob("justice", 50.0)
    if justice < 1 then
        OpenMainMenu()
    else
        ESX.ShowNotification('Tedad D.O.J Mojoud Dar Station : ' .. justice)
    end
end

CreateThread(function()
    while ESX == nil do Wait(100) end
    while not NetworkIsSessionStarted() do Wait(100) end
    for k, v in pairs(Shared.justice.Bot.Coords) do
        createPed(v.ped, v.cs - vec(0, 0, 1, 0), v.cs.w, false)
        exports.ox_target:addBoxZone({
            name = 'justicebot_' .. k,
            coords = v.cs,
            rotation = 0.0,
            debug = false,
            options = {
                {
                    icon = 'fa-solid fa-building-columns',
                    label = 'خدمات',
                    distance = 2.0,
                    onSelect = function()
                        OpenMenu()
                    end
                }
            }
        })
    end
    ESX.RegisterClientCallback('justice:askcahngename', function(cb, name)
        ESX.UI.Menu.CloseAll()
        local alert = lib.alertDialog({
            header = 'Change Name',
            content = ('Aya Mayel Be Change Name Khod Hastid Be Esm %s ?'):format(name),
            centered = true,
            cancel = true
        })
        cb(alert == 'confirm')
    end)
end)
