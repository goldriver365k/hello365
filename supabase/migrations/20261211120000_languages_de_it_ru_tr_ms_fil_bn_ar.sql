-- Eight more languages: German, Italian, Russian, Turkish, Malay, Filipino, Bengali, Arabic (UI, cards, delivery messages).
insert into public.languages (code, name, native_name, sort_order) values
  ('de', 'German', 'Deutsch', 13),
  ('it', 'Italian', 'Italiano', 14),
  ('ru', 'Russian', 'Русский', 15),
  ('tr', 'Turkish', 'Türkçe', 16),
  ('ms', 'Malay', 'Bahasa Melayu', 17),
  ('fil', 'Filipino', 'Filipino', 18),
  ('bn', 'Bengali', 'বাংলা', 19),
  ('ar', 'Arabic', 'العربية', 20)
on conflict (code) do update set name = excluded.name, native_name = excluded.native_name, sort_order = excluded.sort_order;
