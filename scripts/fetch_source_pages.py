import re
import html
import urllib.request
from html.parser import HTMLParser


class TextExtractor(HTMLParser):
    def __init__(self):
        super().__init__()
        self.parts = []
        self.skip = False

    def handle_starttag(self, tag, attrs):
        attrs = dict(attrs)
        if tag in ("script", "style"):
            self.skip = True
        if tag == "img":
            src = attrs.get("src", "")
            alt = attrs.get("alt", "")
            self.parts.append(f"[IMG:{src}|{alt}]")

    def handle_endtag(self, tag):
        if tag in ("script", "style"):
            self.skip = False
        if tag in ("p", "div", "br", "li", "h1", "h2", "h3", "h4", "tr", "td", "th"):
            self.parts.append("\n")

    def handle_data(self, data):
        if not self.skip:
            t = data.strip()
            if t:
                self.parts.append(t + " ")


def decode(raw: bytes) -> str:
    for enc in ("euc-kr", "cp949", "utf-8"):
        try:
            return raw.decode(enc)
        except UnicodeDecodeError:
            continue
    return raw.decode("utf-8", errors="replace")


def extract_main(text: str) -> str:
    for pattern in (
        r'class="sub_content"[^>]*>(.*?)</div>\s*</div>\s*</div>',
        r'class="content[^"]*"[^>]*>(.*?)</div>',
        r'id="content[^"]*"[^>]*>(.*?)</div>',
    ):
        m = re.search(pattern, text, re.I | re.S)
        if m:
            p = TextExtractor()
            p.feed(m.group(1)[:12000])
            out = re.sub(r"\n\s*\n", "\n", "".join(p.parts))
            return re.sub(r" +", " ", out).strip()
    return ""


ids = [
    "sub01_01", "sub01_01_new", "sub01_02", "sub01_02_new", "sub01_03", "sub01_03_new",
    "sub01_04", "sub01_04_new", "sub01_05", "sub01_05_new", "sub01_06", "sub01_06_new",
    "sub01_07", "sub01_07_new", "sub01_08", "sub01_08_new", "sub01_09", "sub01_09_new",
    "sub01_10", "sub01_10_new",
]

for page_id in ids:
    url = f"https://www.thegracechurch.co.kr/www.contents.asp?id={page_id}"
    try:
        req = urllib.request.Request(url, headers={"User-Agent": "Mozilla/5.0"})
        raw = urllib.request.urlopen(req, timeout=20).read()
        text = decode(raw)
        title_m = re.search(r"<title>(.*?)</title>", text, re.I | re.S)
        title = re.sub(r"\s+", " ", html.unescape(title_m.group(1))) if title_m else "?"
        snippet = extract_main(text)
        print(f"=== {page_id} ===")
        print(f"TITLE: {title}")
        print(snippet[:1200] if snippet else "(no content extracted)")
        print()
    except Exception as e:
        print(f"=== {page_id} ERR {e} ===")
        print()
