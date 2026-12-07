local inizio

RegisterCommand('peppe_distanza', function()
    local posizione = GetEntityCoords(PlayerPedId())
    if not inizio then
        inizio = posizione
        print('Punto iniziale registrato. Ripeti il comando sul punto finale.')
        return
    end
    print(('Distanza 3D: %.2f m'):format(#(posizione - inizio)))
    inizio = nil
end, false)
