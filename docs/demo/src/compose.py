import json, os, subprocess
from PIL import Image, ImageDraw, ImageFont

H = os.path.dirname(os.path.abspath(__file__))
W_, H_, FPS = 1920, 1080, 30
# Dusk theme: Deep navy, grey text, peach accent, Mist background; IBM Plex Sans from the app.
NAVY, INK, MUTE, ORANGE, BG = (31, 68, 104), (31, 68, 104), (63, 76, 90), (224, 163, 142), (230, 239, 246)
APP = os.path.join(H, "..", "..", "..", "app")
F = lambda s, b=False: ImageFont.truetype(os.path.join(APP, "assets", "fonts", f"IBMPlexSans-{'Bold' if b else 'Regular'}.ttf"), s)
SKY = [(17, 38, 63), (24, 54, 85), (44, 85, 128), (80, 97, 143), (142, 122, 155), (224, 163, 142)]
SKY_STOPS = [0, 0.26, 0.54, 0.74, 0.89, 1]
rec = json.load(open(os.path.join(H, "rec.json")))
icon = Image.open(os.path.join(APP, "web", "icons", "Icon-512.png")).convert("RGBA")

CAP = {
    "login": ("Try it in one tap", ["No sign-up. Every visitor gets", "a private copy of a sample trip."]),
    "trip": ("Know what is next", ["A live countdown to the next deadline,", "and every reminder in one list."]),
    "check": ("Pack with a checklist", ["Tick, recolor, add or remove notes."]),
    "map": ("See the route", ["Drawn on a bundled map.", "No map service needed."]),
    "timeline": ("Live weather and FAA status", ["Both airports' forecast, real airport", "delays, and times in local time zones."]),
    "more": ("The whole trip, day by day", ["Flights, parking, rental car, hotels", "and places to visit."]),
    "scan": ("Let AI read the ticket", ["Photo or screenshot in,", "flight details out."]),
    "ai": ("Let AI read the ticket", ["Reading… (sped up)"]),
    "filled": ("You confirm every field", ["Reminders only fire for times", "you have confirmed."]),
}
PH, PW = 980, int(980 * 780 / 1688)
PX, PY = 1290, (H_ - PH) // 2
mask = Image.new("L", (PW, PH), 0)
ImageDraw.Draw(mask).rounded_rectangle((0, 0, PW - 1, PH - 1), 38, fill=255)


def base(title, lines):
    im = Image.new("RGB", (W_, H_), BG)
    d = ImageDraw.Draw(im)
    im.paste(icon.resize((64, 64), Image.LANCZOS), (130, 90), icon.resize((64, 64), Image.LANCZOS))
    d.text((212, 98), "TripHub", font=F(36, True), fill=NAVY)
    d.rectangle((130, 428, 210, 436), fill=ORANGE)
    d.text((126, 452), title, font=F(70, True), fill=INK)
    for i, l in enumerate(lines):
        d.text((130, 566 + i * 58), l, font=F(42), fill=MUTE)
    d.text((130, 950), "triphub.vectorlab.me", font=F(32, True), fill=NAVY)
    d.rounded_rectangle((PX - 14, PY - 14, PX + PW + 13, PY + PH + 13), 50, fill=(20, 28, 40))
    return im


def sky():
    """The login screen's dusk gradient, top to bottom."""
    col = Image.new("RGB", (1, H_))
    for y in range(H_):
        t = y / (H_ - 1)
        i = max(k for k in range(len(SKY_STOPS) - 1) if SKY_STOPS[k] <= t)
        f = (t - SKY_STOPS[i]) / (SKY_STOPS[i + 1] - SKY_STOPS[i])
        col.putpixel((0, y), tuple(round(a + (b - a) * f) for a, b in zip(SKY[i], SKY[i + 1])))
    return col.resize((W_, H_))


def card(kind):
    im = sky()
    d = ImageDraw.Draw(im)
    c = lambda y, t, f, col="white": d.text((W_ / 2, y), t, font=f, fill=col, anchor="mm")
    im.paste(icon.resize((190, 190), Image.LANCZOS), (W_ // 2 - 95, 210), icon.resize((190, 190), Image.LANCZOS))
    c(490, "TripHub", F(120, True))
    c(610, "Every detail of a flight trip in one place", F(50), (230, 239, 246))
    if kind == "end":
        c(740, "triphub.vectorlab.me", F(64, True), (255, 214, 190))
        c(860, "Flutter, FastAPI, Firestore, Cloud Run, Cloudflare Pages", F(36), (230, 239, 246))
    else:
        c(740, "Recorded on the live demo with sample data", F(34), (230, 239, 246))
    return im


out = os.path.join(H, "triphub-demo.mp4")
ff = subprocess.Popen(["ffmpeg", "-y", "-loglevel", "error", "-f", "rawvideo", "-pix_fmt", "rgb24", "-s", f"{W_}x{H_}", "-r", str(FPS),
                       "-i", "-", "-c:v", "libx264", "-preset", "slow", "-crf", "21", "-pix_fmt", "yuv420p", "-movflags", "+faststart", out],
                      stdin=subprocess.PIPE)
last = None


def emit(im, k=1):
    global last
    raw = im.tobytes()
    for _ in range(k):
        ff.stdin.write(raw)
    last = im


def fade(to, k=10):
    if last is None:
        return
    a = last
    for i in range(1, k + 1):
        ff.stdin.write(Image.blend(a, to, i / (k + 1)).tobytes())


total = sum(s for v in rec.values() for _, s, _ in v)
fixed = 8.6  # title + end
rest = 60 - total - fixed
t = card("title")
emit(t, int(4.0 * FPS))
debt, prev_title = 0.0, None
for name, shots in rec.items():
    title, lines = CAP[name]
    bg = base(title, lines)
    first = True
    for fn, sec, tap in shots:
        debt += sec * FPS
        k = int(debt)
        if k < 1:
            continue
        debt -= k
        ph = Image.open(os.path.join(H, "frames", fn)).convert("RGB").resize((PW, PH), Image.LANCZOS)
        if tap:
            s = PW / 390
            ov = Image.new("RGBA", ph.size, (0, 0, 0, 0))
            x, y = tap[0] * s, tap[1] * s
            ImageDraw.Draw(ov).ellipse((x - 26, y - 26, x + 26, y + 26), fill=(224, 163, 142, 140), outline=(200, 110, 80, 255), width=4)
            ph = Image.alpha_composite(ph.convert("RGBA"), ov).convert("RGB")
        im = bg.copy()
        im.paste(ph, (PX, PY), mask)
        if first and title != prev_title:
            fade(im, 8)
        first = False
        emit(im, k)
    prev_title = title
e = card("end")
fade(e)
emit(e, int((4.6 + max(0, rest - 0.3 * 9)) * FPS))
ff.stdin.close()
ff.wait()
print(os.path.getsize(out) / 1e6)
