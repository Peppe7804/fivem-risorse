RegisterCommand('peppe_dipendenze', function(source, args)
    if source ~= 0 then return end
    local nome = args[1]
    if not nome or GetResourceState(nome) == 'missing' then
        print('Indica una risorsa esistente.')
        return
    end
    local numero = GetNumResourceMetadata(nome, 'dependency')
    if numero == 0 then print('Nessuna dipendenza dichiarata.'); return end
    for indice = 0, numero - 1 do
        print(GetResourceMetadata(nome, 'dependency', indice))
    end
end, false)
