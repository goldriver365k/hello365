-- Portuguese, Indonesian, French and Thai (UI, card text, delivery messages).
insert into public.languages (code, name, native_name, sort_order) values
  ('pt', 'Portuguese', 'Português', 7),
  ('id', 'Indonesian', 'Bahasa Indonesia', 8),
  ('fr', 'French', 'Français', 9),
  ('th', 'Thai', 'ภาษาไทย', 10)
on conflict (code) do update set name = excluded.name, native_name = excluded.native_name, sort_order = excluded.sort_order;
