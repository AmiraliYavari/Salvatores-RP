
RegisterNetEvent('job:spawnObject')
AddEventHandler('job:spawnObject', function(netId, jobName)
    TriggerClientEvent('job:syncObjectState', -1, netId, jobName)
end)


RegisterNetEvent('job:deleteObject')
AddEventHandler('job:deleteObject', function(netId)
    TriggerClientEvent('job:removeObject', -1, netId)
end)
