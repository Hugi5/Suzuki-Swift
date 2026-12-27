// Search beyond titles: everyday words, the full text of a manual, and ready-made pages for common jobs.
// Translations share page numbers with the English manual, so English titles identify a page in any language.
const plain = s => s.toLowerCase().normalize("NFD").replace(/[\u0300-\u036f]/g, "");

// [everyday words in English, Italian, German, French, Spanish and Dutch; pattern for the English titles]
const EVERYDAY = [
  ["brake pads,pastiglie,pasticche,bremsbelage,plaquettes,pastillas,remblokken", /Brake Pad (Removal|Inspection|On)/],
  ["brake discs,rotors,dischi,bremsscheiben,disques,discos,remschijven", /Brake Disc (Removal|Inspection)/],
  ["handbrake,freno a mano,freno di stazionamento,handbremse,frein a main,freno de mano,handrem", /^Parking Brake/],
  ["brake oil,brake fluid,olio freni,liquido freni,bremsflussigkeit,liquide de frein,liquido de frenos,remvloeistof", /^Brake Fluid (Replacement|Level Ins)/],
  ["oil change,tagliando,cambio olio,olio motore,filtro olio,olwechsel,motorol,olfilter,vidange,filtre a huile,cambio de aceite,filtro de aceite,olie verversen", /^Engine Oil and Filter Change/],
  ["service,service interval,tagliando,manutenzione,wartung,entretien,mantenimiento,onderhoud", /^Maintenance (Schedule|Recommended)/],
  ["gearbox oil,transmission oil,olio cambio,getriebeol,huile de boite,aceite de caja,versnellingsbakolie", /^Manual Transaxle Oil/],
  ["candele,candela,zundkerzen,bougies,bujias,spark plug", /^Spark Plug (Removal|Inspection|Repl)/],
  ["coil pack,bobina,bobine,zundspule,ignition coil", /^Ignition Coil/],
  ["batteria,batterie,bateria,accu,dead battery,flat battery", /^Battery (Removal|Inspection)|(Transmitter|Remote Controller) Battery/],
  ["key battery,fob,telecomando,batteria chiave,schlusselbatterie,pile de cle,pila de la llave", /(Transmitter|Remote Controller) Battery|Battery.*Transmitter|(Ignition Key|Remote Controller) Registration/],
  ["alternator,alternatore,lichtmaschine,alternateur,alternador,dynamo", /^Generator (Removal|Inspection|Comp|Dis)/],
  ["starter,motorino di avviamento,motorino avviamento,anlasser,demarreur,motor de arranque,startmotor", /^Starting Motor (Removal|Inspection|Dis)/],
  ["air filter,filtro aria,luftfilter,filtre a air,filtro de aire,luchtfilter", /^Air Cleaner Filter/],
  ["cabin filter,pollen filter,filtro abitacolo,filtro antipolline,innenraumfilter,pollenfilter,filtre habitacle,filtro de habitaculo,interieurfilter", /^HVAC Air Filter/],
  ["fan belt,serpentine,cinghia,cinghia servizi,keilriemen,courroie,correa,riem", /Drive Belt/],
  ["timing chain,catena,catena distribuzione,distribuzione,steuerkette,chaine de distribution,cadena de distribucion,distributieketting", /Timing Chain/],
  ["antifreeze,coolant,antigelo,liquido radiatore,liquido refrigerante,liquido raffreddamento,kuhlmittel,frostschutz,liquide de refroidissement,anticongelante,koelvloeistof", /^(Engine )?Coolant (Change|Level)/],
  ["overheating,surriscalda,surriscaldamento,uberhitzung,surchauffe,sobrecalentamiento", /^Engine Cooling Symptom|^Thermostat|^Radiator Cooling Fan (System|Assembly On)/],
  ["radiatore,kuhler,radiateur,radiador", /^Radiator (Removal|On)/],
  ["pompa acqua,pompa dell'acqua,wasserpumpe,pompe a eau,bomba de agua,waterpomp", /^Water Pump (Removal|Inspection)/],
  ["head gasket,guarnizione testa,guarnizione testata,zylinderkopfdichtung,joint de culasse,junta de culata,koppakking", /^Cylinder Head/],
  ["shocks,shock absorbers,ammortizzatori,ammortizzatore,stossdampfer,amortisseurs,amortiguadores,schokdempers", /^(Front Strut Assembly|Rear Shock Absorber)/],
  ["springs,molle,feder,ressort,muelle,veer", /Coil Spring/],
  ["control arm,wishbone,braccio,braccetto,braccio oscillante,querlenker,triangle,brazo de suspension,draagarm", /^(Front )?Suspension (Control )?Arm/],
  ["sway bar,anti-roll bar,barra stabilizzatrice,barra antirollio,biellette,stabilisator,barre stabilisatrice,barra estabilizadora", /Stabilizer (Bar|Joint)/],
  ["wheel bearing,cuscinetto ruota,cuscinetti,radlager,roulement,rodamiento,wiellager", /Wheel Hub/],
  ["cv joint,driveshaft,semiasse,semiassi,antriebswelle,cardan,palier,aandrijfas", /Drive Shaft.*(Boot|Removal|Assembly)/],
  ["tyres,tires,gomme,pneumatici,pneumatico,reifen,pneus,neumaticos,banden", /^(Wheel \(with Tire\)|Tire (Ins|Rot|Mount|Pres|Rep))/],
  ["puncture,flat tyre,foratura,gomma a terra,reifenpanne,crevaison,pinchazo,lekke band", /Flat Tire|^Tire Repair|^Wheel \(with Tire\)/],
  ["alignment,geometry,convergenza,campanatura,assetto,spur,geometrie,alineacion,uitlijnen", /Alignment/],
  ["clutch,frizione,kupplung,embrayage,embrague,koppeling", /^Clutch (Cover|Pedal|Fluid|Disc|Symptom)/],
  ["power steering,servosterzo,servolenkung,direction assistee,direccion asistida,stuurbekrachtiging", /P\/S|Power Steer|Power Assisted/],
  ["tie rod,testina sterzo,tirante sterzo,spurstange,rotule de direction,rotula,spoorstang", /^Tie-Rod/],
  ["bulbs,lampadine,lampadina,lampade,gluhbirne,ampoules,bombillas,lampen", /Bulb Capacity|Headlight Unit|Light Removal/],
  ["headlamps,headlights,fari,faro,fanali,scheinwerfer,phares,faros,koplampen", /^Headlight/],
  ["tail light,rear light,fanale posteriore,stop,rucklicht,feu arriere,piloto trasero,achterlicht", /Rear Combination|High Mount/],
  ["fuses,fusibili,fusibile,sicherung,fusibles,zekeringen", /Fuse/],
  ["wipers,wiper blades,tergicristalli,tergicristallo,spazzole,scheibenwischer,essuie-glace,limpiaparabrisas,ruitenwissers", /Wiper/],
  ["washer fluid,lavavetri,scheibenwasch,lave-glace,lavaparabrisas", /^Washer/],
  ["air conditioning,aircon,ac,climatizzatore,aria condizionata,klimaanlage,climatisation,aire acondicionado,airco", /^A\/C System (Symptom|Performance)|Refrigerant (Charge|Leak)|^HVAC System Symptom/],
  ["exhaust,muffler,marmitta,scarico,auspuff,echappement,escape,uitlaat", /^(Exhaust (Pipe|System|Manifold)|Muffler)/],
  ["catalytic converter,catalizzatore,catalyseur,catalizador,katalysator", /Exhaust Manifold|Catalyst/],
  ["check engine,engine light,spia motore,motorkontrollleuchte,voyant moteur,testigo motor,motorlampje", /^(MIL Check|DTC (Check|Table)$|Engine and Emission Control System Check)/],
  ["lambda,o2 sensor,oxygen sensor,sonda lambda,sonde lambda", /(HO2S|A\/F Sensor).*(Removal|Inspection)/],
  ["throttle body,corpo farfallato,drosselklappe,papillon,cuerpo de mariposa,gasklephuis", /Throttle Body/],
  ["injectors,iniettori,iniettore,einspritzdusen,injecteurs,inyectores", /Fuel Injector/],
  ["fuel pump,pompa benzina,pompa carburante,kraftstoffpumpe,pompe a essence,bomba de gasolina,brandstofpomp", /^Fuel Pump/],
  ["window,power window,alzacristalli,alzavetro,finestrino,fensterheber,leve-vitre,elevalunas,raam", /Window Regulator|Power Window/],
  ["wing mirror,mirror,specchietto,specchietti,aussenspiegel,retroviseur,espejo,spiegel", /Mirror.*Removal/],
  ["bumper,paraurti,stossstange,pare-chocs,parachoques", /Bumper/],
  ["radio,stereo,autoradio", /^Audio/],
  ["door lock,serratura,turschloss,serrure,cerradura", /Door (Lock|Latch).*Removal/]
].map(([words, title]) => ({ words: words.split(","), title }));

