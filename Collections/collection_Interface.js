// Collection Steam « Traductions françaises - Interface » (FrenchPack_Interface) : 100 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3559591864", "[DR] Where\u0027s My Treasure"],
  ["3753101034", "[UR] Better Filter for Storage, Clothes and Food Restrictions"],
  ["3794072113", "[UR] Mark Book Status"],
  ["3761873351", "Apparel Policy Builder"],
  ["3697920753", "Architect Menu Optimizer"],
  ["2056012179", "Automatic Night Owl"],
  ["2470434195", "Bad Leather Category"],
  ["3248501544", "Batch Install"],
  ["3558407174", "Bed Ownership Tools"],
  ["3626737803", "Better Work Tab"],
  ["935982361", "Better Workbench Management"],
  ["3663410182", "BetterSliders Continued"],
  ["3559292908", "Bulk Load For Transporters"],
  ["3775253009", "Busywork"],
  ["2725863762", "Celsius"],
  ["3072081544", "Celsius Patches"],
  ["3521312241", "Cherry Picker"],
  ["3688400757", "Clean Command Bar"],
  ["2275655161", "Clothing Sorter"],
  ["3203269467", "Colored deep resources"],
  ["2913588675", "Corpse info"],
  ["3743959668", "Designations Tooltip"],
  ["3520772933", "Drop All Inventory (Continued)"],
  ["3224751808", "Drug Safety Filters Reborn"],
  ["1446523594", "Dubs Mint Menus"],
  ["1926923167", "Extra Alerts"],
  ["3790129900", "Facial Animation Performance Patch"],
  ["1678847247", "Graphics Settings"],
  ["3525070588", "Ground Targeter"],
  ["2340773428", "Grouped Pawns Lists"],
  ["2799728059", "Haul Mined Chunks"],
  ["3535493439", "History Auto Cleaner"],
  ["2023661266", "I Clearly Have Enough! (Continued)"],
  ["3547866455", "Improved Map Search"],
  ["3211635205", "Improved Need Indicator"],
  ["3776660810", "Info Card Plus"],
  ["3677669154", "Ingredient Threshold"],
  ["1516158345", "Interaction Bubbles"],
  ["3647833135", "Interaction-Area Settings"],
  ["3690087113", "Inventory Management"],
  ["3524716849", "Keyz\u0027 Allow Utilities"],
  ["3595196942", "Knick Knacks - Let your colonists decorate!"],
  ["3212476920", "Linkables Info Expanded"],
  ["3535481557", "Loading Progress"],
  ["3550944748", "Log After Def Error (Continued)"],
  ["3288440994", "LWM\u0027s Fuel Filter (Continued)"],
  ["3837808142", "Mech Group Rename \u0026 Caravan List"],
  ["3769804600", "Mine Sight"],
  ["3752932665", "Modern Notifications"],
  ["3773922864", "Mutator and Landmark Defs for Cherry Picker"],
  ["3520130671", "Nice Bill Tab"],
  ["3721023311", "Nice Bill Tab - Expansion"],
  ["1414302321", "Numbers"],
  ["2882785661", "Ore Overlay"],
  ["3692227939", "Pawn Compatibility Editor"],
  ["3839580086", "PAWN DEPTH ORDER"],
  ["3667931113", "Pawn Editor Forked"],
  ["3829549663", "Pick Up and Haul - Continued"],
  ["3768069893", "Pillar Planner"],
  ["3740513557", "Preset Work Schedules"],
  ["1994006442", "PriorityMaster"],
  ["3513846773", "Quality Colors (Continued)"],
  ["3252220145", "Quick Area"],
  ["1434137894", "RandomPlus"],
  ["2558042766", "Realistic Rooms Rewritten"],
  ["2692669482", "Relevant Stats In Description"],
  ["2868392160", "Research Reinvented"],
  ["2832684885", "Resize Architect Info"],
  ["1508850027", "RimHUD"],
  ["1713367505", "RimSaves"],
  ["3407965871", "Room Quality Colors"],
  ["2478833213", "RPG Style Inventory Revamped"],
  ["2209393954", "RWLayout"],
  ["3562729067", "Save File Compression"],
  ["3486341728", "Schedule Everything!"],
  ["3508618083", "Search Option"],
  ["3778002533", "Semi Random Research:P-Fork Continued"],
  ["3008486548", "Show Days to Rot in Info Window"],
  ["2920370783", "Show Known Techprints"],
  ["3218690663", "Show Mod Updates"],
  ["3232415388", "SimpleCameraSetting"],
  ["3742689571", "Sleek Work Schedule Tab"],
  ["1504723424", "Smart Speed"],
  ["2245161494", "Some more jobs"],
  ["3739927574", "Some more jobs Compatibility Add-On"],
  ["3727983758", "Spellbook"],
  ["3479566439", "Stats"],
  ["2362707956", "Stop, Drop, And Roll! [BAL]"],
  ["2798767227", "Stuff List (Continued)"],
  ["3665368418", "Tactical Crawling"],
  ["3525414162", "TD Enhancement Pack - Continued"],
  ["3747582914", "Team All Skills"],
  ["2588873455", "UI Not Included: Customizable UI Overhaul"],
  ["3544479431", "Undraft After Tucking Enhanced"],
  ["3506573327", "Useful Marks"],
  ["3774189110", "Vanilla Search Bars"],
  ["3716914639", "Vivid Rim - Needs Tab"],
  ["2290406586", "Weapons Sorter"],
  ["974066449", "WeaponStats"],
  ["2258431182", "What\u0027s That Mod"]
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