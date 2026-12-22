import urllib.request
import json

targets = [
    ("Simic & BM 2020 (Math)", "https://api.openalex.org/works?filter=doi:10.3390/math8081248"),
    ("Simic & BM 2020 (Sym)", "https://api.openalex.org/works?filter=doi:10.3390/sym12010117"),
    ("Simic & BM 2021 (JIA)", "https://api.openalex.org/works?filter=doi:10.1186/s13660-021-02605-y"),
    ("Simic 2021 (Simpson Revisited)", "https://api.openalex.org/works?filter=doi:10.1142/s0219876221500110"),
    ("Gomez 2026", "https://api.openalex.org/works?filter=doi:10.64721/p5wc8f59"),
    ("Unified Sharp 2026", "https://api.openalex.org/works?filter=doi:10.1155/jom/8417191"),
]

for label, url in targets:
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "DeepAudit/1.0"})
        d = json.loads(urllib.request.urlopen(req, timeout=15).read().decode("utf-8"))
        if d["results"]:
            w = d["results"][0]
            ab_inv = w.get("abstract_inverted_index") or {}
            if ab_inv:
                pairs = sorted((pos, word) for word, positions in ab_inv.items() for pos in positions)
                ab = " ".join(word for _, word in pairs)
            else:
                ab = "(no abstract)"
            print(f"=== {label}: {w.get('title')} ({w.get('publication_year')}) ===")
            print(ab[:900])
            print()
    except Exception as e:
        print("ERR", label, e)
