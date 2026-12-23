function CreateVehicleWanted(plate, source)

    local self = {}
    self.plate  = plate
    self.source = source
    self.found = nil

    self.setState = function(v)
        if not self.found then
            self.found = v
        end
    end

    SetTimeout(math.random(1, 10) * 1000 * 60, function()
        if self.found ~= false then
            exports.oxmysql:execute('UPDATE `owned_vehicles` SET `stored` = @stored WHERE `plate` = @plate',{
                ['@stored'] = true,
                ['@plate']  = self.plate
            }, function()
                TriggerClientEvent('esx:showNotification', self.source, '~h~~b~Mashine Shoma Peyda Shod V Be Parking Montaghel Shod')                 
            end)
        else
            TriggerClientEvent('esx:showNotification', self.source, '~h~~r~Mashine Shoma Peyda Nashod Va Poole Shoma Bargasht Khord')

        end
        VehicleWanted[self.plate] = nil
    end)
    
    return self
end