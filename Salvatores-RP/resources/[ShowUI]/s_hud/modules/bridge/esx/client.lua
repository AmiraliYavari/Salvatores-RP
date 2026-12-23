-- Event triggered when a player is loaded
RegisterNetEvent('esx:playerLoaded', function(xPlayer)
    client.onPlayerLoad(true)
end)

-- Event triggered when a player logs out
RegisterNetEvent('esx:onPlayerLogout', function(xPlayer)
    client.onPlayerLoad(false)
end)

-- Event triggered on status update
AddEventHandler('status:updateStatus', function(status)
    for _, v in pairs(status) do
        local value = math.floor(v.percent or 0)
        if v.name == 'hunger' then
            PlayerData.hunger = value
        elseif v.name == 'thirst' then
            PlayerData.thirst = value
        elseif v.name == 'stress' then
            PlayerData.stress = value
        end
    end
end)

-- Event triggered to update stress value
RegisterNetEvent('hud:client:UpdateStress', function(newStress)
    PlayerData.stress = newStress
end)

-- Retrieves the player's data
---@return object PlayerData
function client.GetPlayerData()
    return client.framework.GetPlayerData()
end

-- Retrieves the balance of the specified account
---@param account 'bank'|'cash'|'extra_currency'
---@return integer Balance
function client.GetPlayerBalance(account)
    local xPlayer = client.GetPlayerData()

    if account == 'cash' then
        return xPlayer.money
    elseif account == 'bank' then
        return xPlayer.bank
    end

    return 0
end

-- Retrieves the player's job information
---@return table JobInfo
function client.GetPlayerJob()
    local label, grade = nil, nil
    local xPlayer = client.GetPlayerData()
    label = xPlayer.job.label
    grade = xPlayer.job.grade_label or xPlayer.job.grade_name
    return { label = label, grade = grade }
end

function client.GetPlayerGang()
    local label, grade = nil, nil
    local xPlayer = client.GetPlayerData()
    label = xPlayer.gang.label
    grade = xPlayer.gang.grade_label or xPlayer.gang.grade_name
    return { label = label, grade = grade }
end

-- Checks if the player is logged in
---@return boolean isLoggedIn
function client.IsPlayerLoaded()
    return client.framework.IsPlayerLoaded()
end
