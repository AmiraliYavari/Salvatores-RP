if GetConvarInt('ox_target:defaults', 1) ~= 1 then return end

local api = require 'client.api'
local GetEntityBoneIndexByName = GetEntityBoneIndexByName
local GetEntityBonePosition_2 = GetEntityBonePosition_2
local GetVehicleDoorLockStatus = GetVehicleDoorLockStatus

local bones = {
    [0] = 'dside_f',
    [1] = 'pside_f',
    [2] = 'dside_r',
    [3] = 'pside_r'
}

---@param vehicle number
---@param door number
local function toggleDoor(vehicle, door)
    if GetVehicleDoorLockStatus(vehicle) ~= 2 then
        if GetVehicleDoorAngleRatio(vehicle, door) > 0.0 then
            SetVehicleDoorShut(vehicle, door, false)
        else
            SetVehicleDoorOpen(vehicle, door, false, false)
        end
    end
end

---@param entity number
---@param coords vector3
---@param door number
---@param useOffset boolean?
---@return boolean?
local function canInteractWithDoor(entity, coords, door, useOffset)
    if not GetIsDoorValid(entity, door) or GetVehicleDoorLockStatus(entity) > 1 or IsVehicleDoorDamaged(entity, door) or cache.vehicle then return end

    if useOffset then return true end

    local boneName = bones[door]

    if not boneName then return false end

    local boneId = GetEntityBoneIndexByName(entity, 'door_' .. boneName)

    if boneId ~= -1 then
        return #(coords - GetEntityBonePosition_2(entity, boneId)) < 0.5 or
            #(coords - GetEntityBonePosition_2(entity, GetEntityBoneIndexByName(entity, 'seat_' .. boneName))) < 0.72
    end
end

local function onSelectDoor(data, door)
    local entity = data.entity

    if NetworkGetEntityOwner(entity) == cache.playerId then
        return toggleDoor(entity, door)
    end

    TriggerServerEvent('ox_target:toggleEntityDoor', VehToNet(entity), door)
end

RegisterNetEvent('ox_target:toggleEntityDoor', function(netId, door)
    local entity = NetToVeh(netId)
    toggleDoor(entity, door)
end)

api.addGlobalVehicle({
    {
        name = 'ox_target:driverF',
        icon = 'fa-solid fa-car-side',
        label = 'در جلو راننده',
        bones = { 'door_dside_f', 'seat_dside_f' },
        distance = 2,
        canInteract = function(entity, distance, coords, name)
            return canInteractWithDoor(entity, coords, 0)
        end,
        onSelect = function(data)
            onSelectDoor(data, 0)
        end
    },
    {
        name = 'ox_target:passengerF',
        icon = 'fa-solid fa-car-side',
        label = 'در جلو کمک راننده',
        bones = { 'door_pside_f', 'seat_pside_f' },
        distance = 2,
        canInteract = function(entity, distance, coords, name)
            return canInteractWithDoor(entity, coords, 1)
        end,
        onSelect = function(data)
            onSelectDoor(data, 1)
        end
    },
    {
        name = 'ox_target:driverR',
        icon = 'fa-solid fa-car-side',
        label = 'در عقب راننده',
        bones = { 'door_dside_r', 'seat_dside_r' },
        distance = 2,
        canInteract = function(entity, distance, coords)
            return canInteractWithDoor(entity, coords, 2)
        end,
        onSelect = function(data)
            onSelectDoor(data, 2)
        end
    },
    {
        name = 'ox_target:passengerR',
        icon = 'fa-solid fa-car-side',
        label = 'در عقب کمک راننده',
        bones = { 'door_pside_r', 'seat_pside_r' },
        distance = 2,
        canInteract = function(entity, distance, coords)
            return canInteractWithDoor(entity, coords, 3)
        end,
        onSelect = function(data)
            onSelectDoor(data, 3)
        end
    },
    {
        name = 'ox_target:bonnet',
        icon = 'fa-solid fa-car',
        label = 'باز کردن کاپوت',
        offset = vec3(0.5, 1, 0.5),
        distance = 2,
        canInteract = function(entity, distance, coords)
            return canInteractWithDoor(entity, coords, 4, true)
        end,
        onSelect = function(data)
            onSelectDoor(data, 4)
        end
    },
    {
        name = 'ox_target:trunk',
        icon = 'fa-solid fa-car-rear',
        label = 'باز کردن در صندوق',
        offset = vec3(0.5, 0, 0.5),
        distance = 2,
        canInteract = function(entity, distance, coords, name)
            return canInteractWithDoor(entity, coords, 5, true)
        end,
        onSelect = function(data)
            onSelectDoor(data, 5)
        end
    },
    -- {
    --     label = "رفتن در صندوق",
    --     icon = 'fa-solid fa-car',
    --     distance = 2,
    --     onSelect = function(data)
    --         local entity = data.entity
    --         TriggerEvent('opensandogh')
    --     end,

    -- },
    -- {
    --     label = "خارج شدن از صندوق",
    --     icon = 'fa-solid fa-car',
    --     distance = 2,
    --     onSelect = function(data)
    --         local entity = data.entity
    --         TriggerEvent('leavesandogh')
    --     end,
    -- },
})


