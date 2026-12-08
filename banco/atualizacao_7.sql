-- SimulaBr · atualização 7: XP dos jogadores, XP exigido por veículo e doação do administrador
-- Rode este arquivo inteiro no Supabase (SQL Editor → New query → colar → Run). Pode rodar mais de uma vez.

-- 1) XP do jogador
alter table public.perfis add column if not exists xp integer not null default 0 check (xp >= 0);

-- 2) XP exigido por veículo. Vazio (null) = automático pelo preço: 1 XP a cada R$ 100 acima de R$ 60.000
alter table public.veiculos_catalogo add column if not exists xp_min integer check (xp_min is null or xp_min >= 0);

create or replace function public.xp_exigido(c public.veiculos_catalogo) returns integer
language sql immutable as $$
  select coalesce(c.xp_min, greatest(0, (c.preco - 60000) / 100))
$$;

-- 3) a doação entra no histórico
alter table public.historico drop constraint if exists historico_tipo_check;
alter table public.historico add constraint historico_tipo_check check (tipo in ('frete','linha','gasto','doacao'));

-- 4) receber pagamento agora também dá XP (1 XP a cada R$ 20 recebidos)
create or replace function public.receber(p_tipo text, p_valor integer, p_desc text) returns bigint
language plpgsql security definer set search_path = public as $$
declare novo bigint;
begin
  if auth.uid() is null then raise exception 'Entre na sua conta'; end if;
  if p_tipo not in ('frete','linha') or p_valor < 1 or p_valor > 20000 then raise exception 'Valor inválido'; end if;
  if exists (select 1 from historico where jogador = auth.uid() and tipo in ('frete','linha')
             and criado_em > now() - interval '45 seconds') then
    raise exception 'Pagamento repetido'; end if;
  insert into historico (jogador, tipo, descricao, valor) values (auth.uid(), p_tipo, left(p_desc, 120), p_valor);
  update perfis set dinheiro = dinheiro + p_valor, xp = xp + greatest(1, p_valor / 20)
    where id = auth.uid() returning dinheiro into novo;
  return novo;
end $$;

-- 5) primeiro veículo e compra: exigem o XP (o administrador não precisa)
create or replace function public.primeiro_veiculo(p_modelo text) returns bigint
language plpgsql security definer set search_path = public as $$
declare v_id bigint; c veiculos_catalogo;
begin
  if auth.uid() is null then raise exception 'Entre na sua conta'; end if;
  if exists (select 1 from veiculos_jogador where dono = auth.uid()) then
    raise exception 'Você já tem veículo: compre outros na garagem'; end if;
  select * into c from veiculos_catalogo where id = p_modelo;
  if c.id is null or c.tipo = 'carreta' or (c.status <> 'publico' and not eh_admin()) then
    raise exception 'Veículo indisponível'; end if;
  if not eh_admin() and (select xp from perfis where id = auth.uid()) < xp_exigido(c) then
    raise exception 'Precisa de % XP para este veículo', xp_exigido(c); end if;
  insert into veiculos_jogador (dono, modelo) values (auth.uid(), p_modelo) returning id into v_id;
  update perfis set veiculo_ativo = v_id where id = auth.uid();
  return v_id;
end $$;

create or replace function public.comprar_veiculo(p_modelo text) returns bigint
language plpgsql security definer set search_path = public as $$
declare v_id bigint; c veiculos_catalogo; adm boolean := eh_admin();
begin
  if auth.uid() is null then raise exception 'Entre na sua conta'; end if;
  select * into c from veiculos_catalogo where id = p_modelo;
  if c.id is null or (c.status <> 'publico' and not adm) then raise exception 'Veículo indisponível'; end if;
  if exists (select 1 from veiculos_jogador where dono = auth.uid() and modelo = p_modelo) then
    raise exception 'Você já tem esse veículo'; end if;
  if not adm and not perto_garagem(auth.uid()) then raise exception 'Vá até uma garagem para comprar'; end if;
  if not adm and (select xp from perfis where id = auth.uid()) < xp_exigido(c) then
    raise exception 'Precisa de % XP para este veículo', xp_exigido(c); end if;
  if not adm then
    update perfis set dinheiro = dinheiro - c.preco where id = auth.uid() and dinheiro >= c.preco;
    if not found then raise exception 'Dinheiro insuficiente'; end if;
    insert into historico (jogador, tipo, descricao, valor) values (auth.uid(), 'gasto', 'Compra: ' || c.nome, -c.preco);
  end if;
  insert into veiculos_jogador (dono, modelo) values (auth.uid(), p_modelo) returning id into v_id;
  return v_id;
end $$;

-- 6) doação do administrador: XP e/ou dinheiro para um jogador, pelo nome de usuário
create or replace function public.admin_doar(p_usuario text, p_xp integer, p_dinheiro integer) returns text
language plpgsql security definer set search_path = public as $$
declare alvo perfis;
begin
  if not eh_admin() then raise exception 'Só o administrador pode doar'; end if;
  if coalesce(p_xp, 0) < 0 or coalesce(p_dinheiro, 0) < 0 then raise exception 'Valor inválido'; end if;
  if coalesce(p_xp, 0) = 0 and coalesce(p_dinheiro, 0) = 0 then raise exception 'Informe XP ou dinheiro'; end if;
  select * into alvo from perfis where usuario = p_usuario::citext;
  if alvo.id is null then raise exception 'Jogador "%" não encontrado', p_usuario; end if;
  update perfis set xp = xp + coalesce(p_xp, 0), dinheiro = dinheiro + coalesce(p_dinheiro, 0) where id = alvo.id;
  insert into historico (jogador, tipo, descricao, valor)
    values (alvo.id, 'doacao', left('Doação do administrador: ' || coalesce(p_xp, 0) || ' XP', 120), coalesce(p_dinheiro, 0));
  return alvo.usuario;
end $$;

grant execute on function public.admin_doar(text, integer, integer) to authenticated;
grant execute on function public.xp_exigido(public.veiculos_catalogo) to authenticated;
