Core = nil
nuiLoaded = false
AccessInv = false
OpenInventory = false
openTrunkVehicle = false
robstatus = false
PedScreen = true

currentDrop = nil
currentVehiclePlate = nil
curvehicle = nil
givecount = nil
InGlovebox = nil

ClientInventory = {}
ClientGround = {}
VehicleInventory = {}
VehicleGlovebox = {}
ClothingInventory = {}
HotbarItems = {}

RegisterNUICallback("onlinecheck", function()
  AccessInv = true
end)

RegisterNUICallback("offlinecheck", function()
  TriggerEvent("codem-inventory:client:closeInventory")
  AccessInv = false
end)

RegisterNUICallback("LoadedNUI", function(_, cb)
  nuiLoaded = true
  cb("ok")
end)

function NuiMessage(action, payload)
  while not nuiLoaded do
    Wait(0)
  end

  SendNUIMessage({
    action = action,
    payload = payload
  })
end

CreateThread(function()
  while Core == nil do
    Wait(0)
  end

  while not nuiLoaded do
    if NetworkIsSessionStarted() then
      SendNUIMessage({ action = "CHECK_NUI" })
    end
    Wait(2000)
  end
end)

RegisterNUICallback("DisablePedScreen", function(_, cb)
  PedScreen = false
  Remove2d()
  cb("ok")
end)

RegisterNUICallback("EnablePedScreen", function(_, cb)
  PedScreen = true
  if OpenInventory then
    CreatePedScreen(true)
  end
  cb("ok")
end)

RegisterNetEvent("codem-inventory:loadclothingdata", function(data)
  ClothingInventory = data
end)

RegisterNetEvent("codem-inventory:client:setkey", function(count)
  givecount = count
end)

RegisterNetEvent("codem-inventory:client:loadClientInventory", function(data)
  ClientInventory = data or {}
end)

RegisterNetEvent("codem-inventory:client:clearinventory", function()
  local newInventory = {}
  for k, item in pairs(ClientInventory) do
    if Config.NotDeleteItemWhenPlayerDie[item.name] then
      newInventory[k] = item
    end
  end
  ClientInventory = newInventory
  TriggerEvent("codem-inventory:client:RemoveWeaponObject")
  NuiMessage("UPDATE_INVENTORY", ClientInventory)
end)

CreateThread(function()
  while Core == nil and not nuiLoaded do
    Wait(0)
  end

  NuiMessage("CONFIG_SETTINGS", {
    playerweight = Config.MaxWeight,
    maxslot = Config.MaxSlots,
    groundslot = Config.GroundSlots,
    configclothing = Config.ItemClothingSystem,
    cashitem = Config.CashItem,
    serverlogo = Config.ServerLogo,
    context = Config.ContextMenuData,
    adjust = Config.AdjustmentsData,
    category = Config.Category,
    configcraft = Config.CraftSystem,
    configcraftitem = Config.CraftItems
  })

  NuiMessage("SET_LOCALES", Locales[Config.Language].frontend)
end)

function ToggleHotbar(open)
  local hotbar = {}
  for i = 1, 5 do
    hotbar[i] = ClientInventory[tostring(i)] or {}
  end
  HotbarItems = hotbar
  NuiMessage("TOGGLE_HOTBAR", { open = open, items = HotbarItems })
end

RegisterNUICallback("SortItem", function()
  TriggerServerEvent("codem-inventory:server:sortItems")
end)

RegisterNUICallback("SortItemStash", function(data, cb)
  TriggerServerEvent("codem-inventory:server:sortItemsStash", data)
  cb("ok")
end)

RegisterNetEvent("codem-inventory:client:sortItems", function(sortedItems)
  if sortedItems then
    ClientInventory = sortedItems
    if OpenInventory then
      NuiMessage("UPDATE_INVENTORY", ClientInventory)
    end
  end
end)

RegisterNetEvent("codem-inventory:client:loadAllGround", function(data)
  ClientGround = data
end)

