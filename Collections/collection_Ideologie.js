// Collection Steam « Traductions françaises - Idéologie » (FrenchPack_Ideologie) : 46 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3756513437", "[LYN] Military Ideology"],
  ["3423230398", "[sbz] Vanilla Stuff Colors"],
  ["2764625248", "1trickPwnyta\u0027s Ideology Patch"],
  ["3522312454", "Astronomy Style Pack"],
  ["2998389369", "ATH\u0027s style Draconic"],
  ["3136210612", "ATH\u0027s style Gothic and Bloody Gothic"],
  ["3016405872", "ATH\u0027s Styleable Framework"],
  ["3292048218", "ATH\u0027s styles Norse"],
  ["2269379503", "Better Transhumanists"],
  ["3772996961", "Breeding Ritual"],
  ["2987226624", "Co-Love Relations"],
  ["3526012478", "Configurable Conversions"],
  ["2936965087", "Conservationist and Polluter - Mort\u0027s Ideologies: Memes and Precepts"],
  ["3506190096", "Controlled Rituals - Ideology"],
  ["3753995127", "Cooking Specialist"],
  ["3511385838", "Do The Rituals Yourselves"],
  ["3334448055", "Dryads \u0026 Gauranlen Trees Reworked"],
  ["3755480478", "Dryads \u0026 Gauranlen Trees Reworked - Auto Removal Fix"],
  ["2948947009", "Empiricism and Faith - Mort\u0027s Ideologies: Memes and Precepts"],
  ["3631409888", "Entitled Specialists"],
  ["3619147320", "Genomics (Continued)"],
  ["3273776545", "Gerrymon\u0027s Erotic Style"],
  ["3666883698", "Gerrymon\u0027s Greekcore Style"],
  ["3147664706", "Gerrymon\u0027s Nautian Style"],
  ["3565039115", "Ideology Scavenger Role"],
  ["2851390190", "Inspired Conversion"],
  ["3461478214", "Keep Converting"],
  ["3844916996", "Mechanoid Hive Style"],
  ["3582971517", "More Altar Sizes"],
  ["2582489076", "More Ritual Rewards"],
  ["3411913071", "More Ritual Seats"],
  ["3680590908", "New Ritual Reward"],
  ["3053705400", "Organ use No sell"],
  ["3057626086", "Peer Pressure"],
  ["3756595684", "Penitent Specialist"],
  ["3754405212", "Podcaster Specialist"],
  ["2887124861", "Recruit Slaves"],
  ["3262033797", "Ritual Size Attenuation"],
  ["2562859859", "Self Dyeing"],
  ["2880145066", "Style Change Anytime"],
  ["3532662581", "Useful Relics"],
  ["3761384757", "Waymakers (Roads, Rails \u0026 Infrastructure Meme)"],
  ["3108763487", "Wololoo - Better Conversion and Recruitment"],
  ["2895354126", "Wood Is Natural (For Trees)"],
  ["3687071198", "Worksites Expanded"],
  ["3751234791", "Zealot Specialist"]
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