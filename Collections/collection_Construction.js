// Collection Steam « Traductions françaises - Construction et mobilier » (FrenchPack_Construction) : 76 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3807382130", "[DG]Wall Mounted Function Furniture"],
  ["2863525144", "[JF] Geometric Floors"],
  ["2977701969", "[JF] Royal Carpets"],
  ["1971860929", "[JPT] Open The Windows"],
  ["3239359525", "[LC] Selectable Sculpture Graphic"],
  ["3789304104", "[sbz] Bookcase"],
  ["3486264784", "[sbz] Fridge"],
  ["3537905298", "[sbz] Gravship Storage"],
  ["3416243474", "[sbz] Neat Storage"],
  ["3484671309", "[sbz] Workbench Shelf"],
  ["3301337278", "Adaptive Ideology Storage"],
  ["3400037215", "Adaptive Primitive Storage"],
  ["3297307747", "Adaptive Simple Storage"],
  ["3530785055", "Adaptive Storage - Global Settings"],
  ["3033901359", "Adaptive Storage Framework"],
  ["2880970348", "Advanced Moisture Pump (Continued)"],
  ["3221610549", "Animal Medical Bed"],
  ["3478462020", "Aquariums!"],
  ["2905097730", "Bill Doors\u0027 Simple Signs"],
  ["3536708812", "Cargo Holds"],
  ["3174950594", "Craftable Animus Stone"],
  ["3596244156", "Customize Room Role"],
  ["2963826335", "Dark Ages : Crypts and Tombs"],
  ["2971815439", "Deep Treasures"],
  ["2979598490", "EGI Holograms and Projectors"],
  ["2463358089", "Erin\u0027s Decorations"],
  ["3798103163", "Flooring floor patches"],
  ["3531114826", "Flooring Floors"],
  ["2584064444", "Fluffy Breakdowns (1.7 Update)"],
  ["3717051546", "Gerrymon\u0027s Hotspring Expanded"],
  ["3797400517", "Gerrymon\u0027s Misc Props: Fences"],
  ["3543791340", "Hull Style: NANAME Walls"],
  ["3535926848", "Industrial Hardleather, Concrete and Cheese"],
  ["2584269293", "LightsOut"],
  ["2739581441", "Linkable Settings"],
  ["3819676715", "Lute - Guitar Rustic Replacer"],
  ["3373064575", "LWM\u0027s Adaptive Deep Storage"],
  ["3107972819", "More animal beds"],
  ["3321312644", "More Multi-Analyzers"],
  ["3201556917", "More Sleep Accelerators"],
  ["3235960401", "Move Interaction Cell"],
  ["3204176859", "Museums"],
  ["3293767424", "NANAME Doors"],
  ["3293767181", "NANAME Floors"],
  ["3783189698", "NANAME Floors: Expanded"],
  ["3453755961", "Oharo\u0027s Infinite Neutroreactor"],
  ["3301583634", "Onimods - Electric Torches and Braziers"],
  ["3545172389", "Outfit Stands Plus"],
  ["3346955193", "Perspective: Buildings (Continued)"],
  ["3280637253", "Perspective: Paths (unlisted)"],
  ["3276496684", "Polyamory Beds (Vanilla Edition)"],
  ["3592333180", "Poured Concrete"],
  ["2507086460", "Power Poles"],
  ["3339142899", "Power Poles Extended"],
  ["3590186274", "Power: Re-Examined"],
  ["3262718980", "ReBuild: Doors and Corners"],
  ["3500482839", "Rebuild: Embrasures"],
  ["3573325698", "Repair Hubs | Fork by [ECC]"],
  ["3526354009", "Replace Stuff - Continued"],
  ["2982567135", "Reverse Engineered Region Adjusters"],
  ["2505778174", "RimForge"],
  ["3769624561", "RimThunder Functional Furniture Expanded (Continued)"],
  ["3534441698", "Roo\u0027s Painting Expansion"],
  ["3767304373", "Simple Doors"],
  ["3261302741", "Smarter Deconstruction and Mining (Continued)"],
  ["3289533061", "Stuff on Tables Forked"],
  ["3239657472", "Sun Lamp Auto-Basins"],
  ["2811424412", "TerraPumps"],
  ["3728389104", "The Zone - Guitar"],
  ["1969732297", "Trade Ships Drop Spot"],
  ["3738766980", "Ultimate Concrete Patcher"],
  ["2013476665", "Utility Columns"],
  ["3041187151", "Vanometric Generator"],
  ["3283745385", "Wall Vitals Monitor (Continued)"],
  ["2896548513", "Walls are solid"],
  ["3630774109", "White Noise"]
  ];
  if (!/\/sharedfiles\/managecollection\//.test(location.pathname) || typeof AddSpecifiedChildToCollection !== 'function') {
    console.error('Ouvrir la page « Modifier la collection » (managecollection) en tant que proprietaire.');
    return;
  }
  const sleep = ms => new Promise(r => setTimeout(r, ms));
  const want = new Map(EXPECTED);
  const current = () => new Map([...document.querySelectorAll('#sortable_items [id^=sharedfile_], #sortable_child_collections [id^=sharedfile_]')]
    .map(e => [e.id.replace('sharedfile_', ''), (e.querySelector('.workshopItemTitle, .collectionChildTitle') || e).textContent.trim().split('\n')[0]]));
  // Entree cliquable de l'ajout (publies, favoris, abonnements) : seul moyen d'ajouter depuis cette page.
  const choice = id => document.querySelector('.itemChoice[id$="_' + id + '"]');
  const plan = () => {
    const cur = current();
    const add = EXPECTED.filter(([id]) => !cur.has(id));
    return {
      cur,
      add: add,
      direct: add.filter(([id]) => !choice(id)),
      remove: [...cur].filter(([id]) => !want.has(id)),
    };
  };
  const show = () => {
    const p = plan();
    console.log('%c' + document.title, 'font-weight:bold');
    console.log('Attendus : ' + EXPECTED.length + ' | dans la collection : ' + p.cur.size);
    console.log('A AJOUTER (' + p.add.length + ', dont ' + p.direct.length + ' absents des listes de la page, ajoutes par requete directe) :');
    p.add.forEach(([id, n]) => console.log('  + ' + id + '  ' + n + (choice(id) ? '' : '  [direct]')));
    console.log('A RETIRER (' + p.remove.length + ') :'); p.remove.forEach(([id, n]) => console.log('  - ' + id + '  ' + n));
    const subs = document.querySelectorAll('#MySubscribedItems .itemChoice').length;
    if (subs >= 999) console.warn('La liste Abonnements compte ' + subs + ' entrees : plafond probable, des abonnements peuvent manquer.');
    return p;
  };
  window.collectionDiff = show;
  window.collectionApply = async ({ add = true, remove = true, delay = 700 } = {}) => {
    const p = show();
    const n = (add ? p.add.length : 0) + (remove ? p.remove.length : 0);
    if (!n) { console.log('Rien a faire.'); return; }
    if (!confirm(n + ' modification(s) sur cette collection : ' + (add ? p.add.length : 0) + ' ajout(s), ' + (remove ? p.remove.length : 0) + ' retrait(s). Continuer ?')) return;
    // Hors des listes (plafond de 999 abonnements) : meme requete que la page, envoyee directement.
    const addDirect = async id => {
      const r = await $J.post('https://steamcommunity.com/sharedfiles/addchild', { id: new URLSearchParams(location.search).get('id'), childid: id, sessionid: g_sessionID });
      if (r && r.success == 1) $J(r.fileType == 2 ? '#sortable_child_collections' : '#sortable_items').append(r.html);
      else console.warn('Echec (success=' + (r && r.success) + ') pour ' + id);
    };
    if (add) for (const [id, name] of p.add) {
      if (choice(id)) AddSpecifiedChildToCollection(choice(id).id, id); else await addDirect(id);
      console.log('+ ' + name); await sleep(delay);
    }
    if (remove) for (const [id, name] of p.remove) { RemoveChildFromCollection(id); console.log('- ' + name); await sleep(delay); }
    await sleep(1500);
    console.log('Termine. Controle :'); show();
  };
  show();
  console.log('Pour appliquer : await collectionApply()   (options : {add:false} ou {remove:false})');
})();