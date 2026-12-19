-- SimulaBr · atualização 10: skins oficiais para os NPCs
-- Cada skin oficial ganha a marcação "npc" (botão 🚌 NPC no painel do administrador).
-- Os ônibus/caminhões NPC de um modelo sorteiam uma das skins marcadas; sem marcadas, usam a pintura de sempre.
-- Skins marcadas para NPC ficam visíveis para todos os jogadores (para aparecerem nos NPCs), mesmo se não estiverem à venda.
alter table public.skins_oficiais add column if not exists npc boolean not null default false;

drop policy if exists sk_ler on public.skins_oficiais;
create policy sk_ler on public.skins_oficiais for select using (status = 'publico' or padrao or npc or eh_admin());
