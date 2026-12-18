"""ui.py <regex>: read an Android UI dump (uiautomator, stdin) and print the centre "x y" of the first node whose text or
content-desc matches the regex (case-insensitive), for `adb shell input tap`. Nothing printed when none does."""
import re, sys
xml = sys.stdin.read()
pat = re.compile(sys.argv[1], re.I)
for n in re.finditer(r"<node [^>]*>", xml):
    a = dict(re.findall(r'([\w-]+)="([^"]*)"', n.group(0)))
    if pat.search(a.get("text", "")) or pat.search(a.get("content-desc", "")):
        m = re.match(r"\[(\d+),(\d+)\]\[(\d+),(\d+)\]", a.get("bounds", ""))
        if m:
            x1, y1, x2, y2 = map(int, m.groups()); print((x1 + x2) // 2, (y1 + y2) // 2); break
