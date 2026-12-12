// Collection Steam « Traductions françaises - Production et travail » (FrenchPack_Production) : 33 mods attendus, generes le 2026-12-12.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3357749890", "[ARY] Automatic Stump Chopping [1.5 to 1.7]"],
  ["3253521389", "[SYR] Harvest Yield (Continued)"],
  ["3497961373", "[WYD] Worthless Junk (Adjusted)"],
  ["2237396205", "Advanced Hydroponics"],
  ["3539744423", "All Production Gives XP"],
  ["3642530169", "Auto Analyze"],
  ["3781513621", "Axen\u0027s Power Priority"],
  ["2195986094", "Best Mix (Continued)"],
  ["3203274131", "Better ground-penetrating scanner"],
  ["2882290089", "Butcher Rotten"],
  ["2795998250", "Craft with Color"],
  ["2011655761", "De-generalize Work"],
  ["3577612742", "Extracted Psilocap"],
  ["2898826891", "Harvest When Butchering"],
  ["2799728059", "Haul Mined Chunks"],
  ["3620637509", "Hemomaterials"],
  ["3378091537", "Improved Auto Slaughter"],
  ["3713340324", "Marketable Craftsmanship"],
  ["3610712721", "Mining Priority (Continued)"],
  ["3734307960", "More Useful Materials"],
  ["3736684728", "More Useful Materials Expansion"],
  ["3735362309", "More Useful Materials VFEFactory Patch"],
  ["3235960401", "Move Interaction Cell"],
  ["3329433117", "Mushroom Beer"],
  ["2009825774", "No Job Authors"],
  ["3042484788", "Onimods - Cloth Weaving"],
  ["2981320663", "Randomised Stone Refinery V2"],
  ["3571149838", "Recipes of the Rim"],
  ["2873628478", "Skilled Refueling"],
  ["2873284405", "Skilled Slaughtering"],
  ["3555971231", "Talias Brewery"],
  ["3550640375", "Talias Furnaces"],
  ["2801452324", "Vanilla Fix: Haul After Slaughter"]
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