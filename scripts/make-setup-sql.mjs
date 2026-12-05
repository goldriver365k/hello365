// Builds supabase/setup/*.sql: the migrations and seed split into pieces small enough to paste
// into the Supabase dashboard SQL Editor (for projects set up without the Supabase CLI).
// Usage: node scripts/make-setup-sql.mjs   (run after `npm run seed:cards`)
import { mkdirSync, readFileSync, readdirSync, rmSync, writeFileSync } from 'node:fs';

const root = new URL('../supabase/', import.meta.url);
const out = new URL('./setup/', root);
mkdirSync(out, { recursive: true });
// Remove only the generated .sql files (README.md and anything else in the folder stay).
for (const f of readdirSync(out)) if (f.endsWith('.sql')) rmSync(new URL(`./${f}`, out));

const migrations = readdirSync(new URL('./migrations/', root)).filter((f) => f.endsWith('.sql')).sort();
const schema = migrations
  .map((f) => `-- ===== ${f} =====\n${readFileSync(new URL(`./migrations/${f}`, root), 'utf8').trim()}\n`)
  .join('\n');
writeFileSync(new URL('./01-schema.sql', out), `-- HelloCard365 setup 1: tables, security rules and settings (run once, first)\n${schema}`);

// Seed: split on statement boundaries (a statement ends with a line ending in ';').
const lines = readFileSync(new URL('./seed.sql', root), 'utf8').split('\n')
  .filter((l) => !/^(begin|commit);$/.test(l.trim()) && !l.startsWith('-- GENERATED'));
const statements = [];
let cur = [];
for (const l of lines) {
  if (!l.trim()) continue;
  cur.push(l);
  if (l.trimEnd().endsWith(';')) { statements.push(cur.join('\n')); cur = []; }
}
if (cur.length) throw new Error('seed.sql ends mid-statement');

const LIMIT = 350_000;
const parts = [[]];
let size = 0;
for (const s of statements) {
  if (size + s.length > LIMIT && parts.at(-1).length) { parts.push([]); size = 0; }
  parts.at(-1).push(s);
  size += s.length + 1;
}
parts.forEach((p, i) => {
  const n = i + 2;
  writeFileSync(
    new URL(`./${String(n).padStart(2, '0')}-cards-${i + 1}.sql`, out),
    `-- HelloCard365 setup ${n}: card data part ${i + 1} of ${parts.length} (safe to run again)\nbegin;\n${p.join('\n')}\ncommit;\n`,
  );
});
console.log(`supabase/setup: 01-schema.sql + ${parts.length} card files (${statements.length} statements)`);
