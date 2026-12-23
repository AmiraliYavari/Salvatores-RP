local attachedWeapons = {}
local hotbarInventory = {}
local loadped = false
if not Config.SlingWeapon then
    return
end
function Check()
    while loadped do
        local playerPed = PlayerPedId()
        local hasAttached = false
        if ClientInventory then
            hotbarInventory = {
                ClientInventory["1"],
                ClientInventory["2"],
                ClientInventory["3"],
                ClientInventory["4"],
                ClientInventory["5"]
            }
            for _, item in pairs(hotbarInventory) do
                if item and item.type == "weapon" then
                    local weaponConfig = Config.WeaponSling.compatable_weapon_hashes[item.name]
                    if weaponConfig then
                        for _, attached in pairs(attachedWeapons) do
                            if attached then
                                hasAttached = true
                            end
                        end
                        if not hasAttached then
                            local model = weaponConfig.model
                            local hash = weaponConfig.hash
                            local pos = weaponConfig.pos
                            print(model, hash, pos)
                            if not attachedWeapons[hash] then
                                local currentWeapon = GetSelectedPedWeapon(playerPed)
                                if currentWeapon ~= hash then
                                    AttachWeapon(model, hash,
                                        Config.WeaponSling.Positions[pos].bone,
                                        Config.WeaponSling.Positions[pos].x,
                                        Config.WeaponSling.Positions[pos].y,
                                        Config.WeaponSling.Positions[pos].z,
                                        Config.WeaponSling.Positions[pos].x_rotation,
                                        Config.WeaponSling.Positions[pos].y_rotation,
                                        Config.WeaponSling.Positions[pos].z_rotation
                                    )
                                end
                            end
                        end
                    end
                end
            end
            for hash, attached in pairs(attachedWeapons) do
                local currentWeapon = GetSelectedPedWeapon(playerPed)
                if currentWeapon == attached.hash or not inHotbar(attached.hash) then
                    local entity = NetworkGetEntityFromNetworkId(attached.netId)
                    if DoesEntityExist(entity) then
                        DeleteEntity(entity)
                    end
                    attachedWeapons[hash] = nil
                end
            end
        end
        Citizen.Wait(0)
    end
end

function inHotbar(weaponHash)
    for _, item in pairs(hotbarInventory) do
        if item and item.type == "weapon" then
            local weaponConfig = Config.WeaponSling.compatable_weapon_hashes[item.name]
            if weaponConfig and GetHashKey(item.name) == weaponHash then
                return true
            end
        end
    end
    return false
end

function AttachWeapon(model, hash, bone, x, y, z, xRot, yRot, zRot)
    local playerPed = PlayerPedId()
    local boneIndex = GetPedBoneIndex(playerPed, bone)
    local coords = GetEntityCoords(ped)
    local weaponModel = GetWeapontypeModel(hash)
    if not IsModelValid(weaponModel) then return end
    RequestModel(weaponModel)
    while not HasModelLoaded(weaponModel) do Wait(0) end
    local handle = CreateWeaponObject(hash, 0, coords.x, coords.y, coords.z, true, 1.0, 0)
    while not DoesEntityExist(handle) do Wait(0) end
    NetworkRegisterEntityAsNetworked(handle)
    local netId = NetworkGetNetworkIdFromEntity(handle)
    SetNetworkIdExistsOnAllMachines(netId, true)
    SetNetworkIdCanMigrate(netId, true)
    NetworkRequestControlOfEntity(handle)
    local timeout = 0
    while not NetworkHasControlOfEntity(handle) and timeout < 1000 do
        Wait(0)
        timeout = timeout + 1
    end
    AttachEntityToEntity(handle, playerPed, boneIndex, x, y, z, xRot, yRot, zRot, true, true, false, true, 1, true)
    SetEntityAsMissionEntity(handle, true, true)
    attachedWeapons[hash] = {
        hash = hash,
        handle = handle,
        netId = netId
    }
end

AddEventHandler('Salvatores:clotheLoaded', function()
    loadped = true
    Check()
end)

RegisterNetEvent('esx:onPlayerLogout', function()
    for hash, attached in pairs(attachedWeapons) do
        local entity = NetworkGetEntityFromNetworkId(attached.netId)
        if DoesEntityExist(entity) then
            DeleteEntity(entity)
        end
        attachedWeapons[hash] = nil
    end
end)

AddEventHandler("onResourceStop", function(resourceName)
    if GetCurrentResourceName() == resourceName then
        for hash, attached in pairs(attachedWeapons) do
            local entity = NetworkGetEntityFromNetworkId(attached.netId)
            if DoesEntityExist(entity) then
                DeleteEntity(entity)
            end
            attachedWeapons[hash] = nil
        end
        for _, groundItem in pairs(ClientGround) do
            if groundItem.inventory then
                for _, invItem in pairs(groundItem.inventory) do
                    if invItem.object then
                        DeleteObject(invItem.object)
                    end
                end
            end
        end
    end
end)