RegisterNetEvent("codem-inventory:client:loadAllVehicleInventory", function(data)
  VehicleInventory = data
end)

RegisterNetEvent("codem-inventory:client:loadAllVehicleGlovebox", function(data)
  VehicleGlovebox = data
end)

RegisterNUICallback("swapClothingToMainInventory", function(data)
  if data then
    local model = GetEntityModel(PlayerPedId())
    local gender = (model == 1885233650) and "man" or "woman"
    TriggerServerEvent("codem-inventory:server:swaprClothingToMainInventory", data, gender)
  end
end)

RegisterNUICallback("swapMainInventoryToClothingInventory", function(data)
  if data then
    TriggerServerEvent("codem-inventory:server:swapInventoryToClothing", data)
  end
end)

RegisterNUICallback("SwapMainInventory", function(data, cb)
  TriggerServerEvent("codem-inventory:server:checkPlayerItemForSwap", data)
  cb("ok")
end)

RegisterNUICallback("SwapMainInventoryTargetItem", function(data, cb)
  TriggerServerEvent("codem-inventory:server:checkPlayerItemForSwapTargetItem", data)
  cb("ok")
end)

RegisterNUICallback("swapMainInventoryToGround", function(data, cb)
  TriggerServerEvent("codem-inventory:SwapInventoryToGround", data, currentDrop)
  cb("ok")
end)

RegisterNUICallback("swapMainInventoryToStash", function(data, cb)
  TriggerServerEvent("codem-inventory:SwapInventoryToStash", data)
  cb("ok")
end)

RegisterNUICallback("swapMainStashToStash", function(data, cb)
  TriggerServerEvent("codem-inventory:swapStashToStash", data)
  cb("ok")
end)

RegisterNUICallback("swapStashToMainInventory", function(data, cb)
  TriggerServerEvent("codem-inventory:swapStashToInventory", data)
  cb("ok")
end)

RegisterNUICallback("swapMainInventoryToVehicleTrunk", function(data, cb)
  TriggerServerEvent("codem-inventory:SwapInventoryToVehicleTrunk", data, givecount)
  cb("ok")
end)

RegisterNUICallback("swapMainInventoryToVehicleGlovebox", function(data, cb)
  TriggerServerEvent("codem-inventory:SwapInventoryToVehicleGlovebox", data, givecount)
  cb("ok")
end)

RegisterNUICallback("swapVehicleTrunkToMainInventory", function(data, cb)
  TriggerServerEvent("codem-inventory:swapVehicleTrunkToInventory", data)
  cb("ok")
end)

RegisterNUICallback("swapVehicleGloveboxToMainInventory", function(data, cb)
  TriggerServerEvent("codem-inventory:swapVehicleGloveboxToInventory", data)
  cb("ok")
end)

RegisterNUICallback("swapShopToMainInventory", function(data, cb)
  TriggerServerEvent("codem-inventory:swapShopToInventory", data, jobData)
  cb("ok")
end)

RegisterNUICallback("swapMainInventoryToBackpack", function(data, cb)
  TriggerServerEvent("codem-inventory:SwapInventoryToBackPack", data)
  cb("ok")
end)

RegisterNUICallback("SplitItem", function(data, cb)
  TriggerServerEvent("codem-inventory:server:splitItem", data)
  cb("ok")
end)

RegisterNUICallback("swapRobPlayerToMainInventory", function(data, cb)
  TriggerServerEvent("codem-inventory:server:swaprobplayertomaininventory", data)
  cb("ok")
end)

RegisterNUICallback("swapMainInventoryToRobPlayer", function(data, cb)
  TriggerServerEvent("codem-inventory:server:swapmaininventorytorobplayer", data)
  cb("ok")
end)

RegisterNetEvent("codem-inventory:refreshrobplayerinventory", function(data)
  NuiMessage("UPDATE_ROB_PLAYER_INVENTORY", data)
end)

RegisterNUICallback("ChangePlayerRobStatus", function(data, cb)
  TriggerServerEvent("codem-inventory:server:ChangePlayerRobStatus", data)
  cb("ok")
end)

