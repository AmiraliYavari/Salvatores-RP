jobConfig, currentZone = nil
local drawList = {}
local threadActive = false

local function mainThread()
    if not threadActive then
        threadActive = true
        CreateThread(function()
            while threadActive do
                for k, v in pairs(drawList) do
                    DrawMarker(v.markerData.type, v.coords.x, v.coords.y, v.coords.z, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
                        v.markerData.size[1], v.markerData.size[2], v.markerData.size[3], v.markerData.color[1],
                        v.markerData.color[2], v.markerData.color[3], v.markerData.color[4], v.markerData.upDown, false,
                        2, true, nil, nil, false)
                end
                if currentZone and currentZone.label then
                    ESX.ShowHelpNotification(currentZone.label)
                end
                Wait(0)
            end
        end)
        CreateThread(function()
            while threadActive do
                local coords = GetEntityCoords(PlayerPedId())
                for k, v in pairs(jobConfig.zones) do
                    for k2, v2 in pairs(v) do
                        local distance = #(coords - (v2.x and v2.xyz or v2.spawner.xyz))
                        if distance < Shared.drawDistance then
                            local markerData = jobConfig.markers?[k] or Shared.markers[k]
                            drawList[k .. k2] = {
                                markerData = markerData,
                                coords = (v2.x and v2 or v2.spawner),
                            }
                            if markerData.range and distance < markerData.range then
                                currentZone = { label = markerData.label, type = k, k = k2, key = k .. k2 }
                            elseif currentZone and currentZone.key == k .. k2 then
                                currentZone = nil
                                ESX.UI.Menu.CloseAll()
                            end
                        elseif drawList[k .. k2] or currentZone and currentZone.key == k .. k2 then
                            drawList[k .. k2] = nil
                            currentZone = nil
                            ESX.UI.Menu.CloseAll()
                        end
                    end
                end
                Wait(200)
            end
        end)
    end
end

local function openLocker()
    local grade = ESX.PlayerData.job.grade
    local job = ESX.PlayerData.job.name
    local joblabel = ESX.PlayerData.job.label
    local elements = {
        { label = 'Anbar Items', value = 'get_item' },
    }
    ESX.UI.Menu.CloseAll()
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'locker_menu', {
        title    = 'Anbars',
        align    = 'top-left',
        elements = elements
    }, function(data, menu)
        menu.close()
        if data.current.value == 'get_item' then
            ESX.TriggerServerCallback('esx_society:getItems', function(authorizedItems)
                ESX.TriggerServerCallback('esx_society:getmydivItems', function(divitems)
                    divitems = divitems[1] or {}
                    local Items = {}
                    for _, v in ipairs(authorizedItems) do
                        Items[v.name] = { name = v.name, status = v.status }
                    end
                    for _, v in ipairs(divitems) do
                        if Items[v.name] then
                            Items[v.name].status = Items[v.name].status or v.status
                        else
                            Items[v.name] = { name = v.name, status = v.status }
                        end
                    end
                    local finalItems = {}
                    for _, v in pairs(Items) do
                        table.insert(finalItems, { name = v.name, status = v.status })
                    end
                    TriggerEvent('codem-inventory:openstash', 'society_' .. job, 800, 100000000, joblabel, finalItems)
                end)
            end, grade, job)
        end
    end, function(data, menu)
        menu.close()
    end)
end

