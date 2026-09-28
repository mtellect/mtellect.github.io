"""LinkedIn banner generator — 1584x396, inspo: cream + tape badge + maroon serif + gold swoosh."""
from PIL import Image, ImageDraw, ImageFont, ImageFilter

W, H = 1584, 396
CREAM = (255, 253, 235)
MAROON = (92, 26, 11)
GOLD = (245, 184, 0)
BADGE_BG = (62, 48, 38)
BADGE_FG = (245, 197, 66)
DARK = (46, 32, 22)

img = Image.new("RGB", (W, H), CREAM)
d = ImageDraw.Draw(img)

def font(bold, size):
    if bold:
        for p in ["/System/Library/Fonts/Supplemental/Georgia Bold.ttf",
                  "/System/Library/Fonts/Georgia Bold.ttf",
                  "/System/Library/Fonts/Supplemental/Georgia.ttf"]:
            try: return ImageFont.truetype(p, size)
            except Exception: pass
    else:
        for p in ["/System/Library/Fonts/Supplemental/Georgia.ttf",
                  "/System/Library/Fonts/Helvetica.ttc"]:
            try: return ImageFont.truetype(p, size)
            except Exception: pass
    return ImageFont.load_default()

# --- badge (torn-tape look: dark rounded rect, top-left) ---
bx, by, bh = 70, 52, 64
badge_text = "</>  Full-Stack Product Engineer"
fb = font(True, 28)
bw = int(d.textlength(badge_text, font=fb)) + 56
d.rounded_rectangle([bx, by, bx + bw, by + bh], radius=4, fill=BADGE_BG)
d.text((bx + 28, by + 14), badge_text, font=fb, fill=BADGE_FG)

# --- headline right side, maroon serif, 3 lines ---
f1 = font(True, 52)
lines = ["I Build Products", "From The Board", "To The Cloud."]
x0, y0 = 800, 66
for i, ln in enumerate(lines):
    d.text((x0, y0 + i * 68), ln, font=f1, fill=MAROON)

# --- gold swoosh: single curved loop like inspo ---
sy = y0 + 3 * 68 + 10
pts1 = [(x0 + 30 + i * 8, sy - int(6 * (i / 50)) + int(4 * ((i - 25) / 25) ** 2)) for i in range(52)]
d.line(pts1, fill=GOLD, width=9, joint="curve")
pts2 = [(x0 + 130 + i * 7, sy + 24 - int(4 * (i / 50)) + int(3 * ((i - 25) / 25) ** 2)) for i in range(52)]
d.line(pts2, fill=GOLD, width=9, joint="curve")

# --- sub-line under badge ---
fs = font(False, 26)
d.text((bx + 4, by + bh + 22), "Flutter  •  Native  •  Backend  •  12+ yrs",
       font=fs, fill=(110, 90, 70))

# --- dark blurred bottom edge ---
band = Image.new("RGB", (W, 110), DARK)
band = band.filter(ImageFilter.GaussianBlur(28))
img.paste(band, (0, H - 78))

img.save("/Users/mapps/PlayGround/my_portfolio/assets/linkedin_banner.png")
print("saved linkedin_banner.png", img.size)
