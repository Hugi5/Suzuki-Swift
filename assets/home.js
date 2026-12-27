const ENGINES = {
  ap70a: { name: "K12B", detail: "1.2 L petrol", code: "AZG412" },
  ap70b: { name: "K14B", detail: "1.4 L petrol", code: "AZG414" },
  bp70a: { name: "M16A", detail: "1.6 L Swift Sport", code: "AZG416" },
  cp70a: { name: "K12B", detail: "1.2 L petrol, Hong Kong", code: "AZH412" }
};
const $ = id => document.getElementById(id);
let manuals = [];

// The manual in the chosen language, or the English one when there is no translation.
function edition(code) {
  const same = manuals.filter(m => m.id.slice(3) === code);
  return same.find(m => m.lang === $("langPick").value) || same.find(m => m.lang === "en");
}
function draw() {
  const lang = $("langPick").value, picked = $("enginePick").value.slice(3) || "ap70a";
  const list = Object.keys(ENGINES).map(code => ({ code, m: edition(code) })).filter(x => x.m);
  $("enginePick").replaceChildren(...list.map(({ code, m }) => new Option(`${ENGINES[code].name}, ${t(ENGINES[code].detail)}`, m.id, false, code === picked)));
  $("modelGrid").replaceChildren(...list.map(({ code, m }) => {
    const a = document.createElement("a"), info = ENGINES[code];
    a.href = "reader.html?m=" + m.id;
    const add = (tag, text) => a.appendChild(document.createElement(tag)).textContent = text;
    add("strong", info.name);
    add("span", t(info.detail));
    add("small", `${info.code}, ${t("{n} procedures", { n: m.count })}` + (m.lang === lang ? "" : t(", in English")));
    return a;
  }));
  showEdition();
}
function showEdition() {
  const m = manuals.find(x => x.id === $("enginePick").value);
  $("edition").hidden = !m || m.lang === $("langPick").value;
  $("jobs").replaceChildren(...JOBS.map(j => {
    const a = document.createElement("a");
    a.href = `reader.html?m=${m ? m.id : "aenap70a"}&job=${j.id}`;
    a.textContent = t(j.name);
    return a;
  }));
}
function drawRecent() {
  let list = [];
  try { list = JSON.parse(localStorage.getItem("swift_recent")) || []; } catch {}
  list = list.map(x => ({ ...x, manual: manuals.find(m => m.id === x.m) })).filter(x => x.manual).slice(0, 3);
  $("recent").hidden = !list.length;
  $("recent").querySelector(".recent-list").replaceChildren(...list.map(x => {
    const a = document.createElement("a"), from = document.createElement("small");
    a.href = `reader.html?m=${x.m}&t=${encodeURIComponent(x.t)}`;
    from.textContent = `${x.manual.name}, ${x.manual.langName}`;
    a.append(x.title, from);
    return a;
  }));
}
async function start() {
  manuals = await (await fetch("manuals.json")).json();
  const langs = new Map(manuals.map(m => [m.lang, m.langName]));
  $("langPick").replaceChildren(...[...langs].map(([code, name]) => new Option(name, code)));
  const saved = localStorage.getItem("swift_lang");
  $("langPick").value = langs.has(saved) ? saved : UI_LANG;
  $("langPick").onchange = () => { localStorage.setItem("swift_lang", $("langPick").value); draw(); };
  $("enginePick").onchange = showEdition;
  draw();
  drawRecent();
}
$("themeBtn").onclick = () => {
  const next = document.documentElement.dataset.theme === "dark" ? "light" : "dark";
  document.documentElement.dataset.theme = next;
  localStorage.setItem("swift_theme", next);
};
// Leave ?q= out of the address when nothing was typed.
document.querySelector(".finder").onsubmit = e => { const q = e.target.elements.q; q.disabled = !q.value.trim(); setTimeout(() => { q.disabled = false; }); };
start();