local function openCloakroom()
    local playerPed = PlayerPedId()
    ESX.UI.Menu.CloseAll()
    local playerSkin, jobSkin, nezami = getPlayerSkin()
    local gender = (playerSkin.sex == 0) and 'male' or 'female'
    ESX.TriggerServerCallback('esx_society:getmydivisionclothes', function(divs)
        local elements = {
            { label = 'Lebas shakhsi 👖', value = 'wear_citizen' },
            { label = 'Lebas kar 💼', value = 'wear_work' }
        }
        if ESX.militaryJobs2[ESX.PlayerData.job.name] then
            table.insert(elements, { label = 'Lebas Nezami', value = 'nezami_wear' })
            table.insert(elements, { label = 'Jelighe Zed Golule', value = 'vest_wear' })
        end
        if #divs > 0 then
            for _, v in ipairs(divs) do
                table.insert(elements, { label = 'Lebas ' .. v.name, value = v.name, suit = v.outfit })
            end
        end
        ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'cloakroom', {
            title    = 'Komod lebas',
            align    = 'top-left',
            elements = elements
        }, function(data, menu)
            if data.current.value == 'wear_citizen' then
                TriggerEvent('skinchanger:loadSkin', playerSkin)
                SetPedArmour(playerPed, 0)
            elseif data.current.value == 'wear_work' then
                if playerSkin.sex == 0 then
                    TriggerEvent('skinchanger:loadClothes', playerSkin, jobSkin.skin_male)
                else
                    TriggerEvent('skinchanger:loadClothes', playerSkin, jobSkin.skin_female)
                end
            elseif data.current.value == 'nezami_wear' then
                if playerSkin.sex == 0 then
                    TriggerEvent('skinchanger:loadClothes', playerSkin, nezami.skin_male2)
                else
                    TriggerEvent('skinchanger:loadClothes', playerSkin, nezami.skin_female2)
                end
            elseif data.current.value == 'vest_wear' then
                SetPedArmour(playerPed, 100)
            elseif data.current.suit then
                TriggerEvent('skinchanger:loadClothes', playerSkin, data.current.suit)
            end
        end, function(data, menu)
            menu.close()
        end)
    end, gender)
end

local function openBoss()
    local elements = {
        { label = 'Boss Action 💼', value = 'boss_action' },
    }
    ESX.UI.Menu.CloseAll()
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'boss_action_menu', {
        title    = 'Boss Action',
        align    = 'top-left',
        elements = elements
    }, function(data, menu)
        menu.close()
        if data.current.value == 'boss_action' then
            TriggerEvent('esx_society:openBossMenu', ESX.PlayerData.job.name, function(data, menu)
                menu.close()
            end)
        end
    end, function(data, menu)
        menu.close()
    end)
end

local function openVehicleSpawner(zone)
    local spawnPoint = jobConfig.zones.vehicles[zone.k].spawnPoint
    local elements = {}
    ESX.UI.Menu.CloseAll()
    local authorizedVehicles = GetAuthorizedJobVehicles('car')
    for k, v in pairs(authorizedVehicles) do
        table.insert(elements, { label = v.label, data = v.data })
    end
    if #elements == 0 then
        ESX.ShowNotification("~y~Shoma Be Hich Mashini Dastresi Nadarid", 'error')
        return
    end
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'car_spawner', {
        title    = 'Garage Car',
        align    = 'top-left',
        elements = elements
    }, function(data, menu)
        menu.close()
        if ESX.Game.IsSpawnPointClear(spawnPoint.xyz, 5.0) then
            local plate = nil
            if jobConfig.config.customPlate then
                local p = promise.new()
                ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'get_plate', {
                    title = 'Pelak Mashin Ra Vared Konid'
                }, function(data, menu)
                    if data.value then
                        menu.close()
                        plate = jobConfig.config.platePrefix .. data.value
                        p:resolve(data.value)
                    end
                end, function(data, menu)
                    menu.close()
                end)
                Citizen.Await(p)
            else
                plate = jobConfig.config.platePrefix .. generateRandomVehiclePlate(8)
            end
            ESX.Game.SpawnVehicle(data.current.data.model, spawnPoint.xyz, spawnPoint.w, function(vehicle)
                TaskWarpPedIntoVehicle(PlayerPedId(), vehicle, -1)
                ESX.Game.SetVehicleProperties(vehicle, data.current.data)
                setVehicleMaxMods(vehicle, plate)
                SetTimeout(2000, function()
                    SetVehicleFuelLevel(vehicle, 100.0)
                end)
                TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
                    GetVehicleNumberPlateText(vehicle))
                TriggerServerEvent('DiscordLogs:ToDiscord_cl', ('spawn_car_job_%s'):format(ESX.PlayerData.job.name),
                    'Spawn Car Job', nil, 'green',
                    {
                        { name = "Name Steam", value = GetPlayerName(PlayerId()) },
                        { name = "Name Ic",    value = ESX.PlayerData.fullname },
                        { name = "Job",        value = ESX.PlayerData.job.name },
                        { name = "Label Car",  value = data.current.label },
                        { name = "Plate",      value = plate },
                    })
            end)
        else
            ESX.ShowNotification('Be Dalil Por Budan Location Spawn Emkan Spawn Vojud Nadarad', 'error')
        end
    end, function(data, menu)
        menu.close()
    end)
