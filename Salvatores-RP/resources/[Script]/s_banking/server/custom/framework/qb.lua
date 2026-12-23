if Config.Framework ~= 'qb' then
    return
end

QBCore = exports['qb-core']:GetCoreObject()

userTable = 'players'
identifierColumn = 'citizenid'
accountsColumn = 'money'

if Config.EnablePeds then
    netIdTable = {}
    AddEventHandler('QBCore:Server:PlayerLoaded', function(playerId)
        TriggerClientEvent('banking:client:pedHandler', playerId, netIdTable)
    end)
end

RegisterNetEvent('QBCore:Server:OnPlayerLoaded', function()
    local src = source
    Debug('Loaded player:', src)
    CreateQuests(src)
end)

CreateThread(function()
    for k, v in pairs(QBCore.Functions.GetPlayers()) do
        if v then
            Debug('Loaded player:', v)
            CreateQuests(v)
        end
    end
end)

function RegisterServerCallback(name, cb)
    QBCore.Functions.CreateCallback(name, cb)
end

function GetPlayerFromId(source)
    return QBCore.Functions.GetPlayer(source)
end

function GetPlayerIdentifier(source)
    local player = GetPlayerFromId(source)
    return player?.PlayerData?.citizenid
end

function RegisterUsableItem(name, cb)
    QBCore.Functions.CreateUseableItem(name, cb)
end

function GetPlayerFromIdentifier(identifier)
    return QBCore.Functions.GetPlayerByCitizenId(identifier)
end

function GetAccount(player)
    return json.decode(player.money)
end

function GetMoney(player, account)
    if account == 'money' then account = 'cash' end
    return player.PlayerData.money[account]
end

function AddMoney(player, account, amount)
    if account == 'money' then account = 'cash' end
    return player.Functions.AddMoney(account, amount)
end

function RemoveMoney(player, account, amount)
    if account == 'money' then account = 'cash' end
    return player.Functions.RemoveMoney(account, amount)
end

function AddItem(source, item, count, slot, metadata)
    local player = GetPlayerFromId(source)
    player.Functions.AddItem(item, count, slot, metadata)
end

function GetJob(Player)
    return {
        name = Player.PlayerData.job.name,
        grade = tostring(Player.PlayerData.job.grade.level),
        isBoss = Player.PlayerData.job.isboss
    }
end

function GetGang(Player)
    return {
        name = Player.PlayerData.gang.name,
        grade = tostring(Player.PlayerData.gang.grade.level),
        isBoss = Player.PlayerData.gang.isboss
    }
end

function IsAuthBoss(job, grade)
    local numGrade = tonumber(grade)
    return Jobs[job].grades[grade] and Jobs[job].grades[grade].name == 'boss' or
    Jobs[job].grades[numGrade] and Jobs[job].grades[numGrade].name == 'boss'
end

-- Most of these codes are only added to provide qb-banking exports. --
local Accounts = {}
local Statements = {}

local function getPlayerAndCitizenId(playerId)
    local Player = QBCore.Functions.GetPlayer(playerId)
    if not Player then return nil, nil end
    return Player, Player.PlayerData.citizenid
end

local function CreatePlayerAccount(playerId, accountName, accountBalance, accountUsers)
    local Player, citizenid = getPlayerAndCitizenId(playerId)
    if not Player or not citizenid then return false end

    if Accounts[accountName] then
        return false
    end

    Accounts[accountName] = {
        citizenid = citizenid,
        account_name = accountName,
        account_balance = accountBalance,
        account_type = 'shared',
        users = accountUsers
    }

    local insertSuccess = MySQL.insert.await(
    'INSERT INTO bank_accounts (citizenid, account_name, account_balance, account_type, users) VALUES (?, ?, ?, ?, ?)',
        { citizenid, accountName, accountBalance, 'shared', accountUsers })
    return insertSuccess
end

exports('CreatePlayerAccount', CreatePlayerAccount)

local function CreateJobAccount(accountName, accountBalance)
    Accounts[accountName] = {
        account_name = accountName,
        account_balance = accountBalance,
        account_type = 'job'
    }
    local insertSuccess = MySQL.insert.await(
    'INSERT INTO bank_accounts (account_name, account_balance, account_type) VALUES (?, ?, ?)',
        { accountName, accountBalance, 'job' })
    return insertSuccess
end
exports('CreateJobAccount', CreateJobAccount)

local function CreateGangAccount(accountName, accountBalance)
    Accounts[accountName] = {
        account_name = accountName,
        account_balance = accountBalance,
        account_type = 'gang'
    }
    local insertSuccess = MySQL.insert.await(
    'INSERT INTO bank_accounts (account_name, account_balance, account_type) VALUES (?, ?, ?)',
        { accountName, accountBalance, 'gang' })
    return insertSuccess
end
exports('CreateGangAccount', CreateGangAccount)

