RegisterNUICallback('billing:misc:get-config', function(_, cb)
    cb({
        language = Config.Language,
        dateFormat = Config.DateFormat,
        showFullName = Config.ShowFullName,
        societyFilters = Config.SocietyFilters,
        dateTimeFormat = Config.DateTimeFormat,
        currencyFormat = Config.CurrencyFormat,
        currencySymbol = Config.CurrencySymbol,
        allowOverdraft = Config.AllowOverdraft,
        overdraftLimit = Config.OverdraftLimit,
        highlightNewInvoiceDuration = Config.HighlightNewInvoiceDuration,
    })
end)

RegisterNuiCallback('billing:get-available-recipients', function(_, cb)
    local availableRecipients = GetNearbyAvailablePlayers()
    cb(availableRecipients)
end)

function SendUIAction(action, data)
    SendNUIMessage({
        action = action,
        data = data
    })
end