end

local function openHelicopterSpawner(zone)
    local spawnPoint = jobConfig.zones.helicopters[zone.k].spawnPoint
    local elements = {}
    ESX.UI.Menu.CloseAll()
    local authorizedVehicles = GetAuthorizedJobVehicles('heli')
    for k, v in pairs(authorizedVehicles) do
        table.insert(elements, { label = v.label, data = v.data })
    end
    if #elements == 0 then
        ESX.ShowNotification("~y~Shoma Be Hich Heli Dastresi Nadarid", 'error')
        return
    end
    ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'heli_spawner', {
        title    = 'Garage Heli',
        align    = 'top-left',
        elements = elements
    }, function(data, menu)
        menu.close()
        if ESX.Game.IsSpawnPointClear(spawnPoint.xyz, 5.0) then
            local plate = nil
            if jobConfig.config.customPlate then
                local p = promise.new()
                ESX.UI.Menu.Open('dialog', GetCurrentResourceName(), 'get_plate', {
                    title = 'Pelak Heli Ra Vared Konid'
                }, function(data, menu)
                    if data.value then
                        menu.close()
                        plate = jobConfig.config.platePrefix .. data.value
                        p:resolve(data.value)
                    end
                end, function(data, menu)
                    menu.close()
                end)
                Citizen.Await(p)
            else
                plate = jobConfig.config.platePrefix .. generateRandomVehiclePlate(8)
            end
            ESX.Game.SpawnVehicle(data.current.data.model, spawnPoint.xyz, spawnPoint.w, function(vehicle)
                TaskWarpPedIntoVehicle(PlayerPedId(), vehicle, -1)
                ESX.Game.SetVehicleProperties(vehicle, data.current.data)
                setVehicleMaxMods(vehicle, plate)
                SetTimeout(2000, function()
                    SetVehicleFuelLevel(vehicle, 100.0)
                end)
                TriggerServerEvent("garage:addKeys", GetDisplayNameFromVehicleModel(GetEntityModel(vehicle)),
                    GetVehicleNumberPlateText(vehicle))
                TriggerServerEvent('DiscordLogs:ToDiscord_cl', ('spawn_car_job_%s'):format(ESX.PlayerData.job.name),
                    'Spawn Heli Job', nil, 'green',
                    {
                        { name = "Name Steam", value = GetPlayerName(PlayerId()) },
                        { name = "Name Ic",    value = ESX.PlayerData.fullname },
                        { name = "Job",        value = ESX.PlayerData.job.name },
                        { name = "Label Car",  value = data.current.label },
                        { name = "Plate",      value = plate },
                    })
            end)
        else
            ESX.ShowNotification('Be Dalil Por Budan Location Spawn Emkan Spawn Vojud Nadarad')
        end
    end, function(data, menu)
        menu.close()
    end)
end

