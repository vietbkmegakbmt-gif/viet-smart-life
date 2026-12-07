from http.server import ThreadingHTTPServer, SimpleHTTPRequestHandler
from pathlib import Path
import json

ROOT = Path(__file__).resolve().parent
BACKUP = ROOT / 'VIET_SMART_LIFE_DATA_BACKUP.json'

class Handler(SimpleHTTPRequestHandler):
    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=str(ROOT), **kwargs)

    def do_GET(self):
        if self.path == '/api/backup-status':
            self.send_response(200); self.send_header('Content-Type', 'application/json; charset=utf-8'); self.end_headers()
            self.wfile.write(b'{"ok":true}'); return
        if self.path == '/api/backup':
            if not BACKUP.exists():
                self.send_error(404, 'No backup yet'); return
            data = BACKUP.read_bytes()
            self.send_response(200); self.send_header('Content-Type', 'application/json; charset=utf-8'); self.send_header('Content-Length', str(len(data))); self.end_headers()
            self.wfile.write(data); return
        return super().do_GET()

    def do_POST(self):
        if self.path != '/api/backup':
            self.send_error(404); return
        try:
            size = int(self.headers.get('Content-Length', '0'))
            if size <= 0 or size > 500 * 1024 * 1024:
                self.send_error(413, 'Invalid backup size'); return
            raw = self.rfile.read(size)
            obj = json.loads(raw.decode('utf-8'))
            if obj.get('app') != 'VIET SMART LIFE' or 'localStorage' not in obj:
                self.send_error(400, 'Invalid backup format'); return
            tmp = BACKUP.with_suffix('.json.tmp')
            tmp.write_text(json.dumps(obj, ensure_ascii=False, separators=(',', ':')), encoding='utf-8')
            tmp.replace(BACKUP)
            out = json.dumps({'ok': True, 'file': BACKUP.name}, ensure_ascii=False).encode()
            self.send_response(200); self.send_header('Content-Type', 'application/json; charset=utf-8'); self.send_header('Content-Length', str(len(out))); self.end_headers(); self.wfile.write(out)
        except Exception as exc:
            self.send_error(500, str(exc))

    def log_message(self, fmt, *args):
        print('[VIET SMART LIFE]', fmt % args)

if __name__ == '__main__':
    server = ThreadingHTTPServer(('127.0.0.1', 8765), Handler)
    print('VIET SMART LIFE local server: http://127.0.0.1:8765/index.html')
    print('Backup location:', BACKUP)
    try: server.serve_forever()
    except KeyboardInterrupt: pass
    finally: server.server_close()
