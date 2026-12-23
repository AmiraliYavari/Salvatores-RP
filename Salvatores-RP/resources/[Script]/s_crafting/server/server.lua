ESX = nil
local Crafts = {}

TriggerEvent("esx:getSharedObject", function(obj) ESX = obj end)

local function GenerateId()
    return math.random(100000, 999999)
end

RegisterServerEvent("s_crafting:craft")
AddEventHandler("s_crafting:craft", function(token, item, craftId)
    if not ESX.isValidToken(token) then return end
    local src = source
    if GetPlayerName(src) then
        local craft = Config.Workbenches[craftId]
        if craft then
            local recipe = craft.recipes[item]
            if recipe then
                if exports['s_inventory']:CanCarryItem(src, item, recipe.Amount) then
                    if exports['s_inventory']:HasItem(src, recipe.Ingredients) then
                        local uniqueId = GenerateId()
                        Crafts[uniqueId] = {
                            craftId = craftId
                        }
                        TriggerClientEvent("s_crafting:craftStart", src, item, uniqueId)
                    else
                        TriggerClientEvent("esx:showNotification", src, 'Item Kafi Braye Craft In Item Ra Nadarid')
                    end
                else
                    TriggerClientEvent("esx:showNotification", src, 'Shoma Jaye Kafi Braye Craft In Item Ra Nadarid')
                end
            else
                TriggerClientEvent('esx:showNotification', src, 'Item Morod Nazar Peyda Nashod')
            end
        else
            TriggerClientEvent('esx:showNotification', src, 'Craft Morod Nazar Peyda Nashod')
        end
    end
end)

RegisterServerEvent("s_crafting:itemCrafted")
AddEventHandler("s_crafting:itemCrafted", function(token, item, craftid, uniqueId)
    if not ESX.isValidToken(token) then return end
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    if xPlayer then
        local craftData = Crafts[uniqueId]
        if craftData and craftData.craftId == craftid then
            local craft = Config.Workbenches[craftid]
            if craft then
                local Access = true
                if craft.access then
                    Access = craft.access[xPlayer.gang.name] or craft.access[xPlayer.job.name]
                end
                if Access then
                    local recipe = craft.recipes[item]
                    if recipe then
                        local Access2 = true
                        if recipe.access then
                            Access2 = recipe.access[xPlayer.gang.name] or recipe.access[xPlayer.job.name]
                        end
                        if Access2 then
                            local count = recipe.Amount
                            if exports['s_inventory']:CanCarryItem(src, item, count) then
                                if exports['s_inventory']:HasItem(src, recipe.Ingredients) then
                                    for k, v in pairs(recipe.Ingredients) do
                                        exports['s_inventory']:RemoveItem(src, k, v)
                                    end
                                    Wait(100)
                                    if xPlayer.addInventoryItem(item, count) then
                                        TriggerClientEvent("esx:showNotification", src, 'Item Craft Shod')
                                    else
                                        TriggerClientEvent("esx:showNotification", src, 'Error Add Item')
                                    end
                                else
                                    TriggerClientEvent("esx:showNotification", src, 'Item Kafi Braye Craft In Item Ra Nadarid')
                                end
                            else
                                TriggerClientEvent("esx:showNotification", src, 'Shoma Jaye Kafi Braye Craft In Item Ra Nadarid')
                            end
                        else
                            TriggerClientEvent("esx:showNotification", src,  'Shoma Dastresi Kafi Be Craft In Item Ra Nadarid')
                        end
                    else
                        TriggerClientEvent('esx:showNotification', src, 'Item Morod Nazar Peyda Nashod')
                    end
                else
                    TriggerClientEvent('esx:showNotification', src, 'Shoma Dastresi Be In Craft Nadarid')
                end
            else
                TriggerClientEvent('esx:showNotification', src, 'Craft Morod Nazar Peyda Nashod')
            end
            Crafts[uniqueId] = nil
        else
            TriggerClientEvent('esx:showNotification', src, 'Ha !?')
        end
    end
end)