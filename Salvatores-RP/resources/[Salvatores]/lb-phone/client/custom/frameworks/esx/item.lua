if Config.Framework ~= "esx" then
    return
end

while not ESX do
    Wait(500)
    debugprint("Item: Waiting for ESX to load")
end

---@param itemName string
---@return boolean
function HasItem(itemName)
    if GetResourceState("ox_inventory") == "started" then
        return (exports.ox_inventory:Search("count", itemName) or 0) > 0
    elseif GetResourceState("qs-inventory") == "started" then
        return (exports["qs-inventory"]:Search(itemName) or 0) > 0
    end

    return exports["s_inventory"]:HasItem(itemName, 1)
end

RegisterNetEvent("esx:removeInventoryItem", function(item, count)
    if not Config.Item.Require or Config.Item.Unique or item ~= Config.Item.Name or count > 0 then
        return
    end
    Wait(500)
    if not HasPhoneItem() then
        OnDeath()
    end
end)
