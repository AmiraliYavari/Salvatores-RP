local peds = {}
local shopPeds = {}

Citizen.CreateThread(function()
    Wait(3000)
    for k, v in pairs(Shared.catcafe.PedList) do
        if v.clickable then
            exports.ox_target:addBoxZone({
                coords = vector3(v.coords.x, v.coords.y, v.coords.z - 0.3),
                size = vec3(0.7, 0.7, 1.0),
                rotation = 0,
                debug = false,
                options = {
                    {
                        name = "CatPat" .. k,
                        icon = "fas fa-paw",
                        label = "ناز کردن گربه",
                        onSelect = function()
                            TriggerEvent("jim-catcafe:CatPat")
                        end,
                        distance = 1.5
                    }
                }
            })
        end
    end
    CreatePeds()
end)

RegisterNetEvent('jim-catcafe:CatPat')
AddEventHandler('jim-catcafe:CatPat', function()
    local pid = PlayerPedId()
    loadAnimDict("creatures@cat@amb@world_cat_sleeping_ground@exit")
    loadAnimDict("creatures@cat@amb@world_cat_sleeping_ground@enter")
    for k, v in pairs(shopPeds) do
        pCoords = GetEntityCoords(PlayerPedId())
        ppCoords = GetEntityCoords(v)
        dist = #(pCoords - ppCoords)

        if dist < 2 then
            TaskTurnPedToFaceEntity(pid, v, 1200)
            Wait(1200)

            if ppCoords.z < 22 then
                TaskStartScenarioInPlace(pid, "CODE_HUMAN_MEDIC_TEND_TO_DEAD", 0, true)
            elseif ppCoords.z > 22 then
                TriggerEvent('animations:client:EmoteCommandStart', { "mechanic4" })
            end

            FreezeEntityPosition(pid, true)
            Wait(1000)

            TaskPlayAnim(v, "creatures@cat@amb@world_cat_sleeping_ground@exit", "exit", 1.0, 200.0, 0.3, 8, 0.2, 0, 0, 0)

            Wait(4000)
            RemoveAnimDict("creatures@cat@amb@world_cat_sleeping_ground@exit")
            FreezeEntityPosition(v, false)
            TaskTurnPedToFaceEntity(v, pid, 1000)
            Wait(1000)
            FreezeEntityPosition(v, true)
            Wait(1500)

            if math.random(1, 2) == 2 then
                loadAnimDict("creatures@cat@player_action@")
                TaskPlayAnim(v, "creatures@cat@player_action@", "action_a", 2.0, 200.0, 0.3, 8, 0.2, 0, 0, 0)
            else
            end

            Wait(4000)
            FreezeEntityPosition(pid, false)

            if ppCoords.z < 22 then
                TaskStartScenarioInPlace(pid, "CODE_HUMAN_MEDIC_TEND_TO_DEAD", 0, true)
                Wait(2800)
                ClearPedTasksImmediately(pid)
            else
                TriggerEvent('animations:client:EmoteCommandStart', { "c" })
            end

            Wait(3000)
            TaskPlayAnim(v, "creatures@cat@amb@world_cat_sleeping_ground@enter", "enter", 2.0, 200.0, 0.3, 2, 0.2, 0, 0, 0)
            SetEntityCoords(v, ppCoords.x, ppCoords.y, ppCoords.z - 0.23, 0, 0, 0, true)
            break
        end
    end
end)

function loadAnimDict(dict)
    while (not HasAnimDictLoaded(dict)) do
        RequestAnimDict(dict)
        Citizen.Wait(5)
    end
end

function CreatePeds()
    while true do
        Citizen.Wait(100)
        for k = 1, #Shared.catcafe.PedList, 1 do
            v = Shared.catcafe.PedList[k]
            local playerCoords = GetEntityCoords(PlayerPedId())
            local dist = #(playerCoords - v.coords)
            if dist < 40.0 and not peds[k] then
                local ped = nearPed("a_c_cat_01", v.coords, v.heading, "male", v.animDict, v.animName)
                peds[k] = { ped = ped }
            end
            if dist >= 40.0 and peds[k] then
                for i = 255, 0, -51 do
                    Citizen.Wait(50)
                    SetEntityAlpha(peds[k].ped, i, false)
                end
                DeletePed(peds[k].ped)
                peds[k] = nil
            end
        end
    end
end

function nearPed(model, coords, heading, gender, animDict, animName, scenario)
    RequestModel(GetHashKey(model))
    while not HasModelLoaded(GetHashKey(model)) do
        Citizen.Wait(1)
    end
    local x, y, z = table.unpack(coords)
    ped = CreatePed(5, GetHashKey(model), x, y, z - 1, heading, false, true)
    table.insert(shopPeds, ped)

    SetEntityAlpha(ped, 0, false)
    if v.frozen then FreezeEntityPosition(ped, true) end
    SetEntityInvincible(ped, true)
    SetBlockingOfNonTemporaryEvents(ped, true)
    if animDict and animName then
        loadAnimDict(animDict)
        TaskPlayAnim(ped, animDict, animName, 8.0, 0, -1, 1, 0, 0, 0)
    end
    if v.wander then
        TaskWanderStandard(ped, 10.0, 10.0)
    end
    SetEntityNoCollisionEntity(ped, PlayerPedId(), false)
    for i = 0, 255, 51 do
        Citizen.Wait(50)
        SetEntityAlpha(ped, i, false)
    end
    return ped
end
