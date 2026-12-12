// Collection Steam « Traductions françaises - Autres mods » (FrenchPack_Other) : 25 mods attendus, generes le 2026-12-12.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["2893432492", "[FSF] FrozenSnowFox Tweaks"],
  ["3031634496", "[Og] Automatic Power Switch"],
  ["3550944748", "Log After Def Error (Continued)"],
  ["3810329339", "Many Many Many Mods Modularized - Convergence - Genetics"],
  ["3810336258", "Many Many Many Mods Modularized - Convergence - Items"],
  ["3810340667", "Many Many Many Mods Modularized - Convergence - Other"],
  ["3810332480", "Many Many Many Mods Modularized - Integrations - Buildings"],
  ["3810337357", "Many Many Many Mods Modularized - Integrations - Factions"],
  ["3810327293", "Many Many Many Mods Modularized - Integrations - Genetics"],
  ["3810339100", "Many Many Many Mods Modularized - Integrations - Ideology"],
  ["3810335285", "Many Many Many Mods Modularized - Integrations - Items"],
  ["3810343709", "Many Many Many Mods Modularized - Integrations - Other"],
  ["3819511366", "Many Many Many Mods Modularized - Rebalances - Stronger Enemies"],
  ["3221422521", "More Useful Crumbled"],
  ["2707120862", "More Vanilla Textures"],
  ["2566316158", "Need Bar Overflow"],
  ["3047049650", "Nightmare Core"],
  ["1447140290", "OgreStack"],
  ["2817607528", "Resource Dictionary"],
  ["3218690663", "Show Mod Updates"],
  ["1660622094", "Tabula Rasa"],
  ["2695164414", "Tweaks Galore"],
  ["3295368629", "Un-Limited Reborn"],
  ["2014616487", "Various Space Ship Chunk (Continued)"],
  ["2574315206", "XML Extensions"]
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