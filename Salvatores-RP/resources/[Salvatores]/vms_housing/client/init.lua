OBJECTS_PHOTOS_TOOL_WEBHOOK = nil
MARKETPLACE_PHOTOS_WEBHOOK = nil

waitingForLoadAfterRestart = true

AlarmBlips = {}
Blips = {}
TargetPoints = {}
Properties = {}
Furniture = {}

CurrentShell = nil
CurrentIPL = nil
CurrentProperty = nil
CurrentPropertyData = nil
SelectedApartment = nil
openedMenu = nil
ShellInstanceId = nil

PlayerData = {}
Identifier = nil
CharacterName = ""

if Config.Core == "ESX" then
    ESX = Config.CoreExport()
elseif Config.Core == "QB-Core" then
    QBCore = Config.CoreExport()
end


local function InitializePlayer(waitTime, playerData)
    Citizen.CreateThread(function()
        PlayerData = playerData
        Identifier = CL.GetPlayerIdentifier()
        CharacterName = CL.GetPlayerCharacterName()

        SpawnInLastProperty()
        TriggerEvent("vms_housing:init")

        Citizen.Wait(waitTime and 5000 or 0)

        SendNUIMessage({
            action = "loaded2",
            characterName = CharacterName
        })

        TriggerServerEvent("vms_housing:sv:fetchData")
    end)
end

RegisterNetEvent("vms_housing:notification")
AddEventHandler("vms_housing:notification", function(message, time, type)
    CL.Notification(message, time, type)
end)

AddEventHandler("onResourceStart", function(resourceName)
    if resourceName ~= GetCurrentResourceName() then
        return
    end

    openedMenu = nil
    SetNuiFocus(false, false)

    if Config.Core == "ESX" then
        while not ESX do
            Citizen.Wait(100)
        end
    else
        while not QBCore do
            Citizen.Wait(100)
        end
    end

    Citizen.CreateThread(function()
        Citizen.Wait(2000)


        local playerCoords = GetEntityCoords(PlayerPedId())
        if playerCoords.z > 450 and playerCoords.z < 550 then
            SetEntityCoords(PlayerPedId(), 195.17, -933.77, 29.7, false, false, false, false)
        end
    end)

    if CL.IsPlayerLoaded() then
        InitializePlayer(true, CL.GetPlayerData())
    end
end)

AddEventHandler("onResourceStop", function(resourceName)
    if resourceName == GetCurrentResourceName() then
        if CurrentProperty then
            TriggerServerEvent("vms_housing:sv:exitHouse", CurrentProperty)

            if ToggleWeather then
                ToggleWeather(false)
            end

            if CurrentShell then
                DeleteObject(CurrentShell)
            end
        end

        Property:RemoveFurniture()

        if Config.Marketplace.__ped then
            DeleteEntity(Config.Marketplace.__ped)
        end
    end
end)


RegisterNetEvent(Config.PlayerLoaded, function(playerData)
    Wait(5000)
    local data = playerData
    if Config.Core ~= "ESX" then
        data = CL.GetPlayerData()
    end

    InitializePlayer(false, data)
end)


RegisterNetEvent(Config.PlayerSetJob, function(job)
    PlayerData.job = job
end)


RegisterNetEvent("vms_housing:cl:loadProperties", function(propertiesJson)
    if not propertiesJson then
        print("^1[s_housing] ERROR: Properties data is nil!^7")
        return
    end

    Properties = json.decode(propertiesJson)

    local propCount = 0
    for _ in pairs(Properties) do
        propCount = propCount + 1
    end

    if CurrentProperty then
        CurrentPropertyData = Properties[tostring(CurrentProperty)]
    end

    for propertyId, propertyData in pairs(Properties) do
        if propertyData.type == "mlo" and propertyData.metadata and propertyData.metadata.doors then
            Property:RegisterDoors({
                propertyId = propertyId,
                forceLock = not propertyData.owner and not propertyData.renter,
                doors = propertyData.metadata.doors
            })
        end
    end

    RefreshBlips()
    RefreshTargets()
end)

RegisterNetEvent("vms_housing:cl:loadFurniture", function(furnitureJson)
    Furniture = json.decode(furnitureJson)

    SendNUIMessage({
        action = "Property",
        actionName = "ReloadAvailableFurniture",
        data = Furniture
    })
end)

RegisterNetEvent("vms_housing:cl:fetchedData", function(objectsWebhook, marketplaceWebhook)
    waitingForLoadAfterRestart = false

    OBJECTS_PHOTOS_TOOL_WEBHOOK = objectsWebhook
    MARKETPLACE_PHOTOS_WEBHOOK = marketplaceWebhook

    SendNUIMessage({
        action = "LoadWebhook",
        webhook = OBJECTS_PHOTOS_TOOL_WEBHOOK
    })

    RefreshBlips()
    RefreshTargets()

    if Config.Debug then
        Citizen.CreateThread(function()
            local propertyCount = 0
            for _ in pairs(Properties) do
                propertyCount = propertyCount + 1
            end
            library.Debug(string.format("^4[Loaded]^7 Loaded %s Properties!", propertyCount))
            local furnitureCount = 0
            for _ in pairs(Furniture) do
                furnitureCount = furnitureCount + 1
            end
            library.Debug(string.format("^4[Loaded]^7 Loaded %s Furniture!", furnitureCount))
        end)
    end

    RefreshBlips()
end)

local function SetupMarketplace()
    local marketplace = Config.Marketplace

    if not marketplace.Enabled then
        return
    end

    if marketplace.Ped and marketplace.Ped.Model and marketplace.Ped.Coords then
        marketplace.__ped = library.SpawnPed({
            model = marketplace.Ped.Model,
            coords = marketplace.Ped.Coords,
            animation = marketplace.Ped.Animation
        })
    end

    if marketplace.Blip and marketplace.BlipCoords then
        marketplace.__blip = library.CreateBlip({
            coords = marketplace.BlipCoords,
            sprite = marketplace.Blip.sprite,
            display = marketplace.Blip.display,
            scale = marketplace.Blip.scale,
            color = marketplace.Blip.color,
            name = marketplace.Blip.name
        })
    end

    CL.Target("zone", {
        coords = marketplace.TargetCoords.xyz,
        rotation = marketplace.TargetCoords.w,
        size = marketplace.TargetSize,
        options = {
            {
                name = "marketplace",
                icon = "fa-solid fa-building",
                label = TRANSLATE("target.marketplace"),
                action = function()
                    openMarketplace()
                end
            }
        }
    })
end

Citizen.CreateThread(function()
    Citizen.Wait(2000)

    -- library.Debug(
    --     Config.Weather
    --     and string.format("^2[Compatibility]^7 Found Compatible Weather: ^3%s^7", Config.Weather)
    --     or "^1[Compatibility]^7 No compatible weather found!"
    -- )

    -- library.Debug(
    --     Config.Clothing
    --     and string.format("^2[Compatibility]^7 Found Compatible Clothing: ^3%s^7", Config.Clothing)
    --     or "^1[Compatibility]^7 No compatible clothing found!"
    -- )

    -- library.Debug(
    --     Config.Garages
    --     and string.format("^2[Compatibility]^7 Found Compatible Garage: ^3%s^7", Config.Garages)
    --     or "^1[Compatibility]^7 No compatible garage found!"
    -- )

    -- library.Debug(
    --     Config.Inventory
    --     and string.format("^2[Compatibility]^7 Found Compatible Inventory: ^3%s^7", Config.Inventory)
    --     or "^1[Compatibility]^7 No compatible inventory found!"
    -- )

    SetupMarketplace()
end)
