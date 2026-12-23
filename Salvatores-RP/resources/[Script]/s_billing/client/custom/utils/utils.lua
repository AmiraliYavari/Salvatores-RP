local description = "New Invoice Received"

RegisterNetEvent('billing:client:send-notification', function()
    if Config.AlertsMode == 'custom' then
        Framework.ShowNotification(description, 'bank')
    elseif Config.AlertsMode == 'phone' then
        exports["lb-phone"]:SendNotification({
            app = "Wallet",
            title = "Banking",
            content = description,
        })
    end
end)

RegisterNetEvent('billing:client:on-invoice-created', function(invoice)
    if (BillingOpen) then
        SendUIAction('billing:update-invoices', invoice)
    else
        description = 'New invoice Received From ' .. invoice.senderName
        TriggerEvent('billing:client:send-notification')
    end
end)

RegisterNetEvent('billing:client:on-invoice-paid', function(invoice)
    if (BillingOpen) then
        SendUIAction('billing:on-invoice-paid', invoice)
    else
        description = 'Invoice Paid From ' .. invoice.recipientName
        TriggerEvent('billing:client:send-notification')
    end
end)

RegisterNetEvent('billing:client:on-invoice-cancelled', function(invoiceId)
    if (BillingOpen) then
        SendUIAction('billing:on-invoice-cancelled', invoiceId)
    else
        description = 'Invoice Cancelled'
        TriggerEvent('billing:client:send-notification')
    end
end)

RegisterNetEvent('billing:client:on-invoice-accepted', function(invoiceId)
    if (BillingOpen) then
        SendUIAction('billing:on-invoice-accepted', invoiceId)
    else
        description = 'Invoice Accepted'
        TriggerEvent('billing:client:send-notification')
    end
end)

RegisterNetEvent('billing:client:on-invoice-rejected', function(invoiceId)
    if (BillingOpen) then
        SendUIAction('billing:on-invoice-rejected', invoiceId)
    else
        description = 'Invoice Rejected'
        TriggerEvent('billing:client:send-notification')
    end
end)

RegisterNetEvent('billing:client:on-external-invoice-paid', function(invoice)
    debugPrint('External Invoice Paid: billing:client:on-external-invoice-paid')
    if (BillingOpen) then
        SendUIAction('billing:on-invoice-paid', invoice)
    else
        description = 'Someone Paid Your Invoice With ID: ' .. invoice.uuid
        TriggerEvent('billing:client:send-notification')
    end
end)

function GetNearbyAvailablePlayers()
    local availableRecipients = {}
    local location = GetEntityCoords(PlayerPedId())
    local players = lib.getNearbyPlayers(location, Config.NearbyDistance)
    for i = 1, #players do
        local player = players[i]
        if player then
            local playerId = GetPlayerServerId(player.id)
            local playerData = lib.callback.await('billing:server:get-player-data', false, playerId)
            if playerData then
                availableRecipients[#availableRecipients + 1] = playerData
            end
        end
    end
    return availableRecipients
end
