// Collection Steam « Traductions françaises - Psycasts » (FrenchPack_Psycasts) : 44 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3764462172", "Anomaly Psycasts"],
  ["3764955891", "Auraeyl Psycasts"],
  ["3513365232", "BattIePatch: Psychic Silence Is Golden"],
  ["3199585285", "Better autocasting for Vanilla Psycasts Expanded"],
  ["3531518926", "EnchantQualityPlus"],
  ["3745898024", "Many Many Many Mods Modularized - Rebalances - Psycast Tweaks"],
  ["3822789351", "More Anima Tree Rituals"],
  ["3328399391", "Myf\u0027s Vanilla Psycast Expanded Tweaks"],
  ["3800595973", "Noble and Psycaster Furniture"],
  ["3761869362", "Psycasts²"],
  ["3042844700", "Psychic ♛ Implants"],
  ["2881380497", "Psychic Sensitivity Affects More (VPE)"],
  ["3834276576", "Shadow Slave Psycasts"],
  ["2842502659", "Vanilla Psycasts Expanded"],
  ["2990596478", "Vanilla Psycasts Expanded - Hemosage"],
  ["3033779606", "Vanilla Psycasts Expanded - Puppeteer"],
  ["3548321284", "VPE - Aeromancer"],
  ["3462136587", "VPE - Anima"],
  ["3484110633", "VPE - Arknights"],
  ["3458481103", "VPE - Awoken Gauranlen"],
  ["3471042591", "VPE - Biohazard | Biosoother"],
  ["3556391825", "VPE - Blader"],
  ["3457332499", "VPE - Bugmancer"],
  ["3471794187", "VPE - Deadlife"],
  ["3466657119", "VPE - Fleshshaper"],
  ["3551731617", "VPE - Geomancer"],
  ["3526559471", "VPE - Gravcaster"],
  ["3456508582", "VPE - Horaxian"],
  ["3548321563", "VPE - Hydromancer"],
  ["3559834496", "VPE - Luminis"],
  ["3620369766", "VPE - Luminis - Better explosions Patch"],
  ["3456931735", "VPE - Mechanitor"],
  ["3610344026", "VPE - Neurophage"],
  ["3544302589", "VPE - Originium"],
  ["3458944153", "VPE - Oripathy"],
  ["3529964480", "VPE - PhaseShift"],
  ["3785184597", "VPE - Pyromancer"],
  ["3585317973", "VPE - Ragnarok Online"],
  ["3724841120", "VPE - Sentinel Framework"],
  ["3566637178", "VPE - Umbra"],
  ["3677511885", "VPE - Veincaster"],
  ["3467913565", "VPE - Voidweaver"],
  ["3797517794", "Who Knows That Psycast?"],
  ["3043229067", "Wildheart Psycast"]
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