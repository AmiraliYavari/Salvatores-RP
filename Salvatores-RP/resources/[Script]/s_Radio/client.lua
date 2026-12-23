local ESX = nil
local radioProp = 0

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent('esx:getSharedObject', function(obj) ESX = obj end)
        Citizen.Wait(50)
    end

    while not ESX.GetPlayerData().job do
        Citizen.Wait(100)
    end

    ESX.PlayerData = ESX.GetPlayerData()
end)

RegisterNetEvent('esx:setJob', function(job)
    ESX.PlayerData.job = job
    Close()
    ConnectRadio(0)
end)

RegisterNetEvent('esx:setGang', function(gang)
    ESX.PlayerData.gang = gang
    Close()
    ConnectRadio(0)
end)


Citizen.CreateThread(function()
    while not NetworkIsSessionStarted() do Citizen.Wait(500) end
    exports["pma-voice"]:setVoiceProperty("radioClickMaxChannel", Settings.MaxFrequency)
end)

function LoadAnimDic(dict)
    if not HasAnimDictLoaded(dict) then
        RequestAnimDict(dict)
        while not HasAnimDictLoaded(dict) do Wait(0) end
    end
end

function toggleRadioAnimation(state)
    LoadAnimDic("cellphone@")
    local ped = PlayerPedId()
    if state then
        TaskPlayAnim(ped, "cellphone@", "cellphone_text_read_base", 2.0, 3.0, -1, 49, 0, false, false, false)
        radioProp = CreateObject(`prop_cs_hand_radio`, 0.0, 0.0, 0.0, true, true, false)
        AttachEntityToEntity(radioProp, ped, GetPedBoneIndex(ped, 57005), 0.14, 0.01, -0.02, 110.0, 120.0, -15.0, true,
            true, false, false, 2, true)
    else
        StopAnimTask(ped, "cellphone@", "cellphone_text_read_base", 1.0)
        ClearPedTasks(ped)
        if DoesEntityExist(radioProp) then
            DeleteObject(radioProp)
            radioProp = 0
        end
    end
end

function SendReactMessage(action, data)
    SendNUIMessage({ action = action, data = data })
end

function Close()
    SetNuiFocus(false, false)
    toggleRadioAnimation(false)
    SendReactMessage('setOpen', {
        OpenClose = false,
        PlayerID  = GetPlayerServerId(PlayerId()),
        Language  = Settings.Language,
    })
end

function Open()
    SetNuiFocus(true, true)
    toggleRadioAnimation(true)
    SendReactMessage('setOpen', {
        OpenClose = true,
        PlayerID  = GetPlayerServerId(PlayerId()),
        Language  = Settings.Language,
    })
end

local spamProtect = { Connect = false, Leave = false }

function ConnectRadio(freq)
    freq = tonumber(freq)
    if spamProtect.Connect then
        return
    end
    spamProtect.Connect = true
    SetTimeout(2000, function() spamProtect.Connect = false end)
    TriggerServerEvent("setRadioChannel", freq)
    if Settings.Voice == "pma-voice" then
        exports["pma-voice"]:setVoiceProperty("radioEnabled", freq ~= 0)
        if freq ~= 0 then
            ExecuteCommand('me Dastesho Be Samte Radio Mibare Va Ferequency Ra Set Mikone')
        end
        exports["pma-voice"]:setRadioChannel(freq)
    elseif Settings.Voice == "saltychat" then
        exports["saltychat"]:SetRadioChannel(0, true)
        exports["saltychat"]:SetRadioChannel(freq, true)
    elseif Settings.Voice == "mumble-voip" then
        exports["mumble-voip"]:SetRadioChannel(0)
        exports["mumble-voip"]:SetRadioChannel(freq)
    end
end

function RadioLeave()
    if spamProtect.Leave then
        return
    end
    spamProtect.Leave = true
    SetTimeout(2000, function() spamProtect.Leave = false end)
    TriggerServerEvent("setRadioChannel", 0)
    if Settings.Voice == "pma-voice" then
        exports['pma-voice']:removePlayerFromRadio()
    elseif Settings.Voice == "saltychat" then
        exports["saltychat"]:RemovePlayerRadioChannel()
    elseif Settings.Voice == "mumble-voip" then
        exports["mumble-voip"]:removePlayerFromRadio()
    end
end

function setVolume(volume)
    volume = tonumber(volume)
    if not volume then return end

    if Settings.Voice == "pma-voice" then
        exports['pma-voice']:setRadioVolume(volume)
    elseif Settings.Voice == "saltychat" then
        exports["saltychat"]:SetRadioVolume(volume)
    end
end

function DoesHaveAccess(code)
    code = tonumber(code)
    if not code or code < 1 or code > Settings.MaxFrequency then
        TriggerEvent('chatMessage', "[Radio]", { 255, 215, 0 },
            "^0 Frequency Bayad Bayn 1 Ta " .. Settings.MaxFrequency .. " Bashad")
        return false
    end

    local job  = ESX.PlayerData.job.name
    local gang = ESX.PlayerData.gang.name

    local function hasFreq(tbl)
        if not tbl or not tbl.Freq then return false end
        for _, v in pairs(tbl.Freq) do
            if v == code then return true end
        end
        return false
    end

    if hasFreq(Settings.Permissions[job]) or hasFreq(Settings.Permissions[gang]) then
        return true
    end

    for otherJob, tbl in pairs(Settings.Permissions) do
        if otherJob ~= job and otherJob ~= gang and hasFreq(tbl) then
            TriggerEvent('chatMessage', "[Radio]", { 255, 215, 0 }, "^0 Shoma Dastresi Be In Frequency Ra Nadarid")
            return false
        end
    end

    return true
end

RegisterNuiCallback("Close", function() TriggerEvent("xRadio:OpenClose", false) end)

RegisterNuiCallback("RadioLeave", function()
    if exports["pma-voice"]:getRadioChannel() ~= 0 then
        RadioLeave()
    end
end)

RegisterNuiCallback("setVolume", function(data) setVolume(data.volume) end)

RegisterNUICallback('setRadio', function(data)
    local freq = tonumber(data)
    if not freq then return end

    if exports["pma-voice"]:getRadioChannel() == freq then
        return
    end

    if DoesHaveAccess(freq) then
        ConnectRadio(freq)
    end
end)

RegisterCommand(Settings.ResetCommad, function()
    SendReactMessage('setRadioReset')
end)

RegisterNetEvent("xRadio:OpenClose", function(state)
    if state then Open() else Close() end
end)

RegisterNetEvent("GetRadioPlayer", function(data)
    SendReactMessage('setPlayerID', data)
end)

RegisterNetEvent("xRadio:setupGangFrequency", function(list)
    for k, v in pairs(list) do
        Settings.Permissions[k] = v
    end
end)

AddEventHandler('esx:onPlayerDeath', function()
    Close()
    ConnectRadio(0)
end)

RegisterNetEvent('codem-inventory:client:removeitemtoclientInventory', function(slot, amount)
    Wait(500)
    if not ESX.DoesHaveItem('radio', 1) then
        Close()
        ConnectRadio(0)
    end
end)

RegisterNetEvent('codem-inventory:client:clearinventory', function()
    Wait(500)
    Close()
    ConnectRadio(0)
end)

RegisterNetEvent("s_radio:useRadio", function()
    if ESX.DoesHaveItem("radio", 1) then
        if not ESX.isDead() then
            Open()
        end
    else
        ESX.ShowNotification("Shoma Radio Nadarid")
    end
end)

exports("ConnectRadio", ConnectRadio)
exports("getConfig", function() return Settings.Permissions end)
