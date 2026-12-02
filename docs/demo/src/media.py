"""README media from the live demo: 4 screenshots (docs/images/*.png) and 3 GIFs (docs/images/*.gif).

Run:  uv run --no-project --with playwright --with pillow python media.py [next-up] [live-data] [scan]
(no names = all; set TRIPHUB_URL to record another host)
Uses 1 demo seed and 1 demo AI call. Needs ffmpeg on PATH. Buttons are found by their labels, not by position.
"""
import os, shutil, subprocess, sys, time
from PIL import Image, ImageDraw, ImageFont
from playwright.sync_api import sync_playwright

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, '..', '..', '..'))
IMAGES = os.path.join(ROOT, 'docs', 'images')
WORK = os.path.join(HERE, 'media_frames')
URL = os.environ.get('TRIPHUB_URL', 'https://triphub.vectorlab.me/')
PARTS = set(sys.argv[1:]) or {'next-up', 'live-data', 'scan'}
FONT = os.path.join(ROOT, 'app', 'assets', 'fonts', 'IBMPlexSans-SemiBold.ttf')
W, H = 390, 844


class Gif:
    """Frames with display times; written at a constant frame rate."""

    def __init__(self, name):
        self.name, self.frames = name, []
        self.dir = os.path.join(WORK, name)
        shutil.rmtree(self.dir, ignore_errors=True)
        os.makedirs(self.dir)

    def add(self, page, sec, note=None):
        path = os.path.join(self.dir, f'{len(self.frames):05d}.png')
        page.screenshot(path=path)
        self.frames.append([path, sec, note])

    def save(self, fps=8, width=280):
        seq = os.path.join(self.dir, 'seq')
        os.makedirs(seq)
        font = ImageFont.truetype(FONT, 30)
        n, debt = 0, 0.0
        for path, sec, note in self.frames:
            debt += sec * fps
            k, debt = int(debt), debt - int(debt)
            if k < 1:
                continue
            im = Image.open(path).convert('RGB')
            if note:  # e.g. "AI reading… (sped up)"
                d = ImageDraw.Draw(im)
                box = d.textbbox((0, 0), note, font=font)
                w, h = box[2] - box[0] + 48, box[3] - box[1] + 30
                x, y = (im.width - w) // 2, im.height - h - 120
                d.rounded_rectangle((x, y, x + w, y + h), h // 2, fill=(31, 68, 104))
                d.text((x + 24, y + 13 - box[1]), note, font=font, fill='white')
            for _ in range(k):
                im.save(os.path.join(seq, f'{n:05d}.png'))
                n += 1
        out = os.path.join(IMAGES, self.name + '.gif')
        subprocess.run(['ffmpeg', '-y', '-loglevel', 'error', '-framerate', str(fps), '-i', os.path.join(seq, '%05d.png'),
                        '-vf', f'scale={width}:-1:flags=lanczos,split[a][b];[a]palettegen=stats_mode=diff[p];'
                               '[b][p]paletteuse=dither=bayer:bayer_scale=4:diff_mode=rectangle',
                        '-loop', '0', out], check=True)
        print(f'{self.name}.gif  {n / fps:.1f}s  {os.path.getsize(out) / 1e6:.2f} MB')


def main():
    shutil.rmtree(WORK, ignore_errors=True)
    with sync_playwright() as pw:
        b = pw.chromium.launch(channel='chrome', headless=True)
        ctx = b.new_context(viewport={'width': W, 'height': H}, device_scale_factor=2, has_touch=True)
        p = ctx.new_page()
        cdp = ctx.new_cdp_session(p)

        def labels():
            return p.evaluate("""() => [...document.querySelectorAll('flt-semantics')].map(e => {
                const r = e.getBoundingClientRect();
                return [(e.getAttribute('aria-label') || e.innerText || '').trim(), r.x, r.y, r.width, r.height]; })
                .filter(x => x[0] && x[3] > 0 && x[4] > 0)""")

        def find(prefix, exact=False):
            """Smallest on-screen element whose label starts with (or equals) prefix."""
            hits = [l for l in labels() if (l[0] == prefix if exact else l[0].startswith(prefix)) and -400 < l[2] < H + 400]
            return min(hits, key=lambda l: l[3] * l[4]) if hits else None

        def wait_for(prefix, sec=60, gif=None, speed=1.0, note=None):
            end = time.time() + sec
            while time.time() < end:
                hit = find(prefix)
                if hit and 0 <= hit[2] < H:
                    return hit
                t = time.time()
                if gif:
                    gif.add(p, 0, note)
                    gif.frames[-1][1] = max(time.time() - t, 0.25) / speed
                else:
                    p.wait_for_timeout(300)
            raise SystemExit(f'not found: {prefix!r}; on screen: {[l[0][:40] for l in labels()][:30]}')

        def tap(prefix, gif=None, exact=False, below=0):
            """Clicks the element, or a point [below] px under it (for an unlabeled image under a heading)."""
            hit = wait_for(prefix) if not exact else find(prefix, exact=True)
            x, y = hit[1] + hit[3] / 2, hit[2] + hit[4] / 2 + below
            if gif:
                gif.add(p, 0.5)
            p.mouse.click(x, y)

        def touch(kind, y=None):
            cdp.send('Input.dispatchTouchEvent', {'type': kind, 'touchPoints': [] if y is None else [{'x': 30, 'y': y}]})

        def scroll(delta, gif=None, step=14):
            """Drags the page by delta px (positive = down the page), pausing before release so it doesn't fling."""
            left = abs(delta)
            sign = 1 if delta > 0 else -1
            while left > 0:
                dist = min(left, 480)
                y = 720 if sign > 0 else 140
                touch('touchStart', y)
                y -= 20 * sign
                touch('touchMove', y)
                moved = 0
                while moved < dist:
                    d = min(step, dist - moved)
                    y -= d * sign
                    moved += d
                    touch('touchMove', y)
                    p.wait_for_timeout(16)
                    if gif:
                        gif.add(p, 1 / 14)
                p.wait_for_timeout(250)
                touch('touchMove', y)
                p.wait_for_timeout(60)
                touch('touchEnd')
                p.wait_for_timeout(250)
                left -= dist

        def scroll_to(prefix, target_y, gif=None):
            for _ in range(12):
                hit = find(prefix)
                if hit:
                    if abs(hit[2] - target_y) > 4:
                        scroll(int(hit[2] - target_y), gif)
                    return
                scroll(420, gif)
            raise SystemExit(f'never reached {prefix!r}')

        def shot(name):
            path = os.path.join(IMAGES, name + '.png')
            p.screenshot(path=path)
            Image.open(path).convert('RGB').save(path, optimize=True)
            print(name + '.png')

        def next_up():
            """next-up.gif: one tap into the demo; the trip opens with Next up and reminders."""
            g = Gif('next-up')
            wait_for('Try demo')
            g.add(p, 1.6)
            tap('Try demo', g)
            wait_for('Next up', 90, g, speed=4)
            p.wait_for_timeout(2500)
            g.add(p, 2.6)
            shot('overview')
            scroll(330, g)
            g.add(p, 2.2)
            g.save()

        def live_data():
            """reminders-checklist.png, timeline.png and live-data.gif (map, weather and FAA, down to Ideas)."""
            scroll_to('Checklist', 300)
            p.wait_for_timeout(600)
            shot('reminders-checklist')
            g = Gif('live-data')
            scroll_to('Itinerary', 300)
            p.wait_for_timeout(5000)  # weather and FAA arrive
            shot('timeline')
            g.add(p, 1.4)
            for _ in range(6):
                scroll(260, g)
                g.add(p, 1.1)
                if (hit := find('Ideas')) and hit[2] < 300:
                    break
            g.add(p, 1.4)
            g.save()

        def scan():
            """scan.gif and ai-scan.png: Add item, Flight, sample boarding pass, AI fills the form in amber."""
            g = Gif('scan')
            scroll(-6000)
            p.wait_for_timeout(800)
            g.add(p, 1.0)
            tap('Add item', g)
            p.wait_for_timeout(1200)
            g.add(p, 1.6)
            tap('Flight', g)
            p.wait_for_timeout(1500)
            g.add(p, 1.2)
            tap('Try with a sample ticket', g)
            p.wait_for_timeout(1500)
            g.add(p, 1.8)
            done = []
            p.on('response', lambda r: done.append(r.status) if ('/extract' in r.url and r.request.method == 'POST') else None)
            tap('Use sample: Boarding pass', g)
            t = time.time()
            while not done and time.time() - t < 60:
                f = time.time()
                g.add(p, 0, 'AI reading… (sped up)')
                g.frames[-1][1] = (time.time() - f) / 6  # the wait plays 6x faster
            print('extract', done, round(time.time() - t, 1), 's')
            if not done:
                raise SystemExit('the scan never started')
            p.wait_for_timeout(2500)
            g.add(p, 2.4)
            shot('ai-scan')
            scroll(260, g)
            g.add(p, 2.0)
            g.save()

        p.goto(URL)
        p.wait_for_timeout(9000)
        p.evaluate("document.querySelector('flt-semantics-placeholder')?.click()")
        p.wait_for_timeout(800)
        if 'next-up' in PARTS:
            next_up()
        else:
            tap('Try demo')
            wait_for('Next up', 90)
            p.wait_for_timeout(2500)
        if 'live-data' in PARTS:
            live_data()
        if 'scan' in PARTS:
            scan()
        b.close()
    shutil.rmtree(WORK, ignore_errors=True)


if __name__ == '__main__':
    main()
