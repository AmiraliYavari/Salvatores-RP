ESX.RegisterServerCallback('gps:getdata', function(source, cb)
    local data = {}
    local xPlayer = ESX.GetPlayerFromId(source)
    if xPlayer then
        for k, v in pairs(ConfigGPS.JobList) do
            data[k] = {}
        end
        local jobName = xPlayer.job.name
        if jobName ~= 'nojob' then
            if ConfigGPS.JobAccess[jobName] ~= nil then
                for k, v in pairs(ConfigGPS.JobAccess[jobName]) do
                    local xPlayers = ESX.GetExtendedPlayers('job', k)
                    for _, player in ipairs(xPlayers) do
                        if player then
                            if xPlayer.source ~= player.source then
                                data[k][player.source] = {
                                   name = player.fullname,
                                    coords = GetEntityCoords(GetPlayerPed(player.source))
                                }
                            end
                        end
                    end
                end
            else
                local xPlayers = ESX.GetExtendedPlayers('job', jobName)
                for _, player in ipairs(xPlayers) do
                    if player then
                        if xPlayer.source ~= player.source then
                            data[jobName][player.source] = {
                                name = player.fullname,
                                coords = GetEntityCoords(GetPlayerPed(player.source))
                            }
                        end
                    end
                end
            end
            cb(data)
        else
            cb(nil)
        end
    else
        cb(nil)
    end
end)