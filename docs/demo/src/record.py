"""Records the live demo as scenes of 2x frames: each entry is (file, seconds on screen, tap position or None)."""
import json, os, time
from playwright.sync_api import sync_playwright

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "frames")
os.makedirs(OUT, exist_ok=True)
for f in os.listdir(OUT):
    os.remove(os.path.join(OUT, f))
scenes, cur, n = {}, [], [0]

with sync_playwright() as pw:
    b = pw.chromium.launch(channel="chrome", headless=True)
    ctx = b.new_context(viewport={"width": 390, "height": 844}, device_scale_factor=2, has_touch=True)
    p = ctx.new_page()
    p.goto("https://triphub.vectorlab.me/")
    p.wait_for_timeout(10000)

    def scene(name):
        global cur
        cur = scenes.setdefault(name, [])

    def shot(sec, tap=None):
        name = f"{n[0]:05d}.jpg"
        n[0] += 1
        p.screenshot(path=os.path.join(OUT, name), type="jpeg", quality=93)
        cur.append((name, sec, tap))

    def live(sec, speed=1.0):
        """Real-time capture."""
        end = time.time() + sec
        while time.time() < end:
            t = time.time()
            shot(0)
            cur[-1] = (cur[-1][0], (time.time() - t) / speed, None)

    def tap(x, y):
        shot(0.55, (x, y))
        p.mouse.click(x, y)

    cdp = ctx.new_cdp_session(p)

    def touch(kind, y=None):
        cdp.send("Input.dispatchTouchEvent", {"type": kind, "touchPoints": [] if y is None else [{"x": 60, "y": y}]})

    def scroll(total, step=12):
        left = total
        while left > 0:
            dist = min(left, 520)
            y = 700
            touch("touchStart", y)
            y -= 20
            touch("touchMove", y)
            moved = 0
            while moved < dist:
                d = min(step, dist - moved)
                y -= d
                moved += d
                touch("touchMove", y)
                p.wait_for_timeout(25)
                shot(1 / 30)
            p.wait_for_timeout(300)
            touch("touchMove", y)
            p.wait_for_timeout(60)
            touch("touchEnd")
            left -= dist

    scene("login"); shot(2.2); tap(195, 338); live(4.5, 1.6)
    p.wait_for_timeout(7000)
    scene("trip"); shot(4.0); scroll(220); shot(3.4)
    scene("check"); scroll(480); shot(1.0); p.wait_for_timeout(300)
    p.screenshot(path=os.path.join(HERE, "check.png"))
    shot(4.0)
    scene("map"); scroll(560); shot(3.6)
    p.screenshot(path=os.path.join(HERE, "map.png"))
    scene("timeline"); scroll(380); shot(5.5)
    p.screenshot(path=os.path.join(HERE, "timeline.png"))
    scene("more"); scroll(1400, 24); shot(1.6)
    scene("scan")
    tap(310, 800); live(1.0); shot(0.6)
    tap(120, 468); p.wait_for_timeout(1500); shot(1.0)
    tap(195, 216); p.wait_for_timeout(3000); shot(2.2)
    p.screenshot(path=os.path.join(HERE, "pick.png"))
    scene("ai")
    done = []
    p.on("response", lambda r: done.append(r.status) if ("extract" in r.url and r.request.method == "POST") else None)
    tap(190, 490)
    t = time.time()
    while not done and time.time() - t < 90:
        live(0.6, 6)
    print("extract", done, round(time.time() - t, 1))
    scene("filled"); live(1.0); p.wait_for_timeout(5000); shot(4.5)
    p.screenshot(path=os.path.join(HERE, "filled.png"))
    b.close()

json.dump(scenes, open(os.path.join(HERE, "rec.json"), "w"))
print({k: round(sum(x[1] for x in v), 1) for k, v in scenes.items()}, round(sum(x[1] for v in scenes.values() for x in v), 1))
