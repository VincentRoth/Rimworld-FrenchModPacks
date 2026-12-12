// Collection Steam « Traductions françaises - Médecine et implants » (FrenchPack_Medecine) : 39 mods attendus, generes le 2026-12-12.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["2563152474", "[RH2] BCD: First Aid"],
  ["2879835262", "Anima Bionics - Forked"],
  ["3593889602", "Anima Reproductives"],
  ["3535848372", "Bioform Matrix"],
  ["2912653769", "Biosculpter Pod and Neural Supercharger Variations"],
  ["3272451634", "BioSculptingPlus (Continued)"],
  ["2937201140", "Choose Your Medicine"],
  ["3587732096", "Crypto Bionics [Forked]"],
  ["2896207870", "Death Rattle Continued [1.2+]"],
  ["1665403571", "Elite Bionics Framework"],
  ["2008970276", "EPOE-Forked: Royalty DLC expansion"],
  ["1949064302", "Expanded Prosthetics and Organ Engineering - Forked"],
  ["2576257954", "Faster Biosculpter Pod"],
  ["2892332913", "Flush Biosculpter Tuning"],
  ["1204502413", "Harvest Organs Post Mortem Continued"],
  ["2714095848", "Healer Mech Serum Choice"],
  ["2413690575", "Injured Carry"],
  ["3223443793", "Integrated Implants"],
  ["3734635893", "Integrated Implants - Crypto Bionics Modular Compatibility"],
  ["3733014537", "Integrated Implants - EPOE Modular Compatibility"],
  ["3625986522", "Integrated Implants Organ Conversion"],
  ["2592535960", "Letter Permanent Injury"],
  ["2937012139", "Life Support Continued [1.1+]"],
  ["2898001855", "Malnutrition Reworked"],
  ["3705179186", "Medical Expansion - Vaccines"],
  ["2056706586", "Medical System Expansion 2"],
  ["3550702277", "Mod Medicine Patch 1.6"],
  ["3241945459", "More Archotech Garbage - Craftable Fragments (Continued)"],
  ["3241944893", "More Archotech Garbage (Continued)"],
  ["2646064233", "More Archotech Implants"],
  ["3575015788", "More Useful Injection"],
  ["3841754802", "No One Left Bleeding"],
  ["2567364887", "Reclaim, Reuse, Recycle (Continued)"],
  ["2040207011", "Remove All Bodyparts (Continued)"],
  ["3217675412", "Selective Bioregeneration"],
  ["3766330903", "Self Surgery"],
  ["3311902091", "Tending Takes Time"],
  ["3509488682", "Therapy (Continued)"],
  ["3262173908", "Visible Cybernetics"]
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