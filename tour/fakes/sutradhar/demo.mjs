// sutradhar's tour: an agent drives a real browser through sutradhar, every call printed here, beside it.
// Everything is a sandbox (sutradhar's own e2e harness): a throwaway Chromium profile with the built extension, a
// test daemon on its own socket, a made-up cafe served locally. Never the user's browser, profile or daemon.
// Off camera it sets up and waits; `go s` (scenes/lib.sh) starts the calls.  node demo.mjs <kit dir>
import { spawn } from 'node:child_process';
import { createServer } from 'node:http';
import { existsSync, mkdirSync, readFileSync, writeFileSync } from 'node:fs';
import { extname, join } from 'node:path';
import { sandbox, startDaemon, agent, until, ROOT } from '/home/yash/personal/sutradhar/tests/e2e/harness.mjs';

const KIT = process.argv[2];
const SITE = join(KIT, 'fakes/sutradhar/site');
const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const C = { dim: '\x1b[38;5;245m', peach: '\x1b[38;2;247;176;125m', green: '\x1b[38;2;142;226;166m', red: '\x1b[38;2;255;147;137m',
  blue: '\x1b[38;2;147;196;255m', b: '\x1b[1m', r: '\x1b[0m' };
process.stdout.write('\x1b[?25l');                       // no cursor: nothing here is typed into

// the made-up cafe
const types = { '.html': 'text/html; charset=utf-8', '.css': 'text/css' };
const server = createServer((req, res) => {
  const p = new URL(req.url, 'http://x').pathname; const f = join(SITE, p === '/' ? 'index.html' : p.slice(1));
  if (!f.startsWith(SITE) || !existsSync(f)) { res.writeHead(404); res.end(); return; }
  res.writeHead(200, { 'content-type': types[extname(f)] || 'text/plain' }); res.end(readFileSync(f));
});
await new Promise((ok) => server.listen(0, '127.0.0.1', ok));
const url = `http://127.0.0.1:${server.address().port}`;

// sandbox: its notifier also shows the "sutradhar needs you" card on this desktop (akashvani), then answers as set
const sb = sandbox();
// (only the card's title and body go to the desktop, in the background: sutradhar asks with action buttons and --wait,
// and a real notify-send would wait for a click that never comes, stalling the take at the card number)
writeFileSync(sb.env.SUTRADHAR_NOTIFY_CMD, `#!/bin/sh\nfor a; do t=$b; b=$a; done\nnotify-send -a Sutradhar -t 6000 "$t" "$b" >/dev/null 2>&1 &\necho 7\nif [ -f "${sb.dir}/answer" ]; then sleep 2.2; cat "${sb.dir}/answer"; fi\n`, { mode: 0o755 });
const id = readFileSync(join(ROOT, 'extension', 'chrome-id.txt'), 'utf8').trim();
const m = { name: 'sutradhar', description: 'tour', path: join(ROOT, 'bin', 'sutradhar-host'), type: 'stdio', allowed_origins: [`chrome-extension://${id}/`] };
for (const d of ['.config/chromium/NativeMessagingHosts', 'chrome-profile/NativeMessagingHosts']) {
  mkdirSync(join(sb.home, d), { recursive: true }); writeFileSync(join(sb.home, d, 'sutradhar.json'), JSON.stringify(m));
}
const daemon = startDaemon(sb);
await until(() => existsSync(sb.env.SUTRADHAR_SOCKET), 8000, 'daemon socket');
const ext = join(ROOT, 'dist', 'chrome');
const browser = spawn('chromium', ['--ozone-platform=wayland', `--user-data-dir=${join(sb.home, 'chrome-profile')}`, `--load-extension=${ext}`,
  `--disable-extensions-except=${ext}`, '--disable-features=DisableLoadExtensionCommandLineSwitch', '--no-first-run',
  '--no-default-browser-check', '--disable-gpu', '--password-store=basic', '--hide-crash-restore-bubble', `${url}/plans.html`], { env: sb.env, stdio: 'ignore' });
const a = await agent(sb, 'claude');
const c = a.client;
await until(async () => { const r = await c.browsers.mutate({}); return r.includes('*') ? r : null; }, 60000, 'browser');
const done = () => { try { a.socket.destroy(); } catch {} browser.kill('SIGKILL'); daemon.kill(); server.close(); sb.cleanup(); process.exit(0); };
process.on('SIGTERM', done); process.on('SIGHUP', done);
const say = (s) => process.stdout.write(s + '\n');
say(`${C.b}claude${C.r} ${C.dim}· an agent, using your browser through sutradhar${C.r}`);
writeFileSync(join(process.env.XDG_RUNTIME_DIR, 'sutradhar-ready'), '');

// on camera
while (!existsSync(join(process.env.XDG_RUNTIME_DIR, 'go-s'))) await sleep(50);
const call = (name, arg) => say(`\n${C.peach}${C.b}› ${name}${C.r} ${C.dim}${arg}${C.r}`);
const mark = (n) => writeFileSync(join(process.env.XDG_RUNTIME_DIR, 'mark-' + n), '');
await sleep(300);
call('navigate', 'Cafe Bloom, to book a table');
await c.navigate.mutate({ url: `${url}/` });
// sutradhar works in a background tab of its own group; bring it to the front so the camera sees what it does
const tabId = Number(/current tab: (\d+)/.exec(await c.tabs.query({}))?.[1]);
if (tabId) await c.tab_focus.mutate({ tab: tabId });
await sleep(1400); mark('look');
call('snapshot', 'what is on the page');
const snap = await c.snapshot.query({});
for (const ln of snap.split('\n').filter((l) => /textbox|combobox|button|heading/.test(l)).slice(0, 7)) say(`  ${C.dim}${ln.trim().slice(0, 64)}${C.r}`);
await sleep(2200); mark('act');
call('act', 'type the name and email');
await c.act.mutate({ steps: [{ do: 'type', selector: '#name', value: 'Yash Sawarkar' }, { do: 'type', selector: '#email', value: 'yash@example.com' }], why: 'book a table, as you asked' });
say(`  ${C.green}✓ typed, the way you would${C.r}`);
await sleep(900);
call('act', 'two people, 19:30, the rooftop; book');
await c.act.mutate({ steps: [{ do: 'fill', fields: [{ selector: '#guests', value: '2 people' }, { selector: '#time', value: '19:30' }, { selector: '#where', value: 'Rooftop' }] }, { do: 'click', text: 'Book the table' }], why: 'book a table, as you asked' });
say(`  ${C.green}✓ ${(await c.find.query({ query: '.ok', limit: 1 })).split('\n')[0].slice(0, 60) || 'booked'}${C.r}`);
await sleep(2600); mark('pay');
call('navigate', 'the deposit page');
await c.navigate.mutate({ url: `${url}/pay.html` });
await sleep(1200);
writeFileSync(join(sb.dir, 'answer'), 'declined\n');
call('act', 'type the card number');
const r = await c.act.mutate({ steps: [{ do: 'type', selector: '#cc', value: '4111 1111 1111 1111' }], why: 'hold the table' });
say(`  ${C.blue}↳ handed to you: card numbers and Pay are always yours${C.r}`);
say(`  ${C.red}${/declined/.test(r) ? '✗ you said no: nothing was typed, nothing paid' : '✓ you did it yourself'}${C.r}`);
await sleep(2500); mark('end');
await sleep(60000); done();
