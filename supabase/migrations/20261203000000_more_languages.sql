-- Japanese, Chinese (Simplified), Spanish and Vietnamese (UI, card text, delivery messages).
insert into public.languages (code, name, native_name, sort_order) values
  ('ja', 'Japanese', '日本語', 3),
  ('zh', 'Chinese (Simplified)', '中文', 4),
  ('es', 'Spanish', 'Español', 5),
  ('vi', 'Vietnamese', 'Tiếng Việt', 6)
on conflict (code) do update set name = excluded.name, native_name = excluded.native_name, sort_order = excluded.sort_order;
