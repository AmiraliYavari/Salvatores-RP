local usingItem = false
local blackListLocation = {}

local function BlackListCoords()
    local coords = GetEntityCoords(PlayerPedId())
    local canUse = true
    for k, v in pairs(blackListLocation) do
        if ESX.GetDistance(coords, v.xyz) <= v.w then
            canUse = false
            break
        end
    end
    return canUse
end

RegisterNetEvent('medic:useItem', function(name)
    if usingItem then return end
    usingItem = true
    local lib, anim = 'anim@heists@narcotics@funding@gang_idle', 'gang_chatting_idle01'
    local playerPed = PlayerPedId()
    exports['essentialmode']:disableallControl(true)
    ESX.Streaming.RequestAnimDict(lib, function()
        TaskPlayAnim(playerPed, lib, anim, 8.0, -8.0, -1, 0, 0, false, false, false)
        Citizen.Wait(500)
        Citizen.CreateThread(function()
            while IsEntityPlayingAnim(playerPed, lib, anim, 3) do
                Citizen.Wait(0)
                DisableAllControlActions(0)
            end
        end)
    end)
    if name == 'gelophen' then
        TriggerEvent("mythic_progbar:client:progress", {
            name = "pp",
            duration = 10000,
            label = "",
            useWhileDead = false,
            canCancel = false,
            controlDisables = {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            },
        }, function(status)
        end)
        Citizen.Wait(10000)
        exports['essentialmode']:disableallControl(false)
        Citizen.CreateThread(function()
            TriggerEvent('noRecoil', false)
            SetTimeout(2 * 60 * 1000, function()
                 TriggerEvent('noRecoil', true)
            end)
        end)
    elseif name == 'acetaminophen' then
        TriggerEvent("mythic_progbar:client:progress", {
            name = "pp",
            duration = 10000,
            label = "",
            useWhileDead = false,
            canCancel = false,
            controlDisables = {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            },
        }, function(status)
        end)
        Citizen.Wait(10000)
        exports['essentialmode']:disableallControl(false)
        Citizen.CreateThread(function()
            local lastheal = nil
            local addHeal = 50
            while addHeal > 0 and GetEntityHealth(PlayerPedId()) < GetEntityMaxHealth(PlayerPedId()) do
                if lastheal and lastheal ~= GetEntityHealth(PlayerPedId()) then
                    break
                end
                addHeal = addHeal - 1
                ESX.SetEntityHealth(PlayerPedId(), GetEntityHealth(PlayerPedId()) + 1)
                lastheal = GetEntityHealth(PlayerPedId())
                Citizen.Wait(1000)
            end
        end)
    elseif name == 'erythropoietin' then
        TriggerEvent("mythic_progbar:client:progress", {
            name = "pp",
            duration = 10000,
            label = "",
            useWhileDead = false,
            canCancel = true,
            controlDisables = {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            },
        }, function(status)
        end)
        Citizen.Wait(10000)
        exports['essentialmode']:disableallControl(false)
        Citizen.CreateThread(function()
            local lastheal = nil
            local addHeal = 100
            while addHeal > 0 and GetEntityHealth(PlayerPedId()) < GetEntityMaxHealth(PlayerPedId()) do
                if lastheal and lastheal < GetEntityHealth(PlayerPedId()) then
                    break
                end
                addHeal = addHeal - 1
                ESX.SetEntityHealth(PlayerPedId(), GetEntityHealth(PlayerPedId()) + 1)
                lastheal = GetEntityHealth(PlayerPedId())
                Citizen.Wait(2000)
            end
        end)
    elseif name == 'epinephrine' then
        TriggerEvent("mythic_progbar:client:progress", {
            name = "pp",
            duration = 60000,
            label = "",
            useWhileDead = false,
            canCancel = false,
            controlDisables = {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            },
        }, function(status)
        end)
        Citizen.Wait(60000)
        exports['essentialmode']:disableallControl(false)
        if not ESX.GetPlayerData().IsDead and not IsPedInAnyVehicle(PlayerPedId(), true) then
            AdrenalineStart()
        end
    end
    usingItem = false
end)

local use = false
function AdrenalineStart()
    TriggerEvent('medic:revive', false)
    lib.progressCircle({
        duration = 4000,
        position = 'middle',
        useWhileDead = false,
        canCancel = false,
        allowRagdoll = true,
        allowFalling = true,
        disable = {
            car = true,
            move = true,
            combat = true,
        },
    })
    use = true
    SetTimeout(5 * 60 * 1000, function()
        use = false
    end)
end

local function AdrenalineUse()
    if use then
        Wait(200)
        SetPedToRagdoll(PlayerPedId(), 10000, 10000, 0, 0, 0, 0)
    end
end

AddEventHandler('KeyDown:lshift', AdrenalineUse)
AddEventHandler('KeyDown:space', AdrenalineUse)
AddEventHandler('KeyDown:mouse_left', AdrenalineUse)