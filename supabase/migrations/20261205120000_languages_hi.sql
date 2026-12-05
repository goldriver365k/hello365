-- Hindi (UI, card text, delivery messages) for India.
insert into public.languages (code, name, native_name, sort_order) values
  ('hi', 'Hindi', 'हिन्दी', 11)
on conflict (code) do update set name = excluded.name, native_name = excluded.native_name, sort_order = excluded.sort_order;
