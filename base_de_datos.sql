create table public.movimientos (
  id bigint generated always as identity primary key,
  tipo text not null check (tipo in ('Alta','Baja')),
  alm  text not null check (alm in ('Preferidas','Crudo','Terminados')),
  clave text not null,
  tela text not null default '',
  m numeric(12,2) not null check (m > 0),
  f date not null,
  lote text not null default '',
  resp text not null default '',
  obs  text not null default '',
  upd timestamptz not null default now()
);
alter table public.movimientos enable row level security;
revoke all on public.movimientos from anon;
grant select, insert, update, delete on public.movimientos to authenticated;
create policy "usuarios con sesion" on public.movimientos
  for all to authenticated using (true) with check (true);
