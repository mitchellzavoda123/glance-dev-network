// Temporary: reads golf course outlines from OpenStreetMap for a fixed list of courses.
const C = {amex:[33.6487,-116.2620],sentry:[32.8990,-117.2480],pebble:[36.5675,-121.9450],phoenix:[33.6410,-111.9100],genesis:[34.0480,-118.5010],cognizant:[26.8290,-80.1390],cadillac:[25.8130,-80.3390],players:[30.1980,-81.3940],bayhill:[28.4600,-81.5080],houston:[29.7680,-95.4380],valero:[29.6560,-98.4010],masters:[33.5030,-82.0200],heritage:[32.1340,-80.8090],zurich:[29.8930,-90.1960],nelson:[33.1370,-96.7230],valspar:[28.1090,-82.7500],truist:[35.1140,-80.8470],myrtle:[33.7480,-78.8230],pgachamp:[33.2030,-96.8700],schwab:[32.7170,-97.3720],memorial:[40.1400,-83.1410],canada:[43.8330,-80.0500],travelers:[41.6320,-72.6390],deere:[41.4740,-90.3930],scottish:[56.0450,-2.7880],isco:[38.2420,-85.5860],theopen:[56.3490,-2.8160],corales:[18.5250,-68.3650],threem:[45.1700,-93.2130],sompo:[38.3490,-122.2640],go:[36.0170,-79.8700],stjude:[35.0570,-89.7790],bmw:[40.6950,-74.0700],tourchamp:[33.7430,-84.3030]};
export default async (req) => {
  const k = new URL(req.url).searchParams.get("k");
  const N = {deere:["Deere Run",41.47,-90.39],scottish:["Renaissance",56.045,-2.79],sompo:["Silverado",38.35,-122.26],corales:["Corales|Puntacana|Punta Cana|La Cana",18.53,-68.37],myrtle:["Dunes",33.75,-78.82],heritage:["Harbour Town",32.13,-80.81],houston:["Memorial Park",29.765,-95.44]};
  if (k === "names") {
    const parts = Object.values(N).map(([n, a, o]) => `nwr["leisure"="golf_course"]["name"~"${n}"](around:15000,${a},${o});`).join("");
    const r = await fetch("https://overpass-api.de/api/interpreter", { method: "POST", body: new URLSearchParams({ data: `[out:json][timeout:20];(${parts});out center tags;` }), headers: { "user-agent": "glance-golf-pixel-art/1.0 (personal LED display; github.com/mitchellzavoda123)" } });
    return new Response(await r.text(), { status: r.status });
  }
  if (!C[k]) return new Response("unknown", { status: 404 });
  const [a, o] = C[k], z = `(around:2300,${a},${o})`;
  const q = `[out:json][timeout:20];(way${z}[golf];relation${z}[golf];way${z}[natural~"^(water|coastline)$"];relation${z}[natural=water];way${z}[waterway];);out geom;`;
  const r = await fetch("https://overpass-api.de/api/interpreter", { method: "POST", body: new URLSearchParams({ data: q }), headers: { "user-agent": "glance-golf-pixel-art/1.0 (personal LED display; github.com/mitchellzavoda123)" } });
  const t = await r.text(); let j; try { j = JSON.parse(t); } catch { return new Response(r.status + " " + t.slice(0, 500), { status: 502 }); }
  const f = (g) => (g || []).filter(Boolean).map((p) => [+p.lat.toFixed(6), +p.lon.toFixed(6)]);
  const e = j.elements.map((x) => ({ t: x.tags?.golf || x.tags?.natural || x.tags?.waterway, ref: x.tags?.ref, par: x.tags?.par, n: x.tags?.name, d: x.tags?.dist || x.tags?.distance, g: x.type === "way" ? [f(x.geometry)] : (x.members || []).filter((m) => m.role !== "inner").map((m) => f(m.geometry)) }));
  return Response.json(e, { headers: { "netlify-cdn-cache-control": "public, max-age=86400", "cache-control": "public, max-age=86400" } });
};
export const config = { path: "/osm" };
