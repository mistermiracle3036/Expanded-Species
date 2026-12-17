"""Active species families for Expanded Species (REQUESTS 2967).

Active = every catalog species a Live mod registers today (shared_species.json `provides` in current/ zips),
the whole evolution family of each, plus the row 2956 evolutions set. A family is walked through catalog links
(definition `evolutions[].into` and `evolvesFrom[].species`) AND through Crystal's own evolution lines (the
imported ROM data), so Leafeon and Sylveon are one family through Eevee.

    python -I active_families.py [--json out.json]
"""
import json, os, re, sys, zipfile

PORT = r"C:\Users\dwitt\gen1recomp-work"
VANILLA = os.path.join(os.environ["APPDATA"], "pokemon-love2d", "crystal", "data", "generated", "pokemon.lua")
# Row 2956 (developer 2026-12-16): the 21 ordinary evolutions + 6 babies, minus what waits on the developer.
ROW_2956 = ["MAGNEZONE", "LICKILICKY", "RHYPERIOR", "TANGROWTH", "ELECTIVIRE", "MAGMORTAR", "YANMEGA", "LEAFEON",
            "GLACEON", "SYLVEON", "GLISCOR", "MAMOSWINE", "PORYGON_Z", "WEAVILE", "AMBIPOM", "FARIGIRAF",
            "DUDUNSPARCE", "TOGEKISS", "MISMAGIUS", "AZURILL", "BONSLY", "MIME_JR", "HAPPINY", "MUNCHLAX", "MANTYKE",
            # Developer 2026-12-17: Wyrdeer "1) yes" (20 Psyshield Bash uses, row 2961); Honchkrow "2) animated art"
            # (row 2962).
            "WYRDEER", "HONCHKROW"]
# Held by an open developer question. None open since 2026-12-17.
HELD = set()


def vanilla_edges():
    text = open(VANILLA, encoding="utf-8").read()
    edges, name = [], None
    for line in text.splitlines():
        m = re.match(r"^  ([A-Z0-9_]+) = \{", line)
        if m:
            name = m.group(1)
            continue
        m = re.search(r'into = "([A-Z0-9_]+)"', line)
        if m and name:
            edges.append((name, m.group(1)))
    return edges


def catalog():
    cat = json.load(open(os.path.join(PORT, "exchange", "species", "catalog.json"), encoding="utf-8"))
    by_reg = {}
    for e in cat["entries"]:
        by_reg.setdefault(e["registry_id"], e)
    return cat, by_reg


def def_path(e):
    slug, form = e["entry_key"].split(":")[1], e["entry_key"].split(":")[2]
    name = slug if form == "default" else f"{slug}-{form}"
    return name, os.path.join(PORT, "exchange", "species", "definitions", name + ".lua")


def catalog_edges(by_reg):
    edges = []
    for rid, e in by_reg.items():
        name, p = def_path(e)
        if not os.path.exists(p):
            continue
        t = open(p, encoding="utf-8").read()
        for into in re.findall(r'into\s*=\s*"([A-Z0-9_]+)"', t):
            edges.append((rid, into))
        for m in re.finditer(r"evolvesFrom\s*=\s*\{(.*?)\}\s*\}", t, re.S):
            for frm in re.findall(r'species\s*=\s*"([A-Z0-9_]+)"', m.group(1)):
                edges.append((frm, rid))
    return edges


def in_use():
    used = {}
    for z in sorted(os.listdir(os.path.join(PORT, "current"))):
        if not z.endswith(".zip"):
            continue
        with zipfile.ZipFile(os.path.join(PORT, "current", z)) as zf:
            for n in zf.namelist():
                if n.endswith("shared_species.json") and n.count("/") <= 1:
                    for p in json.loads(zf.read(n)).get("provides", []):
                        used.setdefault(p["registry_id"], []).append(z.rsplit("-", 1)[0])
    return used


def main():
    cat, by_reg = catalog()
    adj = {}
    for a, b in vanilla_edges() + catalog_edges(by_reg):
        adj.setdefault(a, set()).add(b)
        adj.setdefault(b, set()).add(a)
    used = in_use()
    seeds = set(used) | set(ROW_2956)
    active, seen = set(), set()
    for s in seeds:
        stack = [s]
        while stack:
            x = stack.pop()
            if x in seen:
                continue
            seen.add(x)
            if x in by_reg:
                active.add(x)
            stack.extend(adj.get(x, ()))
    held = sorted(active & HELD)
    active -= HELD
    fam_only = sorted(active - set(used) - set(ROW_2956))
    print(f"in use today: {len(used)}; row 2956: {len(ROW_2956)}; active: {len(active)}; held: {held}")
    print("added by families only:", " ".join(fam_only))
    missing = [r for r in active if not os.path.exists(def_path(by_reg[r])[1])]
    print("no definition file:", missing)
    out = {"catalog_revision": cat.get("catalog_revision"), "in_use": {k: sorted(v) for k, v in sorted(used.items())},
           "active": sorted(active), "held": held}
    if "--json" in sys.argv:
        with open(sys.argv[sys.argv.index("--json") + 1], "w", encoding="utf-8", newline="\n") as f:
            json.dump(out, f, indent=1)
            f.write("\n")


if __name__ == "__main__":
    main()
