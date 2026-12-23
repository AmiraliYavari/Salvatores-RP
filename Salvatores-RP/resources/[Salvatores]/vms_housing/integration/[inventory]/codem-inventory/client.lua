if Config.Inventory ~= 's_inventory' then
    return
end

function OpenStorage(metadata)
    TriggerServerEvent('codem-inventory:server:openstash', metadata.id, metadata.slots, metadata.weight, 'Storage')
end