local function CreateBankStatement(playerId, account, amount, reason, statementType, accountType)
    local Player, citizenid = getPlayerAndCitizenId(playerId)
    if not Player or not citizenid then return false end

    local newStatement = {
        citizenid = citizenid,
        amount = amount,
        reason = reason,
        date = os.time() * 1000,
        statement_type = statementType
    }
    if accountType == 'player' or accountType == 'shared' then
        if accountType == 'player' then account = 'checking' end
        if not Statements[citizenid] then Statements[citizenid] = {} end
        if not Statements[citizenid][account] then Statements[citizenid][account] = {} end
        Statements[citizenid][account][#Statements[citizenid][account] + 1] = newStatement
    else
        if not Statements[account] then Statements[account] = {} end
        Statements[account][#Statements[account] + 1] = newStatement
    end

    local insertSuccess = MySQL.insert.await(
    'INSERT INTO bank_statements (citizenid, account_name, amount, reason, statement_type) VALUES (?, ?, ?, ?, ?)',
        { citizenid, account, amount, reason, statementType })
    if not insertSuccess then return false end
    return true
end
exports('CreateBankStatement', CreateBankStatement)

local function AddSocietyMoney(accountName, amount, reason)
    if not reason then reason = 'External Deposit' end
    local newStatement = {
        amount = amount,
        reason = reason,
        date = os.time() * 1000,
        statement_type = 'deposit'
    }
    if Accounts[accountName] then
        local accountToUpdate = Accounts[accountName]
        accountToUpdate.account_balance = accountToUpdate.account_balance + amount
        if not Statements[accountName] then Statements[accountName] = {} end
        Statements[accountName][#Statements[accountName] + 1] = newStatement
        MySQL.insert.await(
        'INSERT INTO bank_statements (account_name, amount, reason, statement_type) VALUES (?, ?, ?, ?)',
            { accountName, amount, reason, 'deposit' })
        local updateSuccess = MySQL.update.await(
        'UPDATE bank_accounts SET account_balance = account_balance + ? WHERE account_name = ?', { amount, accountName })
        return updateSuccess
    else
        Debug('AddSocietyMoney', 'account not found', accountName)
    end
    return false
end
exports('AddMoney', AddSocietyMoney)
exports('AddGangMoney', AddSocietyMoney)

local function RemoveSocietyMoney(accountName, amount, reason)
    if not reason then reason = 'External Withdrawal' end
    local newStatement = {
        amount = amount,
        reason = reason,
        date = os.time() * 1000,
        statement_type = 'withdraw'
    }
    if Accounts[accountName] then
        local accountToUpdate = Accounts[accountName]
        accountToUpdate.account_balance = accountToUpdate.account_balance - amount
        if not Statements[accountName] then Statements[accountName] = {} end
        Statements[accountName][#Statements[accountName] + 1] = newStatement
        MySQL.insert.await(
        'INSERT INTO bank_statements (account_name, amount, reason, statement_type) VALUES (?, ?, ?, ?)',
            { accountName, amount, reason, 'withdraw' })
        local updateSuccess = MySQL.update.await(
        'UPDATE bank_accounts SET account_balance = account_balance - ? WHERE account_name = ?', { amount, accountName })
        return updateSuccess
    end
    return false
end
exports('RemoveMoney', RemoveSocietyMoney)
exports('RemoveGangMoney', RemoveSocietyMoney)

local function GetAccount(accountName)
    if Accounts[accountName] then
        return Accounts[accountName]
    end
    return nil
end
exports('GetAccount', GetAccount)
exports('GetGangAccount', GetAccount)

local function GetAccountBalance(accountName)
    local account = GetAccount(accountName)
    return account and account.account_balance or 0
end
exports('GetAccountBalance', GetAccountBalance)

CreateThread(function()
    local accounts = MySQL.query.await('SELECT * FROM bank_accounts')
    for _, account in ipairs(accounts) do
        Accounts[account.account_name] = account
    end
end)

CreateThread(function()
    local statements = MySQL.query.await('SELECT * FROM bank_statements')
    for _, statement in ipairs(statements) do
        if statement.account_name == 'checking' then
            if not Statements[statement.citizenid] then Statements[statement.citizenid] = {} end
            if not Statements[statement.citizenid][statement.account_name] then Statements[statement.citizenid][statement.account_name] = {} end
            Statements[statement.citizenid][statement.account_name][#Statements[statement.citizenid][statement.account_name] + 1] =
            statement
        else
            if not Statements[statement.account_name] then Statements[statement.account_name] = {} end
            Statements[statement.account_name][#Statements[statement.account_name] + 1] = statement
        end
    end
end)
-- Most of these codes are only added to provide qb-banking exports. --

GetSocietyMoney = function(accountName)
    local account = GetAccount(accountName)
    if not account then
        Debug('GetSocietyMoney', 'account not found', accountName, 'Creating account...')
        CreateJobAccount(accountName, 0)
        return 0
    end
    return GetAccountBalance(accountName)
end
SocietyWithdraw = RemoveSocietyMoney
SocietyDeposit = AddSocietyMoney

-- https://github.com/overextended/ox_target/blob/main/client/compat/qb-target.lua
local function exportHandler(exportName, func)
    AddEventHandler(('__cfx_export_qb-banking_%s'):format(exportName), function(setCB)
        setCB(func)
    end)
end

exportHandler('GetAccount', GetAccount)
exportHandler('GetGangAccount', GetAccount)
exportHandler('GetAccountBalance', GetAccountBalance)
exportHandler('AddMoney', AddSocietyMoney)
exportHandler('AddGangMoney', AddSocietyMoney)
exportHandler('RemoveMoney', RemoveSocietyMoney)
exportHandler('RemoveGangMoney', RemoveSocietyMoney)
exportHandler('CreatePlayerAccount', CreatePlayerAccount)
exportHandler('CreateJobAccount', CreateJobAccount)
exportHandler('CreateGangAccount', CreateGangAccount)
exportHandler('CreateBankStatement', CreateBankStatement)
