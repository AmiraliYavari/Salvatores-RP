local ESX = exports['essentialmode']:getSharedObject()

local QuizRequests = {}


---@param profileName string
---@return table | nil
local function GetProfile(profileName)
    return Config.Profile[profileName]
end


---@param count number
---@return table
local function GetRandomQuestions(count)
    local questions = {}
    local pool = {}

    for _, q in pairs(Config.Questions) do
        table.insert(pool, q)
    end

    math.randomseed(os.time() + math.random(9999))
    for i = 1, count do
        if #pool == 0 then break end
        local idx = math.random(1, #pool)
        table.insert(questions, pool[idx])
        table.remove(pool, idx)
    end
    return questions
end


---@param src number
---@param profileName string
function OpenQuiz(src, profileName)
    local profile = GetProfile(profileName)
    if not profile then
        TriggerClientEvent('chat:addMessage', src, {
            args = { '^1[Quiz]', 'Profile Peyda Nashod!' }
        })
        return
    end

    local questions = GetRandomQuestions(profile.CountQuestions)
    TriggerClientEvent("s_quiz:showMenu", src, profile, questions)
end

-- RegisterNetEvent("s_quiz:finishQuiz", function(data)
--     local src = source
--     if not data or type(data) ~= "table" then return end

--     local profileName = data.profile or "unknown"
--     local wrongAnswers = data.wrongAnswers or 0
--     local profile = GetProfile(profileName)

--     if not profile then return end

--     if wrongAnswers > profile.maxWrongAnswers then
--         TriggerClientEvent('chat:addMessage', src, {
--             args = { '^2[Quiz]', 'Shoma Azmon Ra Rad Shodid' }
--         })
--     else
--         TriggerClientEvent('chat:addMessage', src, {
--             args = { '^2[Quiz]', 'Shoma Azmon ' .. profileName .. ' Ra Ba Movafaghait Pass Kardid' }
--         })
--     end
-- end)

RegisterNetEvent("s_quiz:finishQuiz", function(result)
    local src = source
    if not result or type(result) ~= "table" or not result.data then return end

    local data           = result.data

    local correctAnswers = data.correctAnswers
    local wrongAnswers   = data.wrongAnswers
    local totalQuestions = data.totalQuestions
    local passed         = data.passed

    if not passed then
        TriggerClientEvent('chat:addMessage', src, {
            args = { '^1[Quiz]', '^1Shoma Dar Azmoon Rad Shodid!' }
        })
    else
        TriggerClientEvent('chat:addMessage', src, {
            args = { '^1[Quiz]', '^2Shoma Azmoon Ro Pass Kardid' }
        })
    end

    local adminId = QuizRequests[src]
    if adminId then
        TriggerClientEvent('chat:addMessage', adminId, {
            args = {
                '^5[Quiz-Result]',
                ('Player [%s] Azmoon Ro Tamom Kard | Pass Shode: %s | Dorost: %s | Ghalat: %s'):format(src, passed and "✅" or "❌", correctAnswers, wrongAnswers)
            }
        })
        QuizRequests[src] = nil
    end
end)

RegisterCommand("quiz", function(src, args)
    local xPlayer = ESX.GetPlayerFromId(src)
    local xPlayer2 = ESX.GetPlayerFromId(args[1])
    local target = tonumber(args[1])
    local profileName = args[2]

    if tonumber(xPlayer.permission_level) < 13 then
        TriggerClientEvent('chat:addMessage', src, {
            args = { '^1[System]', 'Shoma Dastresi Kafi Nadarid!' }
        })
        return
    end

    if not profileName or not target then
        TriggerClientEvent('chat:addMessage', src, {
            args = { '^3[Quiz]', 'Use Command: /quiz <Id> <Profile>' }
        })
        return
    end

    if not xPlayer2 then
        TriggerClientEvent('chat:addMessage', src, {
            args = { '^1[Quiz]', 'Player Online Nist!' }
        })
        return
    end


    QuizRequests[target] = src

    OpenQuiz(target, profileName)
end, false)
