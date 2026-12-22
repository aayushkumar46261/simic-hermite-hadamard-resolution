import urllib.request
import urllib.parse
import json
import xml.etree.ElementTree as ET


def get_json(url):
    req = urllib.request.Request(url, headers={"User-Agent": "DeepLiteratureAudit/1.0"})
    with urllib.request.urlopen(req, timeout=20) as resp:
        return json.loads(resp.read().decode("utf-8"))


def get_text(url):
    req = urllib.request.Request(url, headers={"User-Agent": "DeepLiteratureAudit/1.0"})
    with urllib.request.urlopen(req, timeout=20) as resp:
        return resp.read().decode("utf-8", errors="replace")


print("=== 1. OpenAlex: All works matching '1611.01905' or 'Some refinements of Hermite-Hadamard inequality and an open problem' ===")
d = get_json("https://api.openalex.org/works?search=" + urllib.parse.quote("Some refinements of Hermite-Hadamard inequality and an open problem") + "&per-page=10")
for w in d["results"]:
    print(f"  {w['id']} | {w.get('publication_year')} | cited={w.get('cited_by_count')} | {w.get('title')} | DOI={w.get('doi')}")

print("\n=== 2. OpenAlex: Works citing W2550254735 (checking abstracts for 'open', '1/4', 'alpha', 'sqrt', 'solved') ===")
cits = get_json("https://api.openalex.org/works?filter=cites:W2550254735&per-page=100")
print(f"  Total count: {cits['meta']['count']}")
for i, w in enumerate(cits["results"], 1):
    ab_inv = w.get("abstract_inverted_index") or {}
    words = " ".join(ab_inv.keys()).lower()
    flags = [k for k in ["open", "1/4", "quarter", "alpha", "sqrt", "solv", "answer", "0.181", "18128", "bullen", "sharp", "optimal"] if k in words]
    print(f"  {i:2d}. ({w.get('publication_year')}) {w.get('title')} | flags={flags}")

print("\n=== 3. OpenAlex: Search 'Bullen inequality' + 'best possible' / 'sharp' / 'optimal' ===")
for q in ["Bullen inequality sharp constant", "Bullen inequality best possible constant", "Hermite-Hadamard best possible linear combination endpoint midpoint"]:
    print(f"  -- Query: {q}")
    r = get_json("https://api.openalex.org/works?search=" + urllib.parse.quote(q) + "&per-page=8")
    for w in r["results"]:
        print(f"     ({w.get('publication_year')}) [c={w.get('cited_by_count')}] {w.get('title')} | {w.get('doi')}")

print("\n=== 4. OpenAlex: Slavko Simic works (2016-2026) mentioning Hermite, Hadamard, Bullen, Simpson, convex ===")
# Find author ID from W2550254735
w0 = get_json("https://api.openalex.org/works/W2550254735")
auth_id = w0["authorships"][0]["author"]["id"]
print(f"  Simic OpenAlex author ID: {auth_id}")
sw = get_json(f"https://api.openalex.org/works?filter=author.id:{auth_id.split('/')[-1]},publication_year:2016-2026&per-page=100&sort=publication_year:desc")
print(f"  Total Simic works 2016-2026: {sw['meta']['count']}")
for w in sw["results"]:
    t = (w.get("title") or "")
    if any(k in t.lower() for k in ["hermite", "hadamard", "bullen", "simpson", "open", "refinement", "convex", "integral"]):
        print(f"  - ({w.get('publication_year')}) [c={w.get('cited_by_count')}] {t} | {w.get('doi')}")

print("\n=== 5. arXiv API: Search for 'Hermite-Hadamard' AND ('Simic' OR 'Bullen' OR 'open problem' OR 'open question') ===")
aq = 'all:"Hermite-Hadamard" AND (all:Simic OR all:Bullen OR all:"open problem" OR all:"open question")'
xml_data = get_text("https://export.arxiv.org/api/query?search_query=" + urllib.parse.quote(aq) + "&max_results=25&sortBy=submittedDate&sortOrder=descending")
root = ET.fromstring(xml_data)
ns = {"a": "http://www.w3.org/2005/Atom"}
entries = root.findall("a:entry", ns)
print(f"  arXiv entries found: {len(entries)}")
for e in entries:
    aid = e.find("a:id", ns).text.split("/")[-1]
    pub = e.find("a:published", ns).text[:10]
    title = " ".join(e.find("a:title", ns).text.split())
    authors = ", ".join(a.find("a:name", ns).text for a in e.findall("a:author", ns))
    print(f"  - [{aid}] ({pub}) {title} -- {authors}")

print("\n=== 6. Crossref: Search '10.5937/kgjmath1803349s' citations & 'open problem' 'Hermite-Hadamard' ===")
cr = get_json("https://api.crossref.org/works?query.bibliographic=" + urllib.parse.quote("Simic Hermite-Hadamard open problem") + "&rows=10")
for item in cr["message"]["items"]:
    title = (item.get("title") or [""])[0]
    year = (item.get("issued", {}).get("date-parts", [[None]])[0] or [None])[0]
    print(f"  - ({year}) {title} | DOI={item.get('DOI')} | ref-by={item.get('is-referenced-by-count')}")