const JOBS = [
  { id: "oil", name: "Oil and filter", titles: ["Engine Oil and Filter Change"] },
  { id: "front-pads", name: "Front brake pads", titles: ["Front Brake Pad Removal and Installation", "Front Brake Pad Inspection", "Wheel (with Tire) Removal and Installation"] },
  { id: "rear-pads", name: "Rear brake pads", titles: ["Rear Brake Pad Removal and Installation", "Rear Brake Pad Inspection", "Wheel (with Tire) Removal and Installation"] },
  { id: "brake-fluid", name: "Brake fluid", titles: ["Brake Fluid Replacement", "Brake Fluid Level Inspection"] },
  { id: "plugs", name: "Spark plugs", titles: ["Spark Plug Removal and Installation", "Spark Plug Inspection", "Ignition Coil Assembly Removal and Installation"] },
  { id: "air-filter", name: "Air filter", titles: ["Air Cleaner Filter Removal and Installation", "Air Cleaner Filter Inspection and Cleaning"] },
  { id: "cabin-filter", name: "Cabin filter", titles: ["HVAC Air Filter Removal and Installation"] },
  { id: "battery", name: "Battery", titles: ["Battery Removal and Installation", "Battery Inspection", "Precautions for Handling Battery"] },
  { id: "coolant", name: "Coolant", titles: ["Engine Coolant Change", "Coolant Level Check"] },
  { id: "belt", name: "Drive belt", titles: ["Water Pump / Generator Drive Belt Removal and Installation", "Water Pump / Generator Drive Belt Tension Inspection and Adjustment"] },
  { id: "gearbox-oil", name: "Gearbox oil", titles: ["Manual Transaxle Oil Change", "Manual Transaxle Oil Level Check"] },
  { id: "key-battery", name: "Key battery", titles: ["Remote Controller Battery Replacement", "Transmitter Battery Replacement (Ignition Switch Model)", "Replacement of Transmitter Battery"] }
];

