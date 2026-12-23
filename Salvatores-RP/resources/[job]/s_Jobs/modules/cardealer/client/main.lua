RegisterCommand('sellercar', function()
    if ESX.PlayerData.job.name == 'cardealer' then
        if IsPedInAnyVehicle(PlayerPedId(), false) then
            ESX.selectPlayerMenu(function(src)
                TriggerServerEvent('SellerCar:Transfer', ESX.GetPlate(GetVehiclePedIsIn(PlayerPedId(), false)), src)
            end, 3.0)
        else
            ESX.chatMessage("Shoma Bayad Dakhel Mashin Bashid")
        end
    end
end)