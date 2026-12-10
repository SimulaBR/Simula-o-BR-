-- SimulaBr · atualização 8: a tabela de ajustes aceita todos os tipos que o jogo usa
-- (antes só aceitava lanterna, farol e suspensão; placas e outros ajustes do administrador podiam ser recusados)
alter table public.ajustes drop constraint if exists ajustes_tipo_check;
alter table public.ajustes add constraint ajustes_tipo_check
  check (tipo in ('lanterna','farol','suspensao','molde','placa'));
