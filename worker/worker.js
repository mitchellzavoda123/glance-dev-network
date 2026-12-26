// Glance pictures. /cfb every stadium, /golf major holes now and the live tournament in tournament weeks
const BASE="https://raw.githubusercontent.com/mitchellzavoda123/glance-dev-network/glance-live/",MEM={};
const FEED="https://site.api.espn.com/apis/v2/scoreboard/header?sport=golf&league=pga";
const FONT="A325755B365656C334443D365556E374647F374644G334553H355755I111111J311152K355655L344447M5hrlhhN49db99O375557P365644Q375571R365655S334216T372222U355557V355552W5hhlrhX355255Y355222Z3712470375557121311123717473371317435571153747176374757737112283757579375717.100001-300700+302720'111000 200000",GLY={};
for(let i=0;i<FONT.length;i+=7)GLY[FONT[i]]=[+FONT[i+1],[...FONT.slice(i+2,i+7)].map(c=>parseInt(c,32))];

async function load(url,ms){
  const m=MEM[url],t=Date.now();
  if(m&&t-m.at<ms)return m.d;
  try{const r=await fetch(url);if(r.ok){MEM[url]={at:t,d:await r.json()};return MEM[url].d}}catch(e){}
  return m&&m.d;
}
const bytes=b=>Uint8Array.from(atob(b),c=>c.charCodeAt(0));
const send=(b,name)=>new Response(b,{headers:{"content-type":"image/png","cache-control":"no-store","x-name":name}});
// one picture a minute, the same on every link, so /golf /golf/2 /golf/3 back to back hold one hole longer
const minute=()=>Math.floor(Date.now()/6e4),roll=k=>{const x=Math.sin(minute()*12.9898+k*78.233)*43758.5453;return x-Math.floor(x)};
const pick=a=>a[Math.floor(roll(2)*a.length)];

