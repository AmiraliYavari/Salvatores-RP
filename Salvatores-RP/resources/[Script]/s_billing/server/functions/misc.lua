local sequentalId = -1
local function setSequentalInvoiceId()
    local recentInvoice = MySQL.single.await('SELECT id FROM s_billing_invoices ORDER BY id DESC LIMIT 1')
    if recentInvoice == nil then
        sequentalId = 0
        return
    end
    sequentalId = recentInvoice.id
end

function GenerateSequentalUUID()
    if sequentalId == -1 then
        setSequentalInvoiceId()
    end
    sequentalId = sequentalId + 1
    local prefix = Config.UUIDPrefix
    local prefixLength = string.len(prefix)
    local totalLength = 14
    local indexLength = string.len(tostring(sequentalId))
    local randomDigitsNeeded = totalLength - prefixLength - indexLength
    local randomNumberPadding = ""
    for _ = 1, randomDigitsNeeded do
        randomNumberPadding = randomNumberPadding .. math.random(0, 9)
    end
    return prefix .. sequentalId .. randomNumberPadding
end
