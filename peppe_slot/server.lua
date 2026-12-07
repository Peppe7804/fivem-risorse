RegisterCommand('peppe_slot', function(source, args)
    if source ~= 0 then return end
    print(('Giocatori connessi: %d/%d'):format(#GetPlayers(), GetConvarInt('sv_maxclients', 0)))
end, false)
