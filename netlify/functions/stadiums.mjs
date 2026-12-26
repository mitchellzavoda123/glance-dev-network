// One link, every stadium. Each minute it returns the next 64x32 picture.
//   /stadiums            all 68
//   /stadiums/sec        also bigten, acc, big12
import pics from "../../lib/pics.mjs";
const gcd = (a, b) => (b ? gcd(b, a % b) : a);
export default async (req) => {
  const conf = new URL(req.url).pathname.split("/").filter(Boolean)[1];
  const pool = pics[conf] || Object.values(pics).flat();
  const n = pool.length;
  const step = [29, 7, 5, 3, 1].find((k) => k < n && gcd(k, n) === 1) || 1;
  const [name, data] = pool[(Math.floor(Date.now() / 60000) * step) % n];
  return new Response(Buffer.from(data, "base64"), {
    headers: { "content-type": "image/png", "cache-control": "no-store", "x-school": name },
  });
};
export const config = { path: ["/stadiums", "/stadiums/:conf"] };