Citizen.CreateThread(function()
    repeat Wait(50) until ESX and playerLoaded
    if Shared[ESX.PlayerData.job.name] then
        jobConfig = Shared[ESX.PlayerData.job.name]
        mainThread()
    end
end)

RegisterNetEvent('esx:setJob', function(job, oldJob)
    local oldJob = oldJob
    ESX.PlayerData.job = job
    if Shared[ESX.PlayerData.job.name] then
        mainThread()
    else
        threadActive = false
    end
    jobConfig = Shared[ESX.PlayerData.job.name]
end)

AddEventHandler('onKeyDown', function(key)
    if key == 'e' then
        if currentZone then
            if currentZone.type == 'bossAction' then
                openBoss()
            elseif currentZone.type == 'cloakroom' then
                openCloakroom()
            elseif currentZone.type == 'locker' then
                openLocker()
            elseif currentZone.type == 'vehicles' then
                openVehicleSpawner(currentZone)
            elseif currentZone.type == 'helicopters' then
                openHelicopterSpawner(currentZone)
            elseif currentZone.type == 'vehicleDeleter' then
                deleteVehicle()
            elseif currentZone.type == 'startTaxiJob' then
                TriggerEvent('taxi:AccessToStartJob')
            elseif currentZone.type == 'stopTaxiJob' then
                stopTaxiJob()
            end
        end
    end
end)

AddEventHandler('onKeyDown', function(key)
    if key == 'f6' then
        if threadActive and not ESX.isDeadOrCuff() then
            if jobConfig.menu then
                local elements = {}
                for k, v in pairs(jobConfig.menu) do
                    local label = type(v.label) == 'string' and v.label or v.label()

                    if label then
                        table.insert(elements, { label = label, k = k })
                    end
                end
                ESX.UI.Menu.Open('default', GetCurrentResourceName(), 'f6_menu_job', {
                    title    = 'Menu Job',
                    align    = 'top-left',
                    elements = elements
                }, function(data, menu)
                    jobConfig.menu[data.current.k].cb()
                end, function(data, menu)
                    menu.close()
                end)
            end
        end
    end
end)

RegisterNetEvent('job:toToBoss', function()
    if jobConfig and jobConfig.zones then
        ESX.Game.Teleport(PlayerPedId(), jobConfig.zones.bossAction[1])
    end
end)

function doesNearAnyStation(range)
    if jobConfig and jobConfig.zones then
        local coords = GetEntityCoords(PlayerPedId())

        for k, v in pairs(jobConfig.zones.bossAction) do
            if #(coords - v) < range then
                return true
            end
        end
    end
end

