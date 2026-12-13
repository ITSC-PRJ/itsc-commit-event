import test from 'node:test';
import assert from 'node:assert/strict';
import { Readable } from 'node:stream';
import { mkdtempSync, rmSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';
import { createApp } from './server.mjs';

test('Giao diện, kiểm tra đầu vào và lưu dữ liệu qua lần khởi động lại', async t => {
  const dir = mkdtempSync(join(tmpdir(), 'itscommit-'));
  t.after(() => rmSync(dir, { recursive: true, force: true }));
  for (const firstRun of [true, false]) {
    const server = createApp(join(dir, 'test.sqlite'));
    try {
      const request = (url, body) => new Promise(resolve => {
        const req = Object.assign(Readable.from(body === undefined ? [] : [body]), {
          method: body === undefined ? 'GET' : 'POST',
          url, headers: { 'content-type': 'application/json' }
        });
        server.emit('request', req, {
          writeHead(status) { this.status = status; },
          end(data) { resolve({ status: this.status, text: String(data) }); }
        });
      });
      const post = body => request('/api/tasks', body);
      if (firstRun) {
        assert.match((await request('/')).text, /app.js/);
        assert.equal((await request('/app.js')).status, 200);
        assert.equal((await request('/.env')).status, 404);
        for (const body of ['{', 'null', '{"title":" "}', '{"title":1}', JSON.stringify({title: 'a'.repeat(81)})]) {
          assert.equal((await post(body)).status, 400);
        }
        assert.equal((await post('a'.repeat(5000))).status, 413);
        assert.equal((await post('{"title":" Thử loa "}')).status, 201);
      }
      const rows = JSON.parse((await request('/api/tasks')).text);
      assert.equal(rows.length, 2);
      assert.equal(rows[1].title, 'Thử loa');
    } finally {
      await new Promise(resolve => server.close(resolve));
    }
  }
});
