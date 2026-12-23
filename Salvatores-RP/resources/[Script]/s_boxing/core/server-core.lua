Core = nil

if Config['Core']:upper() == 'ESX' then
    local _esx_ = 'new' -- 'new' / 'old'

    if _esx_ == 'new' then
        Core = exports['essentialmode']:getSharedObject()
    else
        Core = nil
        TriggerEvent('esx:getSharedObject', function(obj) Core = obj end)
        while Core == nil do
            Citizen.Wait(0)
        end
    end

    RESCB = Core.RegisterServerCallback
    GETPFI = Core.GetPlayerFromId
    RUI = Core.RegisterUsableItem

    function GetIdentifier(source)
        local xPlayer = GETPFI(source)
        return xPlayer.identifier
    end

    function GetPlayerByIdentifier(identifier)
        return Core.GetPlayerFromIdentifier(identifier)
    end

    function GetAccountMoney(source, account)
        local xPlayer = GETPFI(source)
        return xPlayer.money
    end

    function AddMoneyFunction(source, account, amount)
        local xPlayer = GETPFI(source)
        xPlayer.addMoney(amount)
    end

    function RemoveAccountMoney(source, account, amount)
        local xPlayer = GETPFI(source)
        xPlayer.removeMoney(amount)
    end

    function GetPlayerNameFunction(source)
        local name
        if Config.SteamName then
            name = GetPlayerName(source)
        else
            local xPlayer = GETPFI(source)
            name = xPlayer.get("firstName") .. ' ' .. xPlayer.get("lastName")
        end
        return name
    end

    function GetPlayerSex(source)
        return 'm'
    end
end
