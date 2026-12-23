local charging = false
local zonecharger = nil

CreateThread(function()
    local model = { 'phone_charger' }


    exports.ox_target:addModel(model, {
        {
            name = "phone_charge",
            label = "شارژ گوشی",
            icon = "fa-solid fa-bolt",
            distance = 2.0,
            onSelect = function(data)
                zonecharger = data.entity
                TriggerServerEvent("charging:startstation")
            end
        }
    })
end)


local function isnearcharger()
    if not zonecharger then return false end
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local chargerCoords = GetEntityCoords(zonecharger)
    return #(coords - chargerCoords) < 3.0
end

RegisterNetEvent("charging:startclient", function()
    if charging then return end
    charging = true

    ESX.ShowNotification('DarHal Charging Goshi...')
    exports["lb-phone"]:ToggleCharging(true)

    CreateThread(function()
        while charging do
            Wait(1000)

            if not isnearcharger() then
                charging = false
                exports["lb-phone"]:ToggleCharging(false)
                ESX.ShowNotification('Charging Goshi Motavaghef Shod')
                break
            end

            if GetGameTimer() % 5000 < 1000 then
                local battery = exports["lb-phone"]:GetBattery()

                if battery >= 100 then
                    exports["lb-phone"]:SetBattery(100)
                    exports["lb-phone"]:ToggleCharging(false)
                    ESX.ShowNotification('Goshi Shoma Kamel Charging Shod!')
                    charging = false
                    break
                else
                    exports["lb-phone"]:SetBattery(math.min(battery + 1, 100))
                end
            end
        end
    end)
end)

RegisterNetEvent("lb-phone:setBattery", function(battery)
    exports["lb-phone"]:SetBattery(battery)
end)