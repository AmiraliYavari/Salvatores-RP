Framework = nil

lib.locale()


TriggerEvent('esx:getSharedObject', function(obj) Framework = obj end)


local function IsPlayerLoaded()
    return Framework.IsPlayerLoaded()
end

local function SetPlayerPed(model)
    local hash = joaat(model)
    RequestModel(hash)
    while not HasModelLoaded(hash) do
        RequestModel(hash)
        Wait(0)
    end
    SetPlayerModel(PlayerId(), hash)
    SetPedDefaultComponentVariation(PlayerPedId())
    SetModelAsNoLongerNeeded(hash)
end

local function ResetPlayerPed()
    Framework.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin, jobSkin)
        local isMale = skin.sex == 0
        TriggerEvent('skinchanger:loadDefaultModel', isMale, function()
            Framework.TriggerServerCallback('esx_skin:getPlayerSkin', function(skin)
                TriggerEvent('skinchanger:loadSkin', skin)
            end)
        end)
    end)
end

local function LoadDefaultPed()
    lib.callback('S-playerped:GetDefaultPed', 2500, function(ped)
        if ped then
            SetPlayerPed(ped)
        end
    end)
end


RegisterNetEvent('S-playerped:SetPlayerPed', SetPlayerPed)
RegisterNetEvent('S-playerped:ResetPlayerPed', ResetPlayerPed)



-- RegisterNetEvent('esx:playerLoaded')
-- AddEventHandler('esx:playerLoaded', function()
--     while not Framework.GetPlayerData().IsPlayerLoaded do
--         Wait(100)
--     end
--     LoadDefaultPed()
-- end)

-- AddEventHandler('onResourceStart', function(resource)
--     if resource == GetCurrentResourceName() then
--         if IsPlayerLoaded() then
--             LoadDefaultPed()
--         end
--     end
-- end)

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then
        ResetPlayerPed()
    end
end)

RegisterNetEvent('S-playerped:GivePedDialogue', function(data)
    local playerid = data.playerid
    local identifier = data.identifier
    local playername = data.name

    local input = lib.inputDialog(locale('pedoptions'), {
        { type = 'input',  icon = 'signature',   label = locale('player'), disabled = true,                                                                                                placeholder = string.format('%s (%s)', playername, playerid) },
        { type = 'select', icon = 'user-secret', label = locale('option'), options = { { value = 'give', label = locale('giveped') }, { value = 'remove', label = locale('removeped') } }, required = true,                                             default = 'give', clearable = false }
    })

    if input[2] == 'give' then
        local result = lib.inputDialog('Enter Name Ped', {
            { type = 'input', icon = 'user-secret', label = 'Name', description = 'Name Ped', required = true }
        })

        if result and result[1] and result[1] ~= '' then
            local pedName = result[1]
            TriggerServerEvent('S-playerped:SetPlayerPed', {
                playerid = playerid,
                identifier = identifier,
                model = pedName
            })
        else
            TriggerEvent('S-playerped:Notify', 'Ped name vared nashod', 'error')
        end
    elseif input[2] == 'remove' then
        local playerpeds = lib.callback.await('S-playerped:GetPlayerPeds', false, playerid)
        local peds = {}

        if #playerpeds == 0 then
            TriggerEvent('S-playerped:Notify', locale('nopeds2'), 'error')
        else
            for _, v in pairs(playerpeds) do
                local url = Config.CustomPeds[v.ped] ~= nil and Config.CustomPeds[v.ped] or
                    "https://docs.fivem.net/peds/" .. v.ped .. ".webp"

                peds[#peds + 1] = {
                    title = v.ped,
                    description = v.default == 1 and locale('playerdefault') or '',
                    image = url,
                    serverEvent = 'S-playerped:DeletePlayerPed',
                    arrow = true,
                    args = {
                        identifier = identifier,
                        id = v.id
                    }
                }
            end

            lib.registerContext({
                id = 'removeped',
                title = locale('removepedplayer', playername, locale('removeped')),
                options = peds
            })

            lib.showContext('removeped')
        end
    end
end)


RegisterCommand('pedmenu', function()
    if IsPlayerLoaded() and not Framework.isDeadOrCuff() then
        if not IsPlayerLoaded() then return end
        local playerpeds = lib.callback.await('S-playerped:GetPlayerPeds', false)
        local peds = {}

        if #playerpeds == 0 then
            TriggerEvent('S-playerped:Notify', locale('nopeds'), 'error')
        else
            for _, v in pairs(playerpeds) do
                local url = Config.CustomPeds[v.ped] ~= nil and Config.CustomPeds[v.ped] or
                    "https://docs.fivem.net/peds/" .. v.ped .. ".webp"

                peds[#peds + 1] = {
                    title = v.ped,
                    description = (v.default == 1 or v.default == true) and locale('defaultped') or locale('setdefault'),
                    image = url,
                    serverEvent = 'S-playerped:SetDefaultPed',
                    arrow = (v.default == 0 or v.default == false) and true or false,
                    args = { id = v.id, ped = v.ped }
                }
            end

            peds[#peds + 1] = {
                title = locale('resetped'),
                description = locale('resetped_description'),
                icon = 'power-off',
                iconColor = 'tomato',
                serverEvent = 'S-playerped:ResetAllPeds'
            }


            lib.registerContext({
                id = 'yourpeds',
                title = locale('yourpeds'),
                options = peds
            })

            lib.showContext('yourpeds')
        end
    end
end, false)



RegisterNetEvent('S-playerped:Notify', function(msg, sort, duration)
    local message = msg
    local type = sort
    local length = duration or 5000

    Framework.ShowNotification(message, type, length)
end)
