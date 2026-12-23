ESX = nil
local spam = false
local craftId = nil
local craftingQueue = {}

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent("esx:getSharedObject", function(obj) ESX = obj end)
        Citizen.Wait(0)
    end

    while ESX.GetPlayerData().job == nil do
        Citizen.Wait(10)
    end
    while ESX.GetPlayerData().gang == nil do
        Citizen.Wait(10)
    end

    for k, v in ipairs(Config.Workbenches) do
        if v.blip then
            local blip = AddBlipForCoord(v.coords)
            SetBlipSprite(blip, Config.BlipSprite)
            SetBlipScale(blip, 0.8)
            SetBlipColour(blip, Config.BlipColor)
            SetBlipAsShortRange(blip, true)
            BeginTextCommandSetBlipName("STRING")
            AddTextComponentString(Config.BlipText)
            EndTextCommandSetBlipName(blip)
        end
    end
    Traget()
end)

function isNearWorkbench()
    local ped = PlayerPedId()
    local coords = GetEntityCoords(ped)
    local near = false
    for _, v in ipairs(Config.Workbenches) do
        for _, v2 in pairs(v.coords) do
            local dst = #(coords - v2)
            if dst < v.radius then
                near = true
            end
        end
    end
    if near then
        return true
    else
        return false
    end
end

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function()
    Wait(5000)
    Traget()
end)

function Traget()
    for k, v in ipairs(Config.Workbenches) do
        local hasAccess = false
        if not v.access then
            hasAccess = true
        else
            local jobAccess = v.access[ESX.GetPlayerData().job.name]
            local gangAccess = v.access[ESX.GetPlayerData().gang.name]
            
            if jobAccess or gangAccess then
                hasAccess = true
            end
        end
        if hasAccess then
            for _, v2 in pairs(v.coords) do
                exports.ox_target:addBoxZone({
                    coords = v2,
                    size = vector3(1.0, 1.0, 1.0),
                    rotation = 0,
                    debug = false,
                    options = {
                        {
                            name = 'open_workbench_' .. k,
                            icon = 'fas fa-hammer',
                            label = 'Open Crafting',
                            onSelect = function(data)
                                local open = false
                                if not v.access then
                                    open = true
                                else
                                    if v.access[ESX.GetPlayerData().gang.name] or v.access[ESX.GetPlayerData().job.name] then
                                        open = true
                                    end
                                end
                                if open then
                                    openWorkbench(k, v)
                                else
                                    ESX.ShowNotification('Shoma Dastresi Nadarid')
                                end
                            end
                        }
                    }
                })
            end
        end
    end
end

function openWorkbench(index, val)
    ESX.TriggerServerCallback("FMGangs:MyGangLevel", function(level)
        TriggerScreenblurFadeIn(1000)
        SetNuiFocus(true, true)
        craftId = index
        local inv = {}
        for _, v in pairs(ESX.GetInventoryClient()) do
            inv[v.name] = v.amount or v.count
        end
        local gang, job = ESX.GetPlayerData().gang.name, ESX.GetPlayerData().job.name

        local craftConfig = ESX.CopyTable(val.recipes or {})
        for k, v in pairs(craftConfig) do
            v.name = k
            if v.access and (not v.access[gang] and not v.access[job]) then
                craftConfig[k] = nil
            end
        end

        local Categories = ESX.CopyTable(val.category or {})
        for k, v in pairs(Categories) do
            if v.Access and (not v.Access[gang] and not v.Access[job]) then
                Categories[k] = nil
            end
        end
        SendNUIMessage({
            type = "open",
            recipes = craftConfig,
            names = exports['s_inventory']:GetItemList(),
            level = level,
            inventory = inv,
            categories = Categories,
        })
    end)
end

RegisterNetEvent("s_crafting:craftStart")
AddEventHandler("s_crafting:craftStart", function(item, cid)
    local id = math.random(000, 999)
    local needstart = craftingQueue[1] == nil
    table.insert(craftingQueue,
        { time = Config.Workbenches[craftId].recipes[item].Time, item = item, id = id, craftId = craftId, cid = cid })
    if needstart then
        Citizen.CreateThread(function()
            while craftingQueue[1] ~= nil do
                Citizen.Wait(1000)
                if craftingQueue[1] ~= nil then
                    if not Config.CraftingStopWithDistance or (Config.CraftingStopWithDistance and isNearWorkbench()) then
                        craftingQueue[1].time = craftingQueue[1].time - 1
                        SendNUIMessage({
                            type = "addqueue",
                            item = craftingQueue[1].item,
                            time = craftingQueue[1].time,
                            id = craftingQueue[1].id
                        })
                        if craftingQueue[1].time == 0 then
                            ESX.TriggerServerEvent("s_crafting:itemCrafted", craftingQueue[1].item,
                                craftingQueue[1].craftId, craftingQueue[1].cid)
                            table.remove(craftingQueue, 1)
                        end
                    end
                else
                    Citizen.Wait(4000)
                end
            end
        end)
    end
    SendNUIMessage({
        type = "crafting",
        item = item
    })
    SendNUIMessage({
        type = "addqueue",
        item = item,
        time = Config.Workbenches[craftId].recipes[item].Time,
        id = id
    })
end)

RegisterNUICallback("close", function(data)
    TriggerScreenblurFadeOut(1000)
    SetNuiFocus(false, false)
end)

RegisterNUICallback("craft", function(data)
    if spam then return end
    spam = true
    Citizen.SetTimeout(5000, function()
        spam = false
    end)
    local item = data["item"]
    ESX.TriggerServerEvent("s_crafting:craft", item, craftId)
end)
