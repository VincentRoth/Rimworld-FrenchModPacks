// Collection Steam « Traductions françaises - Odyssey » (FrenchPack_Odyssey) : 49 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3575162262", "[BTD] Gravship Blueprints"],
  ["3696623036", "[BTD] Gravship Roof-Mounted Turrets"],
  ["3832496468", "[BTD] Ship Pack: Community Designs"],
  ["3820234401", "[DG]Gravship Tactical Holotable"],
  ["3578444636", "1trickPwnyta\u0027s Odyssey Patch"],
  ["3522173904", "AnimaSoil+"],
  ["3558784993", "Anomaly for Gravship"],
  ["3527726648", "Anomaly Research Asteroid"],
  ["3575912544", "Aquatic Repopulation"],
  ["3536585361", "Asteroid Mineral Scanner"],
  ["3722358861", "Biotech for Gravship"],
  ["3666948347", "Bug Infested Asteroid"],
  ["3525025532", "Cerebrex Node Unleashed"],
  ["3546612303", "Complementary Odyssey"],
  ["3522764310", "Craftable and Improved Sentience Catalysts"],
  ["3625783623", "Floor-Mounted Fuel Tanks"],
  ["3548548674", "Get Off My Gravship!"],
  ["3528780638", "Gravship Captain Set"],
  ["3787398983", "Gravship Cutscene Speed"],
  ["3787239201", "Gravship Fleet"],
  ["3767338163", "Gravship Raids"],
  ["3790613573", "Gravship Voyage"],
  ["3587768178", "Gravship Water Systems"],
  ["3545374124", "GravTech"],
  ["3628174105", "GravTech - Big cannons"],
  ["3663529617", "Hussar Cloning Platform"],
  ["3814636233", "Landmark Icons"],
  ["3530278586", "Life Support Pack"],
  ["3523146525", "Mechanitor Orbital Platform"],
  ["3714981583", "More Gravship Workbenches"],
  ["3525851843", "Odyssey Transport Shuttle"],
  ["3528001139", "Orca Shuttle"],
  ["3551163285", "Post-Odyssey Gravcore and Mechanoids"],
  ["3523197969", "Psychic Anchor"],
  ["3799758627", "Salvage Gravlock"],
  ["3534823477", "Salvagers Refuel Asteroid"],
  ["3769223180", "Ship HoloAI"],
  ["3648642429", "Shuttle Dock"],
  ["3619060314", "Small Tanks for VGE"],
  ["3522762411", "Smart Odyssey"],
  ["3738014590", "Space Services"],
  ["3544498707", "StK VacDoors"],
  ["3522762741", "Transparent Substructure"],
  ["3655212016", "Trystan Traveller\u0027s Shuttle Schematics"],
  ["3536829054", "VacSlipsuit"],
  ["3609835606", "Vanilla Gravship Expanded - Chapter 1"],
  ["3799737423", "Vanilla Gravship Expanded - Chapter 2"],
  ["3684305707", "Vanilla Gravship Expanded - Expanded"],
  ["3656316229", "Vanilla Landmarks Expanded"]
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