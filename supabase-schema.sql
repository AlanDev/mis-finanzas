-- ============================================================
--  Mis Finanzas — esquema de base de datos para Supabase
--  Copiá TODO esto en: Supabase -> SQL Editor -> New query -> Run
-- ============================================================

-- Tabla de movimientos (uno por ingreso/egreso)
create table if not exists public.movimientos (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null default auth.uid() references auth.users (id) on delete cascade,
  tipo        text not null check (tipo in ('ingreso', 'egreso')),
  monto       bigint not null check (monto >= 0),
  categoria   text not null,
  descripcion text,
  fecha       date not null,
  created_at  timestamptz not null default now()
);

-- Índice para consultar rápido por usuario y fecha
create index if not exists movimientos_user_fecha_idx
  on public.movimientos (user_id, fecha desc);

-- ---- Seguridad por fila: cada persona ve y edita SOLO lo suyo ----
alter table public.movimientos enable row level security;

drop policy if exists "ver propios"     on public.movimientos;
drop policy if exists "crear propios"   on public.movimientos;
drop policy if exists "editar propios"  on public.movimientos;
drop policy if exists "borrar propios"  on public.movimientos;

create policy "ver propios"    on public.movimientos
  for select using (auth.uid() = user_id);

create policy "crear propios"  on public.movimientos
  for insert with check (auth.uid() = user_id);

create policy "editar propios" on public.movimientos
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "borrar propios" on public.movimientos
  for delete using (auth.uid() = user_id);
