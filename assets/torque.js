// Where each group of manual chapters sits on the car, and the photo that shows it best.
// Positions: x towards the rear, y up, z towards the side seen in the first photo.
const AREAS = [
  { id: "front-susp", name: "Front suspension", codes: ["2B"], pos: [-0.5, -0.16, 0.37], shot: "under-front" },
  { id: "front-brakes", name: "Front brakes", codes: ["4B"], pos: [-0.61, -0.24, 0.41], shot: "front-wheel" },
  { id: "steering", name: "Steering", codes: ["6B", "6C"], pos: [-0.42, -0.2, 0.16], shot: "under-front", under: true },
  { id: "lubrication", name: "Engine oil and lubrication", codes: ["1E"], pos: [-0.6, -0.29, 0.03], shot: "under-front", under: true },
  { id: "engine", name: "Engine mechanical", codes: ["1D"], pos: [-0.56, 0.04, 0.0], shot: "hood" },
  { id: "sensors", name: "Sensors, starter and generator", codes: ["1C", "1I", "1J"], pos: [-0.62, 0.03, 0.2], shot: "hood" },
  { id: "fuel", name: "Fuel and ignition", codes: ["1G", "1H"], pos: [-0.48, 0.07, -0.17], shot: "hood" },
  { id: "cooling", name: "Cooling and air conditioning", codes: ["1F", "7B"], pos: [-0.76, -0.05, 0.08], shot: "hood" },
  { id: "exhaust", name: "Exhaust", codes: ["1K"], pos: [0.08, -0.28, 0.0], shot: "under", under: true },
  { id: "transaxle", name: "Transaxle and clutch", codes: ["5B", "5C"], pos: [-0.45, -0.24, -0.16], shot: "under-front", under: true },
  { id: "driveline", name: "Drive shafts and 4WD driveline", codes: ["3A", "3B", "3C", "3D"], pos: [0.38, -0.25, 0.0], shot: "under", under: true },
  { id: "brake-control", name: "Brake pedal, booster and ESP", codes: ["4A", "4F"], pos: [-0.4, 0.1, 0.14], shot: "hood" },
  { id: "rear-susp", name: "Rear suspension", codes: ["2C"], pos: [0.47, -0.13, 0.38], shot: "rear-wheel" },
  { id: "rear-brakes", name: "Rear and parking brake", codes: ["4C", "4D"], pos: [0.565, -0.235, 0.41], shot: "rear-wheel" },
  { id: "wheels", name: "Wheels", codes: ["2D"], pos: [0.66, -0.235, 0.41], shot: "rear-wheel" },
  { id: "body", name: "Body, airbags and electronics", codes: ["8B", "9B", "9D", "9E", "9F", "9J", "9O", "10B", "10E"], pos: [0.0, 0.22, 0.28], shot: "s33" }
];
// Exact bolts: chapter and part name exactly as in torques.json. Tips are taken from the manual procedures.
const BOLTS = [
  { code: "2B", part: "Suspension arm front bushing bolt", pos: [-0.48, -0.29, 0.24], tip: "Tighten with the vehicle lowered, after bouncing it several times to settle the suspension." },
  { code: "2B", part: "Suspension arm rear bushing bolt", pos: [-0.3, -0.29, 0.22], tip: "Tighten with the vehicle lowered, after bouncing it several times to settle the suspension." },
  { code: "2B", part: "Suspension arm joint nut", pos: [-0.56, -0.27, 0.38], tip: "Remove any grease from the taper before connecting, then fit the clip." },
  { code: "2B", part: "Stabilizer joint nut", pos: [-0.54, -0.23, 0.39], tip: "Hold the stud with a hexagon wrench." },
  { code: "2B", part: "Brake hose mounting bolt", pos: [-0.55, -0.2, 0.39] },
  { code: "4B", part: "Front brake caliper carrier bolt", pos: [-0.61, -0.22, 0.4] },
  { code: "4B", part: "Front brake caliper pin bolt", pos: [-0.62, -0.25, 0.4], tip: "Do not twist the flexible hose when fitting the caliper." },
  { code: "4B", part: "Front brake flexible hose joint bolt", pos: [-0.59, -0.27, 0.4], tip: "Do not reuse the hose gaskets." },
  { code: "4B", part: "Bleeder plug", pos: [-0.58, -0.21, 0.4] },
  { code: "4C", part: "Rear brake caliper carrier bolt", pos: [0.57, -0.22, 0.4] },
  { code: "4C", part: "Rear brake caliper pin bolt", pos: [0.56, -0.25, 0.4] },
  { code: "1E", part: "Engine oil drain plug", pos: [-0.54, -0.31, 0.0], tip: "Refit with a new gasket." },
  { code: "1E", part: "Oil filter", pos: [-0.68, -0.3, 0.08], tip: "Tighten 3/4 of a turn from the point of contact." }
];
const FRAMES = 36, HOME = "s33";
const $ = id => document.getElementById(id), canvas = $("car"), ctx = canvas.getContext("2d");
const params = new URLSearchParams(location.search);
const manual = (params.get("m") || (UI_LANG === "it" ? "aitap70a" : "aenap70a")).toLowerCase(), topic = params.get("t") || "";
let specs = [], area = null, onlyTopic = false, selected = null;

