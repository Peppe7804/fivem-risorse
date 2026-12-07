RegisterCommand('peppe_statirisorse', function(source, args)
    if source ~= 0 then return end
    local conteggi, stati = {}, {}
    for indice = 0, GetNumResources() - 1 do
        local nome = GetResourceByFindIndex(indice)
        if nome then
            local stato = GetResourceState(nome)
            if not conteggi[stato] then stati[#stati + 1] = stato end
            conteggi[stato] = (conteggi[stato] or 0) + 1
        end
    end
    table.sort(stati)
    for _, stato in ipairs(stati) do print(('%s: %d'):format(stato, conteggi[stato])) end
end, false)