RegisterNetEvent("codem-inventory:updateClothingInventory", function(data)
  ClothingInventory = data
  NuiMessage("UPDATE_CLOTHING_INVENTORY", data)
end)

RegisterNetEvent("codem-inventory:loadClothingInventory", function()
  NuiMessage("UPDATE_CLOTHING_INVENTORY", ClothingInventory)
end)

RegisterNUICallback("TakeOffClothes", function(data, cb)
  local gender = (GetEntityModel(PlayerPedId()) == 1885233650) and "man" or "woman"
  TriggerServerEvent("codem-inventory:server:TakeOffClothes", data, gender)
  cb("ok")
end)

RegisterNUICallback("SplitItemStash", function(data, cb)
  TriggerServerEvent("codem-inventory:server:splitItemStash", data)
  cb("ok")
end)

RegisterNUICallback("SplitItemGloveBox", function(data, cb)
  TriggerServerEvent("codem-inventory:server:splitItemGloveBox", data)
  cb("ok")
end)

RegisterNUICallback("SplitItemTrunk", function(data, cb)
  TriggerServerEvent("codem-inventory:server:splitItemTrunk", data)
  cb("ok")
end)

RegisterNetEvent("codem-inventory:refreshiteminfo", function(slot, info)
  slot = tostring(slot)
  local item = ClientInventory[slot]
  if item then
    item.info = info
    if OpenInventory then
      NuiMessage("UPDATE_INVENTORY", ClientInventory)
    end
  end
end)

RegisterNetEvent("codem-inventory:splitItemGloveboxClient", function(plate, slotFrom, amount, slotTo, item)
  slotFrom = tostring(slotFrom)
  slotTo = tostring(slotTo)
  local glovebox = VehicleGlovebox[plate]
  if glovebox then
    glovebox.glovebox[slotFrom].amount = tonumber(amount)
    glovebox.glovebox[slotTo] = item
    glovebox.glovebox[slotTo].slot = slotTo
    if InGlovebox == plate and OpenInventory then
      NuiMessage("UPDATE_GLOVEBOX_INVENTORY", glovebox)
    end
  end
end)

RegisterNetEvent("codem-inventory:splitItemTrunkClient", function(plate, slotFrom, amount, slotTo, item)
  slotFrom = tostring(slotFrom)
  slotTo = tostring(slotTo)
  local trunk = VehicleInventory[plate]
  if trunk then
    trunk.trunk[slotFrom].amount = tonumber(amount)
    trunk.trunk[slotTo] = item
    trunk.trunk[slotTo].slot = slotTo
    if currentVehiclePlate == plate and OpenInventory then
      NuiMessage("UPDATE_VEHICLE_INVENTORY", trunk)
    end
  end
end)

RegisterNetEvent("codem-inventory:client:setitemamount", function(slot, amount)
  slot = tostring(slot)
  amount = tonumber(amount)
  local item = ClientInventory[slot]
  if item then
    item.amount = amount
    if OpenInventory then
      NuiMessage("UPDATE_INVENTORY", ClientInventory)
    end
  end
end)

RegisterNetEvent("codem-inventory:refreshItemsDurability", function(slot, newItem)
  slot = tostring(slot)
  local item = ClientInventory[slot]
  if item and item.name == newItem.name then
    item.info = newItem.info
    if OpenInventory then
      NuiMessage("UPDATE_INVENTORY", ClientInventory)
    end
  end
end)

RegisterNUICallback("GetClosestPlayers", function(_, cb)
  local players = GetClosestPlayers()
  local result = TriggerCallback("codem-inventory:GetClosestPlayers", players)
  cb(result)
end)

RegisterNetEvent("codem-inventory:client:splitItem", function(slotFrom, itemFrom, slotTo, itemTo)
  slotFrom = tostring(slotFrom)
  slotTo = tostring(slotTo)
  if ClientInventory[slotTo] then
    ClientInventory[slotFrom] = itemFrom
    ClientInventory[slotTo] = itemTo
    NuiMessage("UPDATE_INVENTORY", ClientInventory)
  end
end)

