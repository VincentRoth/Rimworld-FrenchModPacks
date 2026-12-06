using System.Text;
using System.Text.RegularExpressions;
using System.Xml;

// Inventaire rapide (lecture seule) des mods installés : métadonnées, volume de texte estimé, français embarqué.
// Lit ModsConfig.xml, le workshop et le dossier Mods du jeu ; n'écrit que le CSV passé en argument.
// Le volume est une estimation (≈ 0,8 x le nombre d'entrées de l'extracteur) : champs texte des defs/patchs + Keyed anglais.
const string Game = @"C:\Program Files (x86)\Steam\steamapps\common\RimWorld";
const string Workshop = @"C:\Program Files (x86)\Steam\steamapps\workshop\content\294100";
string cfg = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.UserProfile), @"AppData\LocalLow\Ludeon Studios\RimWorld by Ludeon Studios\Config\ModsConfig.xml");
string outCsv = args.Length > 0 ? args[0] : "inventory.csv";
// version du jeu installé (Version.txt : "1.7.5028 rev893") : dossiers, dépendances et LoadFolders lus pour cette version
var gameVer = Version.Parse(Regex.Match(File.ReadAllText(Path.Combine(Game, "Version.txt")), @"^\d+\.\d+").Value);
string gv = $"v{gameVer.Major}.{gameVer.Minor}";
Console.WriteLine($"Version du jeu : {gameVer}");

var active = new List<string>();
// "_steam" : suffixe ajouté par le jeu quand deux copies d'un mod portent le même packageId
{ var d = new XmlDocument(); d.Load(cfg); foreach (XmlNode n in d.SelectNodes("//activeMods/li")) active.Add(Regex.Replace(n.InnerText.Trim().ToLowerInvariant(), "_steam$", "")); }
var activeIdx = active.Select((p, i) => (p, i)).GroupBy(x => x.p).ToDictionary(g => g.Key, g => g.First().i);

var dirs = new List<(string dir, string src)>();
foreach (var d in Directory.GetDirectories(Workshop)) dirs.Add((d, "workshop"));
foreach (var d in Directory.GetDirectories(Path.Combine(Game, "Mods"))) dirs.Add((d, "local"));

var labelish = new Regex("(label|desc|text|message|letter|title|string|verb|gerund|adjective|noun|report|tip|singular|plural|greeting|baseDesc|fixedName|chant|lyrics)", RegexOptions.IgnoreCase);
var badName = new Regex("(path|tex|graphic|sound|class|tag|defname|key|color|shader|mask|icon|font|^li$)", RegexOptions.IgnoreCase);
var idLike = new Regex(@"^[A-Za-z0-9_\.\-]+$");

var sb = new StringBuilder();
string Q(string s) => "\"" + (s ?? "").Replace("\"", "'").Replace("\r", " ").Replace("\n", " ") + "\"";
sb.AppendLine(string.Join(";", new[]{"actif","ordre","packageId","nom","auteurs","source","dossier","deps","loadAfter","loadFoldersIfModActive","dll","defsTexte","patchsTexte","keyedEN","defInjEN","totalEstime","frDossiers","frKeyed","frKeyedCommun","frDefInj","frEstCouv","traductionPour","description","versions"}.Select(Q)));

