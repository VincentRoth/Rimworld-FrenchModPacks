// Collection Steam « Traductions françaises - Progression » (FrenchPack_Progression) : 75 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3579763743", "Alfred Ancient - Progression Storytellers"],
  ["3761967749", "Back For Vengeance"],
  ["3563882422", "Better Architect Menu"],
  ["3787736781", "Capture Expansion"],
  ["3770112044", "Character Development"],
  ["3761449697", "Chester Choose - Progression Storytellers"],
  ["3764123359", "Dannie Double - Progression Storytellers"],
  ["3771249138", "Decor into Styles"],
  ["3655992052", "Discoveries"],
  ["3706877822", "Floor Pipette Tool"],
  ["3728675951", "Footsteps"],
  ["3613068789", "Generally More Research"],
  ["3698099797", "Immersive Opening"],
  ["3567860027", "Loading Screen Repository"],
  ["3781130446", "Mojave Mask - Progression Storytellers"],
  ["3802068202", "No Wasted Education"],
  ["3729878405", "Node Research"],
  ["3613142246", "Pacing Manager"],
  ["3791277458", "Peto Progression - Progression Storytellers"],
  ["3418017359", "Progression: Agriculture"],
  ["3798845290", "Progression: Ammunition"],
  ["3798837810", "Progression: Arsenal"],
  ["3634874325", "Progression: Attire"],
  ["3819707781", "Progression: Bionics"],
  ["3301868772", "Progression: Core"],
  ["3763005969", "Progression: Drugs"],
  ["3590863552", "Progression: Education"],
  ["3690565613", "Progression: Factories"],
  ["3415411259", "Progression: Fantasy"],
  ["3771246586", "Progression: Furniture"],
  ["3239506998", "Progression: Genetics"],
  ["3522893553", "Progression: Gravship"],
  ["3783411735", "Progression: Hives"],
  ["3265298940", "Progression: Hospitality"],
  ["3424640315", "Progression: Kitchen"],
  ["3841675689", "Progression: Power"],
  ["3453408412", "Progression: Production"],
  ["3736402055", "Progression: Robotics"],
  ["3378384387", "Progression: Scenarios"],
  ["3292746186", "Progression: Storage"],
  ["3361425712", "Progression: Storytellers"],
  ["3253283971", "Progression: Temperature"],
  ["3753615736", "Progression: Therapy"],
  ["3841677765", "Progression: Vehicles"],
  ["3270214529", "Progression: Warrants"],
  ["3841676471", "Progression: Waste"],
  ["3841674396", "Progression: Water"],
  ["3810196312", "ProgressionLESS: Arsenal"],
  ["3810176363", "ProgressionLESS: Attire"],
  ["3820799089", "ProgressionLESS: Bionics"],
  ["3810105639", "ProgressionLESS: Drugs"],
  ["3810127874", "ProgressionLESS: Education"],
  ["3810260540", "ProgressionLESS: Factories"],
  ["3809942268", "ProgressionLESS: Furniture"],
  ["3809849840", "ProgressionLESS: Gravship"],
  ["3817000649", "ProgressionLESS: Hives"],
  ["3839211560", "ProgressionLESS: Hospitality"],
  ["3809918115", "ProgressionLESS: Kitchen"],
  ["3842017779", "ProgressionLESS: Power"],
  ["3810098832", "ProgressionLESS: Production"],
  ["3810118302", "ProgressionLESS: Robotics"],
  ["3809894741", "ProgressionLESS: Storage"],
  ["3839211300", "ProgressionLESS: Temperature"],
  ["3842017997", "ProgressionLESS: Vehicles"],
  ["3842017546", "ProgressionLESS: Waste"],
  ["3842018248", "ProgressionLESS: Water"],
  ["3696859196", "Resource Delivery Helper"],
  ["3629753146", "Restrict Undrawn Apparel"],
  ["3736785369", "Romina Ready - Progression Storytellers"],
  ["3740185419", "Storage Stats in Description"],
  ["3773691016", "Text Tool"],
  ["3760716715", "Trauma and Integrity"],
  ["3647618250", "Triumphant Research"],
  ["3745138223", "Victor Veto - Progression Storytellers"],
  ["3522102833", "Worldbuilder"]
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