local blipjob = {
    army = {
        Pos      = {
            { x = -2335.974365,  y = 3260.505371,  z = 32.827629 },
        },
        Sprite   = 419,
        Display  = 4,
        Scale    = 0.7,
        Colour   = 0,
        Nameblip = 'Army Station'
    },
    mechanic = {
        Pos      = {
            { x =  822.87,  y = -968.25,  z = 26.5 },
            { x = 1226.229980,  y = 2713.165283,  z = 38.007790 },
            { x = -1239.041260, y = -2275.976562, z = 13.944552 },
        },
        Sprite   = 643,
        Display  = 4,
        Scale    = 0.7,
        Colour   = 47,
        Nameblip = 'Mechanic Station'
    },
    police = {
        Pos      = {
            -- { x = 454.24,  y = -1000.59, z = 43.69 },
            { x = -1077.44,  y = -855.32, z = 5.04 },
        },
        Sprite   = 60,
        Display  = 4,
        Scale    = 0.7,
        Colour   = 3,
        Nameblip = 'Police Station'
    },
    mt = {
        Pos      = {
            { x = 603.35,  y = -8.23, z = 101.25 },
        },
        Sprite   = 60,
        Display  = 4,
        Scale    = 0.7,
        Colour   = 50,
        Nameblip = 'Metropolitan Station'
    },
    sheriff = {
        Pos      = {
            { x = 1838.547241, y = 3681.864502, z = 43.30064 },
            { x = -442.631134, y = 6006.163086, z = 44.012230 },
        },
        Sprite   = 60,
        Display  = 4,
        Scale    = 0.7,
        Colour   = 60,
        Nameblip = 'Sheriff Station'
    },
    istbazresi = {
        Pos      = {
            { x = 1700.2854003906,  y = 1455.5491943359, z = 93.774230957031 },
            { x = 2045.3701171875,  y = 1492.1292724609, z = 83.878448486328 },
            { x = 2538.8325195313,  y = 1783.6507568359, z = 32.483871459961 },
            { x = 1293.2752685547,  y = 1257.1512451172, z = 117.23523712158 },
            { x = 1230.64453125,    y = 1269.8218994141, z = 151.80879211426 },
            { x = 169.91142272949,  y = 1464.9366455078, z = 239.72064208984 },
            { x = -807.80999755859, y = 1388.6827392578, z = 248.06036376953 },
            { x = -1478.5805664063, y = 1547.4844970703, z = 112.6522064209 },
            { x = -2643.1721191406, y = 1565.89453125,   z = 121.2631149292 },
            { x = -3010.9494628906, y = 1459.9686279297, z = 27.283227920532 },
        },
        Sprite   = 58,
        Display  = 4,
        Scale    = 0.6,
        Colour   = 4,
        Nameblip = 'Ist Bazresi'
    },
    government = {
        Pos      = {
            { x = 233.987183, y = -416.433472, z = 52.257938 },
        },
        Sprite   = 419,
        Display  = 4,
        Scale    = 0.7,
        Colour   = 0,
        Nameblip = 'Government Station'
    },
    fbi = {
        Pos      = {
            { x = 121.60523223877, y = -759.04071044922, z = 45.751979827881 },
            { x = 2493.5827636719, y = -382.76263427734, z = 94.12020111084 },
        },
        Sprite   = 88,
        Display  = 4,
        Scale    = 0.6,
        Colour   = 40,
        Nameblip = 'FBI Station'
    },
    justice = {
        Pos      = {
            { x = -551.214417, y = -193.497604, z = 38.219692 }
        },
        Sprite   = 592,
        Display  = 4,
        Scale    = 0.6,
        Colour   = 16,
        Nameblip = 'Justice Station'
    },
    weazel = {
        Pos      = {
            { x = -586.458557, y = -925.202148, z = 23.869047 }
        },
        Sprite   = 135,
        Display  = 4,
        Scale    = 0.7,
        Colour   = 1,
        Nameblip = 'Weazel Station'
    },
    taxi = {
        Pos      = {
            { x = -803.76544189453, y = -1365.0494384766, z = 5.1500363349915 },
            { x = -372.673859,      y = 6045.049805,      z = 31.449963 },
        },
        Sprite   = 198,
        Display  = 4,
        Scale    = 0.7,
        Colour   = 5,
        Nameblip = 'Taxi Station'
    },
    ambulance = {
        Pos      = {
            { x = -1025.7,  y = -416.75, z = 39.62 },
            { x = -251.480286,  y = 6319.924805, z = 37.617214 }
        },
        Sprite   = 305,
        Display  = 4,
        Scale    = 0.7,
        Colour   = 1,
        Nameblip = 'Hospital Station'
    }

}

Citizen.CreateThread(function()
    for jobName, data in pairs(blipjob) do
        for i, pos in ipairs(data.Pos) do
            local blip = AddBlipForCoord(pos.x, pos.y, pos.z)

            SetBlipSprite(blip, data.Sprite)
            SetBlipDisplay(blip, data.Display)
            SetBlipScale(blip, data.Scale)
            SetBlipColour(blip, data.Colour)
            SetBlipAsShortRange(blip, true)

            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(data.Nameblip)
            EndTextCommandSetBlipName(blip)
        end
    end
end)