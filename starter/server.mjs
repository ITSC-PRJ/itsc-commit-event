import { createServer } from 'node:http';
import { readFileSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';
import { pathToFileURL } from 'node:url';

const page = readFileSync(new URL('./public/index.html', import.meta.url));
const script = readFileSync(new URL('./public/app.js', import.meta.url));

export function createApp(file = ':memory:') {
  const db = new DatabaseSync(file);
  db.exec('CREATE TABLE IF NOT EXISTS tasks (id INTEGER PRIMARY KEY, title TEXT NOT NULL)');
  db.exec("INSERT OR IGNORE INTO tasks VALUES (1, 'Chuẩn bị phòng workshop')");
  const list = db.prepare('SELECT id, title FROM tasks ORDER BY id');
  const add = db.prepare('INSERT INTO tasks (title) VALUES (?) RETURNING id, title');

  const server = createServer(async (req, res) => {
    function send(status, body, type = 'application/json') {
      res.writeHead(status, { 'Content-Type': type + '; charset=utf-8', 'Cache-Control': 'no-store' });
      res.end(type === 'application/json' ? JSON.stringify(body) : body);
    }

    try {
      if (req.method === 'GET' && req.url === '/') return send(200, page, 'text/html');
      if (req.method === 'GET' && req.url === '/app.js') return send(200, script, 'text/javascript');
      if (req.url !== '/api/tasks') return send(404, { error: 'Sai đường dẫn' });
      if (req.method === 'GET') return send(200, list.all());
      if (req.method !== 'POST') return send(405, { error: 'Sai phương thức' });
      if (req.headers['content-type']?.split(';')[0] !== 'application/json') {
        return send(415, { error: 'Cần gửi JSON' });
      }
      let body = '';
      req.setEncoding('utf8');
      for await (const chunk of req) {
        body += chunk;
        if (body.length > 4096) return send(413, { error: 'Dữ liệu quá lớn' });
      }
      let data;
      try {
        data = JSON.parse(body);
      } catch {
        return send(400, { error: 'JSON không hợp lệ' });
      }
      const title = typeof data?.title === 'string' && data.title.trim();
      if (!title || title.length > 80) return send(400, { error: 'Nhập từ 1 đến 80 ký tự' });
      send(201, add.get(title));
    } catch {
      send(500, { error: 'Không thể xử lý yêu cầu' });
    }
  });
  server.on('close', () => db.close());
  return server;
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) {
  const port = Number(process.env.PORT || 3000);
  createApp('tasks.sqlite').listen(port, '127.0.0.1', () => console.log('http://127.0.0.1:' + port));
}
