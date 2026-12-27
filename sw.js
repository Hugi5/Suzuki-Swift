// Keeps the site usable without a connection.
// "swift-app" holds the pages and scripts, refreshed on every visit.
// "swift-manuals" holds what the reader chose to save; only the reader page adds to it.
const APP = "swift-app", SAVED = "swift-manuals";
const SHELL = ["./", "index.html", "reader.html", "torque-3d.html", "manuals.json", "torques.json", "torque-names.json", "assets/theme.css", "assets/home.css", "assets/reader.css", "assets/torque.css", "assets/ui.js", "assets/search.js", "assets/home.js", "assets/reader.js", "assets/torque.js", "assets/img-map.json", "assets/swift-hero.webp", "assets/car/cameras.json", "assets/car/s33.webp"];
self.addEventListener("install", e => {
  e.waitUntil(caches.open(APP).then(c => Promise.allSettled(SHELL.map(u => c.add(u)))).then(() => self.skipWaiting()));
});
self.addEventListener("activate", e => e.waitUntil(self.clients.claim()));
self.addEventListener("fetch", e => {
  const url = new URL(e.request.url);
  if (e.request.method !== "GET" || url.origin !== location.origin || e.request.headers.has("range")) return;
  const path = url.pathname.slice(new URL(self.registration.scope).pathname.length);
  // Manuals and drawings never change, so a saved copy always wins.
  if (/^(manuals\/|assets\/(image|symbol|icon)\/)/i.test(path)) {
    e.respondWith(caches.open(SAVED).then(c => c.match(url.href)).then(hit => hit || fetch(e.request)));
    return;
  }
  const keep = SHELL.includes(path || "./") || /^assets\/(car|ruffle|fonts?)\//.test(path);
  if (!keep) return;
  e.respondWith(fetch(e.request).then(res => {
    if (res.ok) { const copy = res.clone(); e.waitUntil(caches.open(APP).then(c => c.put(url.origin + url.pathname, copy))); }
    return res;
  }).catch(async () => (await (await caches.open(APP)).match(url.origin + url.pathname)) || Response.error()));
});
