-- Esquema inicial. Ejecutar en Supabase SQL Editor.
create table if not exists public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  slug text unique not null,
  description text,
  category text not null,
  price_ars integer not null check (price_ars > 0),
  active boolean not null default true,
  featured boolean not null default false,
  created_at timestamptz not null default now()
);
create table if not exists public.product_variants (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id) on delete cascade,
  size text not null,
  color text not null default 'Único',
  sku text unique,
  stock integer not null default 0 check (stock >= 0),
  unique(product_id,size,color)
);
create table if not exists public.product_images (
  id uuid primary key default gen_random_uuid(),
  product_id uuid not null references public.products(id) on delete cascade,
  image_url text not null,
  alt_text text,
  sort_order integer not null default 0
);
create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  customer_name text not null,
  email text not null,
  phone text,
  shipping_address jsonb,
  status text not null default 'pending' check (status in ('pending','paid','preparing','shipped','delivered','cancelled')),
  payment_reference text,
  total_ars integer not null check (total_ars >= 0),
  created_at timestamptz not null default now()
);
create table if not exists public.order_items (
  id uuid primary key default gen_random_uuid(),
  order_id uuid not null references public.orders(id) on delete cascade,
  variant_id uuid references public.product_variants(id),
  product_name text not null,
  size text,
  color text,
  quantity integer not null check (quantity > 0),
  unit_price_ars integer not null check (unit_price_ars >= 0)
);
-- Activar RLS en todas las tablas.
alter table public.products enable row level security;
alter table public.product_variants enable row level security;
alter table public.product_images enable row level security;
alter table public.orders enable row level security;
alter table public.order_items enable row level security;
-- Lectura pública únicamente de productos activos y sus variantes/imágenes.
create policy "Public can read active products" on public.products for select using (active = true);
create policy "Public can read variants of active products" on public.product_variants for select using (exists(select 1 from public.products p where p.id=product_id and p.active=true));
create policy "Public can read images of active products" on public.product_images for select using (exists(select 1 from public.products p where p.id=product_id and p.active=true));
-- No habilitar escritura pública. Las operaciones de administración y pedidos deben pasar por backend autenticado/Edge Functions.
