local blip

AddEventHandler('onClientResourceStop', function(nome)
    if nome == GetCurrentResourceName() and blip and DoesBlipExist(blip) then RemoveBlip(blip) end
end)

RegisterCommand('peppe_bliplocale', function()
    if blip and DoesBlipExist(blip) then RemoveBlip(blip); blip = nil; return end
    local p = GetEntityCoords(PlayerPedId())
    blip = AddBlipForCoord(p.x, p.y, p.z)
    SetBlipColour(blip, 3)
    BeginTextCommandSetBlipName('STRING')
    AddTextComponentSubstringPlayerName('Punto RP')
    EndTextCommandSetBlipName(blip)
end, false)
