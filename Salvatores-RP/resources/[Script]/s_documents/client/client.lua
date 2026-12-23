local prop = nil
local ESX = nil

Citizen.CreateThread(function()
    ESX = exports["essentialmode"]:getSharedObject()
    while ESX.GetPlayerData().job == nil do
        Citizen.Wait(10)
    end
    ESX.PlayerData = ESX.GetPlayerData()
end)

RegisterNetEvent('esx:setJob')
AddEventHandler('esx:setJob', function(job)
    ESX.PlayerData.job = job
end)

RegisterNetEvent('esx:playerLoaded')
AddEventHandler('esx:playerLoaded', function(xPlayer)
    ESX.PlayerData = xPlayer
end)

function holdDocument(shouldHold)
    if shouldHold then
        detachPaper()
        playAnim("missfam4", "base")
        attachPaper()
    else
        ClearPedTasks(PlayerPedId())
        detachPaper()
    end
end

function playAnim(dict, anim, duration)
    duration = duration or -1
    while not HasAnimDictLoaded(dict) do
        RequestAnimDict(dict)
        Wait(10)
    end
    TaskPlayAnim(PlayerPedId(), dict, anim, 2.0, 2.0, duration, 51, 0, false, false, false)
    RemoveAnimDict(dict)
end

function attachPaper()
    local player = PlayerPedId()
    local x, y, z = table.unpack(GetEntityCoords(player))
    while not HasModelLoaded(GetHashKey(Config.PaperProp.name)) do
        RequestModel(GetHashKey(Config.PaperProp.name))
        Wait(10)
    end
    prop = CreateObject(GetHashKey(Config.PaperProp.name), x, y, z + 0.2, true, true, true)
    SetEntityCompletelyDisableCollision(prop, false, false)
    AttachEntityToEntity(prop, player, GetPedBoneIndex(player, 36029), 0.16, 0.08, 0.1, Config.PaperProp.xRot, Config.PaperProp.yRot, Config.PaperProp.zRot, true, true, false, true, 1, true)
    SetModelAsNoLongerNeeded(Config.PaperProp.name)
end

function detachPaper()
    DeleteEntity(prop)
end

local function toggleNuiFrame(shouldShow, shouldHoldDocument)
    holdDocument(shouldHoldDocument)
    SetNuiFocus(shouldShow, shouldShow)
    SendReactMessage('setVisible', shouldShow)
end

local function toggleDocumentFrame(shouldShow, document)
    holdDocument(shouldShow)
    SetNuiFocus(shouldShow, shouldShow)
    SendReactMessage('setDocument', document)
end

RegisterNUICallback('hideDocument', function(_, cb)
    toggleDocumentFrame(false, nil)
    cb({})
end)

RegisterNUICallback('hideFrame', function(_, cb)
    toggleNuiFrame(false, false)
    cb({})
end)

RegisterNUICallback('getPlayerJob', function(data, cb)
    local retData = {
        grade = ESX.PlayerData.job.grade,
        grade_label = ESX.PlayerData.job.grade_label,
        grade_name = ESX.PlayerData.job.grade_name,
        label = ESX.PlayerData.job.label,
        name = ESX.PlayerData.job.name,
    }
    retData.isBoss = retData.grade_name == "boss"
    cb(retData)
end)

RegisterNUICallback('getPlayerData', function(data, cb)
    ESX.TriggerServerCallback('k5_documents:getPlayerData', function(result)
        cb(result)
    end)
end)

RegisterNUICallback('getPlayerCopies', function(data, cb)
    ESX.TriggerServerCallback('k5_documents:getPlayerCopies', function(result)
        cb(result)
    end)
end)

RegisterNUICallback('getIssuedDocuments', function(data, cb)
    ESX.TriggerServerCallback('k5_documents:getPlayerDocuments', function(result)
        cb(result)
    end)
end)

RegisterNUICallback('createDocument', function(data, cb)
    ESX.TriggerServerCallback('k5_documents:createDocument', function(result)
        cb(result)
    end, data)
end)

RegisterNUICallback('createTemplate', function(data, cb)
    ESX.TriggerServerCallback('k5_documents:createTemplate', function(result)
        cb(result)
    end, data)
end)

RegisterNUICallback('editTemplate', function(data, cb)
    ESX.TriggerServerCallback('k5_documents:editTemplate', function(result)
        cb(result)
    end, data)
end)

RegisterNUICallback('deleteTemplate', function(data, cb)
    ESX.TriggerServerCallback('k5_documents:deleteTemplate', function(result)
        cb(result)
    end, data)
end)

RegisterNUICallback('deleteDocument', function(data, cb)
    ESX.TriggerServerCallback('k5_documents:deleteDocument', function(result)
        cb(result)
    end, data)
end)

RegisterNUICallback('getMyTemplates', function(data, cb)
    ESX.TriggerServerCallback('k5_documents:getDocumentTemplates', function(result)
        cb(result)
    end)
end)

RegisterNUICallback('giveCopy', function(data, cb)
    ESX.selectPlayerMenu(function(src)
        if ESX.Game.PlayerExist(src) then
            TriggerServerEvent("k5_documents:giveCopy", data, src)
        end
    end)
    toggleNuiFrame(false, false)
end)

RegisterNUICallback('showDocument', function(data, cb)
    ESX.selectPlayerMenu(function(src)
        if ESX.Game.PlayerExist(src) then
            playAnim("mp_common", "givetake1_a", 1500)
            TriggerServerEvent("k5_documents:receiveDocument", data, src)
        end
    end)
    toggleNuiFrame(false, false)
end)

RegisterNetEvent('k5_documents:copyGave')
AddEventHandler('k5_documents:copyGave', function(data)
    holdDocument(false)
    playAnim("mp_common", "givetake1_a", 1500)
    ESX.ShowNotification(Config.Locale.giveNotification .. " " .. data)
end)

RegisterNetEvent('k5_documents:copyReceived')
AddEventHandler('k5_documents:copyReceived', function(data)
    ESX.ShowNotification(Config.Locale.receiveNotification .. " " .. data)
end)

RegisterNetEvent('k5_documents:viewDocument')
AddEventHandler('k5_documents:viewDocument', function(data)
    toggleDocumentFrame(true, data.data)
end)

if Config.Command then
    RegisterCommand(Config.Command, function()
        if not ESX.isDeadOrCuff() then
            toggleNuiFrame(true, true)
        end
    end)
end

if Config.RegisterKey then
    if Config.Command then
        RegisterKeyMapping(Config.Command, Config.Locale.registerMapDescription, "keyboard", Config.RegisterKey)
    end
end