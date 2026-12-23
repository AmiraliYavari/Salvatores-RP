local PlayerData = {}
local Data = { XP = 0, Level = 0 }
Config.GangLeveL = Config.GangLeveL or {}
Config.GangLeveL[0] = Config.GangLeveL[0] or 0
local ESX = nil

CreateThread(function()
    while ESX == nil do
        TriggerEvent(Config.ESX, function(obj) ESX = obj end)
        Wait(500)
    end
    PlayerData = ESX.GetPlayerData()
end)

RegisterNetEvent(Config.DefaultEvents and Config.DefaultEvents['playerLoaded'] or 'esx:playerLoaded')
AddEventHandler(Config.DefaultEvents and Config.DefaultEvents['playerLoaded'] or 'esx:playerLoaded', function(xPlayer)
    PlayerData = xPlayer
    if PlayerData.gang and PlayerData.gang.name ~= 'nogang' then
        SetLeveLOfMyGang()
    end
end)

RegisterNetEvent(Config.DefaultEvents and Config.DefaultEvents['setGang'] or 'esx:setGang')
AddEventHandler(Config.DefaultEvents and Config.DefaultEvents['setGang'] or 'esx:setGang', function(gang)
    PlayerData.gang = gang
    if PlayerData.gang and PlayerData.gang.name ~= 'nogang' then
        SetLeveLOfMyGang()
    end
end)

RegisterNetEvent('For5M:AddXPtoGang')
AddEventHandler('For5M:AddXPtoGang', function(AddedXP)
    if not Data.Level then Data.Level = 0 end
    if not Data.XP then Data.XP = 0 end

    if AddedXP >= 0 then
        Data.XP = Data.XP + AddedXP
        while Config.GangLeveL[Data.Level + 1] and Data.XP >= Config.GangLeveL[Data.Level + 1] do
            CreateRankBar(0, Config.GangLeveL[Data.Level + 1], Config.GangLeveL[Data.Level + 1], Config.GangLeveL[Data.Level + 1], Data.Level)
            Data.XP = Data.XP - Config.GangLeveL[Data.Level + 1]
            Data.Level = Data.Level + 1
            TriggerEvent('RankUpMessage', 'Gang Shoma Level Up Shod Be ' .. Data.Level, 1500)
        end
        CreateRankBar(0, Config.GangLeveL[Data.Level + 1], 0, Data.XP, Data.Level)
    else
        local sub = math.abs(AddedXP)
        Data.XP = Data.XP - sub
        while Data.XP < 0 and Data.Level > 0 do
            Data.Level = Data.Level - 1
            Data.XP = Data.XP + (Config.GangLeveL[Data.Level + 1] or 0)
            TriggerEvent('RankUpMessage', 'Gang Shoma Level Down Shod Be ' .. Data.Level, 1500)
        end
        if Data.XP < 0 then Data.XP = 0 end
        CreateRankBar(0, Config.GangLeveL[Data.Level + 1], 0, Data.XP, Data.Level)
    end
end)

AddEventHandler('onKeyDown', function(key)
    if key == 'home' and PlayerData.gang and PlayerData.gang.name ~= 'nogang' then
        SetLeveLOfMyGang()
    end
end)

function CreateRankBar(XP_StartLimit_RankBar, XP_EndLimit_RankBar, playersPreviousXP, playersCurrentXP,
                       CurrentPlayerLevel, TakingAwayXP)
    RankBarColor = TakingAwayXP and 6 or 116
    if not HasHudScaleformLoaded(19) then
        RequestHudScaleform(19)
        while not HasHudScaleformLoaded(19) do
            Wait(1)
        end
    end
    BeginScaleformMovieMethodHudComponent(19, 'SET_COLOUR')
    PushScaleformMovieFunctionParameterInt(RankBarColor)
    EndScaleformMovieMethodReturn()
    BeginScaleformMovieMethodHudComponent(19, 'SET_RANK_SCORES')
    PushScaleformMovieFunctionParameterInt(XP_StartLimit_RankBar)
    PushScaleformMovieFunctionParameterInt(XP_EndLimit_RankBar)
    PushScaleformMovieFunctionParameterInt(playersPreviousXP)
    PushScaleformMovieFunctionParameterInt(playersCurrentXP)
    PushScaleformMovieFunctionParameterInt(CurrentPlayerLevel)
    PushScaleformMovieFunctionParameterInt(100)
    EndScaleformMovieMethodReturn()
end

RegisterNetEvent('RankUpMessage')
AddEventHandler('RankUpMessage', function(MsgText, setCounter)
    local scaleform = RequestScaleformMovie('mp_big_message_freemode')
    while not HasScaleformMovieLoaded(scaleform) do
        Wait(0)
    end

    BeginScaleformMovieMethod(scaleform, 'SHOW_SHARD_WASTED_MP_MESSAGE')
    BeginTextComponent('STRING')
    AddTextComponentString(MsgText)
    EndTextComponent()
    PopScaleformMovieFunctionVoid()

    local counter = 0
    local maxCounter = (setCounter or 200)
    while counter < maxCounter do
        counter = counter + 1
        DrawScaleformMovieFullscreen(scaleform, 255, 255, 255, 255)
        Wait(0)
    end
end)

function SetLeveLOfMyGang()
    ESX.TriggerServerCallback('FMGangs:MyGangLevel', function(Level, XP)
        Data.XP = math.floor(XP or 0)
        Data.Level = math.floor(Level or 0)
        CreateRankBar(0, Config.GangLeveL[Data.Level + 1], Data.XP, Data.XP, Data.Level)
    end)
end
