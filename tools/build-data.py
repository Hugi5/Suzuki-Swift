#!/usr/bin/env python3
"""Rebuilds the generated data. Run it from the repository root after changing any manual page.

manuals/<id>/bundle.json.gz  every page of a manual in one file, for text search and offline use
torque-names.json            the 3D map's part names in every language of the K12B manual
"""
import gzip, json, os, re
from html.parser import HTMLParser
from multiprocessing import Pool


def bundle(manual):
    folder = f"manuals/{manual}/pages/"
    pages = {}
    for name in sorted(os.listdir(folder)):
        if name.endswith(".html"):
            with open(folder + name, encoding="utf8") as f:
                pages[name[:-5]] = f.read().replace("&#13;", "").replace("\r", "")
    data = json.dumps(pages, ensure_ascii=False, separators=(",", ":")).encode()
    path = f"manuals/{manual}/bundle.json.gz"
    with open(path + ".tmp", "wb") as f:
        f.write(gzip.compress(data, 9, mtime=0))
    os.replace(path + ".tmp", path)
    return manual, len(pages), os.path.getsize(path)


class FirstCells(HTMLParser):
    """Collects table rows as lists of cell texts."""
    def __init__(self):
        super().__init__()
        self.rows, self.cell = [], None

    def handle_starttag(self, tag, attrs):
        if tag == "tr":
            self.rows.append([])
        elif tag in ("td", "th") and self.rows:
            self.cell = []

    def handle_data(self, data):
        if self.cell is not None:
            self.cell.append(data)

    def handle_endtag(self, tag):
        if tag in ("td", "th") and self.cell is not None:
            self.rows[-1].append(re.sub(r"\s+", " ", "".join(self.cell).replace("\xa0", " ")).strip())
            self.cell = None


def rows(manual, page):
    p = FirstCells()
    with open(f"manuals/{manual}/pages/{manual.upper()}{page}.html", encoding="utf8") as f:
        p.feed(f.read())
    # Data rows start with a part name followed by a torque.
    return [r for r in p.rows if len(r) > 1 and re.match(r"\D*\d", r[1]) and "N·m" != r[1]]


def numbers(text):
    return [float(n) for n in re.findall(r"\d+(?:\.\d+)?", text.replace(",", "."))]


def torque_names(manuals):
    specs = json.load(open("torques.json", encoding="utf8"))
    pages = list(dict.fromkeys(s["file"][8:15] for s in specs))
    out = {}
    for m in manuals:
        if m["id"][3:] != "ap70a" or m["lang"] == "en":
            continue
        names, skipped = [], 0
        for page in pages:
            en, tr = rows("aenap70a", page), rows(m["id"], page)
            mine = [s for s in specs if s["file"][8:15] == page]
            for s in mine:
                i = next(i for i, r in enumerate(en) if r[0].replace("*", "").strip() == s["part"] and r[1] == s["nm"])
                ok = len(en) == len(tr) and numbers(tr[i][1]) == numbers(en[i][1])
                en[i] = ["", ""]  # each row is used once
                names.append(tr[i][0].replace("*", "").strip() if ok else s["part"])
                skipped += not ok
        toc = json.load(open(f"manuals/{m['id']}/toc.json", encoding="utf8"))
        out[m["lang"]] = {"parts": names, "sections": {t["title"].split(" - ")[0]: t["title"] for t in toc}}
        print(m["lang"], "names", len(names), "left in English", skipped)
    with open("torque-names.json", "w", encoding="utf8") as f:
        json.dump(out, f, ensure_ascii=False, separators=(",", ":"))


if __name__ == "__main__":
    manuals = json.load(open("manuals.json", encoding="utf-8-sig"))
    torque_names(manuals)
    with Pool() as pool:
        for manual, count, size in pool.imap(bundle, [m["id"] for m in manuals]):
            print(manual, count, "pages", size // 1024, "KB")
