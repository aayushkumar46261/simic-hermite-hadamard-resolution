import urllib.request
import json

def get_json(url):
    req = urllib.request.Request(url, headers={"User-Agent": "ResearchAgent/1.0"})
    with urllib.request.urlopen(req, timeout=15) as resp:
        return json.loads(resp.read().decode("utf-8"))

print("=== Forward citations of W2550254735 (Simic 2018, Krag. J. Math. 42(3), 349-356) ===")
data = get_json("https://api.openalex.org/works?filter=cites:W2550254735&per-page=50")
print(f"Total citing works in OpenAlex: {data['meta']['count']}")
for i, w in enumerate(data["results"], 1):
    src = ((w.get("primary_location") or {}).get("source") or {}).get("display_name")
    authors = ", ".join(a["author"]["display_name"] for a in (w.get("authorships") or [])[:4])
    print(f"{i:2d}. ({w.get('publication_year')}) [{src}] {w.get('title')} -- {authors} | DOI: {w.get('doi')}")

print("\n=== Other works by Slavko Simic mentioning Hermite-Hadamard ===")
data2 = get_json("https://api.openalex.org/works?search=Simic+Hermite-Hadamard&per-page=20")
for i, w in enumerate(data2["results"], 1):
    authors = ", ".join(a["author"]["display_name"] for a in (w.get("authorships") or [])[:3])
    if "imi" in authors.lower():
        src = ((w.get("primary_location") or {}).get("source") or {}).get("display_name")
        print(f"{i:2d}. ({w.get('publication_year')}) [{src}] {w.get('title')} -- {authors} | Cited: {w.get('cited_by_count')} | DOI: {w.get('doi')}")
