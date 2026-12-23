local function playSound(veh, sound)
    PlaySoundFromEntity(GetSoundId(), sound, veh, 0, 0, 0)
    Wait(400)
end


local function dropAnchor(veh)
    SetBoatAnchor(veh, 1)
    SetBoatFrozenWhenAnchored(veh, 1)
end

local function removeAnchor(veh)
    SetBoatAnchor(veh, 0)
    SetBoatFrozenWhenAnchored(veh, 0)
end

local function anchorOn(veh)
    playSound(veh, ConfigAnchor.Anchor.Audio.AnchorOn)
    dropAnchor(veh)
    ESX.ShowNotification('Langar Fa`al Shod!')
end

local function anchorOff(veh)
    playSound(veh, ConfigAnchor.Anchor.Audio.AnchorOff)
    removeAnchor(veh)
    ESX.ShowNotification('Langar Bardashte Shod!')
end

local function tooFast()
    if ConfigAnchor.Anchor.TooFast.Enabled then
        ESX.ShowNotification('Speed Vehicle Ziyad Ast!')
        return
    end
end

function IsVehicleAllowed(veh)
    if IsThisModelABoat(veh) then
        return true
    end
    for _, allowedVeh in ipairs(ConfigAnchor.Anchor.AllowedVehicles) do
        if veh == GetHashKey(allowedVeh) then
            return true
        end
    end
    return false
end

local function handleAnchorCmd()
    local ped = PlayerPedId()
    local veh = GetVehiclePedIsIn(ped, false)
    if veh == 0 then return end

    local model = GetEntityModel(veh)
    local boat = IsThisModelABoat(model)
    local mph = GetEntitySpeed(veh) * 3.6
    local inWater = IsEntityInWater(veh)
    local driver = GetPedInVehicleSeat(veh, -1)

    if not boat or not IsVehicleAllowed(model) then return end
    if not inWater then return end
    if driver ~= ped then return end
    if mph > ConfigAnchor.Anchor.TooFast.MaxSpeed then return tooFast() end

    if IsBoatAnchoredAndFrozen(veh, 1) then
        anchorOff(veh)
    else
        anchorOn(veh)
    end
end

local spam = true

AddEventHandler('onKeyDown', function(key)
    if key == 'g' then
        if spam then
            spam = false
            handleAnchorCmd()

            SetTimeout(5000, function()
                spam = true
            end)
        end
    end
end)
