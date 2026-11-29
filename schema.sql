create table if not exists expo_applications (
  id uuid default gen_random_uuid() primary key,
  application_id text not null,
  student_name text not null,
  student_phone text not null,
  address text not null,
  college_name text not null,
  branch text not null,
  created_at timestamp with time zone default now()
);

alter table expo_applications enable row level security;

create policy "Allow public insert"
on expo_applications for insert
to anon
with check (true);

create policy "Allow read for export"
on expo_applications for select
to anon
using (true);
