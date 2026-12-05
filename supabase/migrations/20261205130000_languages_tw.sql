-- Traditional Chinese for Taiwan (UI, card text, delivery messages). Site code `tw`, html lang zh-Hant-TW.
insert into public.languages (code, name, native_name, sort_order) values
  ('tw', 'Chinese (Traditional, Taiwan)', '繁體中文', 12)
on conflict (code) do update set name = excluded.name, native_name = excluded.native_name, sort_order = excluded.sort_order;
