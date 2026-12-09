// Collection Steam « Mods au francais embarque » (Inventaire\Francais_embarque.csv) : 54 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3547048994", "[KV] Impassable Map Maker (Continued)"],
  ["3762723122", "[WG] RimPacts - Diplomacy Overhaul"],
  ["2270039395", "[XND] Memorable Auroras (Continued)"],
  ["730936602", "Achtung!"],
  ["3806101377", "Adaptive Storage Neolithic Renew"],
  ["3515165298", "Almost There! Fork"],
  ["3667046888", "Animals Forage (Continued)"],
  ["2470221991", "Bad Meat Category"],
  ["3540117812", "Biosculpter Detox"],
  ["3654799710", "Birth Quality Lifespan Fix"],
  ["3643170015", "Butter++"],
  ["3810118914", "Cargo Fuel \u0026 Reserve"],
  ["3838917129", "Chemfuel Appliances Expanded (Continued)"],
  ["3836765380", "Cherokee Sling - Vehicle and Container Airlift"],
  ["3549864494", "Chrono Save"],
  ["3195912079", "Continue Button"],
  ["3466196477", "Crypto-Tech : Craftable"],
  ["2010863958", "Directly Abandon Settlement"],
  ["3659005144", "Disease Immunity Progress Tracker"],
  ["1662119905", "Dubs Mint Minimap"],
  ["3020706506", "Dynamic Trade Interface"],
  ["3768510883", "Empire Progressive Buildings"],
  ["3523734445", "Go the Fork to Sleep"],
  ["3844425399", "Hemophage Warcasket"],
  ["3783522506", "Hospitality - Invite to Stay"],
  ["3711584147", "HostageTaker"],
  ["3798782281", "Local Mineral Scanner"],
  ["3757516418", "Most Skilled Bill Restriction"],
  ["2909126210", "New Game Plus"],
  ["3841078351", "Overlord Warcasket"],
  ["3656819555", "Party Your F****** Ass Off (Continued)"],
  ["3583129312", "Pass It Through The Window! (Continued)"],
  ["3548290568", "Pawn Name Variety (Continued)"],
  ["2014789938", "Pawn Target Fix"],
  ["3766728761", "Persona Weapons Unbound"],
  ["3774922633", "Pick Up And Haul - Shared Storage Access"],
  ["2018276375", "Plasteel Surgery (Continued)"],
  ["3654068121", "Prisoners Can Betray"],
  ["3762441264", "Readable Numbers"],
  ["3835737267", "Realistic Rain"],
  ["3817820660", "RimMarket"],
  ["3775890690", "RimToll"],
  ["3814428597", "Shipcracker Warcasket"],
  ["3338920230", "Show Possible Materials"],
  ["3538863870", "Simple Improve"],
  ["3071298014", "Stack gap"],
  ["3546354153", "The Price Is Right (Continued)"],
  ["3821100591", "Toxin Warcasket"],
  ["3776637622", "Unique Melee Weapons"],
  ["3707263149", "Unique Weapons Unbound"],
  ["3396308787", "Use This Instead"],
  ["3570531169", "Visual XML Patches"],
  ["3794698080", "Xenogerm Trader Stock"],
  ["3745434121", "Yet Another Research Tree (YART)"]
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