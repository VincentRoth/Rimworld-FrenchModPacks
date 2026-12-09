// Collection Steam « Traductions françaises - Armes et équipement » (FrenchPack_Equipement) : 37 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3402935530", "[LYN] Magical Conversion Staff"],
  ["3545349562", "Anima Gear - Continued"],
  ["3578285173", "ArchotechTools"],
  ["3552813398", "Cat\u0027s Boots and Gloves"],
  ["3028566550", "Dark Ages : Medieval Tools"],
  ["2296697286", "Dubs Apparel Tweaks"],
  ["3038525914", "Dynamic Weapon Cooldown"],
  ["3726804813", "Hacking Expansion: Research Overhaul"],
  ["3203280763", "Jewelry"],
  ["3483685923", "Medieval Coastal Outfits"],
  ["735241897", "MendAndRecycle"],
  ["2863308112", "More Persona Traits"],
  ["3586669021", "More Reasonable Mortars"],
  ["3759609767", "Non-Lethal Traps"],
  ["3402467889", "Prisoner Jumpsuits"],
  ["3430584657", "Proper Polearms"],
  ["2572086023", "Quality And Durability (Continued)"],
  ["3283748512", "Reloadable Rockets (Continued)"],
  ["2799808270", "River\u0027s Tribal Mittens"],
  ["2797271174", "River\u0027s Tribal Shoes"],
  ["728315620", "RT Solar Flare Shield"],
  ["927155256", "Simple sidearms"],
  ["2652962609", "Simple Sidearms - Switch Weapon"],
  ["1522429439", "Slave Outfits [1.7]"],
  ["2636621800", "Smart Turret Covering"],
  ["3589495626", "Spacer Pack - Repackaged"],
  ["3269174665", "Spacer Shields"],
  ["3040600773", "Stylized Slave Collars and Headgears"],
  ["3601719516", "Sunset Technology 3"],
  ["3531630021", "Thick Armor - Continued"],
  ["2972704114", "Thrumbo Plushie"],
  ["3522976063", "Tinkering Bench and Biohacking Station"],
  ["2890481507", "T\u0027s Conversion Staff"],
  ["3573344880", "Ushankas Hacking Expansion"],
  ["3246196440", "Vanilla Prestige Specialist Armours Reworked"],
  ["3525168205", "Wall Mounted Turrets Version 2"],
  ["3523918992", "Wasp Trap/Pack + Sentry Trap/Pack"]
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