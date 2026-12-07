-- EDEN prototype: shared live orders, chats and social tables (demo only: open to anyone with the link)
do $$
declare t text;
begin
  foreach t in array array['proto_orders','proto_msgs','proto_posts','proto_comments','proto_likes','proto_people']
  loop
    execute format('create table if not exists public.%I (id text primary key, data jsonb not null, updated_at timestamptz not null default now())', t);
    execute format('alter table public.%I enable row level security', t);
    execute format('drop policy if exists "demo all" on public.%I', t);
    execute format('create policy "demo all" on public.%I for all to anon, authenticated using (true) with check (true)', t);
    execute format('grant select, insert, update, delete on public.%I to anon, authenticated', t);
  end loop;
end $$;
