create table if not exists leads (
  id bigint generated always as identity primary key,
  created_at timestamptz default now(),
  name text, phone text, preference text, room_type text,
  visit_day text, page text, query text,
  status text default 'new'
);
alter table leads enable row level security;
create policy "anyone can add a lead" on leads for insert to anon with check (true);

-- Admin access (create a staff user in Supabase Auth, then log in at admin.html)
create policy "staff can read leads" on leads for select to authenticated using (true);
create policy "staff can update leads" on leads for update to authenticated using (true) with check (true);
create table if not exists availability (key text primary key, value int);
alter table availability enable row level security;
create policy "anyone can read availability" on availability for select to anon, authenticated using (true);
create policy "staff can edit availability" on availability for all to authenticated using (true) with check (true);
insert into availability (key, value) values ('girls', null), ('boys', null) on conflict do nothing;
