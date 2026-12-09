// Collection Steam « Traductions françaises - Biomes, plantes et animaux » (FrenchPack_Biomes) : 35 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3615947527", "Anima Wood - Pale Retexture"],
  ["2923819601", "Anima Wood (Continued)"],
  ["3821183602", "Animal Tab — Unofficial Update"],
  ["2900667470", "Auto Tamer (Continued)"],
  ["3402821177", "Auto-Name Animals (Continued)"],
  ["3535674283", "Biome Compatibility Project"],
  ["3100958580", "Biomes! Fossils"],
  ["2359846788", "BoomMod Expanded"],
  ["2854310627", "Caravan Item Selection Enhanced"],
  ["3537970831", "Choose Where To Land"],
  ["3472275628", "Dark Ages : Beasts and Monsters"],
  ["3771997038", "Dont Leave it Behind"],
  ["3400548142", "Fabled Cervidae"],
  ["3546441029", "Fuel Economy (Continued)"],
  ["3674332861", "Giddy-Up 2 - Continued"],
  ["3820121803", "Giddy-Up 2: Take Flight"],
  ["3317403790", "Ice Is Slippery"],
  ["3551839891", "Infestations Spawn in Darkness (Continued)"],
  ["3610547241", "LandingZone"],
  ["3037074487", "Linked Planters"],
  ["3821501825", "Map Expander"],
  ["3538082807", "Meals On Wheels - Continued"],
  ["3497911030", "Meatleaf"],
  ["2558978295", "More filters for animals\u0027 pen"],
  ["3453878341", "More Milkable and Shearable Animals"],
  ["3685058533", "Nice Plants Menu"],
  ["2985460903", "Outland - Toxic Forest"],
  ["3271115410", "Rails and Roads of the Rim (Continued)"],
  ["2260097569", "ReGrowth 2"],
  ["2981924439", "ReGrowth: Boiling"],
  ["2846919540", "Royal Thrumbos (Continued)"],
  ["3528503211", "Scattered Stones 1.7"],
  ["2503519676", "Some Like It Rotten"],
  ["3791374402", "Truly Anything in Hydroponics"],
  ["3534169351", "Use Bedrolls - Continued"]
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