local isMenuVisible = false
local spawnedProps = {}


Citizen.CreateThread(function()
    for businessName, business in pairs(Config.Businesses) do
        if business.usePed then
            local pedModel = business.pedModel
            local coords = business.coords

            RequestModel(pedModel)
            while not HasModelLoaded(pedModel) do
                Wait(500)
            end

            local ped = CreatePed(4, pedModel, coords.x, coords.y, coords.z, coords.w, false, true)
            SetEntityInvincible(ped, true)
            SetEntityVisible(ped, true, false)
            FreezeEntityPosition(ped, true)

            local data = {
                {
                    name = 'showBusinessMenu',
                    business = businessName,
                    label = 'Show Menu',
                    icon = 'fas fa-file',
                    distance = 2.0,
                    event = "showBusinessMenu",
                }
            }
            exports.ox_target:addLocalEntity(ped, data)
        else
            local coords = business.propCoords
            exports.ox_target:addBoxZone({
                coords = vector3(coords.x, coords.y, coords.z),
                size = vec3(0.8, 0.8, 0.8),
                options = {
                    {
                        name = 'showBusinessMenu',
                        label = 'Show Menu',
                        icon = 'fas fa-file',
                        distance = business.distance,
                        event = 'showBusinessMenu',
                        business = businessName
                    }
                }
            })
        end
    end
end)


function deleteSpawnedProps()
    for _, prop in ipairs(spawnedProps) do
        if DoesEntityExist(prop) then
            DeleteEntity(prop)
        end
    end
    spawnedProps = {}
end

AddEventHandler('onResourceStop', function(resourceName)
    if resourceName == GetCurrentResourceName() then
        deleteSpawnedProps()
    end
end)

RegisterNetEvent('showBusinessMenu', function(data)
    if not isMenuVisible then
        isMenuVisible = true
        SetNuiFocus(true, true)
        local business = Config.Businesses[data.business]
        SendNUIMessage({
            type = "showMenu",
            menuImage = business.menuImage
        })
    end
end)

RegisterNUICallback('closeMenu', function(data, cb)
    isMenuVisible = false
    SetNuiFocus(false, false)
    cb('OK')
end)
