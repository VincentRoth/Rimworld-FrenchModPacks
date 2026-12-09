// Collection Steam « Traductions françaises - Anomaly » (FrenchPack_Anomaly) : 30 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3814192933", "[DG]Obelisk Control"],
  ["3778058630", "[WYD] Creepjoiner Revelations"],
  ["3242000764", "1trickPwnyta\u0027s Anomaly Patch"],
  ["3772519386", "Allies Fight the Fleshmass Heart"],
  ["3733249830", "Anomaly Study Reveal"],
  ["3521723260", "AnomalyPsyTweaks"],
  ["3305489753", "Better Distress Call"],
  ["3544477077", "Containment Protocol"],
  ["3328826971", "Controlled Rituals - Anomaly"],
  ["3738779702", "Cosmic Monoliths"],
  ["3596468709", "Dark Psychic Rituals: The Following"],
  ["3587277884", "Dlc collaboration - Void universe"],
  ["3392453152", "Fixed! - Entity Codex"],
  ["3350774891", "Genderbending Corrupted Obelisk"],
  ["3264196725", "Ghoul Corpse Filter"],
  ["3275474564", "Grimoires"],
  ["3233429182", "Integrated Creep Joiners"],
  ["3500769617", "Keep the Cube"],
  ["3223107890", "Metalhorror Scanner"],
  ["3440436449", "More anomaly crafting recipes"],
  ["3219733061", "Patricia\u0027s Moveable Monoliths"],
  ["3283781971", "Philophagy Skill Selection"],
  ["3228118083", "PlatformStudyToggle"],
  ["3561799004", "Protocol Anomaly: Syndicate"],
  ["3276417853", "Shard Psylink Neuroformer"],
  ["3570783910", "Small Anomaly Security"],
  ["3540964009", "Space Turbulence"],
  ["3753301421", "Targeted Summon Creep Joiner"],
  ["3473182232", "Thaumaphagy Ritual"],
  ["3751240132", "Void Specialist"]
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