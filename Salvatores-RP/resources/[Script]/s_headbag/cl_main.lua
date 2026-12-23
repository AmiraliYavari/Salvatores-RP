local ESX = exports['essentialmode']:getSharedObject()

local headMask = false
local bagObject = nil

AddEventHandler("playerSpawned", function()
    if bagObject and DoesEntityExist(bagObject) then
        DeleteEntity(bagObject)
    end
    SendNUIMessage({ action = "remove" })
    headMask = false
end)

RegisterNetEvent("s_headbag:StartThread", function()
    local ped = PlayerPedId()
    bagObject = CreateObject(GetHashKey("prop_money_bag_01"), 0, 0, 0, true, true, true)
    AttachEntityToEntity(bagObject, ped, GetPedBoneIndex(ped, 12844), 0.2, 0.04, 0, 0, 270.0, 60.0, true, true, false,
        true, 1, true)
    SetEntityCompletelyDisableCollision(bagObject, false, true)
    SendNUIMessage({ action = "open" })
    headMask = true
end)

RegisterNetEvent("s_headbag:CloseHeadBag", function()
    if bagObject and DoesEntityExist(bagObject) then
        DeleteEntity(bagObject)
    end
    SendNUIMessage({ action = "remove" })
    headMask = false
end)

RegisterNetEvent('s_headbag:OpenBagMenu', function()
    OpenBagMenu()
end)

function OpenBagMenu()
    local elements = {
        { label = 'Keshidan Goni',   value = 'puton' },
        { label = 'Bardashtan Goni', value = 'putoff' }
    }

    ESX.UI.Menu.CloseAll()
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'headbagging', {
        title = 'Head Bag Menu',
        align = 'top-left',
        elements = elements
    }, function(data, menu)
        if data.current.value == 'puton' then
            menu.close()
            ESX.selectPlayerMenu(function(target)
                if target then
                    ESX.TriggerServerCallback("citizen:GetPedStatus", function(cuff)
                        if cuff then
                            TriggerServerEvent('s_headbag:putOn', target)
                        else
                            ESX.ShowNotification("Dast Player Mored Nazar Baz Ast")
                        end
                    end, target)
                else
                    ESX.ShowNotification('~r~Player Nazdik Shoma Nist')
                end
            end, 2.0)
        elseif data.current.value == 'putoff' then
            menu.close()
            ESX.selectPlayerMenu(function(target)
                if target then
                    TriggerServerEvent('s_headbag:takeOff', target)
                else
                    ESX.ShowNotification('~r~Player Nazdik Shoma Nist')
                end
            end, 2.0)
        end
    end, function(data, menu)
        menu.close()
    end)
end
