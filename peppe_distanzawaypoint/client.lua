RegisterCommand('peppe_distanzawaypoint', function()
    local blip = GetFirstBlipInfoId(8)
    if not DoesBlipExist(blip) then print('Imposta un segnaposto.'); return end
    local p = GetEntityCoords(PlayerPedId())
    local b = GetBlipInfoIdCoord(blip)
    print(('Distanza orizzontale: %.0f m'):format(#(vector2(p.x, p.y) - vector2(b.x, b.y))))
end, false)
