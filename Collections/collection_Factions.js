// Collection Steam « Traductions françaises - Factions, quêtes et commerce » (FrenchPack_Factions) : 73 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3546008040", "[1.4-1.6] Prisoner Delivery Service"],
  ["3507108484", "[PL] Trading Spot"],
  ["2563157350", "[RH2] CPERS: Arrest Here!"],
  ["2269697598", "[XND] Profitable Weapons (Continued)"],
  ["3740644329", "Ainoa Aimee Storyteller"],
  ["3839002013", "Auto Resource Permit"],
  ["3805596706", "AutoFactionRoads"],
  ["3006899215", "Better Beggars (Continued)"],
  ["3684587591", "Better Traders Guild"],
  ["2784149999", "Call A Trader"],
  ["2557139479", "Call For Intel"],
  ["3509487668", "Cash Register (Continued)"],
  ["2314304057", "Combat Readiness Check (Continued)"],
  ["3628656209", "Comigo\u0027s Grim Traders (Continued)"],
  ["2841231775", "Custom Prisoner Interactions"],
  ["3615100092", "Don\u0027t Trash This"],
  ["3607724833", "Dress for the Weather (Continued)"],
  ["2194481462", "Emporium (Continued)"],
  ["3669591999", "Eternal Pawns"],
  ["3336572602", "Faction Customizer"],
  ["3744001704", "Friendly Hostile Factions (C# Edition)"],
  ["3509488152", "Gastronomy (Continued)"],
  ["1814100216", "Go Explore!"],
  ["3695225114", "Goodwill Preview"],
  ["2992224079", "Hospital"],
  ["3664733024", "Hospital Fix And Tweak"],
  ["3509486825", "Hospitality (Continued)"],
  ["3768948312", "Hospitality Silver Patch"],
  ["2939292644", "Hospitality: Casino"],
  ["2971831654", "Hospitality: Spa"],
  ["2952321484", "Hospitality: Storefront"],
  ["3014885065", "Hospitality: Vending machines"],
  ["3556886146", "Hostile Empire Space Faction"],
  ["3400259397", "I will be back"],
  ["2554423472", "Ignorance Is Bliss"],
  ["3318794297", "Joint Battles (Continued)"],
  ["2960610215", "Livestock Traders"],
  ["3407831843", "Mechs and Animals for NPC Factions"],
  ["3536586707", "No One Left Behind"],
  ["3778057382", "Orbital Bionics Trader (Continued)"],
  ["3222285768", "Orbital Book Merchants"],
  ["3521089734", "Permits: Re-Examined"],
  ["2898000489", "Prison Commons (Continued)"],
  ["3523828989", "PrisonerManagementPanel(囚犯管理面板)"],
  ["2595360307", "Prisoners Dont Have Keys"],
  ["2602436826", "Prisoners Should Fear Turrets"],
  ["3625994394", "Quest Generation Tweaks"],
  ["1633517937", "Raids For Me"],
  ["2177170403", "RescueeJoinsPlus"],
  ["3822832387", "Research Commission"],
  ["3810663082", "Rimworld Courier"],
  ["2018384424", "Royalty Tweaks"],
  ["3579415118", "Sale Of Minerals"],
  ["3007992150", "Sanguophage Faction"],
  ["2083067219", "Settlement Inventory"],
  ["3679252862", "Settlement Quests (Continued)"],
  ["2886202254", "Settlements buy more"],
  ["3487185451", "Show work site faction relations"],
  ["3808115871", "Shuttles - More Variety"],
  ["3434062120", "Smarter Capture Them"],
  ["3012491521", "Smarter Visitors"],
  ["3400608063", "Social Experience from Trade"],
  ["1551336515", "Sometimes Raids Go Wrong"],
  ["3531990280", "Staggered Raids"],
  ["3428237149", "Stranger In Black Techlevel"],
  ["3736915801", "Trade Broadcast"],
  ["2046222331", "Trader ships"],
  ["3807620559", "Trader Ships - More Variety"],
  ["2876541977", "Trading Options"],
  ["2571594852", "Uncompromising Tribal Faction"],
  ["3596895612", "Unwavering Persuasion"],
  ["3535955435", "Visit Settlements"],
  ["2177016016", "WanderJoinsPlus"]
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