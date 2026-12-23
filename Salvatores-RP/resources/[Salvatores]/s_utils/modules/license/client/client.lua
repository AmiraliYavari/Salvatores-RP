local function openLicenseMenu()
    ESX.selectPlayerMenu(function(src)
        lib.registerMenu({
            id = 'license_action_menu',
            title = 'Select Action',
            options = {
                { label = 'Add License',    icon = 'plus',  args = { action = 'add' } },
                { label = 'Remove License', icon = 'minus', args = { action = 'remove' } }
            },
        }, function(selected, scrollIndex, args)
            local action = args.action
            if action == 'add' then
                local options = {}
                for k, v in pairs(licenseConfig.licenses) do
                    if v.addAccess and (v.addAccess.all or v.addAccess[ESX.PlayerData.job.name]) then
                        table.insert(options, {
                            label = v.label,
                            value = k,
                            args = { value = k }
                        })
                    end
                end

                if #options == 0 then
                    table.insert(options, { label = 'Licensi Baraye Namayesh Vojud Nadarad' })
                end

                lib.registerMenu({
                    id = 'license_add_select',
                    title = 'Select License to Add',
                    options = options,
                }, function(selected, scrollIndex, args)
                    if not args then return end
                    local name = args.value
                    ExecuteCommand(('license %s %s %s'):format('add', src, name))
                end)
                lib.showMenu('license_add_select')
            elseif action == 'remove' then
                ESX.TriggerServerCallback('esx_license:getLicenses', function(licenses)
                    local options = {}
                    for k, v in pairs(licenses) do
                        local licenseType = v.type
                        local config = licenseConfig.licenses[licenseType]
                        if config and config.removeAccess and (config.removeAccess.all or config.removeAccess[ESX.PlayerData.job.name]) then
                            table.insert(options, {
                                label = config.label,
                                value = licenseType,
                                args = { value = licenseType }
                            })
                        end
                    end

                    if #options == 0 then
                        table.insert(options, { label = 'Licensi Baraye Namayesh Vojud Nadarad' })
                    end

                    lib.registerMenu({
                        id = 'license_remove_select',
                        title = 'Select License to Remove',
                        options = options,
                    }, function(selected, scrollIndex, args)
                        if not args then return end
                        local name = args.value
                        local confirm = lib.alertDialog({
                            header = 'Remove License',
                            content = 'Aya Mikhahid License Ra Delete Konid',
                            centered = true,
                            cancel = true
                        })
                        if confirm == 'confirm' then
                            ExecuteCommand(('license %s %s %s'):format('remove', src, name))
                        end
                    end)
                    lib.showMenu('license_remove_select')
                end, src)
            end
        end)
        lib.showMenu('license_action_menu')
    end, 5.0)
end

exports('openLicenseMenu', openLicenseMenu)
