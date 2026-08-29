-- Ejecutar esto en el SQL Editor de Supabase (Project > SQL Editor > New query)

create table productos (
  id uuid primary key default gen_random_uuid(),
  nombre text not null,
  categoria text,
  precio_inversion numeric(10,2) not null default 0,
  precio_detalle numeric(10,2) not null default 0,
  precio_docena numeric(10,2),
  stock_actual integer not null default 0,
  stock_minimo integer not null default 5,
  fecha_actualizacion timestamptz not null default now(),
  creado_en timestamptz not null default now()
);

create table ventas (
  id uuid primary key default gen_random_uuid(),
  producto_id uuid references productos(id) on delete cascade,
  cantidad_vendida integer not null,
  tipo_venta text not null default 'detalle', -- 'detalle' o 'docena'
  precio_total numeric(10,2) not null,
  fecha timestamptz not null default now()
);

create table movimientos_stock (
  id uuid primary key default gen_random_uuid(),
  producto_id uuid references productos(id) on delete cascade,
  tipo text not null, -- 'entrada' o 'ajuste'
  cantidad integer not null,
  fecha timestamptz not null default now()
);

-- Índices útiles
create index idx_ventas_producto on ventas(producto_id);
create index idx_ventas_fecha on ventas(fecha);
create index idx_movimientos_producto on movimientos_stock(producto_id);

-- Habilitar acceso (proyecto de un solo usuario / dueño).
-- Para empezar rápido, se deja acceso abierto vía la anon key.
-- Si más adelante agregas login, cambia estas políticas para exigir auth.uid().
alter table productos enable row level security;
alter table ventas enable row level security;
alter table movimientos_stock enable row level security;

create policy "acceso total productos" on productos for all using (true) with check (true);
create policy "acceso total ventas" on ventas for all using (true) with check (true);
create policy "acceso total movimientos" on movimientos_stock for all using (true) with check (true);
