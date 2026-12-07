local punto

CreateThread(function()
    while true do
        if punto and #(GetEntityCoords(PlayerPedId()) - punto) < 70.0 then
            DrawMarker(1, punto.x, punto.y, punto.z - 1.0, 0.0, 0.0, 0.0, 0.0, 0.0, 0.0,
                1.0, 1.0, 0.3, 30, 145, 255, 150, false, false, 2, false, nil, nil, false)
            Wait(0)
        else
            Wait(250)
        end
    end
end)

RegisterCommand('peppe_rpmarkers', function()
    if punto then punto = nil; print('Marker rimosso.'); return end
    punto = GetEntityCoords(PlayerPedId())
    print('Marker locale attivo.')
end, false)