int count = 0;
foreach (var (dir, src) in dirs)
{
    string about = Path.Combine(dir, "About", "About.xml");
    if (!File.Exists(about)) about = Path.Combine(dir, "About", "about.xml");
    if (!File.Exists(about)) continue;
    XmlDocument ad = new();
    try { ad.Load(about); } catch { continue; }
    var meta = ad.DocumentElement;
    string pid = meta.SelectSingleNode("packageId")?.InnerText.Trim().ToLowerInvariant() ?? "";
    if (pid == "") continue;
    string name = meta.SelectSingleNode("name")?.InnerText.Trim() ?? "";
    var authors = new List<string>();
    var a1 = meta.SelectSingleNode("author")?.InnerText.Trim(); if (!string.IsNullOrEmpty(a1)) authors.Add(a1);
    foreach (XmlNode n in meta.SelectNodes("authors/li")) authors.Add(n.InnerText.Trim());
    var deps = new HashSet<string>();
    foreach (XmlNode n in meta.SelectNodes("modDependencies/li/packageId|modDependenciesByVersion/" + gv + "/li/packageId")) deps.Add(n.InnerText.Trim().ToLowerInvariant());
    var la = new HashSet<string>();
    foreach (XmlNode n in meta.SelectNodes("loadAfter/li|loadAfterByVersion/" + gv + "/li")) la.Add(n.InnerText.Trim().ToLowerInvariant());
    string versions = string.Join(",", meta.SelectNodes("supportedVersions/li").Cast<XmlNode>().Select(n => n.InnerText.Trim()));
    string desc = meta.SelectSingleNode("description")?.InnerText ?? "";
    desc = Regex.Replace(desc, @"\[[^\]]*\]|<[^>]*>", " "); desc = Regex.Replace(desc, @"\s+", " ").Trim();
    if (desc.Length > 220) desc = desc[..220];

    // Dossiers chargés dans la version du jeu (toutes conditions supposées remplies)
    var folders = new List<string>(); var ifActive = new HashSet<string>();
    string lf = Path.Combine(dir, "LoadFolders.xml");
    bool usedLf = false;
    if (File.Exists(lf))
    {
        try
        {
            var ld = new XmlDocument(); ld.Load(lf);
            // comme le jeu : version du jeu, sinon la plus haute version déclarée inférieure, sinon "default"
            var v = ld.DocumentElement.SelectSingleNode(gv)
                ?? ld.DocumentElement.ChildNodes.OfType<XmlElement>()
                    .Select(e => (e, ver: e.Name.StartsWith("v") && Version.TryParse(e.Name[1..], out var x) ? x : null))
                    .Where(t => t.ver != null && t.ver <= gameVer).OrderByDescending(t => t.ver).Select(t => (XmlNode)t.e).FirstOrDefault()
                ?? ld.DocumentElement.SelectSingleNode("default");
            if (v != null)
            {
                usedLf = true;
                foreach (XmlElement li in v.SelectNodes("li"))
                {
                    var p = li.InnerText.Trim().TrimStart('/', '\\');
                    folders.Add(p == "" ? dir : Path.Combine(dir, p));
                    foreach (var att in new[] { "IfModActive", "IfModActiveAll" })
                        if (li.HasAttribute(att)) foreach (var x in li.GetAttribute(att).Split(',')) ifActive.Add(x.Trim().ToLowerInvariant());
                }
            }
        }
        catch { }
    }
    if (!usedLf)
    {
        folders.Add(dir);
        if (Directory.Exists(Path.Combine(dir, "Common"))) folders.Add(Path.Combine(dir, "Common"));
        var vers = Directory.GetDirectories(dir).Select(Path.GetFileName).Where(n => Regex.IsMatch(n, @"^\d\.\d+$"))
            .Select(n => (n, v: Version.Parse(n))).Where(x => x.v <= gameVer).OrderByDescending(x => x.v).ToList();
        if (vers.Count > 0) folders.Add(Path.Combine(dir, vers[0].n));
    }
    folders = folders.Where(Directory.Exists).Distinct(StringComparer.OrdinalIgnoreCase).ToList();

    int defsT = 0, patchT = 0, keyedEn = 0, defInjEn = 0, frKeyed = 0, frKeyedCommon = 0, frDefInj = 0, dll = 0;
    var frDirs = new List<string>(); var enKeys = new HashSet<string>(); var frKeys = new HashSet<string>();
    var transFor = new HashSet<string>();

    int CountXml(string file)
    {
        int c = 0;
        try
        {
            var d = new XmlDocument(); d.Load(file);
            foreach (XmlElement e in d.SelectNodes("//*[not(*)]"))
            {
                string t = e.InnerText.Trim(); if (t.Length == 0 || !t.Any(char.IsLetter)) continue;
                string n = e.LocalName;
                if (n == "li")
                {
                    var p = e.ParentNode as XmlElement;
                    if (p != null && (p.LocalName is "rulesStrings" or "rulesRaw" or "descriptions" or "labels" || (labelish.IsMatch(p.LocalName) && !badName.IsMatch(p.LocalName))) && t.Contains(' ')) c++;
                    continue;
                }
                if (!labelish.IsMatch(n) || badName.IsMatch(n)) continue;
                if (!t.Contains(' ') && (t.Contains('_') || Regex.IsMatch(t, "[a-z][A-Z]") || t is "true" or "false" || t.Contains('/'))) continue;
                c++;
            }
        }
        catch { }
        return c;
    }
    int CountLang(string file, HashSet<string> keys)
    {
        int c = 0;
        try { var d = new XmlDocument(); d.Load(file); foreach (XmlNode e in d.DocumentElement.ChildNodes) if (e is XmlElement el) { c++; keys?.Add(el.LocalName); } } catch { }
        return c;
    }

    foreach (var f in folders)
    {
        foreach (var sub in new[] { "Defs", "Patches" })
        {
            var p = Path.Combine(f, sub); if (!Directory.Exists(p)) continue;
            foreach (var x in Directory.EnumerateFiles(p, "*.xml", SearchOption.AllDirectories)) { int c = CountXml(x); if (sub == "Defs") defsT += c; else patchT += c; }
        }
        var asm = Path.Combine(f, "Assemblies"); if (Directory.Exists(asm)) dll += Directory.GetFiles(asm, "*.dll").Length;
        var lang = Path.Combine(f, "Languages");
        if (!Directory.Exists(lang)) continue;
        foreach (var ld in Directory.GetDirectories(lang))
        {
            string ln = Path.GetFileName(ld);
            bool en = ln.StartsWith("English", StringComparison.OrdinalIgnoreCase);
            bool fr = ln.StartsWith("French", StringComparison.OrdinalIgnoreCase) || ln.StartsWith("Fran", StringComparison.OrdinalIgnoreCase);
            if (!en && !fr) continue;
            if (fr) frDirs.Add(Path.GetRelativePath(dir, ld));
            foreach (var x in Directory.EnumerateFiles(Path.Combine(ld), "*.xml", SearchOption.AllDirectories))
            {
                bool keyed = x.Contains(@"\Keyed\", StringComparison.OrdinalIgnoreCase);
                bool inj = x.Contains(@"\DefInjected\", StringComparison.OrdinalIgnoreCase);
                if (en && keyed) keyedEn += CountLang(x, enKeys);
                else if (en && inj) defInjEn += CountLang(x, null);
                else if (fr && keyed) frKeyed += CountLang(x, frKeys);
                else if (fr && inj) frDefInj += CountLang(x, null);
            }
        }
        foreach (var t in Directory.GetFiles(lang, "French*.tar")) frDirs.Add(Path.GetRelativePath(dir, t));
    }
    frKeyedCommon = frKeys.Count(enKeys.Contains);
    int total = defsT + patchT + keyedEn + defInjEn;
    double cov = total == 0 ? 0 : Math.Min(1.0, (double)(frKeyedCommon + frDefInj) / total);
    // mod de traduction : français mais quasi pas de contenu propre
    if (frDirs.Count > 0 && defsT + keyedEn < 5) foreach (var x in ifActive.Concat(deps).Concat(la)) transFor.Add(x);

    bool isActive = activeIdx.TryGetValue(pid, out int ord);
    sb.AppendLine(string.Join(";", new[]{ isActive ? "1" : "0", isActive ? ord.ToString() : "", pid, name, string.Join(", ", authors), src, Path.GetFileName(dir),
        string.Join(",", deps), string.Join(",", la), string.Join(",", ifActive), dll.ToString(), defsT.ToString(), patchT.ToString(), keyedEn.ToString(), defInjEn.ToString(), total.ToString(),
        string.Join(" | ", frDirs.Distinct()), frKeyed.ToString(), frKeyedCommon.ToString(), frDefInj.ToString(), frDirs.Count > 0 ? cov.ToString("0.00", System.Globalization.CultureInfo.InvariantCulture) : "",
        string.Join(",", transFor), desc, versions }.Select(Q)));
    count++;
}
File.WriteAllText(outCsv, sb.ToString(), new UTF8Encoding(true));
Console.WriteLine($"{count} mods indexés, {active.Count} actifs dans ModsConfig -> {outCsv}");
