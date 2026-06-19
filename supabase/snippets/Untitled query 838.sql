create table public.pedidos (
  id             bigserial primary key,
  mesa_id        int references public.mesas(id),
  user_id     uuid references public.perfiles(id),
  estado         text not null default 'pendiente'
                 check (estado in ('pendiente','en_barra','listo','entregado','cancelado')),
  estado_pago    text not null default 'pendiente'
                 check (estado_pago in ('pendiente','pagado','cancelado')),
  importe          numeric(8,2),
  stripe_session text,
  stripe_payment text,
  creado_en      timestamptz not null default now(),
  actualizado    timestamptz not null default now()
);