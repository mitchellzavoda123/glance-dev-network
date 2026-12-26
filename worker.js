// Pictures for a Glance LED panel, one 64x32 PNG per request.
//   /stadiums            all 68 schools   (/stadiums/sec, /bigten, /acc, /big12)
// A new scene every 10 seconds: stadium, mascot, then the field.
import scenes from "./scenes.json";
const SECONDS = 10;
const gcd = (a, b) => (b ? gcd(b, a % b) : a);
const step = (n) => [29, 7, 5, 3, 1].find((k) => k < n && gcd(k, n) === 1) || 1;
export function pick(path, now) {
  const [app, conf] = path.split("/").filter(Boolean);
  if (app !== "stadiums") return null;
  const pool = scenes[conf] || Object.values(scenes).flat();
  const slot = Math.floor(now / 1000 / SECONDS), turn = Math.floor(slot / 3), n = pool.length;
  const s = pool[((turn + Math.floor(turn / n)) * step(n)) % n];
  // the extra terms keep a panel that asks every 30 or 60 seconds from always landing on the same scene
  return { name: s[0], png: s[1 + ((slot + turn + Math.floor(turn / 6)) % 3)] };
}
export default {
  async fetch(req) {
    const p = pick(new URL(req.url).pathname, Date.now());
    if (!p) return new Response("Try /stadiums", { status: 404 });
    return new Response(Uint8Array.from(atob(p.png), (c) => c.charCodeAt(0)), { headers: { "content-type": "image/png", "cache-control": "no-store", "x-school": p.name } });
  },
};
