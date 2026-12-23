ESX = nil

local PermissionLabels = {
	[1] = "Helper",
	[2] = "Senior Helper",
	[3] = "Head Helper",
	[4] = "Supporter",
	[5] = "Senior Supporter",
	[6] = "Head Supporter",
	[7] = "Admin",
	[8] = "Senior Admin",
	[9] = "Head Admin",
	[10] = "Server Director",
	[11] = "Executive",
	[12] = "Moderator",
	[13] = "Supervisor",
	[14] = "Content Manger",
	[15] = "Administrator",
	[16] = "Manager",
	[17] = "Game Master",
}

local currentAdminPlayers = {}
local visibleAdmins = {}

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)

RegisterNetEvent('s_Admin:Tag:set_admins')
AddEventHandler('s_Admin:Tag:set_admins', function(admins)
    currentAdminPlayers = admins
    for id, admin in pairs(visibleAdmins) do
        if admins[id] == nil then
            visibleAdmins[id] = nil
        end
    end
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function()
    ESX.TriggerServerCallback('s_Admin:Tag:getAdminsPlayers', function(admins)
        currentAdminPlayers = admins
    end)
end)

function draw3DText(pos, text, options)
    options = options or {}
    local color = options.color or { r = 255, g = 255, b = 255, a = 255 }
    local scaleOption = options.size or 0.8
    local camCoords = GetGameplayCamCoords()
    local dist = #(vector3(camCoords.x, camCoords.y, camCoords.z) - vector3(pos.x, pos.y, pos.z))
    local scale = (scaleOption / dist) * 2
    local fov = (1 / GetGameplayCamFov()) * 100
    local scaleMultiplier = scale * fov
    SetDrawOrigin(pos.x, pos.y, pos.z, 0);
    SetTextProportional(0)
    SetTextScale(0.0 * scaleMultiplier, 0.55 * scaleMultiplier)
    SetTextColour(color.r, color.g, color.b, color.a)
    SetTextDropshadow(0, 0, 0, 0, 255)
    SetTextEdge(2, 0, 0, 0, 150)
    SetTextDropShadow()
    SetTextOutline()
    SetTextEntry("STRING")
    SetTextCentre(1)
    AddTextComponentString(text)
    DrawText(0.0, 0.0)
    ClearDrawOrigin()
end

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(500)
        local ped = PlayerPedId()
        local pedCoords = GetEntityCoords(ped)
        for k, v in pairs(currentAdminPlayers) do
            local playerServerID = GetPlayerFromServerId(v.source)
            if playerServerID ~= -1 then
                local adminPed = GetPlayerPed(playerServerID)
                local adminCoords = GetEntityCoords(adminPed)
                local distance = #(adminCoords - pedCoords)
                if distance < 50.0 then
                    visibleAdmins[v.source] = v
                else
                    visibleAdmins[v.source] = nil
                end
            end
        end
    end
end)

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(0)
        for k, v in pairs(visibleAdmins) do
            local playerServerID = GetPlayerFromServerId(v.source)
            if playerServerID ~= -1 then
                local adminPed = GetPlayerPed(playerServerID)
                local adminCoords = GetEntityCoords(adminPed)
                local x, y, z = table.unpack(adminCoords)
                local label = '['..PermissionLabels[v.permission]..'] '..GetPlayerName(playerServerID)
                if label then
                    if v.source == GetPlayerServerId(PlayerId()) then
                        draw3DText(vector3(x, y, z + 1.1), label, { size = 0.8 })
                    else
                        draw3DText(vector3(x, y, z + 1.1), label, { size = 0.8 })
                    end
                end
            end
        end
    end
end)
