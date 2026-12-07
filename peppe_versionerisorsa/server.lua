RegisterCommand('peppe_versionerisorsa', function(source, args)
    if source ~= 0 then return end
    local nome = args[1]
    if not nome then print('Uso: peppe_versionerisorsa nome_risorsa'); return end
    print(GetResourceMetadata(nome, 'version', 0) or 'Versione assente o risorsa inesistente.')
end, false)
