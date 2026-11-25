/* Human Exploration Architecture dashboard.
 * Renders only the answers to the model's SPARQL queries (window.ADD_DATA.queries in data.js), which
 * notebooks/09_Dashboard.ipynb runs through Sysmantic against the SysML v2 model. tools/build.py copies this app
 * into dashboard/ and fails if a query it reads by name (R('…'), Q('…'), query: '…') is missing from data.js.
 * Pages follow the NASA SE Handbook's SE engine.
 */
(() => {
  'use strict';
  const D = window.ADD_DATA;
  const Q = (n) => D.queries[n] || { rows: [], columns: [], title: n, sparql: '' };
  const R = (n) => Q(n).rows;

  // ------------------------------------------------------------------ model index (from base queries)
  const E = {};
  R('elements').forEach((r) => { E[r.id] = r; });
  const A = {};
  R('attributes').forEach((r) => { (A[r.id] = A[r.id] || {})[r.attribute] = r.value; });
  const REL = R('relations').concat(R('specializations').map((s) => ({ relation: 'Specializes', client: s.child, supplier: s.parent })));
  const OUT = {}, IN = {};
  REL.forEach((r) => { (OUT[r.client] = OUT[r.client] || []).push(r); (IN[r.supplier] = IN[r.supplier] || []).push(r); });

  const PHASES = ['PH-1', 'PH-2', 'PH-3', 'PH-B'];
  const PHASE = { 'PH-1': 'Phase 1', 'PH-2': 'Phase 2', 'PH-3': 'Phase 3', 'PH-B': 'Beyond' };
  const title = (id) => (E[id] && E[id].title) || id;
  const kindOf = (id) => (E[id] && E[id].kind) || '';
  const list = (v) => (v == null || v === '' ? [] : Array.isArray(v) ? v : String(v).split('|').filter(Boolean));
  const esc = (s) => String(s == null ? '' : s).replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
  const css = (v) => getComputedStyle(document.documentElement).getPropertyValue(v).trim();
  const h = (html) => { const t = document.createElement('template'); t.innerHTML = html.trim(); return t.content.firstElementChild; };
  const byId = (id) => document.getElementById(id);
  const fmtPct = (a, b) => (b ? Math.round((100 * a) / b) : 0);
  const count = (arr, f) => arr.reduce((m, x) => { const k = f(x); m[k] = (m[k] || 0) + 1; return m; }, {});
  const destLabel = (v) => { const d = list(v); return d.includes('Moon') && d.includes('Mars') ? 'Moon & Mars' : d[0] || 'Unspecified'; };
  const DEST = ['Moon', 'Mars', 'Moon & Mars'];
  const destColor = (d) => ({ Moon: css('--s1'), Mars: css('--s2'), 'Moon & Mars': css('--s3') }[d] || css('--neutral'));
  const STATUS = (p) => (p >= 100 ? ['good', '✓'] : p >= 75 ? ['warning', '!'] : p > 0 ? ['serious', '◆'] : ['critical', '✕']);
  const statusHtml = (p, text) => { const [c, i] = STATUS(p); return `<span class="status ${c}"><span class="ico">${i}</span>${text}</span>`; };
  const idChip = (id, extra = '') => `<span class="chip link" data-el="${esc(id)}" title="${esc(title(id))}">${extra}${esc(id)}</span>`;
  const kinds = count(R('elements'), (r) => r.kind);
  const kindCount = (k) => kinds[k] || 0;
  const SA = Object.fromEntries(R('elements').filter((r) => r.kind === 'SubArchitecture').map((r) => [r.id, r.title]));
  const short = (s) => String(s || '').replace('Communications and Positioning, Navigation, and Timing', 'C&PNT').replace('In-situ Resource Utilization', 'ISRU');
  const SAs = (id) => short(SA[id] || id);
  const display = (id) => { const e = E[id]; return e && e.title && e.title !== id ? e.title : (e && e.text ? e.text : id); };

  // ------------------------------------------------------------------ charts (ECharts) with theme tokens
  let charts = [];
  function baseOption() {
    return {
      backgroundColor: 'transparent',
      textStyle: { fontFamily: css('--font'), color: css('--ink-2') },
      color: ['--s1', '--s2', '--s3', '--s4', '--s5', '--s6', '--s7', '--s8'].map(css),
      tooltip: {
        backgroundColor: css('--surface'), borderColor: css('--border-strong'), borderWidth: 1,
        textStyle: { color: css('--ink'), fontSize: 12.5 }, extraCssText: 'box-shadow:0 6px 24px rgba(0,0,0,.14);border-radius:8px;max-width:420px;white-space:normal;',
        confine: true,
      },
    };
  }
  const axis = (extra = {}) => ({
    axisLine: { lineStyle: { color: css('--axis') } }, axisTick: { show: false },
    axisLabel: { color: css('--ink-2'), fontSize: 12, interval: 0, width: 250, overflow: 'truncate' }, splitLine: { lineStyle: { color: css('--grid') } },
    nameTextStyle: { color: css('--muted') }, ...extra,
  });
  function seqRamp() {
    const dark = document.documentElement.dataset.theme === 'dark' || (!document.documentElement.dataset.theme && matchMedia('(prefers-color-scheme: dark)').matches);
    return dark ? ['#1e2a3a', '#184f95', '#2a78d6', '#5598e7', '#9ec5f4'] : ['#e3eefc', '#9ec5f4', '#5598e7', '#256abf', '#0d366b'];
  }
  // heatmap cell with a label color that stays readable on dark cells
  const heat = (x, y, v, max) => ({ value: [x, y, v], label: { color: v / (max || 1) > 0.55 ? '#ffffff' : css('--ink') } });
  function chart(el, option) {
    const c = echarts.init(el, null, { renderer: 'canvas' });
    c.setOption(Object.assign(baseOption(), option));
    charts.push(c);
    return c;
  }
  window.addEventListener('resize', () => charts.forEach((c) => c.resize()));

  // ------------------------------------------------------------------ tables
  function dataTable(container, { columns, rows, pageSize = 25, search = true, onRow, filters = [], initialSort, extra }) {
    let sortKey = initialSort ? initialSort[0] : null, sortDir = initialSort ? initialSort[1] : 1, page = 0, term = '';
    const state = {};
    const wrap = h('<div></div>');
    const bar = h('<div class="toolbar"></div>');
    if (search) {
      const inp = h('<input class="input" type="search" placeholder="Filter rows…">');
      inp.addEventListener('input', () => { term = inp.value.toLowerCase(); page = 0; draw(); });
      bar.appendChild(inp);
    }
    filters.forEach((f) => {
      state[f.key] = f.initial ?? '';
      if (f.type === 'seg') {
        const seg = h(`<div class="seg">${f.options.map((o) => `<button data-v="${esc(o[0])}" class="${o[0] === state[f.key] ? 'on' : ''}">${esc(o[1])}</button>`).join('')}</div>`);
        seg.addEventListener('click', (e) => { const b = e.target.closest('button'); if (!b) return; seg.querySelectorAll('button').forEach((x) => x.classList.toggle('on', x === b)); state[f.key] = b.dataset.v; page = 0; draw(); });
        bar.appendChild(seg);
      } else if (f.type === 'select') {
        const sel = h(`<select class="select"><option value="">${esc(f.label)}</option>${f.options.map((o) => `<option value="${esc(o[0])}">${esc(o[1])}</option>`).join('')}</select>`);
        sel.addEventListener('change', () => { state[f.key] = sel.value; page = 0; draw(); });
        bar.appendChild(sel);
      } else if (f.type === 'toggle') {
        const lab = h(`<label class="chip" style="cursor:pointer"><input type="checkbox" style="margin:0"> ${esc(f.label)}</label>`);
        lab.querySelector('input').addEventListener('change', (e) => { state[f.key] = e.target.checked; page = 0; draw(); });
        bar.appendChild(lab);
      }
    });
    if (extra) bar.appendChild(extra());
    const count = h('<span class="kpi-sub" style="margin-left:auto"></span>');
    bar.appendChild(count);
    if (search || filters.length || extra) wrap.appendChild(bar);
    const tw = h('<div class="table-wrap"><table class="data"><thead></thead><tbody></tbody></table></div>');
    wrap.appendChild(tw);
    const pager = h('<div class="pager"></div>');
    wrap.appendChild(pager);
    container.appendChild(wrap);
    const cellText = (c, r) => { const v = c.value ? c.value(r) : r[c.key]; return Array.isArray(v) ? v.join(' ') : v == null ? '' : String(v); };

    function draw() {
      let rs = rows.filter((r) => filters.every((f) => !state[f.key] || f.test(r, state[f.key])));
      if (term) rs = rs.filter((r) => columns.some((c) => cellText(c, r).toLowerCase().includes(term)));
      if (sortKey) {
        const c = columns.find((x) => x.key === sortKey);
        rs = rs.slice().sort((a, b) => {
          const x = c.value ? c.value(a) : a[c.key], y = c.value ? c.value(b) : b[c.key];
          if (typeof x === 'number' && typeof y === 'number') return (x - y) * sortDir;
          return String(x ?? '').localeCompare(String(y ?? ''), undefined, { numeric: true }) * sortDir;
        });
      }
      const pages = Math.max(1, Math.ceil(rs.length / pageSize));
      page = Math.min(page, pages - 1);
      const shown = rs.slice(page * pageSize, (page + 1) * pageSize);
      tw.querySelector('thead').innerHTML = '<tr>' + columns.map((c) => `<th data-k="${c.key}" class="${c.type === 'num' ? 'num' : ''}">${esc(c.label)}<span class="arrow">${sortKey === c.key ? (sortDir > 0 ? '↑' : '↓') : ''}</span></th>`).join('') + '</tr>';
      tw.querySelector('tbody').innerHTML = shown.map((r, i) => `<tr data-i="${i}" class="${onRow ? 'clickable' : ''}">` + columns.map((c) => {
        const cls = { num: 'num', id: 'id', narrative: 'narrative', nw: 'nw' }[c.type] || '';
        const v = c.render ? c.render(r) : esc(cellText(c, r));
        return `<td class="${cls}">${c.type === 'narrative' ? `<div class="clamp">${v}</div>` : v}</td>`;
      }).join('') + '</tr>').join('') || `<tr><td colspan="${columns.length}" style="color:var(--muted)">No rows match.</td></tr>`;
      count.textContent = `${rs.length.toLocaleString()} of ${rows.length.toLocaleString()} rows`;
      pager.innerHTML = pages > 1 ? `<span>Page ${page + 1} of ${pages}</span><span class="seg"><button data-p="-1">‹ Prev</button><button data-p="1">Next ›</button></span>` : '';
      tw.querySelectorAll('th').forEach((th) => th.addEventListener('click', () => { sortDir = sortKey === th.dataset.k ? -sortDir : 1; sortKey = th.dataset.k; draw(); }));
      if (onRow) tw.querySelectorAll('tbody tr[data-i]').forEach((tr) => tr.addEventListener('click', (e) => { if (!e.target.closest('[data-el]')) onRow(shown[+tr.dataset.i]); }));
      pager.querySelectorAll('button').forEach((b) => b.addEventListener('click', () => { page = Math.max(0, Math.min(pages - 1, page + +b.dataset.p)); draw(); }));
    }
    draw();
    return { redraw: draw, setRows: (r) => { rows = r; page = 0; draw(); } };
  }

  function toCsv(columns, rows) {
    const q = (s) => `"${String(s ?? '').replace(/"/g, '""')}"`;
    return [columns.map((c) => q(c.label)).join(','), ...rows.map((r) => columns.map((c) => { const v = c.value ? c.value(r) : r[c.key]; return q(Array.isArray(v) ? v.join('; ') : v); }).join(','))].join('\n');
  }
  function download(name, text) {
    const a = document.createElement('a');
    a.href = URL.createObjectURL(new Blob([text], { type: 'text/csv' }));
    a.download = name; a.click(); setTimeout(() => URL.revokeObjectURL(a.href), 1000);
  }

  // ------------------------------------------------------------------ cards
  const ICON = {
    code: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="m8 6-6 6 6 6M16 6l6 6-6 6"/></svg>',
    dl: '<svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 3v12m0 0-5-5m5 5 5-5M4 21h16"/></svg>',
  };
  function card(parent, { title: t, desc, sehb, query, span = 12, render, table, height = 360, foot, mode = 'chart' }) {
    const queries = [].concat(query || []);
    const el = h(`<section class="card span-${span}">
      <div class="card-head"><h3 class="card-title">${esc(t)} ${sehb ? `<span class="chip sehb">SEHB ${esc(sehb)}</span>` : ''}</h3>
        <div class="card-actions"></div></div>${desc ? `<p class="card-desc card-sub">${desc}</p>` : ''}
      <div class="card-body"></div>${foot ? `<div class="card-foot">${foot}</div>` : ''}</section>`);
    parent.appendChild(el);
    const body = el.querySelector('.card-body'), actions = el.querySelector('.card-actions');
    let current = render ? mode : 'table';
    const show = () => {
      body.innerHTML = '';
      charts = charts.filter((c) => { if (body.contains(c.getDom()) || !document.body.contains(c.getDom())) { c.dispose(); return false; } return true; });
      if (current === 'chart' && render) {
        const box = h(`<div></div>`);
        body.appendChild(box);
        render(box, height);
      } else if (table) {
        const spec = table();
        dataTable(body, spec);
      }
    };
    if (render && table) {
      const seg = h(`<div class="seg"><button data-m="chart">Chart</button><button data-m="table">Table</button></div>`);
      seg.addEventListener('click', (e) => { const b = e.target.closest('button'); if (!b) return; current = b.dataset.m; mark(); show(); });
      const mark = () => seg.querySelectorAll('button').forEach((b) => b.classList.toggle('on', b.dataset.m === current));
      mark();
      actions.appendChild(seg);
    }
    if (table) {
      const b = h(`<button class="icon-btn" title="Download CSV">${ICON.dl}CSV</button>`);
      b.addEventListener('click', () => { const s = table(); download(`${(queries[0] || 'table')}.csv`, toCsv(s.columns, s.rows)); });
      actions.appendChild(b);
    }
    if (queries.length) {
      const b = h(`<button class="icon-btn" title="Show the SPARQL query behind this view">${ICON.code}SPARQL</button>`);
      b.addEventListener('click', () => showQuery(queries));
      actions.appendChild(b);
    }
    show();
    el.refresh = show;
    return el;
  }
  const chartBox = (box, height) => { const d = h(`<div class="chart" style="height:${height}px"></div>`); box.appendChild(d); return d; };
  const legend = (items) => `<div class="legend">${items.map(([l, c]) => `<span><i style="background:${c}"></i>${esc(l)}</span>`).join('')}</div>`;

  // ------------------------------------------------------------------ SPARQL modal
  function highlight(src) {
    const re = /(#[^\n]*)|("(?:[^"\\]|\\.)*")|(\?[A-Za-z_][\w]*)|\b(SELECT|WHERE|OPTIONAL|FILTER|BIND|AS|GROUP BY|ORDER BY|GROUP|BY|ORDER|UNION|MINUS|EXISTS|NOT|VALUES|COUNT|DISTINCT|GROUP_CONCAT|SEPARATOR|IF|COALESCE|CONCAT|SUBSTR|STRSTARTS|CONTAINS|STR|IN|true|false)\b|((?:kerml|sysml|eval):[A-Za-z]+)/g;
    let out = '', last = 0, m;
    while ((m = re.exec(src))) {
      out += esc(src.slice(last, m.index));
      const cls = m[1] ? 'cmt' : m[2] ? 'str' : m[3] ? 'var' : m[4] ? 'kw' : 'fn';
      out += `<span class="${cls}">${esc(m[0])}</span>`;
      last = re.lastIndex;
    }
    return out + esc(src.slice(last));
  }
  function showQuery(names) {
    const m = byId('modal');
    const one = (n) => { const q = Q(n); const file = (q.check ? 'queries/checks/' : 'queries/') + n + '.rq';
      return `<div style="display:grid;gap:8px"><div style="display:flex;gap:8px;align-items:center;flex-wrap:wrap"><strong>${esc(q.title)}</strong>${q.sehb ? `<span class="chip sehb">SEHB ${esc(q.sehb)}</span>` : ''}<span class="chip">${q.rows.length.toLocaleString()} rows</span><span class="chip" style="font-family:var(--mono)">${esc(file)}</span></div>
        <div class="card-desc" style="margin:0">${esc(q.description)}</div>
        <pre class="sparql">${highlight(q.sparql)}</pre>
        <div class="cmd">cd model &amp;&amp; sysmantic query @${esc(file)}</div></div>`; };
    m.innerHTML = `<div class="modal-head"><h3>SPARQL behind this view</h3><div class="card-desc" style="margin:0">Run by Sysmantic against the SysML v2 model in <code>model</code>. The view shows exactly these answers.</div>
      <button class="icon-btn close-x" data-close>Close</button></div><div class="modal-body">${names.map(one).join('<hr style="border:0;border-top:1px solid var(--border);width:100%">')}</div>`;
    openOverlay(m);
  }

  // ------------------------------------------------------------------ overlays
  const scrim = byId('scrim');
  function openOverlay(el) { el.classList.add('open'); scrim.classList.add('open'); }
  function closeOverlays() {
    ['modal', 'drawer', 'palette'].forEach((i) => byId(i).classList.remove('open'));
    scrim.classList.remove('open');
    if (location.hash.includes('?el=')) history.replaceState(null, '', location.hash.replace(/\?el=.*$/, ''));
  }
  scrim.addEventListener('click', closeOverlays);
  document.addEventListener('click', (e) => {
    if (e.target.closest('[data-close]')) return closeOverlays();
    const c = e.target.closest('[data-el]');
    if (c) { e.preventDefault(); openElement(c.dataset.el); }
    const nav = e.target.closest('[data-nav]');
    if (nav) { e.preventDefault(); location.hash = nav.dataset.nav; }
  });

  // ------------------------------------------------------------------ element drawer
  const REL_LABEL = {
    Refines: ['Refines', 'Refined by'], Satisfies: ['Satisfies', 'Satisfied by'], Performs: ['Performs', 'Performed by'],
    AllocatedTo: ['Allocated to', 'Allocated'], CategorizedBy: ['Categorized by', 'Categorizes'], NeededIn: ['Needed in', 'Needs'],
    ActiveIn: ['Active in (volumes)', 'Active elements'], Measures: ['Measures', 'Measured by'], ConcernOf: ['Concern of', 'Concerns'],
    Motivates: ['Motivates', 'Motivated by'], PartOf: ['Part of', 'Has part'], Succeeds: ['Follows', 'Followed by'],
    Enables: ['Enables', 'Enabled by data gaps'], Supports: ['Supports', 'Supported by data gaps'],
    PrimarySubArchitecture: ['Primary sub-architecture', 'Primary for technology gaps'], Addresses: ['Addresses', 'Addressed by'],
    ObjectiveOf: ['Objective of', 'Phase objectives'], StepOf: ['Step of', 'Steps'], Realizes: ['Realizes', 'Realized by'],
    Informs: ['Informs', 'Informed by decisions'], DeclaredUnallocated: ['Declared unallocated in', 'Declared unallocated functions'],
    Specializes: ['Specializes', 'Specialized by'],
  };
  function relGroups(id) {
    const groups = [];
    const add = (rs, dir) => {
      const by = {};
      rs.forEach((r) => { const k = r.relation; (by[k] = by[k] || []).push(r); });
      Object.entries(by).forEach(([k, arr]) => groups.push({ label: (REL_LABEL[k] || [k, k])[dir], dir, rows: arr, k }));
    };
    add(OUT[id] || [], 0); add(IN[id] || [], 1);
    return groups;
  }
  function openElement(id) {
    if (!id) return;
    const e = E[id] || { id, kind: '', title: id };
    const attrs = A[id] || {};
    const groups = relGroups(id);
    const chipsFor = (g) => {
      const other = (r) => (g.dir === 0 ? r.supplier : r.client);
      if (g.k === 'AllocatedTo' && g.rows.some((r) => r.phase)) {
        const byPh = {};
        g.rows.forEach((r) => (byPh[r.phase || '—'] = byPh[r.phase || '—'] || new Set()).add(other(r)));
        return Object.keys(byPh).sort().map((p) => `<div style="display:grid;grid-template-columns:70px 1fr;gap:8px;margin-bottom:6px"><span class="badge">${esc(PHASE[p] || p)}</span><div class="chips">${[...byPh[p]].map((x) => idChip(x)).join('')}</div></div>`).join('');
      }
      const ids = [...new Set(g.rows.map(other))];
      const asserted = g.rows.some((r) => r.assertion);
      const shown = ids.slice(0, 40);
      return `<div class="chips">${shown.map((x) => idChip(x)).join('')}${ids.length > 40 ? `<span class="chip">+${ids.length - 40} more</span>` : ''}</div>${asserted ? '<div style="margin-top:6px"><span class="badge asserted">modeler-asserted or inferred</span></div>' : ''}`;
    };
    const fmt = (v) => (Array.isArray(v) ? v.map(esc).join('<br>') : esc(v));
    byId('drawer').innerHTML = `
      <div class="drawer-head" style="position:relative">
        <div class="chips" style="margin-bottom:8px"><span class="chip kind">${esc(e.kind || 'Element')}</span>${e.concept ? `<span class="chip sehb">SEHB ${esc(e.concept)} · §${esc(e.section)}</span>` : ''}</div>
        <div class="id">${esc(id)}</div><h3>${esc(e.title || id)}</h3>
        <div class="chips"><button class="icon-btn" data-nav="#/explore/${encodeURIComponent(id)}">Explore traces →</button>${e.source ? `<span class="chip">Source: ${esc(e.source)}</span>` : ''}</div>
        <button class="icon-btn close-x" data-close>Close</button>
      </div>
      <div class="drawer-body">
        ${e.text && e.text !== e.title ? `<div><h5>Description</h5><div class="text">${esc(e.text)}</div></div>` : ''}
        ${Object.keys(attrs).length ? `<div><h5>Attributes</h5><div class="kv">${Object.entries(attrs).map(([k, v]) => `<div class="k">${esc(k)}</div><div>${fmt(v)}</div>`).join('')}</div></div>` : ''}
        ${groups.map((g) => `<div><h5>${esc(g.label)} · ${new Set(g.rows.map((r) => (g.dir === 0 ? r.supplier : r.client) + (r.phase || ''))).size}</h5>${chipsFor(g)}</div>`).join('')}
        <div class="card-desc">From queries <code>elements.rq</code>, <code>attributes.rq</code>, <code>relations.rq</code> and <code>specializations.rq</code>.</div>
      </div>`;
    openOverlay(byId('drawer'));
  }

  // ------------------------------------------------------------------ search palette
  const searchIndex = R('elements').map((r) => ({ id: r.id, kind: r.kind, title: r.title || r.id, hay: `${r.id} ${r.title || ''} ${r.text || ''}`.toLowerCase() }));
  let palSel = 0, palRes = [];
  function openPalette() {
    const p = byId('palette'), inp = byId('paletteInput');
    openOverlay(p); inp.value = ''; renderPalette(''); setTimeout(() => inp.focus(), 10);
  }
  function renderPalette(term) {
    const t = term.toLowerCase().trim();
    palRes = (t ? searchIndex.map((x) => ({ x, s: x.id.toLowerCase().startsWith(t) ? 3 : x.title.toLowerCase().includes(t) ? 2 : x.hay.includes(t) ? 1 : 0 })).filter((r) => r.s).sort((a, b) => b.s - a.s || a.x.id.localeCompare(b.x.id, undefined, { numeric: true })).map((r) => r.x)
      : searchIndex.filter((x) => ['ExplorationObjective', 'Element', 'TechnologyGap'].includes(x.kind)).slice(0, 12)).slice(0, 60);
    palSel = 0;
    byId('paletteResults').innerHTML = palRes.map((r, i) => `<div class="res ${i === 0 ? 'on' : ''}" data-i="${i}"><span class="rid">${esc(r.id)}</span><span class="rt">${esc(r.title)}</span><span class="badge">${esc(r.kind)}</span></div>`).join('') || '<div style="padding:14px;color:var(--muted)">No matches</div>';
  }
  byId('paletteInput').addEventListener('input', (e) => renderPalette(e.target.value));
  byId('paletteResults').addEventListener('click', (e) => { const r = e.target.closest('.res'); if (r) { closeOverlays(); openElement(palRes[+r.dataset.i].id); } });
  document.addEventListener('keydown', (e) => {
    if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === 'k') { e.preventDefault(); openPalette(); return; }
    if (e.key === 'Escape') closeOverlays();
    if (byId('palette').classList.contains('open')) {
      const items = byId('paletteResults').querySelectorAll('.res');
      if (e.key === 'ArrowDown' || e.key === 'ArrowUp') { e.preventDefault(); palSel = Math.max(0, Math.min(items.length - 1, palSel + (e.key === 'ArrowDown' ? 1 : -1))); items.forEach((x, i) => x.classList.toggle('on', i === palSel)); items[palSel] && items[palSel].scrollIntoView({ block: 'nearest' }); }
      if (e.key === 'Enter' && palRes[palSel]) { const id = palRes[palSel].id; closeOverlays(); openElement(id); }
    }
  });
  byId('searchBtn').addEventListener('click', openPalette);

  // ================================================================== PAGES
  const checks = Object.values(D.queries).filter((q) => q.check).sort((a, b) => a.name.localeCompare(b.name)).map((q) => ({ ...q, passing: q.rows[0].passing, total: q.rows[0].total }));
  const methodCov = R('method-coverage');
  const PROCESS_ORDER = ['Stakeholder Expectations Definition', 'Technical Requirements Definition', 'Logical Decomposition', 'Design Solution Definition', 'Interface Management', 'Technical Assessment', 'Technical Risk Management', 'Decision Analysis', 'Configuration Management'];

  const PAGES = [];
  const page = (p) => PAGES.push(p);

  // ---------------------------------------------------------------- Overview
  page({ id: 'overview', group: '', title: 'Overview', icon: 'grid', render(c) {
    const g = h('<div class="grid"></div>'); c.appendChild(g);
    const sy = D.meta.sysmantic || {};
    const ok = sy.errors === 0 && sy.warnings === 0;
    g.appendChild(h(`<section class="card span-12 hero"><div>
      <h2>${esc(D.meta.title)}</h2><p>${esc(D.meta.subtitle)}. Every figure on these pages is the answer to a SPARQL query run by Sysmantic against the validated model.</p>
      <div class="chips"><span class="chip"><span class="dot" style="background:${ok ? css('--good') : css('--critical')}"></span>Sysmantic check: ${sy.errors ?? '?'} errors · ${sy.warnings ?? '?'} warnings</span>
      <span class="chip">${sy.files ?? '?'} SysML v2 files</span><span class="chip link" data-nav="#/queries">${Object.keys(D.queries).length} SPARQL queries</span>
      <span class="chip">${R('elements').length.toLocaleString()} elements · ${REL.length.toLocaleString()} relationships</span><span class="chip">Generated ${esc(D.meta.generated)}</span></div></div></section>`));
    const kpi = (label, value, sub, nav, meter) => {
      const el = h(`<section class="card kpi kpi-tile" data-nav="${nav}"><div class="kpi-label">${esc(label)}</div><div class="kpi-value num">${value}</div><div class="kpi-sub">${sub}</div>${meter || ''}</section>`);
      g.appendChild(el);
    };
    kpi('Exploration objectives', kindCount('ExplorationObjective'), `${kindCount('ObjectiveGoal')} goals · 1 need`, '#/stakeholder');
    kpi('Use cases', kindCount('UseCase'), 'scenarios (SEHB 4.1.1.2.4)', '#/decomposition');
    kpi('Functions', kindCount('ArchFunction'), `${Object.keys(SA).length} sub-architectures`, '#/decomposition');
    kpi('Elements', kindCount('Element'), `${kindCount('ElementClass')} element classes · ${kindCount('DesignImplementation')} designs`, '#/design');
    kpi('Technology gaps', kindCount('TechnologyGap'), '6 priority bins', '#/assessment');
    kpi('Data gaps', kindCount('DataGap'), 'risk drivers (SEHB 6.4)', '#/risk');

    const alloc = checks.find((x) => x.name.startsWith('09'));
    const fullChecks = checks.filter((x) => x.passing === x.total).length;
    const health = h('<div class="grid span-12" style="grid-template-columns:repeat(3,1fr)"></div>');
    g.appendChild(health);
    const ht = (label, value, sub, pct, nav) => health.appendChild(h(`<section class="card kpi" data-nav="${nav}"><div class="kpi-label">${esc(label)}</div>
      <div style="display:flex;align-items:baseline;gap:10px"><div class="kpi-value num">${value}</div>${statusHtml(pct, `${pct}%`)}</div><div class="kpi-sub">${sub}</div>
      <div class="meter"><i style="width:${pct}%;background:${css('--' + STATUS(pct)[0])}"></i></div></section>`));
    ht('Traceability checks fully passing', `${fullChecks}/${checks.length}`, 'bidirectional traces, SEHB 6.2', fmtPct(fullChecks, checks.length), '#/traceability');
    ht('Functions allocated wherever needed', `${alloc.passing}/${alloc.total}`, 'requirements allocation sheet, SEHB 4.3', fmtPct(alloc.passing, alloc.total), '#/decomposition');
    const cov = methodCov.filter((m) => m.instances > 0).length;
    ht('SE Handbook concepts instantiated', `${cov}/${methodCov.length}`, `${R('discrepancies').length} source discrepancies recorded`, fmtPct(cov, methodCov.length), '#/traceability');

    // SE engine
    const byProc = {};
    methodCov.forEach((m) => { (byProc[m.process] = byProc[m.process] || []).push(m); });
    const step = (n, t, nav, proc) => {
      const ms = byProc[proc] || [];
      const inst = ms.reduce((s, m) => s + m.instances, 0);
      const filled = ms.filter((m) => m.instances).length;
      const pct = fmtPct(filled, ms.length);
      return `<div class="engine-step" data-nav="${nav}"><span class="n">${n}</span><div><div class="t">${esc(t)}</div><div class="s">${inst.toLocaleString()} elements · ${filled}/${ms.length} concepts</div></div>${statusHtml(pct, '')}</div>`;
    };
    card(g, { title: 'The SE engine, populated by the model', sehb: '2.1, Fig 2.1-1', span: 7, query: 'method-coverage',
      desc: 'The NASA SE Handbook’s system design processes and the crosscutting technical management processes, with how much of each the ADD model instantiates. Select a process to open its views.',
      render(box) {
        box.innerHTML = `<div class="engine"><div class="engine-col"><h4>System design processes</h4><div class="engine-steps flow">
          ${step(1, 'Stakeholder Expectations Definition', '#/stakeholder', 'Stakeholder Expectations Definition')}
          ${step(2, 'Technical Requirements Definition', '#/requirements', 'Technical Requirements Definition')}
          ${step(3, 'Logical Decomposition', '#/decomposition', 'Logical Decomposition')}
          ${step(4, 'Design Solution Definition', '#/design', 'Design Solution Definition')}</div></div>
          <div class="engine-col"><h4>Technical management processes</h4><div class="engine-steps">
          ${step(11, 'Requirements Management', '#/traceability', '—')}
          ${step(12, 'Interface Management', '#/design', 'Interface Management')}
          ${step(13, 'Technical Risk Management', '#/risk', 'Technical Risk Management')}
          ${step(14, 'Configuration Management', '#/traceability', 'Configuration Management')}
          ${step(16, 'Technical Assessment', '#/assessment', 'Technical Assessment')}
          ${step(17, 'Decision Analysis', '#/decisions', 'Decision Analysis')}</div></div></div>`;
        const rm = box.querySelectorAll('.engine-step')[4], full = checks.filter((x) => x.passing === x.total).length, pct = fmtPct(full, checks.length);
        rm.querySelector('.s').textContent = `${checks.length} traceability checks · ${full} fully passing`;
        rm.lastElementChild.outerHTML = statusHtml(pct, '');
      } });
    card(g, { title: 'Traceability at a glance', sehb: '6.2', span: 5, query: checks.map((x) => x.name),
      desc: 'Each bar is a SPARQL check over the model’s bidirectional traces.',
      render(box) {
        box.innerHTML = checks.map((x) => { const p = fmtPct(x.passing, x.total); return `<div style="display:grid;grid-template-columns:1fr 64px;gap:10px;align-items:center;margin:7px 0">
          <div><div style="font-size:12.5px;display:flex;justify-content:space-between"><span>${esc(x.title)}</span><span class="num" style="color:var(--muted)">${x.passing}/${x.total}</span></div>
          <div class="meter" style="margin-top:4px"><i style="width:${Math.max(p, 1)}%;background:${css('--' + STATUS(p)[0])}"></i></div></div>${statusHtml(p, p + '%')}</div>`; }).join('');
      } });
    card(g, { title: 'Method coverage', sehb: 'all', span: 12, query: 'method-coverage',
      desc: 'Every SE Handbook concept in the method layer, the ADD kinds that specialize it, and how many model elements instantiate it. Dashed tiles are concepts the ADD does not supply yet.',
      render(box) {
        box.innerHTML = PROCESS_ORDER.filter((p) => byProc[p]).map((p) => `<div style="margin-bottom:14px"><div class="card-desc" style="margin:0 0 6px;font-weight:600">${esc(p)}</div><div class="method-grid">
          ${byProc[p].map((m) => `<div class="mtile ${m.instances ? '' : 'zero'}" title="${esc(m.addKinds || '')}"><div class="c">${esc(m.concept)}</div><div class="p">§${esc(m.section)} · ${esc(m.addKinds || 'no ADD kind')}</div><div class="v num">${m.instances ? m.instances.toLocaleString() : 'Not in the ADD'}</div></div>`).join('')}</div></div>`).join('');
      },
      table: () => ({ columns: [{ key: 'process', label: 'SE process' }, { key: 'concept', label: 'Concept' }, { key: 'section', label: 'SEHB §' }, { key: 'addKinds', label: 'ADD kinds' }, { key: 'instances', label: 'Instances', type: 'num' }], rows: methodCov, search: false }) });
  } });

  // ---------------------------------------------------------------- 4.1 Stakeholder expectations
  page({ id: 'stakeholder', group: 'System design', title: 'Stakeholder Expectations', sehb: '4.1', icon: 'users',
    intro: 'Who has a stake in the architecture, the needs, goals and objectives (NGOs) that capture what they expect, the success criteria that measure it, and the concept of operations that shows how it is achieved.',
    render(c) {
    const g = h('<div class="grid"></div>'); c.appendChild(g);
    const sc = R('stakeholder-concerns');
    const sh = {};
    sc.forEach((r) => { (sh[r.stakeholder] = sh[r.stakeholder] || { id: r.stakeholder, tenets: [], asserted: false }); if (r.tenet) sh[r.stakeholder].tenets.push(r.tenet); if (r.assertion) sh[r.stakeholder].asserted = true; });
    card(g, { title: 'Stakeholders and their concerns', sehb: '4.1.1.2.1', span: 12, query: 'stakeholder-concerns',
      desc: 'Stakeholders named by the ADD, with the recurring tenets modeled as their concerns. The ADD does not link tenets to stakeholders, so those links are marked modeler-asserted.',
      table: () => ({ columns: [
        { key: 'id', label: 'ID', type: 'id' },
        { key: 'name', label: 'Stakeholder', value: (r) => title(r.id) },
        { key: 'desc', label: 'Role', type: 'narrative', value: (r) => (E[r.id] || {}).text },
        { key: 'tenets', label: 'Concerns (recurring tenets)', value: (r) => r.tenets.map(title), render: (r) => `<div class="chips">${r.tenets.map((t) => `<span class="chip link" data-el="${esc(t)}">${esc(t)} ${esc(title(t))}</span>`).join('')}</div>` },
        { key: 'a', label: 'Basis', render: (r) => (r.tenets.length ? '<span class="badge asserted">modeler-asserted</span>' : '—') },
      ], rows: Object.values(sh), search: false, pageSize: 20, onRow: (r) => openElement(r.id) }) });

    const ngo = R('ngo-hierarchy');
    card(g, { title: 'Needs → goals → objectives', sehb: '4.1.1.2.3', span: 12, query: 'ngo-hierarchy', height: 1080,
      desc: 'The NGO hierarchy as the Handbook defines it: one need, the goals that elaborate it, and the objectives under each goal. Objectives are colored by destination and sized by how many use cases satisfy them. Click a node for details.',
      render(box, height) {
        const goals = {};
        ngo.forEach((r) => { (goals[r.goal] = goals[r.goal] || []).push(r); });
        const data = { name: 'NEED', value: title('NEED'), itemStyle: { color: css('--ink-2') }, children: Object.keys(goals).sort().map((gid) => ({
          name: gid, value: title(gid), itemStyle: { color: css('--neutral') },
          children: goals[gid].map((o) => { const d = destLabel((A[o.objective] || {}).destinations); return { name: o.objective, value: o.useCases, symbolSize: 7 + Math.min(o.useCases, 30) / 3, itemStyle: { color: destColor(d), borderColor: destColor(d) }, dest: d }; }) })) };
        const ch = chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, formatter: (p) => { const id = p.data.name; return `<b>${esc(id)}</b> ${esc(title(id))}<br><span style="color:${css('--ink-2')}">${esc(((E[id] || {}).text || '').slice(0, 260))}</span>${p.data.dest ? `<br>${esc(p.data.dest)} · ${p.data.value} use cases` : ''}`; } },
          series: [{ type: 'tree', data: [data], orient: 'LR', top: 10, bottom: 10, left: 60, right: 420, symbol: 'circle', symbolSize: 9, initialTreeDepth: 2, expandAndCollapse: true,
            lineStyle: { color: css('--axis'), width: 1.2, curveness: 0.5 },
            label: { position: 'left', verticalAlign: 'middle', align: 'right', color: css('--ink'), fontSize: 12, formatter: (p) => (p.data.name === 'NEED' ? 'Need' : p.treeAncestors.length === 3 ? `${p.data.name}  ${title(p.data.name)}` : p.data.name) },
            leaves: { label: { position: 'right', align: 'left', color: css('--ink-2'), formatter: (p) => { const s = ((E[p.data.name] || {}).text) || ''; return `${p.data.name}  ·  ${s.length > 58 ? s.slice(0, 58) + '…' : s}`; } } },
            emphasis: { focus: 'descendant' }, animationDuration: 400 }] });
        ch.on('click', (p) => { if (p.data && p.data.name && E[p.data.name] && kindOf(p.data.name) !== 'ObjectiveGoal' && p.data.name !== 'NEED') openElement(p.data.name); });
        box.insertAdjacentHTML('beforeend', legend(DEST.map((d) => [d, destColor(d)])));
      },
      table: () => ({ columns: [{ key: 'objective', label: 'Objective', type: 'id' }, { key: 'goal', label: 'Goal', value: (r) => `${r.goal} ${title(r.goal)}` },
        { key: 'dest', label: 'Destination', value: (r) => destLabel((A[r.objective] || {}).destinations) }, { key: 'text', label: 'Objective statement', type: 'narrative', value: (r) => (E[r.objective] || {}).text },
        { key: 'useCases', label: 'Use cases', type: 'num' }], rows: ngo, onRow: (r) => openElement(r.objective) }) });

    const sc2 = R('success-criteria');
    card(g, { title: 'Mission success criteria (measures of effectiveness)', sehb: '4.1.1.2.6', span: 12, query: 'success-criteria',
      desc: 'Each Moon Base phase objective with the success criteria that define what must be accomplished, and the use cases that satisfy it. Phase 3 objectives are forward work in the ADD.',
      render(box) {
        box.innerHTML = ['PH-1', 'PH-2'].map((ph) => `<div style="margin-bottom:12px"><div class="card-desc" style="margin:0 0 8px;font-weight:600">${PHASE[ph]}: ${esc(title(ph).replace(/^Phase \d: /, ''))}</div><div class="moe-grid">${sc2.filter((r) => r.phase === ph).map((r) => `
          <div class="moe" data-el="${esc(r.objective)}"><div class="h"><span class="badge">${esc((A[r.objective] || {}).label || r.objective)}</span><span class="chip" style="margin-left:auto">${r.useCases} use cases</span></div>
          <div class="t">${esc(title(r.objective))}</div><div class="c clamp">${esc((E[r.criterion] || {}).text || '')}</div></div>`).join('')}</div></div>`).join('');
      },
      table: () => ({ columns: [{ key: 'objective', label: 'Objective', value: (r) => (A[r.objective] || {}).label || r.objective }, { key: 'title', label: 'Title', value: (r) => title(r.objective) }, { key: 'phase', label: 'Phase', value: (r) => PHASE[r.phase] },
        { key: 'criterion', label: 'Success criteria', type: 'narrative', value: (r) => (E[r.criterion] || {}).text }, { key: 'useCases', label: 'Use cases', type: 'num' }], rows: sc2, search: false, onRow: (r) => openElement(r.objective) }) });

    const steps = R('conops-functional-flow');
    card(g, { title: 'Concept of operations: nominal Artemis mission', sehb: '4.1.1.2.4', span: 7, query: 'conops-functional-flow',
      desc: 'The design reference mission from Vol 01’s operational vision, step by step, with the elements that carry out each step. Step-to-element links are modeler-asserted from the prose.',
      render(box) {
        box.innerHTML = `<div class="timeline">${steps.map((s) => `<div class="tl-row" style="grid-template-columns:34px 1fr"><span class="badge num" style="justify-content:center">${s.order}</span>
          <div style="display:flex;flex-wrap:wrap;gap:6px 10px;align-items:center;cursor:pointer" data-el="${esc(s.step)}"><span style="font-weight:560">${esc(title(s.step))}</span><span class="chips">${list(s.elements).map((e) => `<span class="chip link" data-el="${esc(e)}">${esc(title(e))}</span>`).join('')}</span></div></div>`).join('')}</div>`;
      } });
    const segs = R('elements').filter((r) => r.kind === 'Segment').sort((a, b) => (A[a.id] || {}).order - (A[b.id] || {}).order);
    const phs = R('elements').filter((r) => r.kind === 'MoonBasePhase').sort((a, b) => (A[a.id] || {}).order - (A[b.id] || {}).order);
    card(g, { title: 'Major mission phases', sehb: '4.1.1.2.4', span: 5, query: ['elements', 'attributes'],
      desc: 'The architecture segments and the Moon Base phases that time-phase the campaign. Their mapping is deliberately loose in the ADD.',
      render(box) {
        const ramp = seqRamp();
        const row = (lbl, items) => `<div class="tl-row" style="grid-template-columns:1fr"><div class="lbl">${lbl}</div><div class="tl-track">${items.map((x, i) => `<div class="tl-seg" data-el="${esc(x.id)}" title="${esc(x.title)}" style="background:${ramp[Math.min(4, i + 1)]};color:${i === 0 && ramp[0].startsWith('#e') ? '#0b0b0b' : '#fff'}">${esc(x.title.replace(/^Phase \d: /, ''))}</div>`).join('')}</div></div>`;
        box.innerHTML = `<div class="timeline">${row('Architecture segments', segs)}${row('Moon Base phases', phs)}</div>
          <p class="card-desc" style="margin-top:14px">Segments capture a loose progression of increasingly ambitious activities; Moon Base phases align with implementing specific systems at the lunar South Pole; Artemis missions are discrete moments in time.</p>`;
      } });
  } });

  // ---------------------------------------------------------------- 4.2 Technical requirements
  page({ id: 'requirements', group: 'System design', title: 'Technical Requirements', sehb: '4.2', icon: 'target',
    intro: 'The Handbook turns stakeholder expectations into measures: measures of effectiveness (MOEs), the measures of performance (MOPs) derived from them, and the technical performance measures (TPMs) tracked against them. The ADD is a pre-formulation architecture, so it stops at MOEs and key performance parameters; programs derive the rest.',
    render(c) {
    const g = h('<div class="grid"></div>'); c.appendChild(g);
    const mc = Object.fromEntries(methodCov.map((m) => [m.concept, m]));
    card(g, { title: 'Measures chain: MOE → KPP → MOP → TPM → requirement', sehb: '4.2.1.2.5', span: 12, query: 'method-coverage',
      desc: 'How far down the Handbook’s measures chain the model goes. Dashed boxes are levels the ADD does not define.',
      render(box) {
        const b = (k, d, concept) => { const v = (mc[concept] || {}).instances || 0; return `<div class="box ${v ? '' : 'zero'}"><div class="k">${k}</div><div class="v num">${v || '—'}</div><div class="d">${d}</div></div>`; };
        box.innerHTML = `<div class="chain">${b('MOEs', 'Success criteria of phase objectives', 'MissionSuccessCriterion')}${b('KPPs', 'Operational-domain key performance parameters', 'KPP')}${b('MOPs', 'Measures of performance (not in the ADD)', 'MOP')}${b('TPMs', 'Technical performance measures (not in the ADD)', 'TPM')}${b('Requirements', '“Shall” statements, derived by programs', 'TechnicalRequirement')}</div>`;
      } });
    const kp = R('kpps');
    card(g, { title: 'Key performance parameters by operational domain', sehb: '4.2', span: 12, query: 'kpps',
      desc: 'What each Moon Base operational domain must be able to do, by phase. Domains are listed in the order they are needed to build the Moon Base.',
      render(box) {
        const doms = R('elements').filter((r) => r.kind === 'OperationalDomain').sort((a, b) => (A[a.id] || {}).order - (A[b.id] || {}).order);
        const cell = (d, p) => { const ks = kp.filter((k) => k.domain === d.id && k.phase === p); return ks.length ? ks.map((k) => `<div class="v" data-el="${esc(k.kpp)}">${esc(title(k.kpp))}</div>`).join('') : '<span class="na">—</span>'; };
        box.innerHTML = `<div class="kpp-matrix"><div class="h">Operational domain</div>${['PH-1', 'PH-2', 'PH-3'].map((p) => `<div class="h">${PHASE[p]}</div>`).join('')}
          ${doms.map((d) => `<div class="d">${esc(d.title)}</div>${['PH-1', 'PH-2', 'PH-3'].map((p) => `<div>${cell(d, p)}</div>`).join('')}`).join('')}</div>`;
      },
      table: () => ({ columns: [{ key: 'kpp', label: 'KPP', type: 'id' }, { key: 'domain', label: 'Domain', value: (r) => title(r.domain) }, { key: 'phase', label: 'Phase', value: (r) => PHASE[r.phase] || '—' }, { key: 't', label: 'Key performance parameter', type: 'narrative', value: (r) => title(r.kpp) }], rows: kp, search: false }) });
  } });

  // ---------------------------------------------------------------- 4.3 Logical decomposition
  page({ id: 'decomposition', group: 'System design', title: 'Logical Decomposition', sehb: '4.3', icon: 'tree',
    intro: 'Functional analysis translates the objectives into the functions the architecture must perform, decomposes them into functional areas, arranges them in operational sequences, and allocates them to the logical and physical architecture. The requirements allocation sheet records that allocation.',
    render(c) {
    const g = h('<div class="grid"></div>'); c.appendChild(g);
    const fh = R('functional-hierarchy');
    card(g, { title: 'Functional decomposition', sehb: '4.3.1.2.2', span: 12, query: 'functional-hierarchy', height: 560,
      desc: 'Functions recognized as parts of larger functional areas within each sub-architecture. Tile color shows how many use cases perform the function. Click a tile to drill in; click a function for details.',
      render(box, height) {
        const ramp = seqRamp(), max = Math.max(...fh.map((r) => r.useCases));
        const colorOf = (v) => ramp[Math.min(4, Math.floor((v / (max + 1)) * 5))];
        const tree = {};
        fh.forEach((r) => { const s = (tree[r.subarch] = tree[r.subarch] || {}); (s[r.area || '—'] = s[r.area || '—'] || []).push(r); });
        const data = Object.entries(tree).map(([sa, areas]) => ({ name: SAs(sa), id: sa, children: Object.entries(areas).map(([fa, fs]) => ({ name: fa === '—' ? 'Area not defined in workbook' : title(fa), id: fa + sa,
          children: fs.map((f) => ({ name: f.function, id: f.function, value: 1, uc: f.useCases, itemStyle: { color: colorOf(f.useCases) }, label: { color: f.useCases / (max + 1) > 0.4 ? '#ffffff' : css('--ink') } })) })) }));
        const ch = chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, formatter: (p) => (p.data.uc != null ? `<b>${esc(p.data.name)}</b><br>${esc((E[p.data.name] || {}).text || '')}<br>${p.data.uc} use cases` : `<b>${esc(p.name)}</b><br>${p.value} functions`) },
          series: [{ type: 'treemap', name: 'All functions', data, roam: false, nodeClick: 'zoomToNode', top: 30, left: 0, right: 0, bottom: 0, visibleMin: 0,
            breadcrumb: { top: 0, left: 0, itemStyle: { color: css('--surface-3'), borderColor: css('--border-strong'), textStyle: { color: css('--ink') } } },
            label: { color: css('--ink'), fontSize: 10.5, overflow: 'truncate', formatter: (p) => p.name.replace(/^FN-/, '') }, upperLabel: { show: true, height: 20, color: css('--ink'), fontWeight: 600, fontSize: 11.5 },
            itemStyle: { borderColor: css('--surface'), gapWidth: 2 },
            levels: [{ itemStyle: { borderWidth: 0, gapWidth: 4 } }, { itemStyle: { color: css('--surface-3'), borderColor: css('--surface-3'), borderWidth: 4, gapWidth: 2 } }, { itemStyle: { color: css('--surface-2'), borderColor: css('--surface-2'), borderWidth: 2, gapWidth: 1 } }, {}] }] });
        ch.on('click', (p) => { if (p.data && p.data.uc != null) openElement(p.data.name); });
        box.insertAdjacentHTML('beforeend', `<div class="legend"><span>Use cases performing the function:</span>${ramp.map((c, i) => `<span><i style="background:${c}"></i>${Math.round((i * (max + 1)) / 5)}–${Math.round(((i + 1) * (max + 1)) / 5) - 1}</span>`).join('')}</div>`);
      },
      table: () => ({ columns: [{ key: 'function', label: 'Function', type: 'id' }, { key: 'text', label: 'Function statement', type: 'narrative', value: (r) => (E[r.function] || {}).text }, { key: 'subarch', label: 'Sub-architecture', value: (r) => SA[r.subarch] }, { key: 'area', label: 'Functional area', value: (r) => (r.area ? title(r.area) : '—') }, { key: 'useCases', label: 'Use cases', type: 'num' }], rows: fh, onRow: (r) => openElement(r.function) }) });

    const steps = R('conops-functional-flow');
    card(g, { title: 'Functional flow block diagram: nominal Artemis mission', sehb: '4.3.1.2.2', span: 12, query: 'conops-functional-flow',
      desc: 'The ConOps steps arranged in their logical sequence, so the operational use can be traced end to end. Each block shows its reference number, the function, and the elements it is allocated to.',
      render(box) {
        box.innerHTML = `<div class="ffbd"><div class="ffbd-node"><div class="ffbd-term">START</div><div class="ffbd-arrow">→</div></div>${steps.map((s, i) => `<div class="ffbd-node"><div class="ffbd-block" data-el="${esc(s.step)}"><div class="ref"><span>${s.order}.0</span><span>${list(s.useCases).join(', ') || 'no use case'}</span></div>
          <div class="fn">${esc(title(s.step))}</div><div class="alloc">${list(s.elements).map((e) => `<span class="badge" data-el="${esc(e)}" style="cursor:pointer">${esc(e)}</span>`).join('')}</div></div><div class="ffbd-arrow">→</div></div>`).join('')}<div class="ffbd-node"><div class="ffbd-term">END</div></div></div>`;
      } });

    const tf = R('trace-flow');
    card(g, { title: 'Trace flow: goals → use cases → functions', sehb: '4.1.1.2.7, 6.2', span: 12, query: 'trace-flow', height: 760,
      desc: 'Bidirectional traceability from the goals, through the use cases that satisfy their objectives, to the functions those use cases perform, aggregated by sub-architecture. Hover a node to highlight its traces.',
      render(box, height) {
        const label = (n) => (n.startsWith('UC:') ? `Use cases · ${SAs(n.slice(3))}` : n.startsWith('FN:') ? `Functions · ${SAs(n.slice(3))}` : `${n} · ${title(n)}`);
        const nodes = [...new Set(tf.flatMap((r) => [r.from, r.to]))].map((n) => ({ name: n, itemStyle: { color: n.startsWith('UC:') ? css('--s1') : n.startsWith('FN:') ? css('--s3') : css('--neutral'), borderWidth: 0 } }));
        chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, formatter: (p) => (p.dataType === 'edge' ? `${esc(label(p.data.source))} → ${esc(label(p.data.target))}<br><b>${p.data.value}</b> trace links` : `<b>${esc(label(p.name))}</b><br>${p.value} trace links`) },
          series: [{ type: 'sankey', data: nodes, links: tf.map((r) => ({ source: r.from, target: r.to, value: r.links })), left: 10, right: 210, top: 10, bottom: 10, nodeGap: 7, nodeWidth: 12,
            emphasis: { focus: 'adjacency', lineStyle: { opacity: 0.55 } }, lineStyle: { color: 'gradient', opacity: 0.16, curveness: 0.5 }, label: { color: css('--ink'), fontSize: 11.5, formatter: (p) => label(p.name) } }] });
        box.insertAdjacentHTML('beforeend', legend([['Goals', css('--neutral')], ['Use cases', css('--s1')], ['Functions', css('--s3')]]));
      },
      table: () => ({ columns: [{ key: 'from', label: 'From' }, { key: 'to', label: 'To' }, { key: 'links', label: 'Trace links', type: 'num' }], rows: tf, search: false, initialSort: ['links', -1] }) });

    const pn = R('function-phase-need');
    card(g, { title: 'Functions needed per phase', sehb: '4.3.1.2.2', span: 6, query: 'function-phase-need', height: 440,
      desc: 'Temporal view of the decomposition: how many functions of each sub-architecture each Moon Base phase needs.',
      render(box, height) {
        const sas = [...new Set(pn.map((r) => r.subarch))].sort((a, b) => (SA[b] || '').localeCompare(SA[a] || ''));
        const max = Math.max(...pn.map((r) => r.functions));
        chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, formatter: (p) => `${esc(SA[sas[p.value[1]]])}<br>${PHASE[PHASES[p.value[0]]]}: <b>${p.value[2]}</b> functions` },
          grid: { left: 8, right: 20, top: 10, bottom: 50, containLabel: true },
          xAxis: { type: 'category', data: PHASES.map((p) => PHASE[p]), ...axis(), splitLine: { show: false } }, yAxis: { type: 'category', data: sas.map(SAs), ...axis(), splitLine: { show: false } },
          visualMap: { min: 0, max, calculable: false, orient: 'horizontal', left: 'center', bottom: 0, itemWidth: 12, itemHeight: 140, inRange: { color: seqRamp() }, textStyle: { color: css('--ink-2') } },
          series: [{ type: 'heatmap', data: pn.map((r) => heat(PHASES.indexOf(r.phase), sas.indexOf(r.subarch), r.functions, max)), label: { show: true, fontSize: 11 }, itemStyle: { borderColor: css('--surface'), borderWidth: 2 } }] });
      },
      table: () => ({ columns: [{ key: 'subarch', label: 'Sub-architecture', value: (r) => SA[r.subarch] }, { key: 'phase', label: 'Phase', value: (r) => PHASE[r.phase] }, { key: 'functions', label: 'Functions', type: 'num' }], rows: pn, search: false }) });

    const ca = R('class-allocation');
    card(g, { title: 'Allocation to the logical architecture', sehb: '4.3.1.2.2', span: 6, query: 'class-allocation', height: 440,
      desc: 'Functions of each sub-architecture allocated to each element class (logical elements). Switch the phase to see the logical architecture evolve.',
      render(box, height) {
        const seg = h(`<div class="seg" style="margin-bottom:8px">${PHASES.map((p, i) => `<button class="${i === 0 ? 'on' : ''}" data-p="${p}">${PHASE[p]}</button>`).join('')}</div>`);
        box.appendChild(seg);
        const classes = [...new Set(ca.map((r) => r.class))].sort((a, b) => title(b).localeCompare(title(a)));
        const sas = [...new Set(ca.map((r) => r.subarch))].sort((a, b) => (SA[a] || '').localeCompare(SA[b] || ''));
        const max = Math.max(...ca.map((r) => r.functions));
        const data = (p) => ca.filter((r) => r.phase === p).map((r) => heat(sas.indexOf(r.subarch), classes.indexOf(r.class), r.functions, max));
        const ch = chart(chartBox(box, height - 40), {
          tooltip: { ...baseOption().tooltip, formatter: (p) => `${esc(title(classes[p.value[1]]))} ← ${esc(SA[sas[p.value[0]]])}<br><b>${p.value[2]}</b> functions` },
          grid: { left: 8, right: 10, top: 6, bottom: 8, containLabel: true },
          xAxis: { type: 'category', data: sas.map((s) => SAs(s).replace(' Systems', '')), ...axis({ axisLabel: { color: css('--ink-2'), fontSize: 11, rotate: 35, interval: 0 } }), splitLine: { show: false } },
          yAxis: { type: 'category', data: classes.map((x) => short(title(x))), ...axis(), splitLine: { show: false } },
          visualMap: { show: false, min: 0, max, inRange: { color: seqRamp() } },
          series: [{ type: 'heatmap', data: data('PH-1'), label: { show: true, fontSize: 11 }, itemStyle: { borderColor: css('--surface'), borderWidth: 2 } }] });
        seg.addEventListener('click', (e) => { const b = e.target.closest('button'); if (!b) return; seg.querySelectorAll('button').forEach((x) => x.classList.toggle('on', x === b)); ch.setOption({ series: [{ data: data(b.dataset.p) }] }); });
      },
      table: () => ({ columns: [{ key: 'phase', label: 'Phase', value: (r) => PHASE[r.phase] }, { key: 'class', label: 'Element class', value: (r) => title(r.class) }, { key: 'subarch', label: 'Sub-architecture', value: (r) => SA[r.subarch] }, { key: 'functions', label: 'Functions', type: 'num' }], rows: ca }) });

    const ras = R('requirements-allocation-sheet');
    card(g, { title: 'Requirements allocation sheet', sehb: '4.3.1.2.2, Glossary', span: 12, query: 'requirements-allocation-sheet',
      desc: 'The connection between allocated functions and the physical system: every function, in every Moon Base phase it is needed, with the element classes and elements it is allocated to. Rows with no element are unallocated functions.',
      table: () => ({ columns: [
        { key: 'function', label: 'Function', type: 'id' },
        { key: 'text', label: 'Function statement', type: 'narrative', value: (r) => (E[r.function] || {}).text },
        { key: 'subarch', label: 'Sub-architecture', value: (r) => SA[r.subarch] },
        { key: 'phase', label: 'Phase', type: 'nw', value: (r) => PHASE[r.phase] },
        { key: 'elementClasses', label: 'Element class', value: (r) => list(r.elementClasses).map(title), render: (r) => list(r.elementClasses).map((x) => esc(title(x))).join('<br>') || '<span style="color:var(--muted)">—</span>' },
        { key: 'elements', label: 'Allocated elements', value: (r) => list(r.elements), render: (r) => (list(r.elements).length ? `<div class="chips">${list(r.elements).map((x) => idChip(x)).join('')}</div>` : statusHtml(0, 'Unallocated')) },
      ], rows: ras, pageSize: 20, onRow: (r) => openElement(r.function),
      filters: [
        { key: 'phase', type: 'seg', initial: '', options: [['', 'All phases'], ...PHASES.map((p) => [p, PHASE[p]])], test: (r, v) => r.phase === v },
        { key: 'sa', type: 'select', label: 'All sub-architectures', options: Object.entries(SA).sort((a, b) => a[1].localeCompare(b[1])), test: (r, v) => r.subarch === v },
        { key: 'un', type: 'toggle', label: 'Unallocated only', test: (r, v) => !v || !list(r.elements).length },
      ] }) });
  } });

  // ---------------------------------------------------------------- 4.4 Design solution
  page({ id: 'design', group: 'System design', title: 'Design Solution', sehb: '4.4', icon: 'box',
    intro: 'The product breakdown structure of elements that realize the logical architecture, the vendor design alternatives under each, how functions are allocated to them by phase, whether the documents agree on when each element is present, and the interfaces between them.',
    render(c) {
    const g = h('<div class="grid"></div>'); c.appendChild(g);
    const pbs = R('product-breakdown');
    card(g, { title: 'Product breakdown structure', sehb: '4.4, App. G Fig G.1-1', span: 5, query: 'product-breakdown',
      desc: 'Element classes (logical elements), the elements under each, and their configurations and vendor design implementations, numbered as a PBS.',
      render(box) {
        const classes = [...new Set(pbs.map((r) => r.class))].sort((a, b) => title(a).localeCompare(title(b)));
        const rows = [`<div class="pbs-row l0"><span class="wbs">1</span><span class="nm"><span class="t">Human exploration architecture</span></span><span></span></div>`];
        classes.forEach((cl, i) => {
          rows.push(`<div class="pbs-row l1" data-el="${esc(cl)}"><span class="wbs">1.${i + 1}</span><span class="nm"><span class="t">${esc(title(cl))}</span></span><span class="badge">class</span></div>`);
          const els = [...new Set(pbs.filter((r) => r.class === cl && r.element).map((r) => r.element))].sort((a, b) => title(a).localeCompare(title(b)));
          els.forEach((el, j) => {
            rows.push(`<div class="pbs-row" data-el="${esc(el)}" style="padding-left:28px"><span class="wbs">1.${i + 1}.${j + 1}</span><span class="nm"><span class="t">${esc(title(el))}</span></span><span class="badge">${esc(el)}</span></div>`);
            pbs.filter((r) => r.element === el && r.child).forEach((r, k) => rows.push(`<div class="pbs-row" data-el="${esc(r.child)}" style="padding-left:52px"><span class="wbs">1.${i + 1}.${j + 1}.${k + 1}</span><span class="nm"><span class="t" style="color:var(--ink-2)">${esc(title(r.child))}</span></span><span class="badge">${r.childKind === 'DesignImplementation' ? esc((A[r.child] || {}).vendor || 'design') : 'configuration'}</span></div>`));
          });
        });
        box.innerHTML = `<div class="pbs" style="max-height:760px;overflow:auto">${rows.join('')}</div>`;
      },
      table: () => ({ columns: [{ key: 'class', label: 'Element class', value: (r) => title(r.class) }, { key: 'element', label: 'Element', value: (r) => (r.element ? title(r.element) : '—') }, { key: 'child', label: 'Configuration / design', value: (r) => (r.child ? title(r.child) : '') }, { key: 'vendor', label: 'Vendor', value: (r) => (r.child ? (A[r.child] || {}).vendor || '' : '') }], rows: pbs }) });

    const pres = R('element-presence');
    card(g, { title: 'Element presence by phase', sehb: '4.4, 6.5', span: 7, query: 'element-presence',
      desc: 'Configuration consistency between the volumes (which Moon Base phases list each element) and the workbook (which phases allocate functions to it). Conflicts are documents that disagree.',
      render(box) {
        const els = [...new Set(pres.map((r) => r.element))].sort((a, b) => title(a).localeCompare(title(b)));
        const ST = { both: ['Both agree', css('--s1')], volumes: ['Volumes only', css('--s3')], conflict: ['Workbook only (conflict)', css('--s2')], silent: ['Workbook; volumes silent', css('--neutral')], absent: ['', 'transparent'] };
        const state = (r) => (r.inVolumes && r.functions ? 'both' : r.inVolumes ? 'volumes' : r.functions ? (r.volumesStatePhases ? 'conflict' : 'silent') : 'absent');
        box.innerHTML = `<div class="table-wrap" style="max-height:none"><table class="data"><thead><tr><th>Element</th>${PHASES.map((p) => `<th style="text-align:center">${PHASE[p]}</th>`).join('')}</tr></thead><tbody>
          ${els.map((e) => `<tr class="clickable" data-el="${esc(e)}"><td>${esc(title(e))} <span style="color:var(--muted);font-size:11.5px">${esc(e)}</span></td>${PHASES.map((p) => { const r = pres.find((x) => x.element === e && x.phase === p); const s = state(r); return `<td style="padding:4px"><div title="${esc(ST[s][0])}${r.functions ? ` · ${r.functions} functions` : ''}" style="height:26px;border-radius:5px;background:${ST[s][1]};color:${s === 'silent' ? css('--ink') : '#fff'};font-size:11.5px;display:grid;place-items:center">${r.functions || (s === 'volumes' ? '0' : '')}</div></td>`; }).join('')}</tr>`).join('')}
          </tbody></table></div>${legend(['both', 'volumes', 'conflict', 'silent'].map((k) => ST[k]))}<div class="card-foot" style="padding:6px 0 0">Cell number = functions allocated in that phase. Vol 02’s “Phase Three+” is read as Phase 3 and Beyond.</div>`;
      },
      table: () => ({ columns: [{ key: 'element', label: 'Element', value: (r) => title(r.element) }, { key: 'phase', label: 'Phase', value: (r) => PHASE[r.phase] }, { key: 'inVolumes', label: 'In volumes', value: (r) => (r.inVolumes ? 'yes' : 'no') }, { key: 'functions', label: 'Allocated functions', type: 'num' }], rows: pres }) });

    const ea = R('element-allocation');
    card(g, { title: 'Function allocation to elements', sehb: '4.4', span: 6, query: 'element-allocation', height: 560,
      desc: 'How many functions each element or element configuration carries in each phase.',
      render(box, height) {
        const tot = {}; ea.forEach((r) => { tot[r.element] = (tot[r.element] || 0) + r.functions; });
        const els = Object.keys(tot).sort((a, b) => tot[a] - tot[b]);
        const max = Math.max(...ea.map((r) => r.functions));
        const ch = chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, formatter: (p) => `${esc(title(els[p.value[1]]))}<br>${PHASE[PHASES[p.value[0]]]}: <b>${p.value[2]}</b> functions` },
          grid: { left: 8, right: 16, top: 6, bottom: 8, containLabel: true },
          xAxis: { type: 'category', position: 'top', data: PHASES.map((p) => PHASE[p]), ...axis(), splitLine: { show: false } }, yAxis: { type: 'category', data: els.map(title), ...axis(), splitLine: { show: false } },
          visualMap: { show: false, min: 0, max, inRange: { color: seqRamp() } },
          series: [{ type: 'heatmap', data: ea.map((r) => heat(PHASES.indexOf(r.phase), els.indexOf(r.element), r.functions, max)), label: { show: true, fontSize: 11 }, itemStyle: { borderColor: css('--surface'), borderWidth: 2 } }] });
        ch.on('click', (p) => openElement(els[p.value[1]]));
      },
      table: () => ({ columns: [{ key: 'element', label: 'Element', value: (r) => title(r.element) }, { key: 'phase', label: 'Phase', value: (r) => PHASE[r.phase] }, { key: 'functions', label: 'Functions', type: 'num' }], rows: ea }) });

    const n2 = R('interfaces-n2');
    const total = n2.reduce((s, r) => s + r.interfaces, 0);
    card(g, { title: 'Interfaces between elements (N²)', sehb: '6.3', span: 6, query: ['interfaces-n2', '13-elements-have-interfaces'],
      desc: `Elements on the diagonal; an off-diagonal cell would hold the interfaces from the row element to the column element. The model has <b>${total}</b> interfaces, because the ADD defines none, despite tenet RT-7 Interoperability.`,
      render(box) {
        const els = [...new Set(n2.map((r) => r.a))].sort();
        const cells = [];
        els.forEach((a) => els.forEach((b) => cells.push(a === b ? `<div class="diag" data-el="${esc(a)}" title="${esc(title(a))}">${esc(a.slice(0, 4))}</div>` : `<div title="${esc(title(a))} → ${esc(title(b))}: no interface"></div>`)));
        box.innerHTML = `<div class="n2-wrap"><div class="n2" style="grid-template-columns:repeat(${els.length},22px)">${cells.join('')}</div></div>
          <div class="empty" style="margin-top:12px"><strong>Not yet defined.</strong> The SE Handbook expects interface definitions and an N² view for interface management (§6.3). Adding interface definitions to the model will fill this matrix automatically.</div>`;
      } });

    const un = R('unallocated-functions');
    card(g, { title: 'Unallocated functions', sehb: '4.3.1.2.2', span: 12, query: 'unallocated-functions',
      desc: 'Functions needed in a phase that no element provides there: capability gaps open to new elements or partners. “Declared” marks those the workbook itself lists as unallocated.',
      render(box, height) {
        const byP = PHASES.map((p) => ({ p, derived: un.filter((r) => r.phase === p).length, declared: un.filter((r) => r.phase === p && r.declared).length }));
        chart(chartBox(box, 260), {
          tooltip: { ...baseOption().tooltip, trigger: 'axis', axisPointer: { type: 'shadow' } }, legend: { top: 0, right: 0, textStyle: { color: css('--ink-2') }, itemWidth: 10, itemHeight: 10 },
          grid: { left: 8, right: 16, top: 30, bottom: 8, containLabel: true },
          xAxis: { type: 'category', data: byP.map((x) => PHASE[x.p]), ...axis(), splitLine: { show: false } }, yAxis: { type: 'value', ...axis(), name: 'functions' },
          series: [{ name: 'Unallocated (from the model)', type: 'bar', data: byP.map((x) => x.derived), barMaxWidth: 34, itemStyle: { color: css('--s1'), borderRadius: [4, 4, 0, 0] }, label: { show: true, position: 'top', color: css('--ink-2') } },
            { name: 'Declared unallocated (workbook)', type: 'bar', data: byP.map((x) => x.declared), barMaxWidth: 34, itemStyle: { color: css('--s2'), borderRadius: [4, 4, 0, 0] }, label: { show: true, position: 'top', color: css('--ink-2') } }] });
      },
      table: () => ({ columns: [{ key: 'function', label: 'Function', type: 'id' }, { key: 'text', label: 'Function statement', type: 'narrative', value: (r) => (E[r.function] || {}).text }, { key: 'subarch', label: 'Sub-architecture', value: (r) => SA[r.subarch] }, { key: 'phase', label: 'Phase', value: (r) => PHASE[r.phase] }, { key: 'declared', label: 'Declared in workbook', value: (r) => (r.declared ? 'yes' : 'no') }],
        rows: un, onRow: (r) => openElement(r.function), filters: [{ key: 'phase', type: 'seg', initial: '', options: [['', 'All phases'], ...PHASES.map((p) => [p, PHASE[p]])], test: (r, v) => r.phase === v }] }) });
  } });

  // ---------------------------------------------------------------- Technical assessment
  const tg = R('technology-gaps');
  const tgList = (r) => { const l = list(r.priorityLists); return l.includes('MoonBase') && l.includes('Mars') ? 'Moon Base & Mars' : l.includes('MoonBase') ? 'Moon Base' : l.includes('Mars') ? 'Mars' : 'Neither'; };
  page({ id: 'assessment', group: 'Technical management', title: 'Technical Assessment', sehb: 'App. G, 6.7', icon: 'gauge',
    intro: 'Technology assessment compares the capabilities the architecture needs with the state of the art (technology readiness), and identifies the information the architecture lacks. The ADD records these as architecture-driven technology gaps and data gaps.',
    render(c) {
    const g = h('<div class="grid"></div>'); c.appendChild(g);
    const LC = () => ({ 'Moon Base': css('--s1'), Mars: css('--s2'), 'Moon Base & Mars': css('--s3'), Neither: css('--neutral') });
    card(g, { title: 'Technology gaps by priority', sehb: 'App. G', span: 12, query: 'technology-gaps', height: 480,
      desc: 'Each gap’s overall priority rank (1 = highest) against its primary sub-architecture, inferred from the gap ID. Bands mark the six priority bins; color shows which volume’s priority list includes the gap.',
      render(box, height) {
        const sas = [...new Set(tg.map((r) => r.subarch))].sort((a, b) => (SA[b] || '').localeCompare(SA[a] || ''));
        const bins = {}; tg.forEach((r) => { bins[r.bin] = bins[r.bin] || [99, 0]; bins[r.bin][0] = Math.min(bins[r.bin][0], r.priority); bins[r.bin][1] = Math.max(bins[r.bin][1], r.priority); });
        const lc = LC();
        const ch = chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, formatter: (p) => `<b>${esc(p.data.id)}</b> ${esc(title(p.data.id))}<br>Priority ${p.value[0]} · bin ${p.data.bin}<br>${esc(SA[sas[p.value[1]]])}<br>${esc(p.seriesName)}` },
          legend: { top: 0, right: 0, textStyle: { color: css('--ink-2') }, itemWidth: 10, itemHeight: 10 },
          grid: { left: 8, right: 20, top: 46, bottom: 30, containLabel: true },
          xAxis: { type: 'value', min: 0, max: 58, name: 'overall priority rank', nameLocation: 'middle', nameGap: 26, ...axis() }, yAxis: { type: 'category', data: sas.map(SAs), ...axis() },
          series: Object.keys(lc).map((k, i) => ({ name: k, type: 'scatter', symbolSize: 13, itemStyle: { color: lc[k], borderColor: css('--surface'), borderWidth: 2 },
            data: tg.filter((r) => tgList(r) === k).map((r) => ({ value: [r.priority, sas.indexOf(r.subarch)], id: r.gap, bin: r.bin })),
            markArea: i === 0 ? { silent: true, itemStyle: { color: css('--surface-3'), opacity: 0.6 }, label: { color: css('--muted'), position: 'insideTop', fontSize: 11 },
              data: Object.entries(bins).filter(([b]) => b % 2 === 1).map(([b, [lo, hi]]) => [{ xAxis: lo - 0.5, name: `Bin ${b}` }, { xAxis: hi + 0.5 }]) } : undefined })) });
        ch.on('click', (p) => openElement(p.data.id));
      },
      table: () => ({ columns: [{ key: 'gap', label: 'Gap', type: 'id' }, { key: 't', label: 'Technology gap', type: 'narrative', value: (r) => title(r.gap) }, { key: 'priority', label: 'Priority', type: 'num' }, { key: 'bin', label: 'Bin', type: 'num' }, { key: 'subarch', label: 'Sub-architecture', value: (r) => SA[r.subarch] }, { key: 'list', label: 'Priority list', value: tgList }, { key: 'trl', label: 'TRL', value: (r) => r.trl ?? 'not published' }],
        rows: tg, initialSort: ['priority', 1], onRow: (r) => openElement(r.gap) }) });
    card(g, { title: 'Technology readiness', sehb: 'App. G.4', span: 4, query: 'technology-gaps',
      desc: 'The Handbook assesses each needed technology’s maturity with TRLs and the difficulty of advancing it (AD²).',
      render(box) {
        const withTrl = tg.filter((r) => r.trl != null).length;
        box.innerHTML = `<div class="chain" style="grid-template-columns:1fr 1fr"><div class="box"><div class="k">Gaps</div><div class="v num">${tg.length}</div><div class="d">architecture-driven</div></div><div class="box zero"><div class="k">With a TRL</div><div class="v num">${withTrl}</div><div class="d">state of the art not published</div></div></div>
          <div class="empty" style="margin-top:12px">The technology-gap spreadsheet with each gap’s state of the art, performance target and scores is not in the sources, so the model cannot assess readiness yet. Its <code>trl</code>, <code>stateOfTheArt</code> and <code>performanceTarget</code> attributes are ready to be filled.</div>`;
      } });
    const dg = R('data-gaps');
    card(g, { title: 'Information needs: data gaps by tier', sehb: '6.7', span: 8, query: 'data-gaps', height: 300,
      desc: 'Data the architecture needs but no existing information provides, by tier (1 = most impactful and urgent) and destination.',
      render(box, height) {
        const tiers = [1, 2, 3, 4, 5];
        chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, trigger: 'axis', axisPointer: { type: 'shadow' } }, legend: { top: 0, right: 0, textStyle: { color: css('--ink-2') }, itemWidth: 10, itemHeight: 10 },
          grid: { left: 8, right: 16, top: 30, bottom: 8, containLabel: true },
          xAxis: { type: 'category', data: tiers.map((t) => `Tier ${t}`), ...axis(), splitLine: { show: false } }, yAxis: { type: 'value', ...axis(), name: 'data gaps' },
          series: DEST.map((d) => ({ name: d, type: 'bar', stack: 'd', barMaxWidth: 48, itemStyle: { color: destColor(d), borderColor: css('--surface'), borderWidth: 1 }, data: tiers.map((t) => dg.filter((r) => r.tier === t && destLabel(r.destinations) === d).length) })) });
      },
      table: () => ({ columns: [{ key: 'gap', label: 'Gap', type: 'id' }, { key: 't', label: 'Data gap', type: 'narrative', value: (r) => title(r.gap) }, { key: 'tier', label: 'Tier', type: 'num' }, { key: 'd', label: 'Destination', value: (r) => destLabel(r.destinations) }, { key: 'location', label: 'Location', value: (r) => list(r.location).join(', ') }, { key: 'dataType', label: 'Data type', value: (r) => list(r.dataType).join(', ') }], rows: dg, onRow: (r) => openElement(r.gap) }) });
    card(g, { title: 'Where, and what kind of data', sehb: '6.7', span: 12, query: 'data-gaps', height: 320,
      desc: 'Collection locations and data types the data gaps call for (a gap can name several).',
      render(box, height) {
        const split = (v) => (list(v).length ? list(v) : ['Unspecified']).map((x) => String(x).replace(/\b\w/g, (m) => m.toUpperCase()).trim());
        const tally = (k) => Object.entries(count(dg.flatMap((r) => split(r[k])), (x) => x)).sort((a, b) => a[1] - b[1]);
        const loc = tally('location'), typ = tally('dataType');
        chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, trigger: 'axis', axisPointer: { type: 'shadow' } },
          grid: [{ left: 8, width: '42%', top: 26, bottom: 8, containLabel: true }, { left: '54%', right: 16, top: 26, bottom: 8, containLabel: true }],
          title: [{ text: 'By location', left: 0, top: 0, textStyle: { fontSize: 12.5, color: css('--ink-2'), fontWeight: 600 } }, { text: 'By data type', left: '54%', top: 0, textStyle: { fontSize: 12.5, color: css('--ink-2'), fontWeight: 600 } }],
          xAxis: [{ type: 'value', gridIndex: 0, ...axis() }, { type: 'value', gridIndex: 1, ...axis() }],
          yAxis: [{ type: 'category', gridIndex: 0, data: loc.map((x) => x[0]), ...axis(), splitLine: { show: false } }, { type: 'category', gridIndex: 1, data: typ.map((x) => x[0]), ...axis(), splitLine: { show: false } }],
          series: [{ type: 'bar', xAxisIndex: 0, yAxisIndex: 0, data: loc.map((x) => x[1]), barMaxWidth: 16, itemStyle: { color: css('--s1'), borderRadius: [0, 4, 4, 0] }, label: { show: true, position: 'right', color: css('--ink-2'), fontSize: 11 } },
            { type: 'bar', xAxisIndex: 1, yAxisIndex: 1, data: typ.map((x) => x[1]), barMaxWidth: 16, itemStyle: { color: css('--s1'), borderRadius: [0, 4, 4, 0] }, label: { show: true, position: 'right', color: css('--ink-2'), fontSize: 11 } }] });
      } });
  } });

  // ---------------------------------------------------------------- Risk
  page({ id: 'risk', group: 'Technical management', title: 'Technical Risk', sehb: '6.4', icon: 'alert',
    intro: 'The Handbook identifies technical risks with their consequence and likelihood and records them as risk statements. The ADD’s data gaps are risk drivers: each states the impact of missing information and how severe it is. Likelihood is not given, so tier (impact and urgency) stands in for it here.',
    render(c) {
    const g = h('<div class="grid"></div>'); c.appendChild(g);
    const SEV = ['Minor', 'Moderate', 'Major'];
    const dg = R('data-gaps');
    const drivers = (v) => list(v).flatMap((s) => String(s).split('|')).map((s) => s.split(':').map((x) => x.trim())).filter((x) => x.length === 2);
    const worst = (r) => { const s = drivers(r.impactDrivers).map((x) => SEV.indexOf(x[1])).filter((i) => i >= 0); return s.length ? SEV[Math.max(...s)] : 'Not rated'; };
    let riskFilter = null, regCard = null;
    const CONS = ['Not rated', ...SEV];
    card(g, { title: 'Risk matrix: consequence × tier', sehb: '6.4.1.2.2', span: 5, query: 'data-gaps', height: 360,
      desc: 'Data gaps placed by the worst consequence of their impact drivers and by tier. Click a cell to filter the risk register.',
      render(box, height) {
        const raw = []; [1, 2, 3, 4, 5].forEach((t) => CONS.forEach((s, x) => raw.push([x, t - 1, dg.filter((r) => r.tier === t && worst(r) === s).length])));
        const cmax = Math.max(...raw.map((x) => x[2])), cells = raw.map(([x, y, v]) => heat(x, y, v, cmax));
        const ch = chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, formatter: (p) => `Tier ${p.value[1] + 1} · ${CONS[p.value[0]]} consequence<br><b>${p.value[2]}</b> data gaps` },
          grid: { left: 8, right: 16, top: 10, bottom: 40, containLabel: true },
          xAxis: { type: 'category', data: CONS, name: 'worst consequence', nameLocation: 'middle', nameGap: 28, ...axis(), splitLine: { show: false } },
          yAxis: { type: 'category', data: [1, 2, 3, 4, 5].map((t) => `Tier ${t}`), inverse: true, ...axis(), splitLine: { show: false } },
          visualMap: { show: false, min: 0, max: cmax, inRange: { color: seqRamp() } },
          series: [{ type: 'heatmap', data: cells, label: { show: true, formatter: (p) => p.value[2] || '' }, itemStyle: { borderColor: css('--surface'), borderWidth: 3, borderRadius: 4 } }] });
        ch.on('click', (p) => { riskFilter = { tier: p.value[1] + 1, cons: CONS[p.value[0]] }; regCard.refresh(); regCard.scrollIntoView({ behavior: 'smooth', block: 'start' }); });
      } });
    card(g, { title: 'Need drivers by severity', sehb: '6.4', span: 7, query: 'data-gaps', height: 360,
      desc: 'Areas where missing data causes impacts, or where having it brings benefits, by rated severity.',
      render(box, height) {
        const mat = (k) => { const m = {}; dg.forEach((r) => drivers(r[k]).forEach(([d, s]) => { m[d] = m[d] || {}; m[d][s] = (m[d][s] || 0) + 1; })); return m; };
        const imp = mat('impactDrivers'), ben = mat('benefitDrivers');
        const ds = [...new Set([...Object.keys(imp), ...Object.keys(ben)])].sort();
        const raw = (m) => ds.flatMap((d, y) => SEV.map((s, x) => [x, y, (m[d] || {})[s] || 0]));
        const max = Math.max(...raw(imp).map((x) => x[2]), ...raw(ben).map((x) => x[2]));
        const data = (m) => raw(m).map(([x, y, v]) => heat(x, y, v, max));
        chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, formatter: (p) => `${esc(ds[p.value[1]])} · ${SEV[p.value[0]]}<br><b>${p.value[2]}</b> data gaps (${p.seriesName.toLowerCase()})` },
          title: [{ text: 'Impacts (lack of data)', left: '30%', top: 0, textStyle: { fontSize: 12.5, color: css('--ink-2'), fontWeight: 600 } }, { text: 'Benefits (presence of data)', left: '68%', top: 0, textStyle: { fontSize: 12.5, color: css('--ink-2'), fontWeight: 600 } }],
          grid: [{ left: 150, width: '32%', top: 26, bottom: 24 }, { left: '66%', right: 10, top: 26, bottom: 24 }],
          xAxis: [{ type: 'category', gridIndex: 0, data: SEV, ...axis(), splitLine: { show: false } }, { type: 'category', gridIndex: 1, data: SEV, ...axis(), splitLine: { show: false } }],
          yAxis: [{ type: 'category', gridIndex: 0, data: ds, ...axis(), splitLine: { show: false } }, { type: 'category', gridIndex: 1, data: ds, ...axis({ axisLabel: { show: false } }), splitLine: { show: false } }],
          visualMap: { show: false, min: 0, max, inRange: { color: seqRamp() }, seriesIndex: [0, 1] },
          series: [{ name: 'Impacts', type: 'heatmap', xAxisIndex: 0, yAxisIndex: 0, data: data(imp), label: { show: true, formatter: (p) => p.value[2] || '' }, itemStyle: { borderColor: css('--surface'), borderWidth: 2 } },
            { name: 'Benefits', type: 'heatmap', xAxisIndex: 1, yAxisIndex: 1, data: data(ben), label: { show: true, formatter: (p) => p.value[2] || '' }, itemStyle: { borderColor: css('--surface'), borderWidth: 2 } }] });
      } });
    regCard = card(g, { title: 'Risk register', sehb: '6.4.1.2.2', span: 12, query: 'data-gaps',
      desc: 'Each data gap as a risk statement: what information is missing, its tier, the worst consequence and the drivers, and the stated impact of not having it. Select a risk-matrix cell to filter.',
      table: () => ({ columns: [{ key: 'gap', label: 'ID', type: 'id' }, { key: 't', label: 'Risk (missing information)', value: (r) => title(r.gap) },
        { key: 'tier', label: 'Tier', type: 'num' }, { key: 'w', label: 'Consequence', value: worst },
        { key: 'drv', label: 'Impact drivers', value: (r) => drivers(r.impactDrivers).map((x) => x.join(': ')), render: (r) => drivers(r.impactDrivers).map((x) => `<div style="white-space:nowrap">${esc(x[0])}: <b>${esc(x[1])}</b></div>`).join('') },
        { key: 'impactStatement', label: 'Impact statement', type: 'narrative' },
        { key: 'obj', label: 'Objectives', value: (r) => list(r.enables).concat(list(r.supports)), render: (r) => `<div class="chips">${list(r.enables).map((x) => idChip(x)).join('')}${list(r.supports).map((x) => `<span class="chip link" data-el="${esc(x)}" style="opacity:.7">${esc(x)}</span>`).join('')}</div>` }],
        rows: riskFilter ? dg.filter((r) => r.tier === riskFilter.tier && worst(r) === riskFilter.cons) : dg, pageSize: 15, onRow: (r) => openElement(r.gap), initialSort: ['tier', 1],
        extra: riskFilter ? () => { const b = h(`<button class="chip link">Tier ${riskFilter.tier} · ${esc(riskFilter.cons)} consequence <b>✕</b></button>`); b.addEventListener('click', () => { riskFilter = null; regCard.refresh(); }); return b; } : null }) });
  } });

  // ---------------------------------------------------------------- Decision analysis
  page({ id: 'decisions', group: 'Technical management', title: 'Decision Analysis', sehb: '6.8', icon: 'scale',
    intro: 'Decisions are recorded with the problem, the options and criteria considered, how they were scored, the risks and benefits, and the final decision (SEHB Table 6.8-1). The ADD records Mars definition-task outcomes and a weighted prioritization of technology gaps.',
    render(c) {
    const g = h('<div class="grid"></div>'); c.appendChild(g);
    const dec = R('decisions');
    const FIELDS = [['Problem / issue', (d) => !!title(d.decision)], ['Decision forum', (d) => !!d.review], ['Date', (d) => !!d.decided], ['Options', () => false], ['Criteria & weights', () => false], ['Scoring', () => false], ['Risks / benefits', () => false], ['Final decision', (d) => !!(E[d.decision] || {}).text], ['Dissent', () => false]];
    card(g, { title: 'Decision records against SEHB Table 6.8-1', sehb: '6.8, Table 6.8-1', span: 12, query: 'decisions',
      desc: 'What each architecture decision record contains, compared with the information the Handbook says a decision report should capture.',
      render(box) {
        box.innerHTML = `<div class="table-wrap" style="max-height:none"><table class="data"><thead><tr><th>Decision</th>${FIELDS.map((f) => `<th style="text-align:center">${f[0]}</th>`).join('')}</tr></thead><tbody>
          ${dec.map((d) => `<tr class="clickable" data-el="${esc(d.decision)}"><td><span class="badge">${esc(d.decision)}</span> ${esc(title(d.decision))}</td>${FIELDS.map((f) => `<td style="text-align:center">${f[1](d) ? '<span class="status good"><span class="ico">✓</span></span>' : '<span style="color:var(--muted)">—</span>'}</td>`).join('')}</tr>`).join('')}</tbody></table></div>`;
      } });
    card(g, { title: 'Decision log', sehb: '6.8', span: 7, query: 'decisions',
      desc: 'The outcomes the agency adopted, in the order they were decided.',
      render(box) {
        const sorted = dec.slice().sort((a, b) => String(a.decided || '9999').localeCompare(String(b.decided || '9999')));
        box.innerHTML = `<div class="timeline">${sorted.map((d) => `<div class="tl-row" style="grid-template-columns:70px 1fr;align-items:start"><span class="badge num" style="justify-content:center">${esc(d.decided || 'undated')}</span>
          <div data-el="${esc(d.decision)}" style="cursor:pointer"><div style="font-weight:600">${esc(d.decision)} · ${esc(title(d.decision))}</div><div class="card-desc clamp" style="margin:2px 0 0">${esc((E[d.decision] || {}).text || '')}</div></div></div>`).join('')}</div>`;
      } });
    card(g, { title: 'Technology-gap prioritization as a decision matrix', sehb: '6.8.1.2.4', span: 5, query: 'technology-gaps', height: 250,
      desc: 'Four criteria weighted in descending order produce each gap’s rating and bin. The per-criterion scores are in the technology-gap spreadsheet, which is not in the sources.',
      render(box, height) {
        box.innerHTML = `<div class="table-wrap" style="max-height:none;margin-bottom:12px"><table class="data"><thead><tr><th>Criterion</th><th class="num">Weight rank</th><th>Measures</th><th>Scores</th></tr></thead><tbody>
          ${[['Criticality', 'how much closing the gap enables the architecture'], ['Urgency', 'how soon investment is needed'], ['Breadth', 'applicability across sub-architectures'], ['Depth', 'dependence on future definition tasks']].map((c, i) => `<tr><td>${c[0]}</td><td class="num">${i + 1}</td><td class="narrative" style="min-width:0">${c[1]}</td><td><span style="color:var(--muted)">not published</span></td></tr>`).join('')}</tbody></table></div>`;
        const bins = count(tg, (r) => r.bin);
        chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, trigger: 'axis', axisPointer: { type: 'shadow' } }, grid: { left: 8, right: 16, top: 10, bottom: 8, containLabel: true },
          xAxis: { type: 'category', data: Object.keys(bins).map((b) => `Bin ${b}`), ...axis(), splitLine: { show: false } }, yAxis: { type: 'value', ...axis(), name: 'gaps' },
          series: [{ type: 'bar', data: Object.values(bins), barMaxWidth: 36, itemStyle: { color: css('--s1'), borderRadius: [4, 4, 0, 0] }, label: { show: true, position: 'top', color: css('--ink-2') } }] });
      } });
  } });

  // ---------------------------------------------------------------- Traceability & quality
  page({ id: 'traceability', group: 'Technical management', title: 'Traceability & Quality', sehb: '6.2, 6.5', icon: 'check',
    intro: 'Requirements management requires bidirectional traceability from needs to allocated elements; configuration and data management require the published artifacts to agree. Each check below is a SPARQL query over the model; source discrepancies are recorded in the model itself.',
    render(c) {
    const g = h('<div class="grid"></div>'); c.appendChild(g);
    const sy = D.meta.sysmantic || {};
    card(g, { title: 'Model validation', sehb: '6.6', span: 4, query: [],
      desc: 'The SysML v2 model checked by Sysmantic for syntax, name resolution and the specification’s rules.',
      render(box) {
        const ok = sy.errors === 0 && sy.warnings === 0;
        box.innerHTML = `<div class="chain" style="grid-template-columns:repeat(3,1fr)"><div class="box"><div class="k">Errors</div><div class="v num">${sy.errors ?? '?'}</div></div><div class="box"><div class="k">Warnings</div><div class="v num">${sy.warnings ?? '?'}</div></div><div class="box"><div class="k">Files</div><div class="v num">${sy.files ?? '?'}</div></div></div>
          <div style="margin-top:12px">${statusHtml(ok ? 100 : 0, ok ? 'The model is valid SysML v2' : 'The model has problems')}</div><div class="cmd" style="margin-top:10px">sysmantic check --workspace model</div>`;
      } });
    card(g, { title: 'Bidirectional traceability checks', sehb: '6.2', span: 8, query: checks.map((x) => x.name),
      desc: 'Every check is its own query in <code>queries/checks</code>. Select a row to see its SPARQL.',
      table: () => ({ columns: [{ key: 'title', label: 'Check' }, { key: 'description', label: 'What it verifies', type: 'narrative' }, { key: 'sehb', label: 'SEHB §' }, { key: 'passing', label: 'Passing', type: 'num' }, { key: 'total', label: 'Total', type: 'num' },
        { key: 'st', label: 'Status', value: (r) => fmtPct(r.passing, r.total), render: (r) => statusHtml(fmtPct(r.passing, r.total), fmtPct(r.passing, r.total) + '%') }], rows: checks, search: false, onRow: (r) => showQuery([r.name]) }) });
    const ras = R('requirements-allocation-sheet');
    card(g, { title: 'Allocation coverage by phase', sehb: '4.3, 6.2', span: 5, query: 'requirements-allocation-sheet', height: 300,
      desc: 'Share of the functions needed in each phase that are allocated to at least one element there.',
      render(box, height) {
        const rows = PHASES.map((p) => { const rs = ras.filter((r) => r.phase === p); const a = rs.filter((r) => list(r.elements).length).length; return { p, a, n: rs.length, pct: fmtPct(a, rs.length) }; });
        chart(chartBox(box, height), {
          tooltip: { ...baseOption().tooltip, formatter: (p) => `${p.name}: ${rows[p.dataIndex].a} of ${rows[p.dataIndex].n} functions allocated` },
          grid: { left: 8, right: 16, top: 24, bottom: 8, containLabel: true },
          xAxis: { type: 'category', data: rows.map((r) => PHASE[r.p]), ...axis(), splitLine: { show: false } }, yAxis: { type: 'value', max: 100, ...axis(), axisLabel: { formatter: '{value}%', color: css('--ink-2') } },
          series: [{ type: 'bar', data: rows.map((r) => r.pct), barMaxWidth: 44, itemStyle: { color: css('--s1'), borderRadius: [4, 4, 0, 0] }, label: { show: true, position: 'top', color: css('--ink-2'), formatter: (p) => `${p.value}%  (${rows[p.dataIndex].a}/${rows[p.dataIndex].n})` } }] });
      } });
    const disc = R('discrepancies');
    card(g, { title: 'Source discrepancies', sehb: '5.3, 6.7', span: 7, query: 'discrepancies',
      desc: 'Problems found in the source documents while building the model, recorded as model elements for follow-up and closure.',
      table: () => ({ columns: [{ key: 'id', label: 'ID', type: 'id' }, { key: 'category', label: 'Category' }, { key: 'text', label: 'Discrepancy', type: 'narrative', value: (r) => (E[r.id] || {}).text }], rows: disc, pageSize: 12,
        filters: [{ key: 'cat', type: 'seg', initial: '', options: [['', 'All'], ...[...new Set(disc.map((r) => r.category))].map((c) => [c, c])], test: (r, v) => r.category === v }] }) });
  } });

  // ---------------------------------------------------------------- Trace explorer
  const COL = { ExplorationNeed: 0, ValuePillar: 0, ArchStakeholder: 0, RecurringTenet: 1, ObjectiveGoal: 1, DataGap: 1, TechnologyGap: 1, ExplorationObjective: 2, PhaseObjective: 2, SuccessCriterion: 2, DomainKPP: 2, OperationalDomain: 2,
    UseCase: 3, OperationalScenario: 3, ArchFunction: 4, ScenarioStep: 4, ElementClass: 5, Element: 6, ElementConfiguration: 7, DesignImplementation: 7 };
  const COL_NAME = ['Need & stakeholders', 'Goals & gaps', 'Objectives', 'Use cases', 'Functions', 'Element classes', 'Elements', 'Configurations & designs'];
  const TRACE_REL = new Set(['Refines', 'Satisfies', 'Performs', 'AllocatedTo', 'Enables', 'Supports', 'ConcernOf', 'Measures', 'Motivates', 'StepOf', 'Realizes', 'Addresses', 'Specializes']);
  function neighborhood(focus, depth) {
    const col = (id) => COL[kindOf(id)];
    const nodes = new Map([[focus, 0]]), edges = new Map();
    const nbrs = (id) => [...(OUT[id] || []).map((r) => [r.supplier, r]), ...(IN[id] || []).map((r) => [r.client, r])].filter(([o, r]) => TRACE_REL.has(r.relation) && col(o) != null);
    const walk = (dir) => {
      let frontier = [focus];
      for (let d = 0; d < depth; d++) {
        const next = [];
        frontier.forEach((id) => nbrs(id).forEach(([o, r]) => {
          const ok = dir < 0 ? col(o) < col(id) : col(o) > col(id);
          if (!ok) return;
          const key = [r.client, r.supplier].sort().join('→');
          edges.set(key, { s: r.client, t: r.supplier, rel: r.relation, phases: new Set([...(edges.get(key)?.phases || []), r.phase].filter(Boolean)) });
          if (!nodes.has(o)) { nodes.set(o, d + 1); next.push(o); }
        }));
        frontier = next;
      }
    };
    walk(-1); walk(1);
    nbrs(focus).forEach(([o, r]) => { if (col(o) === col(focus)) { nodes.set(o, 1); edges.set([r.client, r.supplier].sort().join('→'), { s: r.client, t: r.supplier, rel: r.relation, phases: new Set() }); } });
    return { nodes, edges };
  }
  page({ id: 'explore', group: 'Tools', title: 'Trace Explorer', icon: 'share',
    intro: 'Follow any element’s traces up to the need it serves and down to the elements that realize it. Choose an element, set how many steps to follow, and click a node to recenter on it.',
    render(c, arg) {
    const focus = arg && E[arg] ? arg : 'LPS-03 LM';
    const g = h('<div class="grid"></div>'); c.appendChild(g);
    const card1 = h(`<section class="card span-12"><div class="card-head"><div style="min-width:0"><h3 class="card-title">Traces of <span class="chip link" data-el="${esc(focus)}">${esc(focus)}</span> <span style="font-weight:500;color:var(--ink-2);overflow:hidden;text-overflow:ellipsis;white-space:nowrap;max-width:620px;display:inline-block;vertical-align:bottom">${esc(display(focus))}</span></h3>
      <p class="card-desc">Columns follow the SE engine from stakeholder expectations to the product breakdown. Up to 24 nodes are shown per column.</p></div>
      <div class="card-actions"><div class="seg" id="depthSeg">${[1, 2, 3].map((d) => `<button data-d="${d}" class="${d === 2 ? 'on' : ''}">${d} step${d > 1 ? 's' : ''}</button>`).join('')}</div>
      <button class="icon-btn" id="pickBtn">Choose element…</button><button class="icon-btn" title="SPARQL">${ICON.code}SPARQL</button></div></div><div class="card-body"><div class="explorer"><div id="exGraph"></div><div id="exSide"></div></div></div></section>`);
    g.appendChild(card1);
    card1.querySelector('[title="SPARQL"]').addEventListener('click', () => showQuery(['relations', 'specializations', 'elements']));
    card1.querySelector('#pickBtn').addEventListener('click', openPalette);
    const draw = (depth) => {
      const box = card1.querySelector('#exGraph'); box.innerHTML = ''; box.style.position = 'relative';
      charts = charts.filter((ch) => { if (!document.body.contains(ch.getDom()) || box.contains(ch.getDom())) { ch.dispose(); return false; } return true; });
      const { nodes, edges } = neighborhood(focus, depth);
      const cols = {};
      [...nodes.keys()].forEach((id) => { const k = COL[kindOf(id)]; (cols[k] = cols[k] || []).push(id); });
      const hidden = {};
      Object.keys(cols).forEach((k) => { cols[k].sort((a, b) => (a === focus ? -1 : b === focus ? 1 : a.localeCompare(b, undefined, { numeric: true }))); if (cols[k].length > 24) { hidden[k] = cols[k].length - 24; cols[k] = cols[k].slice(0, 24); } });
      const shown = new Set(Object.values(cols).flat());
      const used = Object.keys(cols).map(Number).sort((a, b) => a - b);
      const colors = ['--ink-2', '--neutral', '--s1', '--s3', '--s7', '--s4', '--s2', '--s5'].map(css);
      const W = 1000, H = 600;
      const data = [];
      used.forEach((k, ci) => { const ids = cols[k]; const x = used.length > 1 ? (ci / (used.length - 1)) * W : W / 2;
        ids.forEach((id, i) => data.push({ name: id, x, y: ids.length > 1 ? (i / (ids.length - 1)) * H : H / 2, symbolSize: id === focus ? 22 : 12,
          itemStyle: { color: colors[k], borderColor: id === focus ? css('--ink') : css('--surface'), borderWidth: id === focus ? 3 : 1.5 }, label: { show: true, position: 'right', color: css('--ink'), fontSize: 11, fontWeight: id === focus ? 700 : 400 } })); });
      const L = 30, RGT = 130;
      box.appendChild(h(`<div style="position:relative;height:22px">${used.map((k, ci) => `<div style="position:absolute;top:0;left:calc(${L}px + ${used.length > 1 ? ci / (used.length - 1) : 0.5} * (100% - ${L + RGT}px) - 6px);font:600 11px var(--font);color:var(--muted);white-space:nowrap">${COL_NAME[k]}${hidden[k] ? ` <span style="font-weight:400">(+${hidden[k]})</span>` : ''}</div>`).join('')}</div>`));
      const links = [...edges.values()].filter((e) => shown.has(e.s) && shown.has(e.t)).map((e) => ({ source: e.s, target: e.t, rel: e.rel, phases: [...e.phases], lineStyle: { color: css('--axis'), width: 1, opacity: 0.8, curveness: 0.15 } }));
      const ch = chart(chartBox(box, 620), {
        tooltip: { ...baseOption().tooltip, formatter: (p) => (p.dataType === 'edge' ? `${esc(p.data.source)} <b>${esc((REL_LABEL[p.data.rel] || [p.data.rel])[0])}</b> ${esc(p.data.target)}${p.data.phases.length ? `<br>${p.data.phases.map((x) => PHASE[x]).join(', ')}` : ''}` : `<b>${esc(p.name)}</b> ${esc(title(p.name))}<br><span style="color:${css('--ink-2')}">${esc(kindOf(p.name))}</span>`) },
        series: [{ type: 'graph', layout: 'none', data, links, roam: true, top: 14, bottom: 14, left: L, right: RGT, emphasis: { focus: 'adjacency', lineStyle: { width: 2, color: css('--accent') } }, edgeSymbol: ['none', 'arrow'], edgeSymbolSize: 6 }] });
      ch.on('click', (p) => { if (p.dataType === 'node') location.hash = '#/explore/' + encodeURIComponent(p.name); });
      const side = card1.querySelector('#exSide');
      const e = E[focus] || {};
      side.innerHTML = `<div style="display:grid;gap:12px"><div class="chips"><span class="chip kind">${esc(e.kind)}</span>${e.concept ? `<span class="chip sehb">SEHB ${esc(e.concept)}</span>` : ''}</div>
        <div><div style="font:600 12px var(--mono);color:var(--accent-ink)">${esc(focus)}</div>${e.title && e.title !== focus ? `<div style="font-weight:600;font-size:15px">${esc(e.title)}</div>` : ''}</div>
        ${e.text && e.text !== e.title ? `<div class="card-desc" style="margin:0">${esc(e.text.slice(0, 420))}${e.text.length > 420 ? '…' : ''}</div>` : ''}
        <div class="kv">${used.map((k) => `<div class="k">${COL_NAME[k]}</div><div class="num">${(cols[k] || []).length + (hidden[k] || 0)}</div>`).join('')}</div>
        <button class="icon-btn" data-el="${esc(focus)}">Open details</button></div>`;
    };
    card1.querySelector('#depthSeg').addEventListener('click', (ev) => { const b = ev.target.closest('button'); if (!b) return; card1.querySelectorAll('#depthSeg button').forEach((x) => x.classList.toggle('on', x === b)); draw(+b.dataset.d); });
    draw(2);
  } });

  // ---------------------------------------------------------------- Query library
  page({ id: 'queries', group: 'Tools', title: 'Query Library', icon: 'code',
    intro: 'Every view in this dashboard is the answer to one of these SPARQL queries, kept with the model in <code>model/queries</code> and run by Sysmantic. Run any of them yourself with <code>sysmantic query @queries/&lt;name&gt;.rq</code> from <code>model</code>.',
    render(c) {
    const g = h('<div class="grid"></div>'); c.appendChild(g);
    const all = Object.values(D.queries);
    const groups = [['Analyses', all.filter((q) => !q.check && !['elements', 'attributes', 'relations', 'specializations'].includes(q.name))], ['Traceability checks', all.filter((q) => q.check)], ['Model access', all.filter((q) => ['elements', 'attributes', 'relations', 'specializations'].includes(q.name))]];
    groups.forEach(([name, qs]) => {
      const el = h(`<section class="card span-12"><div class="card-head"><h3 class="card-title">${name} <span class="chip">${qs.length}</span></h3></div><div class="card-body"><div class="qlist"></div></div></section>`);
      qs.sort((a, b) => a.name.localeCompare(b.name)).forEach((q) => {
        const row = h(`<div class="qrow"><div><div class="t">${esc(q.title)}</div><div class="d">${esc(q.description)}</div><div class="f">${q.check ? 'queries/checks/' : 'queries/'}${esc(q.name)}.rq · ${q.rows.length.toLocaleString()} rows</div></div>${q.sehb ? `<span class="chip sehb">SEHB ${esc(q.sehb)}</span>` : '<span></span>'}<button class="icon-btn">${ICON.code}View SPARQL</button></div>`);
        row.querySelector('button').addEventListener('click', () => showQuery([q.name]));
        el.querySelector('.qlist').appendChild(row);
      });
      g.appendChild(el);
    });
  } });

  // ================================================================== shell: nav, router, theme
  const ICONS = {
    grid: '<path d="M3 3h7v7H3zM14 3h7v7h-7zM3 14h7v7H3zM14 14h7v7h-7z"/>', users: '<circle cx="9" cy="8" r="3.5"/><path d="M2.5 20c.8-3.6 3.4-5.5 6.5-5.5s5.7 1.9 6.5 5.5M16 4.5a3.5 3.5 0 0 1 0 7M18 14.8c2 .8 3.2 2.5 3.6 5.2"/>',
    target: '<circle cx="12" cy="12" r="9"/><circle cx="12" cy="12" r="5"/><circle cx="12" cy="12" r="1.5"/>', tree: '<path d="M12 3v5M5 13v-2h14v2M5 13v3M12 8v8M19 13v3"/><rect x="9" y="3" width="6" height="4" rx="1"/><rect x="2" y="16" width="6" height="4" rx="1"/><rect x="9" y="16" width="6" height="4" rx="1"/><rect x="16" y="16" width="6" height="4" rx="1"/>',
    box: '<path d="m12 3 8 4.5v9L12 21l-8-4.5v-9z"/><path d="m4 7.5 8 4.5 8-4.5M12 12v9"/>', gauge: '<path d="M4 18a8 8 0 1 1 16 0"/><path d="m12 18 4-6"/>', alert: '<path d="M12 3 2 20h20z"/><path d="M12 10v4M12 17v.5"/>',
    scale: '<path d="M12 3v18M5 7h14M5 7l-3 7a3 3 0 0 0 6 0zM19 7l-3 7a3 3 0 0 0 6 0z"/>', check: '<path d="M9 12l2 2 4-4"/><circle cx="12" cy="12" r="9"/>', share: '<circle cx="5" cy="12" r="2.5"/><circle cx="19" cy="5" r="2.5"/><circle cx="19" cy="19" r="2.5"/><path d="m7.2 10.8 9.6-4.6M7.2 13.2l9.6 4.6"/>',
    code: '<path d="m8 6-6 6 6 6M16 6l6 6-6 6"/>',
  };
  function buildNav() {
    const groups = [...new Set(PAGES.map((p) => p.group))];
    byId('nav').innerHTML = groups.map((gname) => `<div class="nav-group">${gname ? `<div class="nav-label">${gname}</div>` : ''}${PAGES.filter((p) => p.group === gname).map((p) => `<a href="#/${p.id}" data-page="${p.id}"><svg viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round">${ICONS[p.icon] || ''}</svg>${esc(p.title)}${p.sehb ? `<span class="sec">${esc(p.sehb.split(',')[0])}</span>` : ''}</a>`).join('')}</div>`).join('');
    const sy = D.meta.sysmantic || {};
    const ok = sy.errors === 0 && sy.warnings === 0;
    byId('sidefoot').innerHTML = `<span class="status-pill"><span class="dot" style="background:${ok ? '#0ca30c' : '#d03b3b'}"></span>SysML ${ok ? 'valid' : 'has problems'} · Sysmantic</span>
      <span>${Object.keys(D.queries).length} SPARQL queries · ${esc(D.meta.generated)}</span>
      <div class="theme-toggle" id="themeToggle"><button data-t="">Auto</button><button data-t="light">Light</button><button data-t="dark">Dark</button></div>
      <a href="notebooks/00_Overview.html" style="color:var(--sidebar-muted)">Analysis notebooks →</a>`;
    const markTheme = () => byId('themeToggle').querySelectorAll('button').forEach((b) => b.classList.toggle('on', (document.documentElement.dataset.theme || '') === b.dataset.t));
    markTheme();
    byId('themeToggle').addEventListener('click', (e) => { const b = e.target.closest('button'); if (!b) return;
      if (b.dataset.t) document.documentElement.dataset.theme = b.dataset.t; else delete document.documentElement.dataset.theme;
      try { b.dataset.t ? localStorage.setItem('add-theme', b.dataset.t) : localStorage.removeItem('add-theme'); } catch (err) {}
      markTheme(); route(); });
    matchMedia('(prefers-color-scheme: dark)').addEventListener('change', () => { if (!document.documentElement.dataset.theme) route(); });
  }
  let lastPage = null;
  function route() {
    const m = location.hash.match(/^#\/([^/?]+)(?:\/([^?]*))?/) || [];
    const pid = m[1] || 'overview', arg = m[2] ? decodeURIComponent(m[2]) : null;
    const p = PAGES.find((x) => x.id === pid) || PAGES[0];
    charts.forEach((c) => c.dispose()); charts = [];
    const content = byId('content');
    content.innerHTML = '';
    byId('pageTitle').innerHTML = `${esc(p.title)}${p.sehb ? ` <span class="chip sehb">SEHB ${esc(p.sehb)}</span>` : ''}`;
    byId('crumbs').textContent = p.group === 'Tools' ? 'Tools' : p.group ? `${p.group} processes · NASA SE Handbook` : 'NASA Architecture Definition Document · model dashboard';
    if (p.intro) content.appendChild(h(`<p class="page-intro">${p.intro}</p>`));
    p.render(content, arg);
    document.querySelectorAll('.nav a').forEach((a) => a.classList.toggle('active', a.dataset.page === p.id));
    document.title = `${p.title} · Human Exploration Architecture`;
    if (lastPage !== p.id) window.scrollTo(0, 0);
    lastPage = p.id;
    byId('sidebar').classList.remove('open');
  }
  byId('menuBtn').addEventListener('click', () => byId('sidebar').classList.toggle('open'));
  window.addEventListener('hashchange', route);
  buildNav();
  route();
})();