RegisterNUICallback("GiveItemToPlayer", function(data, cb)
  TriggerServerEvent("codem-inventory:server:giveItemToPlayerNearby", data)
  cb("ok")
end)

RegisterNetEvent("codem-inventory:client:setitemmetadata", function(slot, info)
  slot = tostring(slot)
  local item = ClientInventory[slot]
  if item and item.info then
    item.info = info
    if OpenInventory then
      NuiMessage("UPDATE_INVENTORY", ClientInventory)
    end
  end
end)

RegisterNetEvent("codem-inventory:client:openVehicleTrunk", function(data)
  NuiMessage("LOAD_VEHICLE_INVENTORY", data)
end)

RegisterNetEvent("codem-inventory:client:openVehicleGlovebox", function(data)
  NuiMessage("LOAD_VEHICLE_GLOVEBOX", data)
end)

RegisterNUICallback("swapGroundToMainInventory", function(data, cb)
  if not currentDrop then return end
  TriggerServerEvent("codem-inventory:SwapGroundToInventory", data, currentDrop)
  cb("ok")
end)

RegisterNUICallback("removeAttachment", function(data, cb)
  TriggerServerEvent("weapons:server:RemoveAttachment", data)
  cb("ok")
end)

RegisterNUICallback("swapBackpackToIventory", function(data, cb)
  TriggerServerEvent("codem-inventory:SwapBackPackToInventory", data)
  cb("ok")
end)

RegisterNetEvent("codem-inventory:client:removeitemtoclientInventory", function(slot, amount)
  slot = tostring(slot)
  local item = ClientInventory[slot]
  if not item then
    TriggerEvent("codem-inventory:client:notification", Locales[Config.Language].notification.ITEMNOTFOUND)
    return
  end

  amount = tonumber(amount)
  local currentAmount = tonumber(item.amount)

  if amount >= currentAmount then
    if currentWeapon == item.name then
      TriggerEvent("codem-inventory:client:RemoveWeaponObject")
      currentWeapon = nil
    end
    if item.type == "bag" then
      NuiMessage("REMOVE_BACKPACK")
    end
    if item.name ~= "cash" then
      NuiMessage("SHOW_BOTTOM_MENU", {
        value = "itemremoved",
        image = item.image,
        amount = amount,
        text = Locales[Config.Language].notification.ITEMREMOVED
      })
    end
    ClientInventory[slot] = nil
  else
    item.amount = currentAmount - amount
    if item.name ~= "cash" then
      NuiMessage("SHOW_BOTTOM_MENU", {
        value = "itemremoved",
        image = item.image,
        amount = amount,
        text = Locales[Config.Language].notification.ITEMREMOVED
      })
    end
  end

  NuiMessage("UPDATE_INVENTORY", ClientInventory)
end)

RegisterNetEvent("codem-inventory:client:setitembyslot", function(slot2, item)
  slot = tostring(slot2)
  if ClientInventory[slot] then
    ClientInventory[slot] = item
    if ClientWeaponData and tostring(ClientWeaponData.slot) == slot2 then
      ClientWeaponData = item
    end
  end
end)

RegisterNetEvent("codem-inventory:client:ChangeSwapItem", function(slotFrom, slotTo)
  slotFrom = tostring(slotFrom)
  slotTo = tostring(slotTo)
  if ClientInventory[slotFrom] then
    if ClientWeaponData and ClientWeaponData.name == ClientInventory[slotFrom].name then
      TriggerEvent("codem-inventory:client:RemoveWeaponObject")
      ClientWeaponData, currentWeapon = nil, nil
    end
    ClientInventory[slotTo] = ClientInventory[slotFrom]
    ClientInventory[slotTo].slot = slotTo
    ClientInventory[slotFrom] = nil
    NuiMessage("UPDATE_INVENTORY", ClientInventory)
  end
end)

