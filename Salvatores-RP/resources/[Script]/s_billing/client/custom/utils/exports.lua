exports('OpenBillingMenu', OpenBillingMenu)
exports('CloseBillingMenu', CloseBillingMenu)
exports('ToggleAvailability', function(bool)
    BillingDisabled = not bool
    if not bool and BillingOpen then
        CloseBillingMenu()
    end
end)

exports('PayInvoice', function(invoiceId)
    local success, amountPaid = lib.callback.await('billing:server:invoice:pay', false, invoiceId)
    return success, amountPaid
end)

exports('CancelInvoice', function(invoiceId)
    local success = lib.callback.await('billing:server:invoice:cancel', false, invoiceId)
    return success
end)

exports('CreateInvoice', function(invoiceData)
    local invoice = lib.callback.await('billing:server:invoice:create', false, invoiceData)
    return invoice
end)