const englishTocs = {};
// Page numbers (without the manual id) and English titles of the same engine's manual.
function englishTitles(manual) {
  const id = "aen" + manual.slice(3);
  return englishTocs[id] ??= fetch(`manuals/${id}/toc.json`).then(r => r.json())
    .then(toc => toc.flatMap(s => s.topics).map(x => ({ page: x.id.slice(8), title: x.title.trim() })))
    .catch(e => { delete englishTocs[id]; throw e; });
}
async function jobPages(manual, job) {
  const all = await englishTitles(manual);
  return job.titles.flatMap(title => {
    const hits = all.filter(x => x.title === title), main = hits.filter(x => !x.page.startsWith("02"));
    return (main.length ? main : hits).map(x => manual.toUpperCase() + x.page); // 02 only summarises other chapters
  });
}
async function everydayPages(manual, query) {
  const q = plain(query).replace(/ß/g, "ss").trim().replace(/\s+/g, " ");
  if (q.length < 3 && q !== "ac") return [];
  const found = EVERYDAY.filter(e => e.words.some(w => w === q || (q.length >= 4 && w.startsWith(q)) || ` ${q} `.includes(` ${w} `)));
  if (!found.length) return [];
  const hits = (await englishTitles(manual)).filter(x => found.some(e => e.title.test(x.title)));
  const unique = new Map();
  hits.forEach(x => { if (!unique.has(x.title) || unique.get(x.title).startsWith("02")) unique.set(x.title, x.page); });
  return [...unique.values()].slice(0, 12).map(p => manual.toUpperCase() + p);
}

const texts = {}, entity = document.createElement("textarea");
function textIndex(manual) {
  return texts[manual] ??= loadBundle(manual).then(pages => Object.entries(pages).map(([id, html]) => {
    entity.innerHTML = html.replace(/<div class="title">[\s\S]*?<\/div>/, " ").replace(/<[^>]*>/g, " ");
    const text = entity.value.replace(/[\s\u00a0]+/g, " ").trim();
    return { id, text, low: null };
  })).catch(e => { delete texts[manual]; throw e; });
}
// Lower case without accents, but the same length as the text so positions still match.
const flat = s => { const l = s.toLowerCase(); return Array.from(l.length === s.length ? l : s, c => (plain(c) + " ").slice(0, c.length)).join(""); };
async function searchText(manual, query, skip, limit = 30) {
  const q = plain(query).trim().replace(/\s+/g, " "), words = q.split(" ").filter(Boolean), hits = [];
  if (q.length < 3) return { hits, more: false };
  for (const p of await textIndex(manual)) {
    if (skip.has(p.id)) continue;
    const low = p.low ??= flat(p.text);
    if (!words.every(w => low.includes(w))) continue;
    let at = low.indexOf(q), score = at >= 0 ? 100 : 0;
    if (at < 0) at = Math.min(...words.map(w => low.indexOf(w)));
    score += Math.min(20, low.split(words[0]).length - 1);
    const from = at < 50 ? 0 : low.indexOf(" ", at - 45) + 1;
    hits.push({ id: p.id, score, snippet: (from ? "… " : "") + p.text.slice(from, from + 130).trim() + " …" });
  }
  hits.sort((a, b) => b.score - a.score);
  return { hits: hits.slice(0, limit), more: hits.length > limit };
}