function el(tag, cls, text) {
  const e = document.createElement(tag);
  if (cls) e.className = cls;
  if (text != null) e.textContent = text;
  return e;
}
const areaOf = code => AREAS.find(a => a.codes.includes(code));
const pageId = id => id.split("#")[0].slice(0, 15);
// Translations of the K12B manual share its page numbers, so links can stay in the reader's language.
const isK12 = manual.slice(3) === "ap70a";
const linkTo = id => { const m = isK12 ? manual : "aenap70a"; return `reader.html?m=${m}&t=${encodeURIComponent(m.toUpperCase() + id.slice(8))}`; };

// Photos: s00 to s35 turn around the car in 10 degree steps, the others are close-ups.
let shot = "", cams = {};
const photos = {};
function photo(name) {
  return photos[name] ??= new Promise((done, fail) => {
    const i = new Image();
    i.onload = () => { i.ready = true; done(i); };
    i.onerror = () => { delete photos[name]; fail(new Error(name)); };
    i.src = `assets/car/${name}.webp`;
  });
}
const isSpin = name => /^s\d\d$/.test(name);
async function show(name) {
  shot = name;
  $("stage").classList.toggle("spin", isSpin(name));
  $("turn").hidden = !isSpin(name);
  $("flipBtn").setAttribute("aria-pressed", name.startsWith("under"));
  try {
    const img = await photo(name);
    if (shot !== name) return; // a newer photo was asked for meanwhile
    if (canvas.width !== img.width) { canvas.width = img.width; canvas.height = img.height; }
    ctx.clearRect(0, 0, canvas.width, canvas.height);
    ctx.drawImage(img, 0, 0);
    drawPins();
  } catch { /* keep the previous photo */ }
}
function turn(steps) {
  if (isSpin(shot)) show("s" + String((((+shot.slice(1) + steps) % FRAMES) + FRAMES) % FRAMES).padStart(2, "0"));
}
// Projects a point on the car into the current photo, in percent. Returns null when that side faces away.
function place(pos, under) {
  const c = cams[shot], d = pos.map((v, i) => v - c.p[i]), dot = (a, b) => a[0] * b[0] + a[1] * b[1] + a[2] * b[2];
  if (isSpin(shot)) {
    if (under) return null;
    const side = Math.abs(pos[2]) > .25 ? [0, 0, Math.sign(pos[2])] : pos[0] < -.7 ? [-1, 0, 0] : [0, 1, 0];
    if (dot(side, c.b) < .15) return null;
    if (side[1] && pos[0] < -.3 && c.b[0] > .3) return null; // under the bonnet, seen from behind
  }
  const depth = -dot(d, c.b), x = 50 + 100 * c.f * dot(d, c.r) / depth, y = 50 - 100 * c.f * 14 / 9 * dot(d, c.u) / depth;
  return x < 2 || x > 98 || y < 3 || y > 97 ? null : [x, y];
}
function addPin(cls, name, pos, under, on, onclick) {
  const at = place(pos, under);
  if (!at) return;
  const b = el("button", "pin " + cls + (on ? " on" : ""));
  b.style.left = at[0] + "%";
  b.style.top = at[1] + "%";
  if (at[0] < 22) b.classList.add("edge-l"); else if (at[0] > 78) b.classList.add("edge-r");
  if (at[1] < 14) b.classList.add("edge-t");
  b.setAttribute("aria-label", name);
  b.append(el("span", "", name));
  b.onclick = onclick;
  $("pins").append(b);
}
// Bolts of the open area get a label with the torque, in a column at the side, and a line to the bolt.
function addLabels(items) {
  const at = items.map(s => ({ s, p: place(s.bolt.pos, false) })).filter(x => x.p).sort((a, b) => a.p[0] - b.p[0]);
  const half = Math.ceil(at.length / 2), box = $("photo").getBoundingClientRect();
  [["left", at.slice(0, half)], ["right", at.slice(half)]].forEach(([side, group]) => {
    group.sort((a, b) => a.p[1] - b.p[1]);
    const labels = group.map(({ s }) => {
      const l = el("button", "label " + side + (s === selected ? " on" : ""));
      l.append(el("b", "", s.nm + " N·m"), el("span", "", s.name));
      l.onclick = () => select(s);
      $("pins").append(l);
      return l;
    });
    const tops = [], gap = 6, start = box.height * .19;
    labels.forEach((l, i) => {
      const want = group[i].p[1] / 100 * box.height - l.offsetHeight / 2;
      tops.push(Math.max(want, i ? tops[i - 1] + labels[i - 1].offsetHeight + gap : start));
    });
    // Push the column back up if it runs past the bottom.
    let limit = box.height - 6;
    for (let i = labels.length - 1; i >= 0; i--) { tops[i] = Math.min(tops[i], limit - labels[i].offsetHeight); limit = tops[i] - gap; }
    labels.forEach((l, i) => {
      l.style.top = tops[i] + "px";
      const line = document.createElementNS("http://www.w3.org/2000/svg", "line"), x = (side === "left" ? l.offsetLeft + l.offsetWidth : l.offsetLeft) / box.width * 100;
      Object.entries({ x1: x, y1: (tops[i] + l.offsetHeight / 2) / box.height * 100, x2: group[i].p[0], y2: group[i].p[1] }).forEach(([k, v]) => line.setAttribute(k, v));
      line.classList.toggle("on", group[i].s === selected);
      $("lines").append(line);
    });
  });
}
// Card on the photo: the chosen torque, or every torque of an area that has no single bolts marked.
function drawCallout() {
  const c = $("callout"), items = area ? specs.filter(s => s.area === area) : [];
  c.replaceChildren();
  c.hidden = !area || (!selected && items.some(s => s.bolt));
  c.classList.toggle("table", !selected);
  if (c.hidden) return;
  if (selected) {
    const x = el("button", "close", "×");
    x.setAttribute("aria-label", t("Close"));
    x.onclick = () => { selected = null; draw(); };
    c.append(x, ...card(selected).childNodes);
    return;
  }
  c.append(el("strong", "", t(area.name)));
  items.forEach(s => {
    const b = el("button", "row");
    b.append(el("span", "", s.name), el("b", "", s.staged ? t("in steps") : s.nm + " N·m"));
    b.onclick = () => select(s);
    c.append(b);
  });
}
function drawPins() {
  $("pins").replaceChildren();
  $("lines").replaceChildren();
  if (!cams[shot]) return;
  const close = !isSpin(shot), below = shot.startsWith("under");
  const bolts = area ? specs.filter(s => s.area === area && s.bolt) : [];
  if (bolts.length) {
    bolts.forEach(s => addPin("bolt", s.name, s.bolt.pos, close ? false : area.under, s === selected, () => select(s)));
    if (close) addLabels(bolts);
    return;
  }
  AREAS.forEach(a => {
    if (area ? a === area : !close || !!a.under === below) addPin("spot", t(a.name), a.pos, a.under, a === area, () => openArea(a));
  });
}
function openArea(a) {
  area = a;
  onlyTopic = false;
  selected = null;
  $("qBox").value = "";
  show(a ? a.shot : HOME);
  draw();
  $("list").scrollTop = 0;
}
function select(s, scroll = true) {
  selected = s;
  if (area !== s.area) { area = s.area; $("qBox").value = ""; onlyTopic = false; }
  draw();
  if (shot !== area.shot) show(area.shot);
  if (scroll) document.querySelector(".spec.on")?.scrollIntoView({ block: "center" });
}
function card(s) {
  const c = el("div", "spec" + (s === selected ? " on" : ""));
  c.append(el("div", "name", s.name));
  // Staged tightening reads "20 N·m → 40 N·m → +60° (same in kgf-m, same in lbf-ft)".
  if (s.staged) c.append(el("div", "value staged", s.nm.replace(/\s*\([^)]*\)/g, "")), el("div", "units", [...s.nm.matchAll(/\(([^)]*)\)/g)].map(m => m[1]).join(" → ")));
  else c.append(el("div", "value", s.nm + " N·m"), el("div", "units", `${s.lbft} lbf-ft, ${s.kgfm} kgf-m`));
  if (s.part === "Filter cap" && s.lbft === "1.5") c.append(el("div", "special", t("The manual prints 1.5 lbf-ft here, which does not match 18 N·m (about 13 lbf-ft).")));
  if (s.special) c.append(el("div", "special", t("Special procedure: follow the manual page, not this value alone.")));
  if (s.bolt?.tip) c.append(el("div", "tip", t(s.bolt.tip)));
  const row = el("div", "actions"), a = el("a", "", t("Open procedure"));
  a.href = linkTo(s.see);
  row.append(a);
  if (s !== selected) {
    const b = el("button", "", t("Show on car"));
    b.onclick = () => select(s);
    row.append(b);
  }
  c.append(row);
  return c;
}
function draw() {
  const q = $("qBox").value.trim().toLowerCase(), words = q.split(/\s+/).filter(Boolean), list = $("list");
  const shown = specs.filter(s => (!area || s.area === area) && (!onlyTopic || s.fromTopic) && words.every(w => (s.name + " " + s.part + " " + s.sectionName + " " + s.section).toLowerCase().includes(w)));
  list.replaceChildren();
  $("filter").hidden = !area && !onlyTopic;
  $("filterName").textContent = onlyTopic ? t("From the procedure you were reading") : area ? t(area.name) : "";
  $("resetBtn").hidden = !area;
  document.body.classList.toggle("open", !!area);
  if (!area && !onlyTopic && !q) {
    AREAS.forEach(a => {
      const b = el("button", "area", t(a.name));
      b.append(el("small", "", t("{n} specs", { n: specs.filter(s => s.area === a).length })));
      b.onclick = () => openArea(a);
      list.append(b);
    });
  } else {
    let last = "";
    shown.forEach(s => {
      if (s.section !== last) { last = s.section; list.append(el("h2", "", s.sectionName)); }
      list.append(card(s));
    });
    if (!shown.length) list.append(el("p", "empty", t("No torque spec matches. Try a shorter word, or open the manual for this part.")));
  }
  drawPins();
  drawCallout();
}

