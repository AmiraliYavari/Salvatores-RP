function notfiction(msg)
    ESX.ShowNotification(msg)
end

function showHelp(msg)
    BeginTextCommandDisplayHelp("STRING")
    AddTextComponentSubstringPlayerName(msg)
    EndTextCommandDisplayHelp(0, 0, 1, -1)
end

GetInformationGarage = function(carInfo, garageInfo)
    if carInfo.type ~= garageInfo.fortype then ---- check type
        return Locales['cannot_store']
    end
    return 'done'
end


function addPeds()
    local sortedGarages = {}
    for k, v in pairs(Config.Garages) do
        table.insert(sortedGarages, { name = k, data = v })
    end

    table.sort(sortedGarages, function(a, b)
        local aNumber = tonumber(a.name:match("%d+"))
        local bNumber = tonumber(b.name:match("%d+"))
        return aNumber < bNumber
    end)


    for _, garage in ipairs(sortedGarages) do
        local v = garage.data
        local k = garage.name
        RequestModel(Config.pedname)
        while not HasModelLoaded(Config.pedname) do
            Wait(1)
        end
        local seller = CreatePed(1, Config.pedname, v.openGarage.pedcoords.x, v.openGarage.pedcoords.y,
            v.openGarage.pedcoords.z - 1, v.openGarage.handling, false, true)
        SetBlockingOfNonTemporaryEvents(seller, true)
        SetPedDiesWhenInjured(seller, false)
        SetPedCanPlayAmbientAnims(seller, true)
        SetPedCanRagdollFromPlayerImpact(seller, false)
        SetEntityInvincible(seller, true)
        FreezeEntityPosition(seller, true)
        TaskStartScenarioInPlace(seller, "WORLD_HUMAN_CLIPBOARD", 0, true)
        if Config.EnableBlips then
            GarageBlips(vector3(v.openGarage.pedcoords.x, v.openGarage.pedcoords.y, v.openGarage.pedcoords.z), v.fortype)
        end
        exports.ox_target:addLocalEntity(seller, {
            {
                name = 'garageped',
                data = v,
                data2 = k,
                onSelect = function(data)
                    if not IsPedInAnyVehicle(PlayerPedId(), true) then
                        OpenGarageNUI(data.data2, data.data)
                    end
                end,
                label = 'گاراژ',
                icon = 'fa-solid fa-car',
                distance = 1.5
            }
        })
    end
end

GarageBlips = function(coords, type)
    if type == 'car' then
        local blipCar = AddBlipForCoord(coords)
        SetBlipSprite(blipCar, Config.BlipSetting.car.sprite)
        SetBlipScale(blipCar, Config.BlipSetting.car.scale)
        SetBlipColour(blipCar, Config.BlipSetting.car.color)
        SetBlipAsShortRange(blipCar, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(Locales['blips_name_car'])
        EndTextCommandSetBlipName(blipCar)
    elseif type == 'boat' then
        local blipBoat = AddBlipForCoord(coords)
        SetBlipSprite(blipBoat, Config.BlipSetting.boat.sprite)
        SetBlipScale(blipBoat, Config.BlipSetting.boat.scale)
        SetBlipColour(blipBoat, Config.BlipSetting.boat.color)
        SetBlipAsShortRange(blipBoat, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(Locales['blips_name_boat'])
        EndTextCommandSetBlipName(blipBoat)
    elseif type == 'aircraft' then
        local blipAir = AddBlipForCoord(coords)
        SetBlipSprite(blipAir, Config.BlipSetting.aircraft.sprite)
        SetBlipScale(blipAir, Config.BlipSetting.aircraft.scale)
        SetBlipColour(blipAir, Config.BlipSetting.aircraft.color)
        SetBlipAsShortRange(blipAir, true)
        BeginTextCommandSetBlipName("STRING")
        AddTextComponentString(Locales['blips_name_aircraft'])
        EndTextCommandSetBlipName(blipAir)
    end
end
