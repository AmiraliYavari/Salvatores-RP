if Configfirework.Core == "ESX" then
    for k, v in pairs(Configfirework.Fireworks) do
        if v.item then
            ESX.RegisterUsableItem(v.item, function(source)
                local xPlayer = ESX.GetPlayerFromId(source)
                if Configfirework.NeedLighter then
                    local isHaveLighter = xPlayer.getInventoryItem(Configfirework.LighterItem).count
                    if isHaveLighter == 0 then
                        return TriggerClientEvent('vms_firework:notification', source, 'NEED_LIGHTER', 5000, 'error')
                    end
                end
                if v.itemRemovable then
                    xPlayer.removeInventoryItem(v.item, 1)
                end
                
                TriggerClientEvent('vms_firework:startFirework', source, k)
            end)
        end
    end
end


