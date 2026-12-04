import { describe, it, expect } from 'vitest';
import { readFileSync } from 'node:fs';
import { changedUrls, submit, INDEXNOW_KEY } from './indexnow.mjs';

describe('IndexNow', () => {
  it('sends only new or changed pages', () => {
    expect(changedUrls({ a: '1', b: '2' }, { a: '1', b: '3', c: '4' })).toEqual(['b', 'c']);
    expect(changedUrls(null, { a: '1' })).toEqual(['a']);
    expect(changedUrls({ a: '1' }, { a: '1' })).toEqual([]);
  });
  it('serves the key file and posts host, key and keyLocation', async () => {
    expect(readFileSync(new URL(`../public/${INDEXNOW_KEY}.txt`, import.meta.url), 'utf8')).toBe(INDEXNOW_KEY);
    const calls = [];
    const fake = async (url, init) => { calls.push([url, JSON.parse(init.body)]); return { status: 200 }; };
    expect(await submit('https://hellocard365.com', ['https://hellocard365.com/ko/'], fake)).toEqual([200]);
    expect(calls[0][0]).toBe('https://api.indexnow.org/indexnow');
    expect(calls[0][1]).toEqual({ host: 'hellocard365.com', key: INDEXNOW_KEY, keyLocation: `https://hellocard365.com/${INDEXNOW_KEY}.txt`, urlList: ['https://hellocard365.com/ko/'] });
  });
});