// Part names in the language of the manual the reader came from.
const names = isK12 && !manual.startsWith("aen") ? fetch("torque-names.json").then(r => r.json()).catch(() => ({})) : {};
Promise.all([fetch("torques.json").then(r => r.json()), names, fetch("manuals.json").then(r => r.json()).catch(() => [])]).then(([all, translated, manuals]) => {
  const local = translated[manuals.find(m => m.id === manual)?.lang];
  specs = all.map((s, i) => {
    const code = s.section.split(" - ")[0];
    return { ...s, name: local?.parts[i] || s.part, sectionName: local?.sections[code] || s.section, area: areaOf(code), bolt: BOLTS.find(b => b.code === code && b.part === s.part), fromTopic: !!topic && [s.see, s.file].some(x => pageId(x).slice(8, 15) === topic.slice(8, 15)) };
  });
  // Arriving from a procedure: start with the specs that procedure uses.
  onlyTopic = isK12 && specs.some(s => s.fromTopic);
  if (!topic) $("qBox").value = params.get("q") || "";
  draw();
}).catch(() => $("list").replaceChildren(el("p", "empty", t("The torque list did not load. Check your connection and reload the page."))));

$("backBtn").href = "reader.html?m=" + encodeURIComponent(manual) + (topic ? "&t=" + encodeURIComponent(topic) : "");
if (!isK12) {
  $("scope").textContent = t("These values are for the K12B 1.2 L engine (AZG412), not the manual you came from. Check the torque in your own manual.");
  $("scope").classList.add("mismatch");
}
$("qBox").oninput = () => { if ($("qBox").value && area) { area = null; selected = null; show(HOME); } onlyTopic = false; draw(); };
addEventListener("resize", drawPins);
$("clearBtn").onclick = $("resetBtn").onclick = () => openArea(null);
$("flipBtn").onclick = () => { const back = shot.startsWith("under"); openArea(null); if (!back) show("under"); };
$("leftBtn").onclick = () => turn(1);
$("rightBtn").onclick = () => turn(-1);
let dragX = null;
$("stage").onpointerdown = e => { if (isSpin(shot) && !e.target.closest("button, #callout")) { dragX = e.clientX; $("stage").setPointerCapture(e.pointerId); } };
$("stage").onpointermove = e => {
  if (dragX === null) return;
  const step = $("photo").clientWidth / 45, n = Math.trunc((e.clientX - dragX) / step);
  if (n) { dragX += n * step; turn(-n); }
};
$("stage").onpointerup = $("stage").onpointercancel = () => { dragX = null; };
$("themeBtn").onclick = () => {
  const next = document.documentElement.dataset.theme === "dark" ? "light" : "dark";
  document.documentElement.dataset.theme = next;
  localStorage.setItem("swift_theme", next);
};

fetch("assets/car/cameras.json").then(r => r.json()).then(async c => {
  cams = c;
  await show(shot || HOME);
  // Load the rest quietly, nearest angles first, so turning is smooth. Skipped on data saver.
  if (navigator.connection?.saveData) return;
  for (let i = 1; i <= FRAMES / 2; i++) await Promise.allSettled([33 + i, 33 - i].map(n => photo("s" + String((n + FRAMES) % FRAMES).padStart(2, "0"))));
  ["front-wheel", "rear-wheel", "hood", "under-front", "under"].forEach(n => photo(n).catch(() => {}));
});
