local ActiveTrips = {}
local LastPassenger = {}

RegisterNetEvent('taxi:startTrip', function(target)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)
    local xTarget = ESX.GetPlayerFromId(target)
    if xPlayer and xTarget then
        if xPlayer.job.name == 'taxi' then
            if not ActiveTrips[src] then
                local ped = GetPlayerPed(src)
                local coords = GetEntityCoords(ped)
                local startprice = false
                if LastPassenger[src] and LastPassenger[src] == target then
                    startprice = true
                end
                LastPassenger[src] = target
                ActiveTrips[src] = {
                    target = target,
                    started = os.time(),
                    price = 0,
                    distance = 0,
                    coords = coords
                }
                TriggerClientEvent('taxi:startTrip', src, coords, true, startprice)
                TriggerClientEvent('taxi:startTrip', target, coords, false, startprice)
                TriggerClientEvent('chatMessage', src, "[SYSTEM]", { 255, 0, 0 }, "^0Yek Safar Shoroe Shod")
                TriggerClientEvent('chatMessage', target, "[SYSTEM]", { 255, 0, 0 }, "^0Yek Safar Tavasot ["..src.."] Shoroe Shod")
            else
                TriggerClientEvent('chatMessage', src, "[SYSTEM]", { 255, 0, 0 }, "^0Shoma Az Ghabel Yek Safar Fa`al Darid")
            end
        end
    end
end)

RegisterNetEvent('taxi:updateTripPrice', function(price, distance)
    local src = source
    if ActiveTrips[src] then
        price = tonumber(price)
        distance = tonumber(distance)
        if price and distance then
            ActiveTrips[src].price = math.floor(price)
            ActiveTrips[src].distance = distance
        end
    end
end)

RegisterNetEvent('taxi:endTrip', function()
    local src = source
    if ActiveTrips[src] then
        local trip = ActiveTrips[src]
        local xPlayer = ESX.GetPlayerFromId(src)
        local xTarget = ESX.GetPlayerFromId(trip.target)

        if not xPlayer then
            ActiveTrips[src] = nil
            return
        end

        local price = trip.price

        if price <= 0 then
            TriggerClientEvent('chatMessage', src, "[SYSTEM]", { 255, 0, 0 }, "^0Hazine Safar Peyda Nashod")
            ActiveTrips[src] = nil
            return
        end

        if xTarget then
            exports["s_billing"]:CreateInvoice({
                total = price,
                taxPercentage = 10,
                sender = 'taxi',
                senderId = xPlayer.identifier,
                senderName = xPlayer.fullname,
                recipientId = xTarget.identifier,
                recipientName = xTarget.fullname,
                recipientType = 'company',
                items = {
                    {
                        key = "taximeter",
                        label = "Taxi Meter",
                        price = price,
                        quantity = 1,
                        priceChange = false,
                        quantityChange = false
                    }
                },
                notes = "",
                senderCompanyName = "Taxi",
                skipAcceptance = true
            })
            TriggerClientEvent('chatMessage', trip.target, "[SYSTEM]", { 255, 0, 0 }, "^0Safar Be Payan Resid Mablaghe Ghabez Shode : $"..price)
            TriggerClientEvent('taxi:stopTrip', trip.target)
        end
        TriggerClientEvent('chatMessage', src, "[SYSTEM]", { 255, 0, 0 }, "^0Safar Be Payan Resid")
        TriggerClientEvent('taxi:stopTrip', src)
        ActiveTrips[src] = nil
    end
end)

AddEventHandler('playerDropped', function()
    local src = source
    if ActiveTrips[src] then
        local trip = ActiveTrips[src]
        TriggerClientEvent('taxi:stopTrip', trip.target)
        ActiveTrips[src] = nil
    end
end)