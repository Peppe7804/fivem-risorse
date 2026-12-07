RegisterCommand('peppe_rpcheck', function(source, args)
    if source ~= 0 then return end
    if #args == 0 then print('Uso: peppe_rpcheck nome_risorsa [altra_risorsa]'); return end
    for _, nome in ipairs(args) do print(('%s: %s'):format(nome, GetResourceState(nome))) end
end, false)