RegisterNetEvent("codem-inventory:client:ChangeSwapItemTargetItem", function(slotA, slotB)
  slotA, slotB = tostring(slotA), tostring(slotB)
  local itemA, itemB = ClientInventory[slotA], ClientInventory[slotB]
  if itemA and itemB then
    if ClientWeaponData then
      if ClientWeaponData.name == itemA.name or ClientWeaponData.name == itemB.name then
        TriggerEvent("codem-inventory:client:RemoveWeaponObject")
        ClientWeaponData, currentWeapon = nil, nil
      end
    end
    ClientInventory[slotA], ClientInventory[slotB] = itemB, itemA
    ClientInventory[slotA].slot = slotA
    ClientInventory[slotB].slot = slotB
    NuiMessage("UPDATE_INVENTORY", ClientInventory)
  end
end)

RegisterNetEvent("codem-inventory:client:ChangeSwapItemSimilarItem", function(slotFrom, slotTo)
  slotFrom, slotTo = tostring(slotFrom), tostring(slotTo)
  local itemFrom, itemTo = ClientInventory[slotFrom], ClientInventory[slotTo]
  if itemFrom and itemTo then
    itemTo.amount = itemTo.amount + itemFrom.amount
    ClientInventory[slotFrom] = nil
    NuiMessage("UPDATE_INVENTORY", ClientInventory)
  end
end)

RegisterNetEvent("codem-inventory:client:newVehiclePlateInsert", function(plate, maxweight, slot)
  VehicleInventory[plate] = {
    plate = plate,
    glovebox = {},
    trunk = {},
    maxweight = maxweight,
    slot = slot
  }
end)

RegisterNetEvent("codem-inventory:client:newVehicleGloveboxPlateInsert", function(plate, maxweight, slot)
  VehicleGlovebox[plate] = {
    plate = plate,
    glovebox = {},
    trunk = {},
    maxweight = maxweight,
    slot = slot
  }
end)

RegisterNetEvent("codem-inventory:client:updateVehiclePlate", function(plate, slot, item)
  slot = tostring(slot)
  if VehicleGlovebox[plate] then
    VehicleGlovebox[plate].glovebox[slot] = item
    if InGlovebox == plate and OpenInventory then
      NuiMessage("UPDATE_GLOVEBOX_INVENTORY", VehicleGlovebox[plate])
    end
  end
end)

RegisterNetEvent("codem-inventory:client:updateVehicleTrunkItem", function(plate, slot, item)
  slot = tostring(slot)
  if VehicleInventory[plate] then
    VehicleInventory[plate].trunk[slot] = item
    if currentVehiclePlate == plate and OpenInventory then
      NuiMessage("UPDATE_VEHICLE_INVENTORY", VehicleInventory[plate])
    end
  end
end)

RegisterNetEvent("codem-inventory:client:updateVehicleGloveBoxItem", function(plate, slot, item)
  slot = tostring(slot)
  if VehicleGlovebox[plate] then
    VehicleGlovebox[plate].glovebox[slot] = item
    InGlovebox = customToLower2(InGlovebox)
    if InGlovebox == plate and OpenInventory then
      NuiMessage("UPDATE_GLOVEBOX_INVENTORY", VehicleGlovebox[plate])
    end
  end
end)

RegisterNetEvent("codem-inventory:client:RemoveVehicleTrunkItem", function(plate, slot)
  slot = tostring(slot)
  if VehicleInventory[plate] and VehicleInventory[plate].trunk[slot] then
    VehicleInventory[plate].trunk[slot] = nil
    if currentVehiclePlate == plate and OpenInventory then
      NuiMessage("UPDATE_VEHICLE_INVENTORY", VehicleInventory[plate])
    end
  end
end)

RegisterNetEvent("codem-inventory:client:RemoveVehicleGloveboxItem", function(plate, slot)
  slot = tostring(slot)
  Wait(math.random(50, 100))
  if VehicleGlovebox[plate] and VehicleGlovebox[plate].glovebox[slot] then
    VehicleGlovebox[plate].glovebox[slot] = nil
    InGlovebox = customToLower2(InGlovebox)
    if InGlovebox == plate and OpenInventory then
      NuiMessage("UPDATE_GLOVEBOX_INVENTORY", VehicleGlovebox[plate])
    end
  end
end)

