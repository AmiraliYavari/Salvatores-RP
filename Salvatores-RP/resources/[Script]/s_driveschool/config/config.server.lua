--  ▄▀▄ █▄ █ █   ▀▄▀   █▀ ▄▀▄ █▀▄   ██▀ ▄▀▀ ▀▄▀
--  ▀▄▀ █ ▀█ █▄▄  █    █▀ ▀▄▀ █▀▄   █▄▄ ▄██ █ █
if Config.Core == "ESX" then
end


--  ▄▀▄ █▀▄ █▀▄   █   █ ▄▀▀ ██▀ █▄ █ ▄▀▀ ██▀
--  █▀█ █▄▀ █▄▀   █▄▄ █ ▀▄▄ █▄▄ █ ▀█ ▄██ █▄▄
RegisterNetEvent('vms_driveschoolv2:sv:checkmoney', function(passed, type)
    local src = source
    if passed then
        if Config.Core == "ESX" then
            TriggerEvent('esx_license:addLicense', src, type, function()
                TriggerClientEvent('vms_driveschoolv2:notification', src, Config.Translate['success_practical'], 'success')
            end)
        end
    else
        TriggerClientEvent('vms_driveschoolv2:notification', src, Config.Translate['failed_practical'], 'error')
    end
end)
