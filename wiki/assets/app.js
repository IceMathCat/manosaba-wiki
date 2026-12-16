(function () {
  'use strict';
  var idx = window.WIKI_INDEX || [];
  var nav = window.WIKI_NAV || [];
  var page = window.WIKI_PAGE || '';
  var q = document.getElementById('q');
  var box = document.getElementById('results');
  var menu = document.getElementById('menu');
  var side = document.getElementById('side');
  var base = '';
  var cs = document.currentScript;
  if (cs && cs.src) base = cs.src.replace(/assets\/app\.js.*$/, '');

  function esc(s) {
    return String(s).replace(/[&<>"]/g, function (c) {
      return { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;' }[c];
    });
  }

  /* 侧栏展开状态：记在 localStorage；不可用时退到 window.name（同一标签页内跨页面保留） */
  var SKEY = 'manosaba-wiki-nav';
  var store = null;
  try {
    window.localStorage.setItem(SKEY + '-probe', '1');
    window.localStorage.removeItem(SKEY + '-probe');
    store = window.localStorage;
  } catch (e) { store = null; }
  var state = {};
  try {
    var raw = store ? store.getItem(SKEY)
      : (String(window.name).indexOf(SKEY + '=') === 0 ? String(window.name).slice(SKEY.length + 1) : '');
    if (raw) state = JSON.parse(raw) || {};
  } catch (e) { state = {}; }
  function saveState() {
    var s = JSON.stringify(state);
    try {
      if (store) store.setItem(SKEY, s);
      else window.name = SKEY + '=' + s;
    } catch (e) {}
  }

  /* 侧栏目录：数据来自 assets/nav.js */
  var single = page === '';
  var prefix = '';
  for (var d = 0; d < (page.match(/\//g) || []).length; d++) prefix += '../';

  function href(id) {
    return single ? '#p-' + id.replace(/\//g, '-') : prefix + id + '.html';
  }

  function contains(nodes, cur) {
    for (var i = 0; i < nodes.length; i++) {
      if (nodes[i].p === cur || contains(nodes[i].c || [], cur)) return true;
    }
    return false;
  }

  function renderNav(nodes, cur, out) {
    nodes.forEach(function (n) {
      var active = !!n.p && n.p === cur;
      if (n.c && n.c.length) {
        var key = n.p || n.l;
        var open = Object.prototype.hasOwnProperty.call(state, key) ? !!state[key] : (active || contains(n.c, cur));
        var label = n.p ? '<a href="' + href(n.p) + '">' + esc(n.l) + '</a>' : esc(n.l);
        var tag = n.d ? '<span class="aud aud-dev">开发者向</span>' : '';
        out.push('<details data-k="' + esc(key) + '"' + (open ? ' open' : '') + '><summary' + (active ? ' class="active"' : '') + '>' + label + tag + '</summary><ul>');
        renderNav(n.c, cur, out);
        out.push('</ul></details>');
      } else if (n.p) {
        out.push('<li' + (active ? ' class="active"' : '') + '><a href="' + href(n.p) + '">' + esc(n.l) + '</a></li>');
      } else {
        out.push('<li class="sec">' + esc(n.l) + '</li>');
      }
    });
  }

  if (side) {
    var navOut = [];
    renderNav(nav, page, navOut);
    side.innerHTML = '<ul>' + navOut.join('') + '</ul>';
    var groups = side.querySelectorAll('details');
    for (var g = 0; g < groups.length; g++) {
      (function (el) {
        el.addEventListener('toggle', function () {
          state[el.getAttribute('data-k')] = el.open;
          saveState();
        });
      })(groups[g]);
    }
  }
  if (menu && side) {
    menu.addEventListener('click', function () { side.classList.toggle('open'); });
  }

  /* 可筛选表格：<div class="ftable" data-filter="列名,列名">
     同一栏可多选：命中该栏任一选中值即可（OR）；不同栏之间同时满足（AND）。
     多值单元格用顿号、逗号或分号分隔（例如 获取方式：物资点、任务奖励）。
     data-search 的文本查询同样支持 OR：用 | 或独立的 OR 连接多个候选条件。 */
  var RARITY_ORDER = ['灰', '白', '绿', '蓝', '紫', '橙', '红'];
  var FACET_SPLIT = /[、,，;；|｜]/;
  function facetTokens(v) {
    var parts = String(v).split(FACET_SPLIT), out = [];
    for (var i = 0; i < parts.length; i++) {
      var t = parts[i].trim();
      if (t && out.indexOf(t) < 0) out.push(t);
    }
    return out;
  }
  function splitQuery(q) {
    var parts = String(q).split(/\||｜|\bOR\b/i), out = [];
    for (var i = 0; i < parts.length; i++) {
      var t = parts[i].trim();
      if (t) out.push(t.toLowerCase());
    }
    return out;
  }
  function searchHit(row, cols, phrase) {
    for (var i = 0; i < cols.length; i++) {
      var cell = row.cells[cols[i]];
      if (cell && cell.textContent.toLowerCase().indexOf(phrase) >= 0) return true;
    }
    return false;
  }
  var ftables = document.querySelectorAll('.ftable');
  for (var f = 0; f < ftables.length; f++) (function (wrap) {
    var table = wrap.querySelector('table');
    if (!table) return;
    var heads = table.querySelectorAll('thead th');
    var rows = table.querySelectorAll('tbody tr');
    var names = (wrap.getAttribute('data-filter') || '').split(',');
    var searchCols = (wrap.getAttribute('data-search') || '').split(',').filter(function (x) {
      return x !== '';
    }).map(Number).filter(function (c) {
      return c >= 0 && c < heads.length;
    });
    var searchNames = searchCols.map(function (c) { return heads[c].textContent.trim(); });
    var ctl = document.createElement('div');
    ctl.className = 'fctl';
    var facets = [];
    var search = null;
    if (searchCols.length) {
      var slabel = document.createElement('label');
      slabel.appendChild(document.createTextNode('搜索 '));
      search = document.createElement('input');
      search.type = 'search';
      search.placeholder = '搜索' + searchNames.map(function (name) {
        return name === '效果摘要' ? '摘要' : name;
      }).join('、');
      search.title = '可搜索：' + searchNames.join('、') + '。空格或用 |、OR 连接的多个候选条件表示「任一命中即可」。';
      search.className = 'fsearch';
      slabel.appendChild(search);
      ctl.appendChild(slabel);
    }
    names.forEach(function (name) {
      name = name.trim();
      var col = -1;
      for (var c = 0; c < heads.length; c++) {
        if (heads[c].textContent.trim() === name) { col = c; break; }
      }
      if (col < 0) return;
      var counts = {}, vals = [];
      for (var r = 0; r < rows.length; r++) {
        var cell = rows[r].cells[col];
        var tokens = facetTokens(cell ? cell.textContent : '');
        for (var ti = 0; ti < tokens.length; ti++) {
          var token = tokens[ti];
          if (!Object.prototype.hasOwnProperty.call(counts, token)) { counts[token] = 0; vals.push(token); }
          counts[token]++;
        }
      }
      vals.sort(function (a, b) {
        var ia = RARITY_ORDER.indexOf(a), ib = RARITY_ORDER.indexOf(b);
        if (ia >= 0 || ib >= 0) return (ia < 0 ? 99 : ia) - (ib < 0 ? 99 : ib);
        return a.localeCompare(b, 'zh-Hans-CN', { numeric: true });
      });
      var group = document.createElement('div');
      group.className = 'fgroup';
      group.setAttribute('role', 'group');
      group.setAttribute('aria-label', name + '：可多选，选中任一值命中即可');
      var glabel = document.createElement('span');
      glabel.className = 'flabel';
      glabel.textContent = name;
      group.appendChild(glabel);
      vals.forEach(function (v) {
        var chip = document.createElement('button');
        chip.type = 'button';
        chip.className = 'fchip';
        chip.setAttribute('aria-pressed', 'false');
        chip.setAttribute('data-value', v);
        chip.title = name + '：' + v + '（' + counts[v] + ' 条；同栏选中多个时按或匹配）';
        chip.appendChild(document.createTextNode(v));
        var num = document.createElement('span');
        num.className = 'fnum';
        num.textContent = String(counts[v]);
        chip.appendChild(num);
        group.appendChild(chip);
      });
      group.addEventListener('click', function (e) {
        var t = e.target;
        while (t && t !== group && !(t.classList && t.classList.contains('fchip'))) t = t.parentNode;
        if (!t || t === group) return;
        var on = t.classList.toggle('on');
        t.setAttribute('aria-pressed', on ? 'true' : 'false');
        apply();
      });
      ctl.appendChild(group);
      facets.push({ col: col, el: group });
    });
    if (!facets.length && !search) return;
    var reset = document.createElement('button');
    reset.type = 'button';
    reset.textContent = '重置';
    var count = document.createElement('span');
    count.className = 'fcnt';
    ctl.appendChild(reset);
    ctl.appendChild(count);
    var hint = document.createElement('span');
    hint.className = 'fhint';
    hint.textContent = '同一栏可多选，命中任一即可（或）；不同栏需同时满足（且）';
    ctl.appendChild(hint);
    wrap.insertBefore(ctl, table);
    function apply() {
      var shown = 0;
      var alternatives = search ? splitQuery(search.value) : [];
      for (var r = 0; r < rows.length; r++) {
        var row = rows[r];
        var ok = true;
        if (alternatives.length) {
          var altHit = false;
          for (var ai = 0; ai < alternatives.length; ai++) {
            if (searchHit(row, searchCols, alternatives[ai])) { altHit = true; break; }
          }
          if (!altHit) ok = false;
        }
        if (ok) {
          for (var k = 0; k < facets.length; k++) {
            var onChips = facets[k].el.querySelectorAll('.fchip.on');
            if (!onChips.length) continue;
            var cell = row.cells[facets[k].col];
            var tokens = facetTokens(cell ? cell.textContent : '');
            var any = false;
            for (var ci = 0; ci < tokens.length; ci++) {
              for (var ui = 0; ui < onChips.length; ui++) {
                if (tokens[ci] === onChips[ui].getAttribute('data-value')) { any = true; break; }
              }
              if (any) break;
            }
            if (!any) { ok = false; break; }
          }
        }
        row.className = ok ? '' : 'off';
        if (ok) shown++;
      }
      count.textContent = '显示 ' + shown + ' / ' + rows.length + ' 项';
    }
    if (search) search.addEventListener('input', apply);
    reset.addEventListener('click', function () {
      for (var k = 0; k < facets.length; k++) {
        var onChips = facets[k].el.querySelectorAll('.fchip.on');
        for (var i = 0; i < onChips.length; i++) {
          onChips[i].classList.remove('on');
          onChips[i].setAttribute('aria-pressed', 'false');
        }
      }
      if (search) search.value = '';
      apply();
    });
    apply();
  })(ftables[f]);

  /* 合成表：数据写在页面的 #recipes-data 里，这里按数据画出九宫格。 */
  var rdata = document.getElementById('recipes-data');
  var rbox = document.getElementById('recipes');
  if (rdata && rbox) {
    var data = {};
    try { data = JSON.parse(rdata.textContent); } catch (e) { data = {}; }
    var icons = data.icons || {}, links = data.links || {}, types = data.types || {};
    var recipes = data.recipes || [];

    function itemHtml(name) {
      var src = icons[name];
      var inner = src ? '<img src="' + esc(src) + '" alt="' + esc(name) + '">' : '<span class="ci-missing"></span>';
      if (links[name]) return '<a class="ci" href="' + esc(links[name]) + '" title="' + esc(name) + '">' + inner + '</a>';
      return '<span class="ci" title="' + esc(name) + '">' + inner + '</span>';
    }
    function nameHtml(name) {
      return links[name] ? '<a href="' + esc(links[name]) + '">' + esc(name) + '</a>' : esc(name);
    }
    function namesOf(it) {
      return it.filter(function (x) { return typeof x === 'string'; });
    }
    /* 一格材料：names 的第一项是默认显示，其余是可替换项。 */
    function bgStyle() {
      return ' style="background-image:url(' + esc(data.gui || '') + ')"';
    }
    function slotHtml(names) {
      if (!names || !names.length) return '<span class="slot"' + bgStyle() + '></span>';
      var alt = names.length > 1;
      return '<span class="slot' + (alt ? ' alt' : '') + '"' + bgStyle() + (alt ? ' data-names="' + esc(JSON.stringify(names)) + '"' : '') + '>' + itemHtml(names[0]) + '</span>';
    }
    function matsHtml(list) {
      return list.map(function (m) {
        var s = nameHtml(m.names[0]) + (m.count > 1 ? ' ×' + m.count : '');
        if (m.names.length > 1) s += '（可换成 ' + m.names.slice(1).map(nameHtml).join('、') + '）';
        return s;
      }).join('、');
    }

    var out = '';
    recipes.forEach(function (r) {
      var type = r.type || 'shapeless';
      var list = [];
      var cells = [null, null, null, null, null, null, null, null, null];
      if (type === 'shaped') {
        (r.grid || []).forEach(function (row, ri) {
          row.forEach(function (cell, ci) {
            if (cell && cell.length) { cells[ri * 3 + ci] = cell; list.push({ names: cell, count: 1 }); }
          });
        });
      } else if (type === 'campfire') {
        (r.items || []).forEach(function (it) { list.push({ names: namesOf(it), count: 1 }); });
      } else {
        var flat = [];
        (r.items || []).forEach(function (it) {
          var names = namesOf(it), cnt = typeof it[1] === 'number' ? it[1] : 1;
          list.push({ names: names, count: cnt });
          for (var k = 0; k < cnt; k++) flat.push(names);
        });
        /* 无序配方不超过 4 个材料时排在左下 2×2，与 MC wiki 的写法一致。 */
        var order = flat.length <= 4 ? [4, 5, 7, 8] : [0, 1, 2, 3, 4, 5, 6, 7, 8];
        flat.forEach(function (names, i) { if (i < order.length) cells[order[i]] = names; });
      }
      out += '<figure class="recipe"><div class="craft' + (type === 'campfire' ? ' craft-campfire' : '') + '" role="img" aria-label="' + esc(r.result) + '的合成摆放">';
      if (type === 'campfire') {
        out += slotHtml((r.items || [])[0] ? namesOf(r.items[0]) : null);
        if (icons['营火']) out += '<img class="campfire" src="' + esc(icons['营火']) + '" alt="营火">';
      } else {
        out += '<div class="craft-grid">';
        cells.forEach(function (names) { out += slotHtml(names); });
        out += '</div>';
      }
      out += '<span class="craft-arrow"' + bgStyle() + '></span>';
      out += '<span class="slot slot-out"' + bgStyle() + '>' + itemHtml(r.result) + '</span></div>';
      var cap = '';
      if (r.rarity) cap += '<span class="rar rar-' + esc(r.rarity) + '">' + esc(r.rarity) + '</span>';
      var nameClass = r.rarity ? ' class="quality-name rar-' + esc(r.rarity) + '"' : '';
      cap += '<strong' + nameClass + '>' + nameHtml(r.result) + '</strong>';
      cap += '<span class="ctype">' + esc(types[type] || '') + '</span>';
      cap += '<br>材料：' + matsHtml(list);
      if (r.note) cap += '<br>' + esc(r.note);
      out += '<figcaption>' + cap + '</figcaption></figure>';
    });
    rbox.innerHTML = out;

    /* 可替换的材料：格子里按时间轮流显示各个替代项；鼠标停在配方上或页面不可见时暂停。 */
    var calm = window.matchMedia && window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    var altSlots = rbox.querySelectorAll('.slot.alt');
    if (!calm) {
      for (var s = 0; s < altSlots.length; s++) (function (el, idx) {
        var names = JSON.parse(el.getAttribute('data-names'));
        var i = 0;
        setTimeout(function loop() {
          var fig = el.closest('.recipe');
          if (!fig.matches(':hover') && document.visibilityState !== 'hidden') {
            i = (i + 1) % names.length;
            el.innerHTML = itemHtml(names[i]);
          }
          setTimeout(loop, 2600);
        }, 1400 + (idx % 4) * 650);
      })(altSlots[s], s);
    }
  }

  if (!q || !box) return;

  function mark(s, terms) {
    var out = esc(s);
    terms.forEach(function (t) {
      if (!t) return;
      var re = new RegExp(t.replace(/[.*+?^${}()|[\]\\]/g, '\\$&'), 'gi');
      out = out.replace(re, function (m) { return '<mark>' + m + '</mark>'; });
    });
    return out;
  }

  function run() {
    var term = q.value.trim().toLowerCase();
    if (!term) { box.hidden = true; box.innerHTML = ''; return; }
    var terms = term.split(/\s+/);
    var res = [];
    for (var i = 0; i < idx.length; i++) {
      var p = idx[i];
      var t = p.t.toLowerCase();
      var h = p.h.join(' ').toLowerCase();
      var x = p.x.toLowerCase();
      var score = 0, pos = -1, ok = true;
      for (var k = 0; k < terms.length; k++) {
        var w = terms[k], found = false;
        if (t.indexOf(w) >= 0) { score += 100; found = true; }
        if (h.indexOf(w) >= 0) { score += 50; found = true; }
        var pz = x.indexOf(w);
        if (pz >= 0) { score += 10; found = true; if (pos < 0 || pz < pos) pos = pz; }
        if (!found) { ok = false; break; }
      }
      if (ok) res.push({ p: p, score: score, pos: pos });
    }
    res.sort(function (a, b) { return b.score - a.score; });
    if (!res.length) {
      box.innerHTML = '<div class="none">无结果</div>';
      box.hidden = false;
      return;
    }
    var html = '';
    res.slice(0, 12).forEach(function (r) {
      var x = r.p.x, s;
      if (r.pos >= 0) {
        var a = Math.max(0, r.pos - 30), b = Math.min(x.length, r.pos + 60);
        s = (a > 0 ? '…' : '') + x.slice(a, b) + (b < x.length ? '…' : '');
      } else {
        s = x.slice(0, 80) + (x.length > 80 ? '…' : '');
      }
      var u = r.p.u.charAt(0) === '#' ? r.p.u : base + r.p.u;
      html += '<a href="' + esc(u) + '"><b>' + mark(r.p.t, terms) + '</b><span>' + mark(s, terms) + '</span></a>';
    });
    html += '<div class="note">大表格页只索引开头部分</div>';
    box.innerHTML = html;
    box.hidden = false;
  }

  var timer = null;
  q.addEventListener('input', function () {
    clearTimeout(timer);
    timer = setTimeout(run, 120);
  });
  q.addEventListener('keydown', function (e) {
    if (e.key === 'Escape') { box.hidden = true; q.blur(); }
    if (e.key === 'Enter') {
      var a = box.querySelector('a');
      if (a && !box.hidden) location.href = a.href;
      e.preventDefault();
    }
  });
  document.addEventListener('click', function (e) {
    if (!box.contains(e.target) && e.target !== q) box.hidden = true;
  });
})();