customToLower2 = function(str)
  if str == nil then return end
  str = str:gsub("\196\176", "i"):gsub("I", "i")
  return str:lower()
end

RegisterNetEvent("codem-inventory:updateitemamount", function(itemId, amount, delta)
  itemId = tostring(itemId)
  if ClientInventory[itemId] then
    ClientInventory[itemId].amount = amount

    NuiMessage("SHOW_BOTTOM_MENU", {
      value = "itemadded",
      image = ClientInventory[itemId].image,
      amount = delta,
      text = Locales[Config.Language].notification.ITEMADDED
    })

    if OpenInventory then
      NuiMessage("UPDATE_INVENTORY", ClientInventory)
    end
  end
end)

RegisterNetEvent("codem-inventory:client:additem", function(itemId, itemData)
  itemId = tostring(itemId)
  ClientInventory[itemId] = itemData

  NuiMessage("UPDATE_INVENTORY", ClientInventory)
  NuiMessage("SHOW_BOTTOM_MENU", {
    value = "itemadded",
    image = itemData.image,
    amount = itemData.amount,
    text = Locales[Config.Language].notification.ITEMADDED
  })
end)

RegisterNetEvent("codem-inventory:client:openstash", function(inventory)
  NuiMessage("LOAD_INVENTORY", ClientInventory)
  SetNuiFocus(true, true)
  OpenInventory = true

  if PedScreen then CreatePedScreen() end

  NuiMessage("OPEN_STASH", { inventory = inventory })
end)

RegisterNetEvent("codem-inventory:client:OpenPlayerInventory", function(inventory, playerId, playerName)
  NuiMessage("LOAD_INVENTORY", ClientInventory)
  SetNuiFocus(true, true)
  OpenInventory = true

  if PedScreen then CreatePedScreen() end

  NuiMessage("OPEN_PLAYER_INVENTORY", {
    inventory = inventory,
    playerid = playerId,
    playername = playerName
  })
end)

RegisterNetEvent("codem-inventory:client:openplayerinventory", function(playerId)
  TriggerServerEvent("codem-inventory:server:openplayerinventory", playerId)
end)

RegisterNUICallback("tintItem", function(itemId, cb)
  TriggerServerEvent("codem-inventory:server:removeTint", itemId)
  cb("ok")
end)

RegisterNetEvent("codem-inventory:UpdateStashItems", function(stashId, inventory)
  if OpenInventory then
    NuiMessage("UPDATE_STASH", {
      stashid = stashId,
      inventory = inventory
    })
  end
end)

RegisterNetEvent("codem-inventory:client:notification", function(data)
  if OpenInventory then
    NuiMessage("NOTIFICATION", data)
  else
    Config.Notification(data, "error", false)
  end
end)

RegisterNUICallback("craftnotification", function(data)
  if OpenInventory then
    NuiMessage("NOTIFICATION", data)
  else
    Config.Notification(data, "error", false)
  end
end)

RegisterNetEvent("codem-inventory:useBackpackItem", function(backpackData)
  TriggerServerEvent("codem-inventory:openbackpack", backpackData)
end)

RegisterNetEvent("codem-inventory:GetBackPackItem", function(backpackData)
  NuiMessage("OPEN_BACKPACK", backpackData)
end)

RegisterNetEvent("codem-inventory:client:loadbackpackinventory", function(inventory)
  if inventory then
    NuiMessage("LOAD_BACKPACK", inventory)
  end
end)

RegisterNUICallback("CraftItem", function(itemData, cb)
  local result = TriggerCallback("codem-inventory:CraftItem", itemData)
  cb(result)
end)

RegisterNUICallback("FinishCraftItem", function(itemData)
  TriggerServerEvent("codem-inventory:server:FinishCraftItem", itemData)
end)
