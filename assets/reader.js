const $ = id => document.getElementById(id);
const mainEl = document.querySelector("main");
let allManuals = [], curJob = "", curM = "", curT = "", curToc = [], curMode = "all", imgMap = {}, loadSeq = 0;
function el(tag, cls, text) {
  const e = document.createElement(tag);
  if (cls) e.className = cls;
  if (text != null) e.textContent = text;
  return e;
}
function setMode(mode) {
  curMode = mode;
  document.querySelectorAll(".tab").forEach(t => t.classList.toggle("active", t.dataset.mode === mode));
  render();
}
// Saved and recent procedures live in this browser only.
function readList(key) { try { return JSON.parse(localStorage.getItem(key)) || []; } catch { return []; } }
const isEntry = (x, m, t) => x.m === m && x.t === t;
function remember(topic) {
  const rest = readList("swift_recent").filter(x => !isEntry(x, curM, topic.id));
  localStorage.setItem("swift_recent", JSON.stringify([{ m: curM, t: topic.id, title: topic.title }, ...rest].slice(0, 6)));
}
function toggleSaved() {
  const id = pageId(curT), topic = findTopic(id), list = readList("swift_saved"), rest = list.filter(x => !isEntry(x, curM, id));
  if (!topic) return;
  if (rest.length === list.length) rest.unshift({ m: curM, t: id, title: topic.title });
  localStorage.setItem("swift_saved", JSON.stringify(rest));
  showSaved();
  if (curMode === "saved") render();
}
function showSaved() {
  const on = readList("swift_saved").some(x => isEntry(x, curM, pageId(curT)));
  $("saveBtn").setAttribute("aria-pressed", on);
  $("saveBtn").querySelector(".lbl").textContent = t(on ? "Saved" : "Save");
}
function openEntry(x) {
  if (x.m === curM) return loadT(x.t);
  const m = allManuals.find(a => a.id === x.m);
  if (!m) return;
  $("langSel").value = m.lang;
  updateModels(m.lang, m.id, x.t, "push");
}
function entryButton(x) {
  const b = el("button", "tbtn flat", x.title), m = allManuals.find(a => a.id === x.m);
  if (m) b.append(el("small", "", `${m.name}, ${m.langName}`));
  b.onclick = () => openEntry(x);
  return b;
}
function toggleNav(open) {
  document.body.classList.toggle("nav-open", open);
  $("menuBtn").setAttribute("aria-expanded", open);
}
async function init() {
  allManuals = await (await fetch("manuals.json")).json();
  try { imgMap = await (await fetch("assets/img-map.json")).json(); } catch(e) {}
  const params = new URLSearchParams(location.search);
  curJob = params.get("job") || "";
  const startId = (params.get("m") || "").toLowerCase();
  const startManual = allManuals.find(x => x.id === startId);
  const lSel = document.getElementById("langSel");
  const langs = [...new Map(allManuals.map(m => [m.lang, m.langName])).entries()];
  langs.forEach(([code, name]) => lSel.add(new Option(name, code)));
  lSel.value = startManual ? startManual.lang : (langs.some(([c]) => c === "en") ? "en" : langs.at(0).at(0));
  lSel.onchange = () => {
    const same = allManuals.filter(x => x.id.slice(3) === curM.slice(3));
    const other = same.find(x => x.lang === lSel.value) || same.find(x => x.lang === "en");
    updateModels(lSel.value, other ? other.id : null, curT, "push");
  };
  // ?q= comes from the search box on the home page.
  $("qBox").value = params.get("q") || "";
  updateModels(lSel.value, startManual ? startManual.id : null, params.get("t"), "replace");
  if ($("qBox").value) toggleNav(true);
}
function updateModels(lang, preferredId, topic, nav) {
  const mSel = document.getElementById("mSel");
  mSel.innerHTML = "";
  const list = ["ap70a", "ap70b", "bp70a", "cp70a"].map(code => {
    const nat = allManuals.find(m => m.lang === lang && m.id.slice(3).toLowerCase() === code);
    const fb = allManuals.find(m => m.lang === "en" && m.id.slice(3).toLowerCase() === code);
    return nat ? { m: nat, suffix: "" } : (fb ? { m: fb, suffix: " [EN]" } : null);
  }).filter(Boolean);
  list.forEach(({ m, suffix }) => mSel.add(new Option(m.name + suffix, m.id)));
  mSel.onchange = () => loadM(mSel.value, curT, "push");
  if (preferredId && list.some(x => x.m.id === preferredId)) mSel.value = preferredId;
  if (list.length) loadM(mSel.value, topic, nav);
}
const MODEL_CODES = { ap70a: "AZG412", ap70b: "AZG414", bp70a: "AZG416", cp70a: "AZH412" };
// Topic ids are the manual id (8 chars) + 7 chars, optionally followed by a
// 3-digit sub-section or "#anchor". Only the first 15 chars name a page.
const pageId = tid => tid.split("#")[0].slice(0, 15);
const findTopic = id => curToc.flatMap(sec => sec.topics).find(t => t.id === id);
// nav: "push" adds a history entry, "replace" rewrites the current one, "none" leaves it alone.
function setUrl(nav) {
  if (nav === "none") return;
  const url = `?m=${curM}` + (curT ? `&t=${encodeURIComponent(curT)}` : curJob ? `&job=${curJob}` : "");
  if (nav === "push") {
    history.replaceState({ y: mainEl.scrollTop }, "");
    history.pushState(null, "", url);
  } else history.replaceState(null, "", url);
}
async function loadM(id, topic, nav) {
  const seq = ++loadSeq;
  const toc = await (await fetch(`manuals/${id}/toc.json`)).json();
  if (seq !== loadSeq) return;
  const prevM = curM, prevTitle = topic && findTopic(pageId(topic))?.title;
  curM = id;
  curToc = toc;
  document.getElementById("partsBadge").textContent = MODEL_CODES[id.slice(3).toLowerCase()] || "AZG412";
  document.getElementById("btn3d").href = `torque-3d.html?m=${id}`;
  render();
  // Keep the same procedure open when switching edition. Translations share their numbering, but
  // other engines reuse the same number for different procedures, so there the title must match too.
  let tid = topic || "";
  if (tid && !/^Foreword/i.test(tid)) tid = id.toUpperCase() + tid.slice(8);
  const match = tid && findTopic(pageId(tid));
  const sameModel = !prevM || tid === topic || prevM.slice(3) === id.slice(3);
  if (match && (sameModel || match.title === prevTitle)) return loadT(tid, nav);
  curT = "";
  const job = JOBS.find(x => x.id === curJob);
  if (job) return showJob(job, nav);
  curJob = "";
  setUrl(nav);
  showStart();
}
function render() {
  const sb = $("sb"), s = $("qBox").value.trim().toLowerCase();
  sb.replaceChildren();
  if (curMode === "saved") {
    const list = readList("swift_saved").filter(x => !s || x.title.toLowerCase().includes(s));
    if (list.length) sb.append(...list.map(entryButton));
    else sb.append(el("p", "empty", t(s ? "No saved procedure matches your search." : "Nothing saved yet. Open a procedure and press Save to find it here.")));
    return;
  }
  curToc.forEach(sec => {
    const items = sec.topics.filter(t => {
      if (curMode === "dtc" && !t.isDtc) return false;
      if (curMode === "sym" && !t.isSym) return false;
      return !s || t.title.toLowerCase().includes(s) || (t.dtc && t.dtc.toLowerCase().includes(s));
    });
    if (!items.length) return;
    const d = el("details"), sum = el("summary"), { code, name } = sectionParts(sec);
    d.dataset.code = code.toUpperCase();
    d.open = !!s || items.some(t => t.id === pageId(curT));
    sum.append(el("span", "code", code), el("span", "", name), el("span", "count", items.length));
    d.append(sum);
    items.forEach(t => d.append(topicButton(t)));
    sb.append(d);
  });
  if (s && curMode === "all") return moreResults(s);
  if (!sb.children.length) sb.append(el("p", "empty", t(s ? "Nothing found. Try a part name or a trouble code such as P0300." : "This manual has no entries here.")));
}
function topicButton(topic) {
  const b = el("button", "tbtn" + (topic.id === pageId(curT) ? " active" : ""), topic.title);
  b.dataset.id = topic.id;
  b.onclick = () => loadT(topic.id);
  return b;
}
// Below the matching titles: pages for everyday words, then pages that only mention the words.
let searchTimer = 0, searchSeq = 0;
function moreResults(query) {
  const sb = $("sb"), manual = curM, seq = ++searchSeq, status = el("p", "empty", t("Searching the text..."));
  const current = () => seq === searchSeq && manual === curM && status.isConnected;
  const inTitles = new Set([...sb.querySelectorAll(".tbtn")].map(b => b.dataset.id));
  const group = title => { const g = el("section", "hits"); g.append(el("h2", "", t(title))); return g; };
  sb.append(status);
  clearTimeout(searchTimer);
  searchTimer = setTimeout(async () => {
    const pages = (await everydayPages(manual, query).catch(() => [])).map(findTopic).filter(x => x && !inTitles.has(x.id));
    if (!current()) return;
    if (pages.length) {
      const g = group("Suggested");
      pages.forEach(x => { inTitles.add(x.id); g.append(topicButton(x)); });
      sb.prepend(g);
    }
    const { hits, more } = await searchText(manual, query, inTitles).catch(() => ({ hits: [] }));
    if (!current()) return;
    const shown = hits.map(h => ({ ...h, topic: findTopic(h.id) })).filter(h => h.topic);
    if (shown.length) {
      const g = group("Found in the text");
      shown.forEach(h => {
        const b = topicButton(h.topic);
        b.append(el("small", "", h.snippet));
        b.onclick = () => loadT(h.id).then(() => markWords(query));
        g.append(b);
      });
      if (more) g.append(el("p", "empty", t("Showing the first {n}. Add a word to narrow it down.", { n: hits.length })));
      status.replaceWith(g);
    } else if (sb.children.length > 1) status.remove();
    else status.textContent = t("Nothing found. Try a part name or a trouble code such as P0300.");
  }, 250);
}
// Marks the searched words in the open page, without touching its markup.
function markWords(query) {
  if (!window.Highlight) return;
  const ranges = [], words = plain(query).split(/\s+/).filter(w => w.length > 1), walk = document.createTreeWalker($("content"), NodeFilter.SHOW_TEXT);
  while (walk.nextNode()) {
    const low = flat(walk.currentNode.data);
    words.forEach(w => {
      for (let i = low.indexOf(w); i >= 0; i = low.indexOf(w, i + w.length)) {
        const r = new Range();
        r.setStart(walk.currentNode, i);
        r.setEnd(walk.currentNode, i + w.length);
        ranges.push(r);
      }
    });
  }
  CSS.highlights.set("found", new Highlight(...ranges));
  ranges[0]?.startContainer.parentElement.scrollIntoView({ block: "center" });
}
// One page per common job: quantities, torques and tools read from the manual's own procedures.
async function showJob(job, nav = "push") {
  const seq = ++loadSeq, manual = curM, box = el("div", "start job");
  curT = "";
  curJob = job.id;
  setUrl(nav);
  toggleNav(false);
  $("pageHead").hidden = $("pager").hidden = true;
  $("content").replaceChildren(el("p", "", t("Loading...")));
  document.title = `${t(job.name)} - Suzuki Swift`;
  const ids = await jobPages(manual, job).catch(() => []), pages = await Promise.all(ids.map(id => getPage(manual, id).catch(() => "")));
  if (seq !== loadSeq) return;
  const topics = ids.map(findTopic).filter(Boolean), quantities = [], torques = new Map(), tools = new Map();
  const clean = s => s.replace(/[\s\u00a0]+/g, " ").replace(/ ([:,)])/g, "$1").replace(/\( /g, "(").trim();
  pages.forEach((html, i) => {
    const doc = new DOMParser().parseFromString(html, "text/html");
    doc.querySelectorAll(".spec-sdm").forEach(x => {
      const title = clean(x.querySelector(".sdm-title")?.textContent || ""), rows = [...x.querySelectorAll(".sdm1")].map(r => clean(r.textContent)).filter(Boolean);
      if (rows.length && !quantities.some(q => q.title === title && q.rows.join() === rows.join())) quantities.push({ title, rows });
    });
    doc.querySelectorAll(".torque").forEach(x => {
      x.querySelector(".title")?.remove();
      let text = "";
      const add = () => {
        const m = clean(text).match(/^(.+?)\s*(?:\(\s*\w+\s*\))?\s*:\s*(.*\d.*)$/);
        if (m && !torques.has(m[1] + m[2])) torques.set(m[1] + m[2], { part: m[1], value: m[2], page: ids[i] });
        text = "";
      };
      [...x.childNodes].forEach(function read(n) {
        if (n.nodeName === "A" && /^T\w+$/.test(n.getAttribute("name") || "")) add();
        if (n.nodeType === 3) text += n.data; else n.childNodes.forEach(read);
      });
      add();
    });
    doc.querySelectorAll(".toollink").forEach(a => { const num = a.getAttribute("href").match(/'([^']+)'/)?.[1]; if (num) tools.set(num, clean(a.textContent)); });
  });
  box.append(el("h1", "", t(job.name)), el("p", "", t(topics.length ? "Everything for this job, collected from the manual. Read the full procedure before you start." : "This manual has no procedure for this job.")));
  const list = el("div", "chapters");
  topics.forEach(x => { const b = el("button", "", x.title); b.onclick = () => loadT(x.id); list.append(b); });
  if (topics.length) box.append(el("h2", "", t("Procedures")), list);
  if (torques.size) {
    const table = el("div", "torque-list");
    torques.forEach(({ part, value, page }) => {
      const row = el("button"), special = part.endsWith("*"), m = value.match(/^([\d.,]+ ?N·m)\s*(\(.*\))?$/);
      row.append(el("span", "", part.replace(/\*$/, "")), el("b", "", m ? m[1] : value));
      if (m?.[2]) row.append(el("small", "", m[2].slice(1, -1)));
      if (special) row.append(el("em", "", t("Special procedure: follow the steps in the manual.")));
      row.onclick = () => loadT(page);
      table.append(row);
    });
    box.append(el("h2", "", t("Tightening torques")), table);
  }
  if (quantities.length) {
    box.append(el("h2", "", t("Quantities")));
    quantities.forEach(q => { const d = el("div", "quantity"); d.append(el("strong", "", q.title), ...q.rows.map(r => el("span", "", r))); box.append(d); });
  }
  if (tools.size) {
    const row = el("div", "outline");
    tools.forEach((label, num) => { const b = el("button", "", label); b.onclick = () => showTool(num); row.append(b); });
    box.append(el("h2", "", t("Special tools")), row);
  }
  $("content").replaceChildren(box);
  mainEl.scrollTop = 0;
}
// A manual saved for offline use has no single pages, so fall back to its bundle.
async function getPage(manual, id) {
  try {
    const res = await fetch(`manuals/${manual}/pages/${id}.html`);
    if (res.ok) return await res.text();
    if (res.status === 404) return null;
  } catch {}
  return (await loadBundle(manual))[id] ?? null;
}
function sectionParts(sec) {
  const i = sec.title.indexOf(" - ");
  return i < 0 ? { code: "", name: sec.title } : { code: sec.title.slice(0, i), name: sec.title.slice(i + 3) };
}
function openSection(code) {
  $("qBox").value = "";
  setMode("all");
  const d = [...document.querySelectorAll("#sb details")].find(x => x.dataset.code === code.toUpperCase());
  if (!d) return null;
  d.open = true;
  d.scrollIntoView({ block: "start" });
  toggleNav(true);
  return d;
}
function showStart() {
  const m = allManuals.find(x => x.id === curM), box = el("div", "start");
  box.append(el("h1", "", "Swift " + m.name), el("p", "", t("{n} procedures. Choose a chapter or search by part name or trouble code.", { n: m.count })));
  const jobs = el("div", "chapters jobs");
  JOBS.forEach(j => { const b = el("button", "", t(j.name)); b.onclick = () => showJob(j); jobs.append(b); });
  box.append(el("h2", "", t("Common jobs")), jobs);
  const recent = readList("swift_recent");
  if (recent.length) {
    const grid = el("div", "chapters");
    recent.forEach(x => {
      const b = el("button"), t = el("span", "", x.title), from = allManuals.find(a => a.id === x.m);
      if (from) t.append(el("small", "", `${from.name}, ${from.langName}`));
      b.append(t);
      b.onclick = () => openEntry(x);
      grid.append(b);
    });
    box.append(el("h2", "", t("Recently opened")), grid);
  }
  const grid = el("div", "chapters");
  curToc.forEach(sec => {
    const { code, name } = sectionParts(sec), b = el("button");
    b.append(el("b", "", code), el("span", "", name));
    b.onclick = () => openSection(code);
    grid.append(b);
  });
  box.append(el("h2", "", t("Chapters")), grid);
  $("content").replaceChildren(box);
  $("pageHead").hidden = $("pager").hidden = true;
  document.title = `${m.name} - Suzuki Swift Service Manual`;
  mainEl.scrollTop = 0;
}
function showChrome(topic) {
  $("pageHead").hidden = $("pager").hidden = !topic;
  if (!topic) return;
  const sec = curToc.find(x => x.topics.includes(topic)), b = el("button", "", sec.title);
  b.onclick = () => openSection(sectionParts(sec).code);
  $("crumb").replaceChildren(b);
  showSaved();
  const all = curToc.flatMap(x => x.topics), i = all.indexOf(topic);
  $("pager").replaceChildren(...[["prev", "Previous", all[i - 1]], ["next", "Next", all[i + 1]]].filter(x => x[2]).map(([cls, label, topic]) => {
    const p = el("button", cls);
    p.append(el("small", "", t(label)), topic.title);
    p.onclick = () => loadT(topic.id);
    return p;
  }));
  document.title = `${topic.title} - Suzuki Swift`;
}
async function loadT(tid, nav = "push", scrollY = 0) {
  const seq = ++loadSeq;
  const cleanId = pageId(tid);
  if (tid === curT && nav === "push") nav = "none";
  const c = document.getElementById("content");
  const samePage = cleanId === pageId(curT) && c.querySelector(".servinfo");
  curT = tid;
  curJob = "";
  window.CSS?.highlights?.delete("found");
  setUrl(nav);
  document.querySelectorAll(".tbtn.active").forEach(x => x.classList.remove("active"));
  const targetBtn = document.querySelector(`#sb .tbtn[data-id="${cleanId}"]`);
  if (targetBtn) {
    targetBtn.classList.add("active");
    if (targetBtn.parentElement) targetBtn.parentElement.open = true;
    targetBtn.scrollIntoView({ block: "nearest" });
  }
  toggleNav(false);
  const topic = findTopic(cleanId);
  showChrome(topic);
  if (topic) remember(topic);
  if (topic) document.getElementById("btn3d").href = `torque-3d.html?m=${curM}&t=${cleanId}&q=` + encodeURIComponent(topic.title.split(" ")[0]);
  if (!samePage) {
    c.innerHTML = `<p>${t("Loading...")}</p>`;
    let html;
    try { html = await getPage(curM, cleanId) ?? `<div class="message">${t("This procedure ({id}) is not in this manual. Use the contents or search to find it.", { id: cleanId.replace(/[^\w-]/g, "") })}</div>`; }
    catch { html = `<div class="message">${t("This page did not load. Check your connection, or save the manual for offline use when you are back online.")}</div>`; }
    if (seq !== loadSeq) return;
    // Build off-document so the browser never tries to start the Flash plugin.
    const tpl = document.createElement("template");
    // Carriage returns and line-end non-breaking spaces are export leftovers that render as blank lines.
    tpl.innerHTML = html.replace(/&#13;|\r/g, "").replace(/[\u00a0 ]*\n[\u00a0 ]*/g, "\n");
    tpl.content.querySelectorAll("img").forEach(im => {
      const raw = im.getAttribute("src");
      if (raw) im.setAttribute("src", resolveAsset(raw.replace(/^manuals\/[^/]+\/symbol\//i, "assets/symbol/")));
    });
    tpl.content.querySelectorAll("object").forEach(replaceFlash);
    tidyPage(tpl.content);
    c.replaceChildren(tpl.content);
    linkTocTable(c);
  }
  const anchor = tid.includes("#") ? tid.split("#")[1] : (tid.length > 15 ? tid : "");
  const target = anchor && document.getElementById(anchor);
  if (nav === "push") mainEl.focus({ preventScroll: true });
  if (target && !scrollY) target.scrollIntoView();
  else mainEl.scrollTop = scrollY;
}
const resolveAsset = src => imgMap[src.toLowerCase()] || src;
// Most drawings also exist as a larger JPG with the same name; the rest need Ruffle.
const jpgFor = swf => imgMap[swf.toLowerCase().replace(/\.swf$/, ".jpg")];
function replaceFlash(obj) {
  const src = obj.querySelector('param[name="movie"]')?.getAttribute("value") || obj.querySelector("embed")?.getAttribute("src");
  if (!src) return;
  const w = parseInt(obj.getAttribute("width")) || 400, h = parseInt(obj.getAttribute("height")) || 300;
  const el = diagram(src);
  el.classList.add("diagram");
  el.style.width = w + "px";
  el.style.aspectRatio = `${w} / ${h}`;
  obj.replaceWith(el);
}
function diagram(src) {
  const still = /\.swf$/i.test(src) ? jpgFor(src) : resolveAsset(src);
  if (still) {
    const im = document.createElement("img");
    im.src = still;
    im.alt = t("Diagram {name}", { name: still.split("/").pop() });
    return im;
  }
  const box = document.createElement("div");
  mountFlash(box, resolveAsset(src));
  return box;
}
let ruffleReady = null;
function loadRuffle() {
  return ruffleReady ||= new Promise((ok, fail) => {
    window.RufflePlayer = { config: { publicPath: "assets/ruffle/", polyfills: false, autoplay: "on", unmuteOverlay: "hidden", splashScreen: false, contextMenu: "off" } };
    const s = document.createElement("script");
    s.src = "assets/ruffle/ruffle.js";
    s.onload = () => ok(window.RufflePlayer.newest());
    s.onerror = () => { ruffleReady = null; s.remove(); fail(new Error("Ruffle did not load")); };
    document.head.appendChild(s);
  });
}
async function mountFlash(box, src) {
  try {
    const ruffle = await loadRuffle();
    if (!box.isConnected) return;
    const player = ruffle.createPlayer();
    player.style.cssText = "display:block;width:100%;height:100%";
    box.appendChild(player);
    await player.ruffle().load({ url: src });
  } catch (e) {
    console.error(e);
    box.textContent = t("This diagram could not be displayed ({name}).", { name: src.split("/").pop() });
  }
}
// The factory markup is flat; add the few wrappers the layout needs. Wording is never changed.
function tidyPage(root) {
  root.querySelectorAll(".list").forEach(list => {
    let li = null;
    [...list.childNodes].forEach(n => {
      if (n.classList?.contains("listnum")) {
        if (li?.lastElementChild?.tagName === "BR") li.lastElementChild.remove();
        li = el("div", "li" + (n.textContent.trim().length > 1 ? " wide" : n.textContent.trim() === "•" ? "" : " dash"));
        list.insertBefore(li, n);
      }
      if (li) li.append(n);
    });
    if (li?.lastElementChild?.tagName === "BR") li.lastElementChild.remove();
  });
  // Make each drawing itself the zoom control instead of the small icon under it.
  root.querySelectorAll("a:has(> .expandicon)").forEach(a => {
    const holder = a.parentElement, pic = holder.previousElementSibling?.querySelector(".diagram, img");
    if (!pic) return;
    a.className = "plate";
    a.setAttribute("aria-label", t("Enlarge drawing"));
    pic.replaceWith(a);
    a.replaceChildren(pic);
    if (!holder.textContent.trim() && !holder.children.length) holder.remove();
  });
  root.querySelectorAll(".diagtest, .diagcond").forEach(t => {
    const w = el("div", "scroll");
    t.replaceWith(w);
    w.append(t);
  });
  root.querySelectorAll(".btnPrecautions").forEach(b => {
    b.tabIndex = 0;
    b.setAttribute("role", "button");
    b.onkeydown = e => { if (e.key === "Enter" || e.key === " ") { e.preventDefault(); b.click(); } };
  });
  const page = root.querySelector(".servinfo"), title = page?.querySelector(":scope > .title");
  if (!title) return;
  title.setAttribute("role", "heading");
  title.setAttribute("aria-level", "1");
  const subs = [...page.querySelectorAll(":scope > .servinfosub")].filter(x => x.querySelector(":scope > .title"));
  subs.forEach(x => {
    const h = x.querySelector(":scope > .title");
    h.setAttribute("role", "heading");
    h.setAttribute("aria-level", "2");
  });
  if (subs.length < 2) return;
  const nav = el("div", "outline");
  subs.forEach(x => {
    const b = el("button", "", x.querySelector(":scope > .title").textContent.trim());
    b.onclick = () => x.scrollIntoView({ behavior: "smooth" });
    nav.append(b);
  });
  title.after(nav);
}
function linkTocTable(c) {
  if (!c.querySelector(".foreword table")) return;
  const codes = new Set(curToc.map(x => sectionParts(x).code.toUpperCase()));
  c.querySelectorAll("td.f-border-center").forEach(codeTd => {
    const code = codeTd.textContent.replace(/\s+/g, "").toUpperCase();
    const titleTd = codeTd.previousElementSibling;
    if (!code || !titleTd || !codes.has(code)) return;
    [titleTd, codeTd].forEach(td => {
      td.classList.add("toc-link");
      td.onclick = () => openSection(code)?.querySelector(".tbtn")?.click();
    });
  });
}
function closeModal() { if ($("modal").open) $("modal").close(); }
function openModal(title, body, isList) {
  const modal = $("modal");
  modal.classList.toggle("list", !!isList);
  $("zoomBtn").hidden = !!isList;
  setZoom(false);
  $("modalTitle").textContent = title;
  if (!modal.open) modal.showModal();
  $("modalBody").replaceChildren(body);
}
function setZoom(on) {
  $("modalBody").classList.toggle("big", on);
  $("zoomBtn").setAttribute("aria-pressed", on);
  if (on) { const b = $("modalBody"); b.scrollTo((b.scrollWidth - b.clientWidth) / 2, (b.scrollHeight - b.clientHeight) / 2); }
}
window.expandImage = function(rawSrc) {
  const pic = diagram(rawSrc);
  pic.classList.add("full");
  openModal(t("Drawing {name}", { name: rawSrc.split("/").pop().replace(/\.\w+$/, "") }), pic);
};
// Precautions that apply to a procedure: its own sub-section, its section, then section 00.
// In the 7 chars after the manual id, chars 1-3 are the sub-section and char 4 is "0" for precautions.
window.showPrexns = function(tid) {
  const prefix = tid.slice(0, 8), code = tid.slice(8, 11), box = document.createElement("div");
  [...new Set([code + "0", code[0] + "000", "0000"])].forEach(k => {
    const sec = curToc.find(x => x.topics.some(t => t.id.startsWith(prefix + k)));
    if (!sec) return;
    const h = document.createElement("h3");
    h.textContent = sec.title;
    box.appendChild(h);
    sec.topics.filter(t => t.id.startsWith(prefix + k)).forEach(t => {
      const b = document.createElement("button");
      b.className = "tbtn flat";
      b.textContent = t.title;
      b.onclick = () => { closeModal(); loadT(t.id); };
      box.appendChild(b);
    });
  });
  openModal(t("Precautions"), box, true);
};
// Saving a manual for use without internet. The service worker (sw.js) serves the saved copies.
let saving = null;
const absolute = path => new URL(path, location.href).href;
async function savedState(manual) {
  const c = await caches.open("swift-manuals");
  return { text: !!await c.match(absolute(bundlePath(manual))), drawings: !!await c.match(absolute(`manuals/${manual}/drawings-saved`)) };
}
// Every picture a manual's pages use, after swapping Flash drawings for their JPG.
async function drawingsOf(manual) {
  const found = new Set();
  Object.values(await loadBundle(manual)).forEach(html => (html.match(/[\w./-]+\.(?:swf|jpe?g|png|gif)\b/gi) || []).forEach(raw => {
    const src = raw.replace(/^manuals\/[^/]+\/symbol\//i, "assets/symbol/");
    if (src.startsWith("assets/")) found.add(/\.swf$/i.test(src) && jpgFor(src) || resolveAsset(src));
  }));
  return [...found];
}
async function saveOffline(manual, withDrawings) {
  const job = saving = { manual, done: 0, all: 0, stop: false, failed: 0 };
  try {
    const c = await caches.open("swift-manuals");
    await navigator.storage?.persist?.();
    await c.addAll([bundlePath(manual), `manuals/${manual}/toc.json`, `manuals/aen${manual.slice(3)}/toc.json`].filter((x, i, a) => a.indexOf(x) === i));
    if (withDrawings) {
      const list = await drawingsOf(manual);
      job.all = list.length;
      const next = async () => {
        while (list.length && !job.stop) {
          const url = list.pop();
          try { if (!await c.match(absolute(url))) await c.add(url); } catch { job.failed++; }
          job.done++;
          if (job.done % 20 === 0) drawOffline();
        }
      };
      await Promise.all(Array.from({ length: 8 }, next));
      if (!job.failed && !job.stop) await c.put(absolute(`manuals/${manual}/drawings-saved`), new Response("yes"));
    }
  } catch { job.failed++; }
  saving = null;
  drawOffline(job.failed > 0);
}
async function removeOffline(manual) {
  const c = await caches.open("swift-manuals"), used = new Set();
  // Manuals share drawings, so keep those another saved manual still needs.
  for (const m of allManuals) if (m.id !== manual && (await savedState(m.id)).drawings) (await drawingsOf(m.id)).forEach(d => used.add(d));
  if ((await savedState(manual)).text) await Promise.all((await drawingsOf(manual)).filter(d => !used.has(d)).map(d => c.delete(absolute(d))));
  await Promise.all([bundlePath(manual), `manuals/${manual}/drawings-saved`, `manuals/${manual}/toc.json`].map(p => c.delete(absolute(p))));
  drawOffline();
}
async function drawOffline(failed) {
  const box = $("offlineBody"), manual = curM;
  if (!("caches" in window) || !("serviceWorker" in navigator)) return box.replaceChildren(el("p", "", t("This browser cannot save manuals for offline use.")));
  if (saving) {
    const bar = el("progress"), stop = el("button", "btn", t("Stop"));
    bar.max = saving.all || 1;
    if (saving.all) bar.value = saving.done;
    stop.onclick = () => { if (saving) saving.stop = true; };
    return box.replaceChildren(el("p", "", saving.all ? t("Saving {done} of {all}", saving) : t("Loading...")), bar, stop);
  }
  const state = await savedState(manual);
  if (manual !== curM || saving) return;
  const button = (label, cls, act) => { const b = el("button", "btn " + cls, t(label)); b.onclick = act; return b; };
  const start = all => () => { saveOffline(manual, all); drawOffline(); };
  box.replaceChildren(el("p", "", t(state.drawings ? "Text and drawings saved." : state.text ? "Text saved. Drawings need internet." : "Works without internet, saved in this browser.")));
  if (failed) box.append(el("p", "warn", t("Not everything was saved. Check your connection and free space, then try again.")));
  if (!state.text) box.append(button("Text only (under 1 MB)", "", start(false)));
  if (!state.drawings) box.append(button("Text and drawings (about 160 MB)", "primary", start(true)));
  if (state.text) box.append(button("Remove from this device", "", () => removeOffline(manual)));
}
$("offline").ontoggle = () => { if ($("offline").open) drawOffline(); };
const vinEl = $("vinBox");
vinEl.value = localStorage.getItem("suzuki_vin") || "";
vinEl.oninput = () => localStorage.setItem("suzuki_vin", vinEl.value.trim());
function openParts() {
  const raw = (document.getElementById("vinBox")?.value || "").trim();
  if (raw.startsWith("http")) { window.open(raw, "_blank", "noopener"); return; }
  const vin = raw.toUpperCase();
  if (vin) {
    if (navigator.clipboard) navigator.clipboard.writeText(vin).catch(() => {});
    window.open("https://partsouq.com/catalogs/suzuki/vehicle/vin/" + encodeURIComponent(vin.toLowerCase()) + "/", "_blank", "noopener");
    return;
  }
  window.open("https://partsouq.com/catalogs/suzuki", "_blank", "noopener");
}
window.loadSIE = id => loadT(id);
window.jumpSIE = id => loadT(id);
window.xref = id => loadT(id);
// Tool drawings are filed under the tool number, with the "TT" prefix.
window.showTool = num => {
  const src = `assets/image/TOOL/TT${num}.jpg`;
  if (imgMap[src.toLowerCase()]) { expandImage(src); $("modalTitle").textContent = t("Special tool {name}", { name: num }); }
  else openModal(t("Special tool {name}", { name: num }), el("p", "empty", t("The manual has no drawing for this tool.")), true);
};
$("modal").addEventListener("close", () => $("modalBody").replaceChildren());
$("modal").addEventListener("click", e => { if (e.target === $("modal")) closeModal(); });
$("modalClose").onclick = closeModal;
$("zoomBtn").onclick = () => setZoom(!$("modalBody").classList.contains("big"));
$("partsBtn").onclick = openParts;
$("saveBtn").onclick = toggleSaved;
$("printBtn").onclick = () => print();
$("menuBtn").onclick = () => toggleNav(true);
$("backdrop").onclick = () => toggleNav(false);
$("themeBtn").onclick = () => {
  const next = document.documentElement.dataset.theme === "dark" ? "light" : "dark";
  document.documentElement.dataset.theme = next;
  localStorage.setItem("swift_theme", next);
};
document.querySelectorAll(".tab").forEach(t => { t.onclick = () => setMode(t.dataset.mode); });
document.addEventListener("click", e => { ["parts", "offline"].forEach(id => { if (e.target.isConnected && !$(id).contains(e.target)) $(id).open = false; }); });
document.addEventListener("keydown", e => {
  if (e.key === "Escape") { toggleNav(false); $("parts").open = $("offline").open = false; }
  if (e.key === "/" && !$("modal").open && !/INPUT|SELECT|TEXTAREA/.test(document.activeElement.tagName)) {
    e.preventDefault();
    toggleNav(true);
    $("qBox").focus();
  }
});
window.addEventListener("popstate", e => {
  closeModal();
  const p = new URLSearchParams(location.search), m = allManuals.find(x => x.id === p.get("m")), tid = p.get("t");
  if (!m) return;
  curJob = p.get("job") || "";
  if (m.id !== curM) {
    document.getElementById("langSel").value = m.lang;
    updateModels(m.lang, m.id, tid, "none");
  } else if (tid) loadT(tid, "none", e.state?.y || 0);
  else loadM(m.id, "", "none");
});
$("qBox").oninput = render;
init();