api.addGlobalPlayer({
    -- {
    --     label = "نشان دادن کارت شناسایی",
    --     icon = 'fa-solid fa-id-card',
    --     distance = 1,
    --     canInteract = function(ped)
    --         return NetworkGetPlayerIndexFromPed(ped) ~= -1
    --     end,
    --     onSelect = function(data)
    --         local targetID = GetPlayerServerId(NetworkGetPlayerIndexFromPed(data.entity))
    --         TriggerServerEvent('SL_IDcard:OpenIdTarget', targetID)
    --     end,
    -- },
    {
        label = "بلند کردن",
        icon = 'fa-solid fa-people-carry-box',
        distance = 1,
        canInteract = function(ped)
            return NetworkGetPlayerIndexFromPed(ped) ~= -1
        end,
        onSelect = function(data)
            local entity = data.entity
            local targetID = GetPlayerServerId(NetworkGetPlayerIndexFromPed(entity))
            ExecuteCommand('carry ' .. targetID)
        end,
    },
})



local cachedData = {}

local cd = false
local function drinkWater()
    local timeStarted = GetGameTimer()
    ESX.Streaming.RequestModel(GetHashKey("prop_cs_shot_glass"))
    ESX.Game.SpawnObject("prop_cs_shot_glass", {
        GetEntityCoords(PlayerPedId())
    }, function(obj)
        AttachEntityToEntity(obj, PlayerPedId(), GetPedBoneIndex(PlayerPedId(), 18905), 0.12, 0.028, 0.018, -95.0, 20.0,
            -40.0, true, true, false, true, 1, true)
        while not HasAnimDictLoaded("mp_player_intdrink") do
            Citizen.Wait(0)
            RequestAnimDict("mp_player_intdrink")
        end
        cachedData["drinking"] = true
        Citizen.CreateThread(function()
            while GetGameTimer() - timeStarted < 10000 do
                Citizen.Wait(1000)
                if not IsEntityPlayingAnim(PlayerPedId(), "mp_player_intdrink", "loop_bottle", 3) then
                    TaskPlayAnim(PlayerPedId(), "mp_player_intdrink", "loop_bottle", 1.0, -1.0, 2000, 49, 0, 0, 0, 0)
                end
                TriggerEvent("esx_status:add", "thirst", 5000)
            end
            cachedData["drinking"] = false
            DetachEntity(obj, true, true)
            DeleteEntity(obj)
            ClearPedSecondaryTask(PlayerPedId())
        end)

        RemoveAnimDict("mp_player_intdrink")
        SetModelAsNoLongerNeeded(GetHashKey("prop_cs_shot_glass"))
    end)
end


Citizen.CreateThread(function()
    api.addModel({ -742198632 }, {
        {
            label = "آب خوردن",
            icon = 'fa-solid fa-glass-water',
            distance = 1,
            onSelect = function(entity)
                if not cd or cd < GetGameTimer() then
                    cd = GetGameTimer() + 10000
                    drinkWater()
                end
            end,
        },
    })
end)
