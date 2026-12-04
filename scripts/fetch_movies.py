#!/usr/bin/env python3
"""Look up films on Wikipedia/Wikidata and download their posters.

Usage:
    scripts/fetch_movies.py "Galaxy Quest" "Elf (film)" ...
    scripts/fetch_movies.py --file titles.txt

Arguments are English Wikipedia article titles (use the disambiguated title,
e.g. "The Mummy (1999 film)"). For each one this:

  * downloads the article's infobox image (the poster) into posters/<slug>.<ext>
  * prints a JSON line with title, year, runtime, IMDb url and image filename

Only the Python standard library is used. Wikimedia asks API clients to send a
descriptive User-Agent; set MFAH_CONTACT to your email or GitHub URL.
"""

import argparse
import json
import os
import re
import sys
import time
import unicodedata
import urllib.parse
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
POSTERS = os.path.join(ROOT, "posters")
CONTACT = os.environ.get(
    "MFAH_CONTACT", "https://github.com/MoviesFromAHat/MoviesFromAHat.github.io"
)
USER_AGENT = f"MoviesFromAHat-poster-fetcher/1.0 ({CONTACT})"

MINUTE, SECOND, HOUR = "Q7727", "Q11574", "Q25235"


def get(url, params=None):
    if params:
        url += "?" + urllib.parse.urlencode(params)
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT})
    with urllib.request.urlopen(req, timeout=30) as resp:
        return resp.read()


def get_json(url, params):
    return json.loads(get(url, {**params, "format": "json"}))


def slugify(title):
    s = unicodedata.normalize("NFKD", title).encode("ascii", "ignore").decode()
    s = s.lower().replace("&", "and")
    return re.sub(r"[^a-z0-9]+", "-", s).strip("-")


def display_title(article):
    # "Elf (film)" -> "Elf", "The Mummy (1999 film)" -> "The Mummy"
    return re.sub(r"\s*\([^)]*\)$", "", article)


def wikipedia_page(article):
    data = get_json(
        "https://en.wikipedia.org/w/api.php",
        {
            "action": "query",
            "titles": article,
            "redirects": 1,
            "prop": "pageimages|pageprops",
            "piprop": "original",
            "pilicense": "any",  # posters are non-free; the default hides them
        },
    )
    page = next(iter(data["query"]["pages"].values()))
    if "missing" in page:
        raise LookupError("no such Wikipedia article")
    props = page.get("pageprops", {})
    if "disambiguation" in props:
        raise LookupError("article is a disambiguation page")
    return page


def wikidata_claims(qid):
    data = get_json(
        "https://www.wikidata.org/w/api.php",
        {"action": "wbgetentities", "ids": qid, "props": "claims"},
    )
    return data["entities"][qid]["claims"]


def claim_values(claims, prop):
    out = []
    for c in claims.get(prop, []):
        snak = c.get("mainsnak", {})
        if snak.get("snaktype") == "value":
            out.append(snak["datavalue"]["value"])
    return out


def runtime_minutes(claims):
    for v in claim_values(claims, "P2047"):
        amount = float(v["amount"])
        unit = v.get("unit", "").rsplit("/", 1)[-1]
        if unit == SECOND:
            amount /= 60
        elif unit == HOUR:
            amount *= 60
        elif unit != MINUTE:
            continue
        return round(amount)
    return None


def release_year(claims):
    years = [int(v["time"][1:5]) for v in claim_values(claims, "P577")]
    return min(years) if years else None


def fetch(article, overwrite=False):
    page = wikipedia_page(article)
    title = display_title(page["title"])
    qid = page.get("pageprops", {}).get("wikibase_item")
    claims = wikidata_claims(qid) if qid else {}
    imdb = next(iter(claim_values(claims, "P345")), None)

    img = None
    poster = page.get("original", {}).get("source")
    if poster:
        ext = os.path.splitext(urllib.parse.urlparse(poster).path)[1].lower()
        ext = ".jpg" if ext == ".jpeg" else ext
        img = slugify(title) + ext
        dest = os.path.join(POSTERS, img)
        if overwrite or not os.path.exists(dest):
            with open(dest, "wb") as f:
                f.write(get(poster))

    return {
        "article": page["title"],
        "title": title,
        "year": release_year(claims),
        "runtime": runtime_minutes(claims),
        "url": f"https://www.imdb.com/title/{imdb}/" if imdb else None,
        "img": img,
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n\n")[0])
    ap.add_argument("articles", nargs="*")
    ap.add_argument("--file", help="file with one Wikipedia article title per line")
    ap.add_argument("--overwrite", action="store_true", help="replace existing posters")
    args = ap.parse_args()

    articles = list(args.articles)
    if args.file:
        with open(args.file, encoding="utf-8") as f:
            articles += [line.strip() for line in f if line.strip()]
    if not articles:
        ap.error("give at least one article title")

    os.makedirs(POSTERS, exist_ok=True)
    failed = 0
    for article in articles:
        try:
            print(json.dumps(fetch(article, args.overwrite), ensure_ascii=False), flush=True)
        except Exception as e:  # keep going; report at the end
            failed += 1
            print(json.dumps({"article": article, "error": str(e)}), flush=True)
        time.sleep(0.2)
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