// ---- drawing
const W=64,H=32,rgb=h=>[1,3,5].map(i=>parseInt(h.slice(i,i+2),16));
const crcT=Array.from({length:256},(_,n)=>{for(let k=0;k<8;k++)n=n&1?0xedb88320^(n>>>1):n>>>1;return n>>>0});
function crc(b){let c=~0;for(const x of b)c=crcT[(c^x)&255]^(c>>>8);return ~c>>>0}
function chunk(type,d){
  const o=new Uint8Array(d.length+12),v=new DataView(o.buffer);
  v.setUint32(0,d.length);for(let i=0;i<4;i++)o[4+i]=type.charCodeAt(i);
  o.set(d,8);v.setUint32(8+d.length,crc(o.subarray(4,8+d.length)));return o;
}
async function png(px){
  const raw=new Uint8Array(H*(W*3+1));
  for(let y=0;y<H;y++)raw.set(px.subarray(y*W*3,(y+1)*W*3),y*(W*3+1)+1);
  const z=new Uint8Array(await new Response(new Blob([raw]).stream().pipeThrough(new CompressionStream("deflate"))).arrayBuffer());
  return new Blob([Uint8Array.of(137,80,78,71,13,10,26,10),chunk("IHDR",Uint8Array.of(0,0,0,W,0,0,0,H,8,2,0,0,0)),chunk("IDAT",z),chunk("IEND",new Uint8Array(0))]).arrayBuffer();
}
function rect(p,x0,y0,x1,y1,c){for(let y=y0;y<=y1;y++)for(let x=x0;x<=x1;x++)if(x>=0&&x<W&&y>=0&&y<H)p.set(c,(y*W+x)*3)}
const wide=s=>[...s].reduce((a,c)=>a+(GLY[c]?GLY[c][0]+1:0),-1);
function text(p,s,x,y,c){for(const ch of s){const g=GLY[ch];if(!g)continue;g[1].forEach((r,j)=>{for(let i=0;i<g[0];i++)if(r>>(g[0]-1-i)&1)rect(p,x+i,y+j,x+i,y+j,c)});x+=g[0]+1}}
const plain=s=>s.replace(/[\xf8\xd8]/g,"o").replace(/[\xe6\xc6]/g,"ae").replace(/\xdf/g,"ss").normalize("NFD").toUpperCase().replace(/[^A-Z0-9.' -]/g,"");

async function board(ev,live,from){
  const mast=ev.f==="masters",bg=rgb(mast?"#F2F2E6":"#05070C"),ink=rgb(mast?"#0A4A2A":"#FFFFFF"),dim=rgb(mast?"#5A7A66":"#8C96A8"),red=rgb(mast?"#C8101E":"#FF4A4A"),over=rgb(mast?"#0A4A2A":"#5AD07A");
  const p=new Uint8Array(W*H*3);rect(p,0,0,63,31,bg);rect(p,0,0,63,6,rgb(ev.m));
  const st=(live.competitors[0].status||{}),tag=live.status==="post"?"FINAL":"R"+(st.period||1);
  let n=ev.n;while(wide(n)>60-wide(tag))n=n.slice(0,-1).trim();
  text(p,n,2,1,rgb(ev.a));text(p,tag,63-wide(tag),1,[255,255,255]);
  live.competitors.slice(from,from+4).forEach((c,i)=>{
    const y=8+i*6,s=c.status||{},score=String(c.score||"E"),done=live.status==="post"||s.thru>=18||s.state==="post";
    const thru=done?"F":s.thru?String(s.thru):"-",pos=String(c.place||c.order||from+i+1);
    text(p,pos,1,y,dim);text(p,thru,63-wide(thru),y,dim);
    const sx=54-wide(score);text(p,score,sx,y,score[0]==="-"?red:score[0]==="+"?over:ink);
    let nm=plain(c.lastName||c.displayName||""),x=1+wide(pos)+2;while(wide(nm)>sx-2-x)nm=nm.slice(0,-1);
    text(p,nm,x,y,ink);
  });
  return png(p);
}

// ---- Monday to the day after it ends: that tournament. Otherwise: holes from the majors, and now and then the next stop
async function golf(q){
  const list=await load(BASE+"pga.json",3e5);if(!list)return null;
  const test=q.searchParams.get("d"),day=x=>new Date(x).toLocaleDateString("en-CA",{timeZone:"America/New_York"}),now=day(Date.now());
  const plus1=d=>day(Date.parse(d+"T17:00:00Z")+864e5);
  let ev=list.find(e=>plus1(e.e)>=now)||list[list.length-1],live=null;
  if(test||now>=ev.s){
    const f=await load(FEED+(test?"&dates="+test.replace(/\D/g,""):""),45e3);
    const all=f?f.sports.flatMap(s=>s.leagues.flatMap(l=>l.events||[])):[];
    if(test&&all[0])ev=list.find(e=>all[0].name.toUpperCase().includes(e.k))||ev;
    live=all.find(e=>e.name.toUpperCase().includes(ev.k)&&e.status!=="pre"&&(e.competitors||[]).length);
  }
  const v=q.searchParams.get("v"),r=v?{board:.1,more:.6,hole:.8,card:.95}[v]:roll(1);
  if(live&&r<.7)return send(await board(ev,live,r<.5?0:4),ev.n+" board");
  const s=new Date(ev.s+"T17:00:00Z"),mon=day(+s-((s.getUTCDay()+6)%7)*864e5),week=live||(now>=mon&&now<=plus1(ev.e));
  if(!week&&r<.85){const m=await load(BASE+"majors.json",3e5);if(m){const N=m.all.length,k=minute(),x=m.all[(k*37+Math.floor(k/N)*5)%N];return send(bytes(x[1]),x[0])}}
  const art=await load(BASE+"ev/"+ev.f+".json",3e5);if(!art)return null;
  const hole=week&&art.h.length&&(live?r<.92:r<.6||r===.8);
  return send(bytes(pick(hole?art.h:art.c)),ev.n+(hole?" hole":" card"));
}

export default{async fetch(req){
  const q=new URL(req.url),[a,c]=q.pathname.split("/").filter(Boolean);
  if(!/^[a-z]{1,20}$/.test(a||""))return new Response("Try /cfb or /golf",{status:404});
  if(a==="golf"||a==="pga"){const r=await golf(q);if(r)return r;return new Response("Not ready",{status:503})}
  const d=await load(BASE+a+".json",3e5);if(!d)return new Response("Not here",{status:404});
  const p=d[c]||Object.values(d).flat(),n=p.length,t=minute();
  const x=p[(t*7+Math.floor(t/n)*3)%n];
  return send(bytes(x[1]),x[0]);
}};
