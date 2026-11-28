-- Shared sign-up requests for the EDEN prototype (demo only: open to anyone with the link)
create table if not exists public.proto_requests (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.proto_requests enable row level security;
drop policy if exists "proto read" on public.proto_requests;
drop policy if exists "proto insert" on public.proto_requests;
drop policy if exists "proto update" on public.proto_requests;
drop policy if exists "proto delete" on public.proto_requests;
create policy "proto read"   on public.proto_requests for select to anon, authenticated using (true);
create policy "proto insert" on public.proto_requests for insert to anon, authenticated with check (true);
create policy "proto update" on public.proto_requests for update to anon, authenticated using (true) with check (true);
create policy "proto delete" on public.proto_requests for delete to anon, authenticated using (true);
grant select, insert, update, delete on public.proto_requests to anon, authenticated;
