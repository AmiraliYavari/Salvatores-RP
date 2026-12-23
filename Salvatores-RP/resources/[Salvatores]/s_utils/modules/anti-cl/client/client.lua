RegisterNetEvent("MH:AntiCL")
AddEventHandler("MH:AntiCL", function(id, crds, identifier, name, reason)
    Display(id, crds, identifier, name, reason)
end)

function Display(id, crds, identifier, name, reason)
    local displaying = true
    Citizen.CreateThread(function()
        Wait(20*1000)
        displaying = false
    end)
    Citizen.CreateThread(function()
        while displaying do
            Wait(1)
            local pcoords = GetEntityCoords(PlayerPedId())
            if GetDistanceBetweenCoords(crds.x, crds.y, crds.z, pcoords.x, pcoords.y, pcoords.z, true) < 25.0 then 
                DrawText3DSecond(crds.x, crds.y, crds.z+0.15, name .. " Left the Game") 
                DrawText3D(crds.x, crds.y, crds.z, "ID: "..id.." ("..identifier..")\nReason: "..reason)
            else
                Citizen.Wait(5000)
            end
        end
    end)
end

function DrawText3DSecond(x,y,z, text)
    local onScreen,_x,_y=World3dToScreen2d(x,y,z)
    local px,py,pz=table.unpack(GetGameplayCamCoords())
    SetTextScale(0.45, 0.45)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255,0,0, 215)
    SetTextEntry("STRING")
    SetTextCentre(1)
    AddTextComponentString(text)
    DrawText(_x,_y)
end

function DrawText3D(x,y,z, text)
    local onScreen,_x,_y=World3dToScreen2d(x,y,z)
    local px,py,pz=table.unpack(GetGameplayCamCoords())
    SetTextScale(0.45, 0.45)
    SetTextFont(4)
    SetTextProportional(1)
    SetTextColour(255,255,255, 215)
    SetTextEntry("STRING")
    SetTextCentre(1)
    AddTextComponentString(text)
    DrawText(_x,_y)
end
