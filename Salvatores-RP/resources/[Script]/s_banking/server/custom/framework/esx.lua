if Config.Framework ~= 'esx' then
    return
end

ESX = exports['essentialmode']:getSharedObject()

userTable = 'users'
identifierColumn = 'identifier'
accountsColumn = 'accounts'

RegisterNetEvent('esx:playerLoaded', function(id, data)
    Wait(2000)
    if Config.EnablePeds then
        TriggerClientEvent('banking:client:pedHandler', id, pedNetworkIds)
    end
    Debug('Loaded player:', id)
    CreateQuests(id)
end)

CreateThread(function()
    for k, v in pairs(ESX.Players) do
        if v and v.source then
            Debug('Loaded player:', v.source)
            CreateQuests(v.source)
        end
    end
end)

-- CreateThread(function()
--     Jobs = ESX.GetJobs()
-- end)

function RegisterServerCallback(name, cb)
    ESX.RegisterServerCallback(name, cb)
end

function GetPlayerFromId(source)
    return ESX.GetPlayerFromId(source)
end

function GetPlayerIdentifier(source)
    local player = GetPlayerFromId(source)
    return player?.identifier
end

function RegisterUsableItem(name, cb)
    ESX.RegisterUsableItem(name, cb)
end

function GetPlayerFromIdentifier(identifier)
    return ESX.GetPlayerFromIdentifier(identifier)
end

function GetAccount(player)
    return json.decode(player.accounts)
end

function GetMoney(player, account)
    if account == 'money' then
        return player.money
    elseif account == 'bank' then
        return player.bank
    end
end

function AddMoney(player, account, amount)
    if account == 'money' then
        return player.addMoney(amount)
    elseif account == 'bank' then
        return player.addBank(amount)
    end
end

function RemoveMoney(player, account, amount)
    if account == 'money' then
        return player.removeMoney(amount)
    elseif account == 'bank' then
        return player.removeBank(amount)
    end
end

function AddItem(source, item, count, slot, metadata)
    local player = GetPlayerFromId(source)
    player.addInventoryItem(item, count, slot, metadata)
end

function GetJob(Player)
    return {
        name = Player.job.name,
        grade = tostring(Player.job.grade),
        isBoss = IsAuthBoss(Player.job.name, Player.job.grade)
    }
end

function GetGang(Player)
    Error('GetGang is not supporting IN ESX')
    return {}
end

function IsAuthBoss(job, grade)
    local numGrade = tonumber(grade)
    return Jobs[job].grades[grade] and Jobs[job].grades[grade].name == 'boss' or
        Jobs[job].grades[numGrade] and Jobs[job].grades[numGrade].name == 'boss'
end

function GetSocietyMoney(name)
    Debug('GetSocietyMoney', name)
    local promise = promise.new()
    name = 'society_' .. name
    TriggerEvent('esx_addonaccount:getSharedAccount', name, function(account)
        if not account then
            Error('GetSocietyMoney', 'account not found', name)
            return promise:resolve(0)
        end
        promise:resolve(account.money or 0)
    end)
    return Citizen.Await(promise)
end

function SocietyWithdraw(name, amount)
    Debug('SocietyWithdraw', name, amount)
    name = 'society_' .. name
    local promise = promise.new()
    TriggerEvent('esx_addonaccount:getSharedAccount', name, function(account)
        if not account then
            Error('SocietyWithdraw', 'account not found', name)
            return promise:resolve(false)
        end
        if amount > 0 and account.money >= amount then
            account.removeMoney(amount)
            promise:resolve(true)
        else
            promise:resolve(false)
        end
    end)
    return Citizen.Await(promise)
end

function SocietyDeposit(name, amount)
    Debug('SocietyDeposit', name, amount)
    name = 'society_' .. name
    local promise = promise.new()
    TriggerEvent('esx_addonaccount:getSharedAccount', name, function(account)
        if not account then
            Error('SocietyDeposit', 'account not found', name)
            return promise:resolve(false)
        end
        if amount > 0 then
            account.addMoney(amount)
            promise:resolve(true)
        else
            promise:resolve(false)
        end
    end)
    return Citizen.Await(promise)
end
