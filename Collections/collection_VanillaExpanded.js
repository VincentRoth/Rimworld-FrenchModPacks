// Collection Steam « Traductions françaises - Vanilla Expanded » (FrenchPack_VanillaExpanded) : 165 mods attendus, generes le 2026-12-09.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3561818306", "[AB] VRE - Sanguophage: More Hemogen Recipes"],
  ["3537360590", "[FM] Furniture Expanded Pack"],
  ["2868553818", "[FM] Items Expanded Pack"],
  ["3503325204", "[KB] Aquacrops in Hydroponics - Vanilla Plants Expanded More Plants"],
  ["3522181690", "Advanced Polyamory Beds"],
  ["3770638828", "Aspirations Reset Patch"],
  ["3822713111", "Chemfuel Appliances (forked)"],
  ["3781429189", "Craftable VFEE armors"],
  ["3771248988", "Decor into Props"],
  ["3341104907", "Dryads \u0026 Gauranlen Trees Rework + Vanilla Ideology Expanded - Dryads: Compatibility - Greater Dryads"],
  ["3536153812", "Eventide Warcasket"],
  ["3432956417", "Gerrymon\u0027s Cannibal Style"],
  ["3788600107", "Gerrymon\u0027s Misc Props: Adult Life"],
  ["3772571876", "Gerrymon\u0027s Misc Props: Dungeon"],
  ["3780458386", "Gerrymon\u0027s Misc Props: Graveyard"],
  ["3825410203", "Gerrymon\u0027s Misc Props: Market"],
  ["2765741088", "Helixien Gas Boiler"],
  ["2770815124", "Helixien Gas Brazier"],
  ["2829208414", "Helixien Gas Production"],
  ["3451325196", "Laser Weapons: Re-Examined"],
  ["3748548815", "Modern Empire Tab"],
  ["3813857865", "More Phytokin Xenotypes"],
  ["3167021055", "More Prop Categories"],
  ["3687039048", "No Factory Floor Requirement"],
  ["2965126598", "Nonlethal Genome Excavator"],
  ["3455926746", "Non-Lethal: Re-Examined"],
  ["3636270694", "Outpost Manager"],
  ["3241842758", "PropagandaAndManifestos"],
  ["3409642185", "Psychic conception tweak (VRE Highmate Patch)"],
  ["3453919173", "Security: Re-Examined"],
  ["3681298244", "Simple Immersion - VBE Coffees and Teas"],
  ["3403049681", "Simple Weapon Aptitudes for VRE - Hussars"],
  ["2288125657", "Vanilla Achievements Expanded"],
  ["2871933948", "Vanilla Animals Expanded"],
  ["2366589898", "Vanilla Animals Expanded — Endangered"],
  ["2858079457", "Vanilla Animals Expanded — Royal Animals"],
  ["2962126499", "Vanilla Animals Expanded — Waste Animals"],
  ["3342412435", "Vanilla Anomaly Expanded - Insanity"],
  ["1814987817", "Vanilla Apparel Expanded"],
  ["2521176396", "Vanilla Apparel Expanded — Accessories"],
  ["1814988282", "Vanilla Armour Expanded"],
  ["3268401022", "Vanilla Aspirations Expanded"],
  ["2775017012", "Vanilla Backgrounds Expanded"],
  ["2861806869", "Vanilla Backstories Expanded"],
  ["2193152410", "Vanilla Books Expanded"],
  ["2186560858", "Vanilla Brewing Expanded"],
  ["2275449762", "Vanilla Brewing Expanded - Coffees and Teas"],
  ["2792917473", "Vanilla Chemfuel Expanded"],
  ["3380695249", "Vanilla Christmas Expanded"],
  ["2134308519", "Vanilla Cooking Expanded"],
  ["3590516685", "Vanilla Cooking Expanded - Bakery"],
  ["3455694362", "Vanilla Cooking Expanded - Haute"],
  ["2134312965", "Vanilla Cooking Expanded - Stews"],
  ["2158539170", "Vanilla Cooking Expanded - Sushi"],
  ["1938420742", "Vanilla Events Expanded"],
  ["2023507013", "Vanilla Expanded Framework"],
  ["2787850474", "Vanilla Factions Expanded - Classical"],
  ["3025493377", "Vanilla Factions Expanded - Deserters"],
  ["2938820380", "Vanilla Factions Expanded - Empire"],
  ["3309003431", "Vanilla Factions Expanded - Insectoids 2"],
  ["3444347874", "Vanilla Factions Expanded - Medieval 2"],
  ["2723801948", "Vanilla Factions Expanded - Pirates"],
  ["2052918119", "Vanilla Factions Expanded - Settlers"],
  ["3079786283", "Vanilla Factions Expanded - Tribals"],
  ["1914064942", "Vanilla Fishing Expanded"],
  ["3334272487", "Vanilla Food Variety Expanded"],
  ["1718190143", "Vanilla Furniture Expanded"],
  ["2608762624", "Vanilla Furniture Expanded - Architect"],
  ["1968134023", "Vanilla Furniture Expanded - Art"],
  ["3686924415", "Vanilla Furniture Expanded - Factory"],
  ["1957158779", "Vanilla Furniture Expanded - Farming"],
  ["1718191613", "Vanilla Furniture Expanded - Medical Module"],
  ["2062943477", "Vanilla Furniture Expanded - Power"],
  ["1880253632", "Vanilla Furniture Expanded - Production"],
  ["2102143149", "Vanilla Furniture Expanded - Props and Decor"],
  ["1845154007", "Vanilla Furniture Expanded - Security"],
  ["2028381079", "Vanilla Furniture Expanded - Spacer Module"],
  ["2801160906", "Vanilla Genetics Expanded"],
  ["2810324444", "Vanilla Genetics Expanded - More Lab Stuff"],
  ["1888705256", "Vanilla Hair Expanded"],
  ["2877699803", "Vanilla Helixien Gas Expanded"],
  ["2666998627", "Vanilla Ideology Expanded - Anima Theme"],
  ["2720631512", "Vanilla Ideology Expanded - Dryads"],
  ["2567387768", "Vanilla Ideology Expanded - Hats and Rags"],
  ["2636329500", "Vanilla Ideology Expanded - Memes and Structures"],
  ["2564895018", "Vanilla Ideology Expanded - Relics and Artifacts"],
  ["3194606539", "Vanilla Ideology Expanded - Sophian Style"],
  ["2573138902", "Vanilla Ideology Expanded - Splits and Schisms"],
  ["2920385763", "Vanilla Nutrient Paste Expanded"],
  ["2957616010", "Vanilla Nutrient Paste Expanded: MiniGrinder"],
  ["3530651481", "Vanilla Nutrient Paste Expanded: Reimagined Progression"],
  ["2688941031", "Vanilla Outposts Expanded"],
  ["3658808349", "Vanilla Outposts Expanded - Factory Add-On"],
  ["2873841790", "Vanilla Outposts Expanded: Additional Outposts"],
  ["3641051132", "Vanilla Outposts Expanded: Delivery On Demand"],
  ["3797520500", "Vanilla Outposts Expanded: QOL"],
  ["3639689727", "Vanilla Outpots Expanded: Settings for Towns"],
  ["2826922787", "Vanilla Persona Weapons Expanded"],
  ["2134308522", "Vanilla Plants Expanded"],
  ["2497914485", "Vanilla Plants Expanded - Auto Plow Patch"],
  ["3748351639", "Vanilla Plants Expanded - Flowers"],
  ["2748889667", "Vanilla Plants Expanded - More Plants"],
  ["3006389281", "Vanilla Plants Expanded - Mushrooms"],
  ["2198652536", "Vanilla Plants Expanded - Succulents"],
  ["3618306875", "Vanilla Quests Expanded - Ancients"],
  ["3461526070", "Vanilla Quests Expanded - Cryptoforge"],
  ["3497226454", "Vanilla Quests Expanded - Deadlife"],
  ["3733951755", "Vanilla Quests Expanded - Drone Factory"],
  ["3411401573", "Vanilla Quests Expanded - The Generator"],
  ["2975771801", "Vanilla Races Expanded - Android"],
  ["3067715093", "Vanilla Races Expanded - Archon"],
  ["3042690053", "Vanilla Races Expanded - Fungoid"],
  ["2901424072", "Vanilla Races Expanded - Genie"],
  ["2995385834", "Vanilla Races Expanded - Highmate"],
  ["2893586390", "Vanilla Races Expanded - Hussar"],
  ["3260509684", "Vanilla Races Expanded - Insector"],
  ["3114453100", "Vanilla Races Expanded - Lycanthrope"],
  ["2927323805", "Vanilla Races Expanded - Phytokin"],
  ["3164798809", "Vanilla Races Expanded - Pigskin"],
  ["2963116383", "Vanilla Races Expanded - Sanguophage"],
  ["2880990495", "Vanilla Races Expanded - Saurid"],
  ["3531912428", "Vanilla Races Expanded - Starjack"],
  ["2983471725", "Vanilla Races Expanded - Waster"],
  ["3850550231", "Vanilla Ranching Expanded"],
  ["3155781848", "Vanilla Recycling Expanded"],
  ["3400246558", "Vanilla Skills Expanded"],
  ["2439736083", "Vanilla Social Interactions Expanded"],
  ["2149702069", "Vanilla Storytellers Expanded - Perry Persistent"],
  ["3215569151", "Vanilla Storytellers Expanded - Winston Waves"],
  ["3202046258", "Vanilla Temperature Expanded"],
  ["2016436324", "Vanilla Textures Expanded"],
  ["2493234474", "Vanilla Textures Expanded - Variations"],
  ["2785616901", "Vanilla Trading Expanded"],
  ["2296404655", "Vanilla Traits Expanded"],
  ["1814383360", "Vanilla Weapons Expanded"],
  ["3287469135", "Vanilla Weapons Expanded - Bioferrite"],
  ["2375692535", "Vanilla Weapons Expanded - Coilguns"],
  ["2454918139", "Vanilla Weapons Expanded - Frontier"],
  ["2194472657", "Vanilla Weapons Expanded - Grenades"],
  ["3283751362", "Vanilla Weapons Expanded - Heavy - Reloading Patch (Continued)"],
  ["2329126791", "Vanilla Weapons Expanded - Heavy Weapons"],
  ["1989352844", "Vanilla Weapons Expanded - Laser"],
  ["2419690698", "Vanilla Weapons Expanded - Makeshift"],
  ["2454918354", "Vanilla Weapons Expanded - Non-Lethal"],
  ["1906780517", "Vanilla Weapons Expanded - Quickdraw"],
  ["2454918552", "Vanilla Weapons Expanded - Tribal"],
  ["3708068232", "VFE Factories: Buffs and tweaks"],
  ["3695050918", "VFE Factory - Vacstone Drill Patch"],
  ["3242627097", "VFE Insectoids Equipment"],
  ["3543381828", "VFE Insectoids Equipment - Craftable Patch"],
  ["3424828762", "VFE Insectoids2: Buffs and tweaks"],
  ["3612525913", "VFE Pack for Adaptive Storage Framework"],
  ["3589998503", "VFE Pirates - More Warcaskets"],
  ["3836295446", "VFE Tribals - Starting Cornerstones"],
  ["3738362387", "VFE Tribals Cornerstone Search"],
  ["3667753684", "VFE:C Addon - Double Tents [FORKED RELISTED]"],
  ["3456687807", "VFE-Deserters: Remote Deadlife IED"],
  ["3580928545", "VGE-Quality Is More Effective"],
  ["3634124647", "VOE - Progression Mining Patch"],
  ["3739328159", "VQE - Drone Factory Add-On"],
  ["3674061051", "VQE Ancients Craftable"],
  ["3618343502", "VQE Ancients: Rebalance and tweaks"],
  ["3164818545", "VRE Android Factions"],
  ["3546703911", "VRE Insector rebalanced"],
  ["2916405546", "VSIE - Rational Trait Development"]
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