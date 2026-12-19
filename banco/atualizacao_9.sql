-- SimulaBr · atualização 9: veículo que o administrador põe na lixeira sai da garagem dos jogadores,
-- com o dinheiro da compra de volta (só se o jogador pagou; veículo de graça/primeiro veículo não devolve nada)
-- Rode uma vez no Supabase: SQL Editor → New query → colar → Run.

alter table public.historico drop constraint if exists historico_tipo_check;
alter table public.historico add constraint historico_tipo_check
  check (tipo in ('frete','linha','gasto','doacao','reembolso'));

create or replace function public.devolver_lixeira() returns integer
language plpgsql security definer set search_path = public as $$
declare ids text[]; r record; pago integer; n integer := 0;
begin
  if auth.uid() is null or eh_admin() then return 0; end if;
  select array(select jsonb_array_elements_text(dados->'ids')) into ids
    from ajustes where modelo = '_lixeira' and tipo = 'molde';
  if ids is null or coalesce(array_length(ids, 1), 0) = 0 then return 0; end if;
  for r in select vj.id, vj.modelo, c.nome from veiculos_jogador vj
             left join veiculos_catalogo c on c.id = vj.modelo
            where vj.dono = auth.uid() and vj.modelo = any(ids) loop
    select -h.valor into pago from historico h
     where h.jogador = auth.uid() and h.tipo = 'gasto' and h.descricao = 'Compra: ' || r.nome
     order by h.criado_em desc limit 1;
    delete from veiculos_jogador where id = r.id;
    if coalesce(pago, 0) > 0 then
      update perfis set dinheiro = dinheiro + pago where id = auth.uid();
      insert into historico (jogador, tipo, descricao, valor)
        values (auth.uid(), 'reembolso', left('Devolução (veículo retirado): ' || coalesce(r.nome, r.modelo), 120), pago);
    end if;
    pago := null; n := n + 1;
  end loop;
  return n;
end $$;

grant execute on function public.devolver_lixeira() to authenticated;
