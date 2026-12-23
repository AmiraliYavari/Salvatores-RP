if Config.Framework ~= "esx" then return end
OnPlayerLoadedEvent = "esx:playerLoaded"
OnPlayerUnloadedEvent = "esx:onPlayerLogout"
OnJobUpdateEvent = "esx:setJob"

local export, ESX = pcall(function()
    return exports['essentialmode']:getSharedObject()
end)

if not export then
    while not ESX do
        TriggerEvent("esx:getSharedObject", function(obj)
            ESX = obj
        end)
        Wait(500)
    end
end
Framework = ESX

local function getCharName(playerData)
    if not playerData then return nil end
    return playerData.fullname
end

local ESXPlayerData = Framework.GetPlayerData()
PlayerData = {
    identifier = ESXPlayerData.identifier,
    job = ESXPlayerData.job,
    money = ESXPlayerData.bank,
    characterName = getCharName(ESXPlayerData)
}

RegisterNetEvent(OnPlayerLoadedEvent, function(xPlayer, isNew, skin)
    ESXPlayerData = xPlayer
    PlayerData.identifier = ESXPlayerData.identifier
    PlayerData.job = ESXPlayerData.job
    PlayerData.characterName = getCharName(ESXPlayerData)
end)

RegisterNetEvent(OnPlayerUnloadedEvent, function()
    PlayerData.identifier = nil
    PlayerData.job = nil
    PlayerData.characterName = nil
    PlayerData.money = nil
    Mugshot = nil
end)

RegisterNetEvent(OnJobUpdateEvent, function(PlayerJob)
    PlayerData.job = PlayerJob
end)

function UpdateData()
    PlayerData.money = { bank = -1 }
    PlayerData.money.bank = Framework.GetPlayerData().bank
    PlayerData.characterName = Framework.GetPlayerData().fullname
end

function GetJobInfo()
    local jobInfo = PlayerData.job
    return {
        name = jobInfo.name,
        label = jobInfo.label,
        grade = {
            level = jobInfo.grade,
            name = jobInfo.grade_label
        },
        payment = jobInfo.grade_salary
    }
end
