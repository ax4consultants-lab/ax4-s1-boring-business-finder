<!doctype html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Boring Business Finder — Queensland licence supply by postcode · AX4 OSINT</title>
<style>
  :root { --bg:#0d1117; --fg:#e6edf3; --muted:#8b949e; --line:#30363d; --acc:#3fb950; --acc2:#58a6ff; --warn:#d29922; }
  * { box-sizing:border-box; }
  body { margin:0; background:var(--bg); color:var(--fg); font:16px/1.6 -apple-system,BlinkMacSystemFont,"Segoe UI",Roboto,sans-serif; }
  .wrap { max-width:920px; margin:0 auto; padding:48px 22px 80px; }
  header.top { display:flex; justify-content:space-between; align-items:center; font-size:13px; color:var(--muted); letter-spacing:.08em; text-transform:uppercase; gap:12px; }
  h1 { font-size:42px; line-height:1.1; margin:40px 0 8px; letter-spacing:-.02em; }
  h1 span { color:var(--acc2); }
  .lead { font-size:19px; max-width:780px; }
  .stats { display:grid; grid-template-columns:repeat(auto-fit,minmax(140px,1fr)); gap:12px; margin:32px 0; }
  .stat { border:1px solid var(--line); border-radius:10px; padding:14px 16px; }
  .stat b { display:block; font-size:26px; }
  .stat small { color:var(--muted); }
  h2 { margin-top:48px; font-size:22px; border-top:1px solid var(--line); padding-top:28px; }
  table { width:100%; border-collapse:collapse; font-size:14px; }
  th, td { text-align:left; padding:7px 10px; border-bottom:1px solid var(--line); }
  th { color:var(--muted); font-weight:600; }
  td.n, th.n { text-align:right; font-variant-numeric:tabular-nums; }
  code, .mono { font-family:ui-monospace,SFMono-Regular,Menlo,monospace; font-size:13px; }
  .bar { height:6px; background:var(--acc); border-radius:3px; display:inline-block; vertical-align:middle; }
  .explorer { border:1px solid var(--line); border-radius:10px; padding:20px; margin-top:18px; }
  input, select, button { background:#0b0f14; color:var(--fg); border:1px solid var(--line); border-radius:8px; padding:9px 11px; font-size:15px; }
  button { cursor:pointer; border-color:var(--acc); color:var(--acc); }
  button:hover { background:#12261a; }
  .row { display:flex; gap:10px; flex-wrap:wrap; align-items:center; }
  .result { margin-top:18px; }
  .result h3 { margin:0 0 4px; font-size:20px; }
  .note { color:var(--muted); font-size:14px; }
  .pill { display:inline-block; padding:1px 8px; border:1px solid var(--line); border-radius:99px; color:var(--muted); font-size:12px; }
  .cta { margin-top:44px; border:1px solid var(--acc); border-radius:10px; padding:22px; }
  .cta b { color:var(--acc); }
  a { color:var(--acc2); }
  footer { margin-top:56px; color:var(--muted); font-size:13px; }
  ul.tight { padding-left:20px; }
</style>
</head>
<body>
<div class="wrap">
  <header class="top"><span>AX4 OSINT</span><span>boring-business-finder · 31 Dec 2026</span></header>

  <h1>Boring Business <span>Finder</span></h1>
  <p class="lead">Every licensed building contractor in Queensland, by postcode and trade — <b>227,704</b>
  QBCC licences from the public register, <b>208,261</b> with a business address. The question the
  Startup Ideas Podcast says to ask a Google Maps scrape ("how many providers are already here?") is
  sitting in the licence register, for free.</p>

  <div class="stats">
    <div class="stat"><b>227,704</b><small>QBCC licence rows</small></div>
    <div class="stat"><b>208,261</b><small>addresses → postcode</small></div>
    <div class="stat"><b>496</b><small>QLD postcodes</small></div>
    <div class="stat"><b>164</b><small>licence classes</small></div>
    <div class="stat"><b>13,906</b><small>suspended</small></div>
    <div class="stat"><b>5,537</b><small>cancelled</small></div>
  </div>

  <h2>Who is already licensed in your postcode</h2>
  <p>Pick a postcode (type it, or one of the largest: 4350, 4551, 4870, 4740, 4207, 4655, 4211, 4670).
  Counts are licence rows, so one firm with two trades shows twice.</p>

  <div class="explorer">
    <div class="row">
      <input id="pc" list="pcs" placeholder="postcode, e.g. 4350" maxlength="4" inputmode="numeric">
      <datalist id="pcs"></datalist>
      <button id="go">Show supply</button>
      <span class="note" id="thin"></span>
    </div>
    <div class="result" id="res"><span class="note">Enter a postcode to see the supply count per trade.</span></div>
  </div>

  <h2>The episode's high-ticket niches → licensed supply in QLD</h2>
  <p>The episode names the niches it likes because the job value is $3,000–$15,000: retaining walls and
  landscaping, garage and closet reorganisation, smart-home and air-con, kitchen/bathroom renovations.
  Here is how many licensed providers compete in each of those classes across Queensland.</p>
  <table>
    <tr><th>Episode niche</th><th>QBCC licence class</th><th class="n">Licensed</th><th class="n">Susp. %</th></tr>
    <tbody id="niches"></tbody>
  </table>

  <h2>QLD licence supply by class (top 15)</h2>
  <table>
    <tr><th>Licence class</th><th class="n">Licences</th><th class="n">Suspended</th><th class="n">Cancelled</th></tr>
    <tbody id="clstab"></tbody>
  </table>
  <p class="note">Suspended/cancelled rows carry no address in the register export, so they are counted at
  class level only (the 15 largest are shown; total suspended 13,906, cancelled 5,537).</p>

  <h2>The validator, as the episode lays it out</h2>
  <ul class="tight">
    <li><b>Provider count</b> — answered here, from the register.</li>
    <li><b>Job value</b> — needs a price check on the niche; the episode's examples are US$3–5k (hardscaping), US$15k (garage refit).</li>
    <li><b>Review volume + velocity</b> — needs the Maps scrape the episode builds: reviews per month says demand.</li>
    <li><b>Review sentiment</b> — "hundreds of reviews a month and customers unhappy = opportunity."</li>
    <li><b>Opening-hours gaps</b> — e.g. no after-hours emergency option.</li>
    <li><b>Social presence</b> — Instagram/Facebook/LinkedIn activity; thin presence + high demand = target.</li>
  </ul>
  <p>Four of the six checks are not in the register. The register gives you the leg that is hardest to
  fake: <b>how crowded is this trade, in this postcode, right now.</b></p>

  <h2>Method</h2>
  <p class="mono">data.qld.gov.au → QBCC licensed contractors register (227,704 rows) → postcode parsed from the
  licensee's business address (208,261 rows matched a QLD 4000–4999 code) → count by "Licence Class Type".
  Snapshot 31 Dec 2026.</p>
  <p class="note">Caveats: QLD only (QBCC). South Australia's occupational register is 2018 vintage and most
  rows lack a postcode, so it is not used here. Postcode is taken from the mailing/business address, not
  from where the work is done; a company registered in Brisbane may work in another region. Suspended and
  cancelled licences have no address in the export, so area-level churn is not shown.</p>

  <div class="cta">
    <b>Would you use this?</b><br>
    We are testing whether the register is worth productising — a postcode brief (supply count per trade,
    the crowded/tin supply lines, the suspended classes) is on the table at <b>A$99</b>. Say yes or tell
    us what is missing by
    <a href="https://github.com/ax4consultants-lab/ax4-s1-boring-business-finder/issues">opening an issue</a>.
    See the other half — <a href="https://ax4consultants-lab.github.io/ax4-s1-leadgen-math/">what those
    providers would pay per lead</a>.
  </div>

  <footer>
    Source: data.qld.gov.au, Queensland Building and Construction Commission — licensed contractors register
    (public data), snapshot 31 Dec 2026. Built by AX4 OSINT. Public licence data only; no personal contact
    details are shown here.
  </footer>
</div>
<script>
const D = __DATA__;
const CL = D.classes, TOT = D.cls_tot, SUS = D.cls_susp, CAN = D.cls_canc;
const PCs = Object.keys(D.pc).sort((a,b)=>(D.pc[b][0]-D.pc[a][0]));
const dl = document.getElementById('pcs');
PCs.forEach(p=>{ const o=document.createElement('option'); o.value=p; o.label=(D.pc[p][2]||'')+' · '+D.pc[p][0]; dl.appendChild(o); });

const fmt = n => n.toLocaleString('en-AU');
const nicheRows = [
  ['Hardscaping / retaining walls / landscaping', 'Structural Landscaping (Trade)'],
  ['Garage, shed, carport, patio builds', 'Sheds, Carports, Garages, Patios and Similar Structures'],
  ['Kitchen / bathroom / laundry renovation', 'Builder Restricted to Kitchen, Bathroom and Laundry Installation'],
  ['Closets, cabinets, joinery fit-outs', 'Joinery'],
  ['Air-con, refrigeration, smart mechanical', 'Mechanical Services - Air-conditioning and Refrigeration - Occupational'],
  ['Concreting / driveways', 'Concreting'],
  ['Painting and decorating', 'Painting and Decorating'],
  ['Builder — low rise (whole homes)', 'Builder - Low Rise'],
  ['Carpentry (the generalists)', 'Carpentry']
];
document.getElementById('niches').innerHTML = nicheRows.map(([a,b])=>{
  const i = CL.indexOf(b); const n = i>=0?TOT[i]:0; const s = i>=0?SUS[i]:0;
  return `<tr><td>${a}</td><td class="mono">${b}</td><td class="n">${fmt(n)}</td><td class="n">${n?((100*s/n).toFixed(1)):'—'}%</td></tr>`;
}).join('');

let tbody='';
for(let i=0;i<15;i++){
  tbody += `<tr><td>${CL[i]}</td><td class="n">${fmt(TOT[i])}</td><td class="n">${fmt(SUS[i])}</td><td class="n">${fmt(CAN[i])}</td></tr>`;
}
document.getElementById('clstab').innerHTML = tbody;

function show(p){
  const row = D.pc[p];
  const res = document.getElementById('res');
  if(!row){ res.innerHTML = `<span class="note">No QBCC business address in postcode ${p} in this export.</span>`; return; }
  const [total, arr, sub] = row;
  const rank = PCs.indexOf(p)+1;
  const rows = arr.map((n,i)=>[n,i]).filter(x=>x[0]>0).sort((a,b)=>b[0]-a[0]);
  const max = rows.length?rows[0][0]:1;
  let html = `<h3>${p}${sub?' · '+sub:''}</h3><p class="note">${fmt(total)} licensed contractor rows ·
    rank ${rank} of ${D.postcodes} QLD postcodes by supply · ${(100*total/D.rows_with_address).toFixed(2)}% of the state.</p>`;
  html += `<table><tr><th>Licence class</th><th class="n">In postcode</th><th style="width:35%">Share</th></tr>`;
  rows.slice(0,14).forEach(([n,i])=>{
    html += `<tr><td>${CL[i]}</td><td class="n">${fmt(n)}</td><td><span class="bar" style="width:${(100*n/max).toFixed(1)}%"></span></td></tr>`;
  });
  html += `</table>`;
  if(rows.length>14) html += `<p class="note">+ ${rows.length-14} more classes with at least one licence.</p>`;
  res.innerHTML = html;
  document.getElementById('thin').textContent = '';
}
document.getElementById('go').onclick = ()=>show(document.getElementById('pc').value.trim());
document.getElementById('pc').addEventListener('keydown', e=>{ if(e.key==='Enter') show(e.target.value.trim()); });
</script>
</body>
</html>
