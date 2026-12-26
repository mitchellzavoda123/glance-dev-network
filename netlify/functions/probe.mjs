export default async (req) => {
  const out = {};
  for (const u of ["http://graceful-cocada-1fd39f.netlify.app/stadiums", "http://workers.dev", "http://cloudflare-quic.com", "http://glance.surge.sh", "http://help.pythonanywhere.com/"]) {
    try { const r = await fetch(u, { redirect: "manual", signal: AbortSignal.timeout(6000) }); out[u] = [r.status, r.headers.get("location"), r.headers.get("content-type"), r.headers.get("strict-transport-security")]; } catch (e) { out[u] = String(e); }
  }
  return Response.json(out);
};
export const config = { path: "/probe" };
