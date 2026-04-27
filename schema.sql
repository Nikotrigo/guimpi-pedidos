-- ══════════════════════════════════════════════
--  GUIMPI V — Schema Supabase
--  Correr en: Supabase → SQL Editor → New query
-- ══════════════════════════════════════════════

-- Pedidos
create table orders (
  id            serial primary key,
  nombre        text,
  apellido      text,
  tel           text,
  dir           text,
  tipo          text,        -- 'delivery' | 'mostrador'
  canal         text,        -- 'whatsapp' | 'telefono' | 'presencial'
  items         jsonb,       -- [{type, id, name, qty, price}]
  pago          text,        -- 'efectivo' | 'tarjeta' | 'transferencia'
  estado        text,        -- 'creado' | 'listo' | 'entregado' | 'anulado'
  dk            float,
  grupo         text,
  extra         float default 0,
  rep_id        int,
  nota          text,
  at            timestamptz default now(),
  ready_at      timestamptz,
  delivered_at  timestamptz,
  cancelled_at  timestamptz
);

-- Proveedores
create table providers (
  id      serial primary key,
  nombre  text not null,
  tel     text,
  cat     text,
  nota    text
);

-- Historial de compras por proveedor
create table provider_history (
  id          serial primary key,
  provider_id int references providers(id) on delete cascade,
  f           date,
  d           text,
  m           numeric,
  edit_log    text
);

-- Configuración (precios y costos como JSON)
create table config (
  id    text primary key,  -- 'prices' | 'costs'
  data  jsonb default '{}'
);

-- Filas iniciales de configuración
insert into config (id, data) values ('prices', '{}') on conflict do nothing;
insert into config (id, data) values ('costs',  '{}') on conflict do nothing;

-- ══════════════════════════════════════════════
--  Deshabilitar RLS (acceso libre desde el browser)
--  Para una pizzería interna está bien.
--  Si querés agregar auth después, activalo y creás políticas.
-- ══════════════════════════════════════════════
alter table orders            disable row level security;
alter table providers         disable row level security;
alter table provider_history  disable row level security;
alter table config            disable row level security;
