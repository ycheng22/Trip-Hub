"""Records the live demo as scenes of 2x frames for compose.py: each entry is (file, seconds on screen, tap or None).

Run:  uv run --no-project --with playwright python record.py      (1 demo seed, 1 demo AI call)
Buttons are found by their labels, so small layout changes don't break it. Set TRIPHUB_URL to record another host.
"""
import json, os, time
from playwright.sync_api import sync_playwright

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(HERE, "frames")
URL = os.environ.get("TRIPHUB_URL", "https://triphub.vectorlab.me/")
W, H = 390, 844
os.makedirs(OUT, exist_ok=True)
for f in os.listdir(OUT):
    os.remove(os.path.join(OUT, f))
scenes, cur, n = {}, [], [0]

with sync_playwright() as pw:
    b = pw.chromium.launch(channel="chrome", headless=True)
    ctx = b.new_context(viewport={"width": W, "height": H}, device_scale_factor=2, has_touch=True)
    p = ctx.new_page()
    cdp = ctx.new_cdp_session(p)

    def scene(name):
        global cur
        cur = scenes.setdefault(name, [])

    def shot(sec, tap=None):
        name = f"{n[0]:05d}.jpg"
        n[0] += 1
        p.screenshot(path=os.path.join(OUT, name), type="jpeg", quality=93)
        cur.append((name, sec, tap))

    def live(sec, speed=1.0):
        """Real-time capture, played back [speed] times faster."""
        end = time.time() + sec
        while time.time() < end:
            t = time.time()
            shot(0)
            cur[-1] = (cur[-1][0], (time.time() - t) / speed, None)

    def labels():
        return p.evaluate("""() => [...document.querySelectorAll('flt-semantics')].map(e => {
            const r = e.getBoundingClientRect();
            return [(e.getAttribute('aria-label') || e.innerText || '').trim(), r.x, r.y, r.width, r.height]; })
            .filter(x => x[0] && x[3] > 0 && x[4] > 0)""")

    def find(prefix, exact=False):
        hits = [l for l in labels() if (l[0] == prefix if exact else l[0].startswith(prefix)) and -400 < l[2] < H + 400]
        return min(hits, key=lambda l: l[3] * l[4]) if hits else None

    def wait_for(prefix, sec=60, exact=False, film=0.0):
        """Waits until the element is on screen; with film > 0, records the wait sped up film times."""
        end = time.time() + sec
        while time.time() < end:
            hit = find(prefix, exact)
            if hit and 0 <= hit[2] < H:
                return hit
            if film:
                live(0.3, film)
            else:
                p.wait_for_timeout(300)
        raise SystemExit(f"not found: {prefix!r}")

    def tap(prefix, exact=False, below=0):
        hit = wait_for(prefix, exact=exact)
        x, y = hit[1] + hit[3] / 2, hit[2] + hit[4] / 2 + below
        shot(0.55, (x, y))
        p.mouse.click(x, y)

    def touch(kind, y=None):
        cdp.send("Input.dispatchTouchEvent", {"type": kind, "touchPoints": [] if y is None else [{"x": 30, "y": y}]})

    def scroll(delta, step=12, film=True):
        """Drags the page by delta px (positive = down the page) without a fling."""
        left, sign = abs(delta), (1 if delta > 0 else -1)
        while left > 0:
            dist = min(left, 480)
            y = 720 if sign > 0 else 140
            touch("touchStart", y)
            y -= 20 * sign
            touch("touchMove", y)
            moved = 0
            while moved < dist:
                d = min(step, dist - moved)
                y -= d * sign
                moved += d
                touch("touchMove", y)
                p.wait_for_timeout(16)
                if film:
                    shot(1 / 30)
            p.wait_for_timeout(250)
            touch("touchMove", y)
            p.wait_for_timeout(60)
            touch("touchEnd")
            p.wait_for_timeout(200)
            left -= dist

    def scroll_to(prefix, target_y, step=12):
        for _ in range(12):
            hit = find(prefix)
            if hit:
                if abs(hit[2] - target_y) > 4:
                    scroll(int(hit[2] - target_y), step)
                return
            scroll(420, step)
        raise SystemExit(f"never reached {prefix!r}; on screen: {[l[0][:50] for l in labels()]}")

    p.goto(URL)
    p.wait_for_timeout(9000)
    p.evaluate("document.querySelector('flt-semantics-placeholder')?.click()")
    p.wait_for_timeout(800)

    scene("login"); wait_for("Try demo"); shot(2.2); tap("Try demo"); wait_for("Next up", 90, film=1.6)
    p.wait_for_timeout(2500)
    scene("trip"); shot(4.0); scroll(300); shot(3.4)
    scene("check"); scroll_to("Checklist", 140); shot(1.0); p.wait_for_timeout(300)
    p.screenshot(path=os.path.join(HERE, "check.png"))
    shot(4.0)
    scene("map"); scroll_to("Itinerary", 330); p.wait_for_timeout(3000); shot(3.6)
    p.screenshot(path=os.path.join(HERE, "map.png"))
    scene("timeline"); scroll(380); shot(5.5)
    p.screenshot(path=os.path.join(HERE, "timeline.png"))
    scene("more"); scroll_to("Ferry Building", 230, step=24); shot(1.6)
    scene("scan")
    tap("Add item"); live(1.0); shot(0.6)
    tap("Flight"); p.wait_for_timeout(1500); shot(1.0)
    tap("Try with a sample ticket"); p.wait_for_timeout(2000); shot(2.2)
    p.screenshot(path=os.path.join(HERE, "pick.png"))
    scene("ai")
    sent, done = [], []
    is_scan = lambda r: "/extract" in r.url and r.method == "POST"
    p.on("request", lambda r: sent.append(1) if is_scan(r) else None)
    p.on("response", lambda r: done.append(r.status) if is_scan(r.request) else None)
    tap("Use sample: Boarding pass")
    t = time.time()
    while not done and time.time() - t < 90:
        if not sent and time.time() - t > 5:
            raise SystemExit(f"scan did not start; on screen: {[l[0][:40] for l in labels()][:20]}")
        live(0.6, 6)
    print("extract", done, round(time.time() - t, 1))
    scene("filled"); live(1.0); p.wait_for_timeout(4000); scroll(200, film=False); shot(4.5)
    p.screenshot(path=os.path.join(HERE, "filled.png"))
    b.close()

json.dump(scenes, open(os.path.join(HERE, "rec.json"), "w"))
print({k: round(sum(x[1] for x in v), 1) for k, v in scenes.items()}, round(sum(x[1] for v in scenes.values() for x in v), 1))
