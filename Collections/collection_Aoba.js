// Collection Steam « Traductions françaises - AOBA (Dead Man's Switch, Cinders, Exosuit, Fortifications) » (FrenchPack_Aoba) : 52 mods attendus, generes le 2026-12-10.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3672072385", "Adds DMS MobileDragoon Techprints to AncientCorps Cargo Containers - 给失能机关古代军团遗迹添加龙骑兵图纸"],
  ["3382499324", "Amorphous style pack"],
  ["3313313985", "Ancient amorphous threat"],
  ["3075384838", "Ancient hydroponic farm facilities"],
  ["3141472661", "Ancient mining industry"],
  ["3316062206", "Ancient urban ruins"],
  ["3678583415", "Ascension Megacorp"],
  ["2407128339", "Camping Tent"],
  ["2725808118", "Cargo container"],
  ["2888532939", "Cargo waste container"],
  ["3697648629", "Cinder Armor For DMS Mech"],
  ["3421959154", "Cinders of the Embergarden"],
  ["3596331655", "Cinders of the Embergarden Craftables"],
  ["3545459514", "Dead Man Switch - Craftables"],
  ["3821298939", "Enemy Mobile Dragoon Restored [1.7]"],
  ["3766871012", "Exosuit Dedicated Layer"],
  ["3352894993", "Exosuit Framework"],
  ["3572694485", "Extra Armor For Cinder"],
  ["3853723758", "Fortification - Ballistic"],
  ["2887532326", "Fortification Industrial - Citadel"],
  ["3093455596", "Fortification Industrial - Frontier"],
  ["2733185331", "Fortification Industrial -Nuclear Dawn"],
  ["2561619583", "Fortifications - Industrial"],
  ["2501486827", "Fortifications - Medieval"],
  ["2501487160", "Fortifications - Medieval - Material"],
  ["2385960678", "Fortifications - Neolithic"],
  ["3498575851", "Fortified Features Framework"],
  ["3494703684", "Gestatable Mechs for DMS Ancient Corps"],
  ["2660482434", "Igloo"],
  ["3551887989", "Independent Trash bin"],
  ["2888037450", "Industrial concrete"],
  ["3691243640", "Industrial concrete - Extension Patch"],
  ["3694130023", "Industrial concrete - VFE-Factory Patch"],
  ["3713605637", "Loadout Cabinet (Exosuit Framework Addon)"],
  ["3555609932", "P–5000 Powered Work Loader"],
  ["3432912586", "Pesky\u0027s Archotech Exosuit - Balanced Edition"],
  ["2444147091", "Post-apocalyptic Shelters"],
  ["3775180250", "Praetor Exosuit"],
  ["3801529930", "Resurrect Enemy Mechanoids - Dead Man\u0027s Switch Patch"],
  ["3819799478", "The Dead Man\u0027s Switch"],
  ["3310569544", "The Dead Man\u0027s Switch - Additional Upgrades"],
  ["3469398006", "The Dead Man\u0027s Switch - AncientCorps"],
  ["3431511558", "The Dead Man\u0027s Switch - Control Spine"],
  ["3689879335", "The Dead Man\u0027s Switch - Expedition"],
  ["3377130226", "The Dead Man\u0027s Switch - MobileDragoon"],
  ["3542069659", "The Dead Man\u0027s Switch - MobileDragoon - Anomaly Add-ons"],
  ["3541684563", "The Dead Man\u0027s Switch - More Upgrades"],
  ["3288321439", "The Dead Man\u0027s Switch - Motorized"],
  ["3374615241", "The Dead Man\u0027s Switch - Synthetic"],
  ["3835512735", "The Dead Man\u0027s Switch - Synthriada"],
  ["3826500999", "The Dead Man\u0027s Switch - Taktikmagier"],
  ["2733135485", "WarCasket Expanded"]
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