// Collection Steam « Traductions françaises - Colons » (FrenchPack_Colons) : 48 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3823442009", "[DG]Lovly Animal Cuddling"],
  ["3125246043", "[FM] DBH Addon: Expanded Pack"],
  ["1635901197", "[NL] Facial Animation - WIP"],
  ["2264108215", "[XND] Visible Pants"],
  ["2800155563", "All Memories Fade"],
  ["3738577207", "Beauty Matters"],
  ["2624048970", "Better Pyromania"],
  ["3521792891", "Categorized Cleaning - Combo"],
  ["3550360467", "Defensive Positions - Forked"],
  ["3790055136", "Dignified Departure"],
  ["1896806569", "Do Something for Idle"],
  ["2195390245", "Drug Policy Fix (Continued)"],
  ["836308268", "Dubs Bad Hygiene"],
  ["2361911135", "Erin\u0027s Hairstyles - Redux"],
  ["3697891858", "Food Poisoning Investigator"],
  ["3232549170", "Forced Rearmament"],
  ["3228780918", "FriendRivalPatch"],
  ["3386614143", "I Know Where You Sleep"],
  ["3498422643", "Intimacy - Friends n\u0027 Lovers"],
  ["3534254491", "Intimacy - Gender Works"],
  ["3630896210", "Intimacy - Socio Butterfly"],
  ["1701592470", "Level Up!"],
  ["3719111173", "Mineuchi(Mercy Strike)"],
  ["3610712721", "Mining Priority (Continued)"],
  ["2961314564", "Morphs Assorted: Tattoos"],
  ["2572109781", "One bed to sleep with all"],
  ["2854739731", "Oracle + Erin\u0027s HD Tattoos"],
  ["3530140490", "Pathfinding Avoidance"],
  ["3781161160", "Plants Are Fun"],
  ["3754778059", "Reparable Artificial Parts"],
  ["3612563959", "Romance \u0026 Intimacy On The Rim"],
  ["2654432921", "Romance On The Rim"],
  ["3562365100", "RunAndGun - Continued"],
  ["3812804328", "Search and Destroy - Reworked"],
  ["3610670749", "Sewage Tanks"],
  ["2800676538", "Smart Meditation"],
  ["1319782555", "Snap Out!"],
  ["3772043228", "Strides: Skills Overhaul"],
  ["2789726696", "Tech Tattoos"],
  ["3374370341", "Titles For Me"],
  ["2782262247", "Tribal Tattoos"],
  ["3498692639", "Ultimate Colonist Name Generator"],
  ["3598583438", "Unassigned Beds Alert"],
  ["3753978140", "Vanilla Experimentals for Facial Animation"],
  ["2877731755", "Way Better Romance"],
  ["3030804445", "We Are United"],
  ["3358393642", "Wider Marriage Spot"],
  ["3576178532", "You Are So Beautiful"]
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