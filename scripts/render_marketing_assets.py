from __future__ import annotations

import math
from pathlib import Path

from PIL import Image, ImageChops, ImageDraw, ImageFilter, ImageFont


ROOT = Path(__file__).resolve().parents[1]
ASSETS_DIR = ROOT / "assets"
ICON_DIR = ASSETS_DIR / "app-icon"
SCREENSHOT_DIR = ASSETS_DIR / "screenshots"
SOURCE_DIR = SCREENSHOT_DIR / "source"


BASE_WIDTH = 1290
BASE_HEIGHT = 2796


PALETTE = {
    "bg_top": (8, 11, 25),
    "bg_mid": (19, 16, 43),
    "bg_bottom": (31, 18, 45),
    "panel": (255, 255, 255, 24),
    "panel_soft": (255, 255, 255, 16),
    "outline": (255, 255, 255, 34),
    "white": (246, 247, 255),
    "white_soft": (202, 208, 233),
    "cyan": (147, 252, 238),
    "cyan_strong": (76, 226, 208),
    "violet": (108, 85, 252),
    "violet_soft": (92, 74, 224),
    "amber": (255, 193, 88),
    "ember": (248, 117, 92),
    "mist": (155, 182, 255),
}


FONT_REGULAR = "/System/Library/Fonts/Avenir.ttc"
FONT_DEMI = "/System/Library/Fonts/Avenir Next.ttc"
FONT_CONDENSED = "/System/Library/Fonts/Avenir Next Condensed.ttc"


def font(size: int, face: str = "regular") -> ImageFont.FreeTypeFont:
    path = {
        "regular": FONT_REGULAR,
        "demi": FONT_DEMI,
        "condensed": FONT_CONDENSED,
    }[face]
    return ImageFont.truetype(path, size=size)


def ensure_dirs() -> None:
    for path in [ICON_DIR, SCREENSHOT_DIR / "iphone-6.9", SCREENSHOT_DIR / "iphone-6.5", SOURCE_DIR]:
        path.mkdir(parents=True, exist_ok=True)


def rounded_panel(draw: ImageDraw.ImageDraw, box, radius, fill, outline=None, width=1):
    draw.rounded_rectangle(box, radius=radius, fill=fill, outline=outline, width=width)


def vertical_gradient(size, top_color, mid_color, bottom_color):
    width, height = size
    image = Image.new("RGBA", size)
    pixels = image.load()
    for y in range(height):
        t = y / max(1, height - 1)
        if t < 0.55:
            inner_t = t / 0.55
            c1, c2 = top_color, mid_color
        else:
            inner_t = (t - 0.55) / 0.45
            c1, c2 = mid_color, bottom_color
        color = tuple(int(c1[i] + (c2[i] - c1[i]) * inner_t) for i in range(3)) + (255,)
        for x in range(width):
            pixels[x, y] = color
    return image


def add_glow(base: Image.Image, center, radius, color, opacity):
    glow = Image.new("RGBA", base.size, (0, 0, 0, 0))
    draw = ImageDraw.Draw(glow)
    x, y = center
    r = radius
    draw.ellipse((x - r, y - r, x + r, y + r), fill=color + (opacity,))
    glow = glow.filter(ImageFilter.GaussianBlur(radius=int(radius * 0.38)))
    return Image.alpha_composite(base, glow)


def add_stars(draw: ImageDraw.ImageDraw, width: int, height: int, scale: float):
    stars = [
        (140, 148, 7),
        (236, 306, 5),
        (1032, 196, 8),
        (1134, 362, 4),
        (896, 492, 6),
        (108, 620, 4),
        (1170, 655, 5),
    ]
    for x, y, r in stars:
        px = int(x * scale)
        py = int(y * scale)
        pr = max(2, int(r * scale))
        draw.ellipse((px - pr, py - pr, px + pr, py + pr), fill=PALETTE["white"] + (160,))


def draw_text_block(draw, x, y, text, font_obj, fill, max_width, line_gap):
    words = text.split()
    lines = []
    current = ""
    for word in words:
        trial = word if not current else f"{current} {word}"
        if draw.textlength(trial, font=font_obj) <= max_width or not current:
            current = trial
        else:
            lines.append(current)
            current = word
    if current:
        lines.append(current)
    cursor_y = y
    for line in lines:
        draw.text((x, cursor_y), line, font=font_obj, fill=fill)
        bbox = draw.textbbox((x, cursor_y), line, font=font_obj)
        cursor_y = bbox[3] + line_gap
    return cursor_y


def screen_canvas(width: int, height: int) -> tuple[Image.Image, ImageDraw.ImageDraw, float]:
    scale = width / BASE_WIDTH
    image = vertical_gradient((width, height), PALETTE["bg_top"], PALETTE["bg_mid"], PALETTE["bg_bottom"])
    image = add_glow(image, (int(width * 0.82), int(height * 0.16)), int(220 * scale), (99, 72, 240), 150)
    image = add_glow(image, (int(width * 0.18), int(height * 0.75)), int(200 * scale), (60, 220, 206), 110)
    draw = ImageDraw.Draw(image, "RGBA")
    add_stars(draw, width, height, scale)
    return image, draw, scale


def draw_brand_header(draw, scale, label, headline, subhead):
    left = int(88 * scale)
    top = int(118 * scale)
    rounded_panel(
        draw,
        (left, top, left + int(250 * scale), top + int(54 * scale)),
        radius=int(27 * scale),
        fill=(255, 255, 255, 22),
        outline=(255, 255, 255, 30),
        width=max(1, int(2 * scale)),
    )
    draw.text((left + int(24 * scale), top + int(12 * scale)), label, font=font(int(27 * scale), "demi"), fill=PALETTE["cyan"])
    headline_top = top + int(106 * scale)
    next_y = draw_text_block(
        draw,
        left,
        headline_top,
        headline,
        font(int(96 * scale), "condensed"),
        PALETTE["white"],
        int(1110 * scale),
        int(10 * scale),
    )
    draw_text_block(
        draw,
        left,
        next_y + int(12 * scale),
        subhead,
        font(int(38 * scale), "regular"),
        PALETTE["white_soft"],
        int(1020 * scale),
        int(8 * scale),
    )


def draw_device_shell(draw, scale, width, height):
    left = int(74 * scale)
    top = int(760 * scale)
    right = width - int(74 * scale)
    bottom = height - int(92 * scale)
    rounded_panel(
        draw,
        (left, top, right, bottom),
        radius=int(68 * scale),
        fill=(6, 9, 20, 214),
        outline=(255, 255, 255, 46),
        width=max(2, int(3 * scale)),
    )
    rounded_panel(
        draw,
        (left + int(36 * scale), top + int(28 * scale), right - int(36 * scale), top + int(82 * scale)),
        radius=int(18 * scale),
        fill=(255, 255, 255, 8),
    )
    notch_w = int(256 * scale)
    notch_h = int(44 * scale)
    notch_x = (left + right - notch_w) // 2
    draw.rounded_rectangle(
        (notch_x, top + int(16 * scale), notch_x + notch_w, top + int(16 * scale) + notch_h),
        radius=int(22 * scale),
        fill=(0, 0, 0, 215),
    )
    return left, top, right, bottom


def draw_screen_background(image: Image.Image, shell, scale):
    left, top, right, bottom = shell
    mask = Image.new("L", image.size, 0)
    mask_draw = ImageDraw.Draw(mask)
    mask_draw.rounded_rectangle((left, top, right, bottom), radius=int(68 * scale), fill=255)

    screen = vertical_gradient((right - left, bottom - top), PALETTE["bg_top"], PALETTE["bg_mid"], PALETTE["bg_bottom"])
    screen = add_glow(screen, (int((right - left) * 0.78), int((bottom - top) * 0.18)), int(180 * scale), (95, 72, 242), 136)
    screen = add_glow(screen, (int((right - left) * 0.16), int((bottom - top) * 0.74)), int(170 * scale), (54, 220, 208), 94)
    composed = Image.new("RGBA", image.size, (0, 0, 0, 0))
    composed.paste(screen, (left, top))
    image.alpha_composite(composed)
    image.putalpha(ImageChops.lighter(image.getchannel("A"), mask))


def draw_nav(draw, shell, scale, title, right_icon=None):
    left, top, right, _ = shell
    nav_y = top + int(98 * scale)
    draw.text((left + int(58 * scale), nav_y), title, font=font(int(44 * scale), "demi"), fill=PALETTE["white"])
    if right_icon:
        icon_box = (right - int(114 * scale), nav_y - int(4 * scale), right - int(58 * scale), nav_y + int(52 * scale))
        rounded_panel(draw, icon_box, radius=int(16 * scale), fill=(255, 255, 255, 16), outline=(255, 255, 255, 26))
        draw.text((icon_box[0] + int(17 * scale), icon_box[1] + int(8 * scale)), right_icon, font=font(int(27 * scale), "demi"), fill=PALETTE["white"])


def panel(draw, x, y, w, h, radius, fill_alpha=220, outline_alpha=36, fill_rgb=(18, 22, 46)):
    rounded_panel(
        draw,
        (x, y, x + w, y + h),
        radius=radius,
        fill=fill_rgb + (fill_alpha,),
        outline=(255, 255, 255, outline_alpha),
        width=max(1, radius // 12),
    )


def draw_tabs(draw, shell, scale, active):
    left, _, right, bottom = shell
    tab_h = int(126 * scale)
    tab_y = bottom - tab_h
    panel(draw, left + int(22 * scale), tab_y + int(10 * scale), right - left - int(44 * scale), tab_h - int(20 * scale), int(34 * scale), 236, 28, (17, 20, 42))
    tabs = ["Ritual", "Archive", "Signals", "Pro"]
    tab_w = (right - left - int(110 * scale)) / 4
    for index, label in enumerate(tabs):
        x = left + int(56 * scale) + int(index * tab_w)
        is_active = label == active
        if is_active:
            rounded_panel(
                draw,
                (x - int(6 * scale), tab_y + int(24 * scale), x + int(tab_w) - int(12 * scale), tab_y + int(90 * scale)),
                radius=int(24 * scale),
                fill=(98, 243, 226, 32),
            )
        draw.text(
            (x + int(12 * scale), tab_y + int(42 * scale)),
            label,
            font=font(int(24 * scale), "demi"),
            fill=PALETTE["cyan"] if is_active else PALETTE["white_soft"],
        )


def draw_stat_card(draw, scale, x, y, title, value):
    w = int(292 * scale)
    h = int(116 * scale)
    panel(draw, x, y, w, h, int(28 * scale), 228, 34, (22, 27, 54))
    draw.text((x + int(22 * scale), y + int(20 * scale)), title.upper(), font=font(int(20 * scale), "demi"), fill=(255, 255, 255, 148))
    draw.text((x + int(22 * scale), y + int(48 * scale)), value, font=font(int(38 * scale), "demi"), fill=PALETTE["white"])


def draw_ritual_screen(draw, shell, scale):
    left, top, _, bottom = shell
    content_left = left + int(54 * scale)
    y = top + int(168 * scale)
    draw.text((content_left, y), "Subconscious Weather", font=font(int(54 * scale), "demi"), fill=PALETTE["white"])
    draw_text_block(
        draw,
        content_left,
        y + int(70 * scale),
        "Turn last night's dream into an instant forecast, recurring signals, and one ritual for the day.",
        font(int(24 * scale), "regular"),
        PALETTE["white_soft"],
        int(710 * scale),
        int(6 * scale),
    )

    stats_y = top + int(294 * scale)
    draw_stat_card(draw, scale, content_left, stats_y, "Streak", "5d")
    draw_stat_card(draw, scale, content_left + int(308 * scale), stats_y, "Free reads", "2")
    draw_stat_card(draw, scale, content_left + int(616 * scale), stats_y, "Entries left", "4")

    card_y = top + int(438 * scale)
    panel(draw, content_left, card_y, int(960 * scale), int(940 * scale), int(38 * scale), 228, 34, (19, 24, 50))
    draw.text((content_left + int(32 * scale), card_y + int(34 * scale)), "Log the dream", font=font(int(32 * scale), "demi"), fill=PALETTE["white"])

    tf_y = card_y + int(98 * scale)
    panel(draw, content_left + int(28 * scale), tf_y, int(904 * scale), int(92 * scale), int(24 * scale), 242, 26, (28, 33, 64))
    draw.text((content_left + int(54 * scale), tf_y + int(28 * scale)), "The hallway with the fox", font=font(int(28 * scale), "regular"), fill=PALETTE["white"])

    editor_y = tf_y + int(118 * scale)
    panel(draw, content_left + int(28 * scale), editor_y, int(904 * scale), int(270 * scale), int(24 * scale), 242, 26, (28, 33, 64))
    body = "I kept finding doors that opened into moonlit water. A white fox waited by the final key."
    draw_text_block(
        draw,
        content_left + int(52 * scale),
        editor_y + int(34 * scale),
        body,
        font(int(27 * scale), "regular"),
        PALETTE["white_soft"],
        int(820 * scale),
        int(8 * scale),
    )

    mood_y = editor_y + int(304 * scale)
    draw.text((content_left + int(28 * scale), mood_y), "Mood on wake-up", font=font(int(24 * scale), "demi"), fill=PALETTE["white_soft"])
    chip_y = mood_y + int(46 * scale)
    moods = [("Calm", PALETTE["mist"]), ("Electric", (158, 118, 255)), ("Anxious", PALETTE["ember"]), ("Curious", PALETTE["amber"])]
    chip_x = content_left + int(28 * scale)
    for label, color in moods:
        chip_w = int(196 * scale)
        fill = color + (70,) if label == "Curious" else (255, 255, 255, 15)
        outline = color + (255,) if label == "Curious" else (255, 255, 255, 22)
        rounded_panel(draw, (chip_x, chip_y, chip_x + chip_w, chip_y + int(112 * scale)), radius=int(22 * scale), fill=fill, outline=outline, width=max(1, int(2 * scale)))
        draw.text((chip_x + int(26 * scale), chip_y + int(36 * scale)), label, font=font(int(24 * scale), "demi"), fill=PALETTE["white"])
        chip_x += chip_w + int(14 * scale)

    cta_y = chip_y + int(142 * scale)
    rounded_panel(
        draw,
        (content_left + int(28 * scale), cta_y, content_left + int(932 * scale), cta_y + int(104 * scale)),
        radius=int(26 * scale),
        fill=(*PALETTE["violet"], 255),
    )
    draw.text((content_left + int(72 * scale), cta_y + int(30 * scale)), "Decode Dream", font=font(int(31 * scale), "demi"), fill=PALETTE["white"])

    preview_y = card_y + int(972 * scale)
    if preview_y + int(270 * scale) < bottom - int(180 * scale):
        panel(draw, content_left, preview_y, int(960 * scale), int(250 * scale), int(38 * scale), 228, 34, (19, 24, 50))
        draw.text((content_left + int(28 * scale), preview_y + int(28 * scale)), "Your first forecast lands here", font=font(int(30 * scale), "demi"), fill=PALETTE["white"])
        draw_text_block(
            draw,
            content_left + int(28 * scale),
            preview_y + int(80 * scale),
            "Capture one dream to start a private archive and unlock the recurring signals that make the ritual worth returning to.",
            font(int(24 * scale), "regular"),
            PALETTE["white_soft"],
            int(866 * scale),
            int(8 * scale),
        )


def draw_forecast_card(draw, x, y, w, h, scale, locked=False):
    rounded_panel(draw, (x, y, x + w, y + h), radius=int(38 * scale), fill=(44, 52, 110, 255), outline=(255, 255, 255, 40), width=max(2, int(2 * scale)))
    glow = Image.new("RGBA", (w, h), (0, 0, 0, 0))
    glow_draw = ImageDraw.Draw(glow, "RGBA")
    glow_draw.ellipse((int(w * 0.56), -int(h * 0.08), int(w * 1.02), int(h * 0.44)), fill=(112, 90, 255, 120))
    glow_draw.ellipse((-int(w * 0.18), int(h * 0.58), int(w * 0.28), int(h * 1.02)), fill=(76, 226, 208, 90))
    glow = glow.filter(ImageFilter.GaussianBlur(radius=int(44 * scale)))
    draw.bitmap((x, y), glow)

    draw.text((x + int(34 * scale), y + int(34 * scale)), "TODAY'S FORECAST", font=font(int(21 * scale), "demi"), fill=(255, 255, 255, 170))
    draw.text((x + int(34 * scale), y + int(74 * scale)), "A hidden door is already ajar", font=font(int(42 * scale), "demi"), fill=PALETTE["white"])
    draw.text((x + int(w - 118 * scale), y + int(58 * scale)), "81", font=font(int(52 * scale), "demi"), fill=PALETTE["cyan"])
    draw.text((x + int(w - 154 * scale), y + int(30 * scale)), "Intensity", font=font(int(17 * scale), "demi"), fill=(255, 255, 255, 150))

    draw.text((x + int(34 * scale), y + int(140 * scale)), "Proceed softly, but do proceed.", font=font(int(28 * scale), "demi"), fill=PALETTE["white"])
    draw_text_block(
        draw,
        x + int(34 * scale),
        y + int(190 * scale),
        "The subconscious is highlighting unfinished business and framing it as opportunity instead of threat.",
        font(int(26 * scale), "regular"),
        PALETTE["white_soft"],
        int(w - 68 * scale),
        int(8 * scale),
    )

    draw.text((x + int(34 * scale), y + int(352 * scale)), "Recurring symbols", font=font(int(20 * scale), "demi"), fill=(255, 255, 255, 160))
    symbols = [
        ("Threshold", "A transition is close.", PALETTE["mist"]),
        ("Animal Guide", "Instinct wants the wheel.", PALETTE["amber"]),
        ("Access", "Something closed is ready.", PALETTE["cyan"]),
    ]
    card_x = x + int(34 * scale)
    card_y = y + int(388 * scale)
    for title, meaning, accent in symbols:
        rounded_panel(draw, (card_x, card_y, card_x + int(245 * scale), card_y + int(188 * scale)), radius=int(24 * scale), fill=(26, 32, 63, 230), outline=(255, 255, 255, 26), width=max(1, int(2 * scale)))
        draw.ellipse((card_x + int(18 * scale), card_y + int(18 * scale), card_x + int(52 * scale), card_y + int(52 * scale)), fill=accent + (255,))
        draw.text((card_x + int(18 * scale), card_y + int(72 * scale)), title, font=font(int(22 * scale), "demi"), fill=PALETTE["white"])
        draw_text_block(draw, card_x + int(18 * scale), card_y + int(106 * scale), meaning, font(int(19 * scale), "regular"), PALETTE["white_soft"], int(206 * scale), int(5 * scale))
        card_x += int(258 * scale)

    prompt_y = y + int(610 * scale)
    rounded_panel(draw, (x + int(34 * scale), prompt_y, x + int(w - 34 * scale), prompt_y + int(190 * scale)), radius=int(24 * scale), fill=(10, 14, 28, 90))
    label = "Action ritual unlocks with Pro" if locked else "Action ritual"
    text = "Unlock Pro to reveal today's action ritual and recurring-symbol forecast." if locked else "Choose the unfinished task with the most emotional static and reduce it by one step."
    draw.text((x + int(56 * scale), prompt_y + int(26 * scale)), label, font=font(int(20 * scale), "demi"), fill=(255, 255, 255, 160))
    draw_text_block(draw, x + int(56 * scale), prompt_y + int(66 * scale), text, font(int(28 * scale), "regular"), PALETTE["white"], int(w - 112 * scale), int(8 * scale))

    if locked:
        draw_text_block(draw, x + int(34 * scale), y + int(826 * scale), "Unlock full action rituals, weekly recap cards, and enhanced signals with Night Forecast Pro.", font(int(22 * scale), "regular"), PALETTE["white"], int(w - 68 * scale), int(4 * scale))


def draw_forecast_screen(draw, shell, scale):
    left, top, _, _ = shell
    content_left = left + int(54 * scale)
    draw.text((content_left, top + int(170 * scale)), "Forecast Card", font=font(int(54 * scale), "demi"), fill=PALETTE["white"])
    draw_text_block(
        draw,
        content_left,
        top + int(240 * scale),
        "Immediate symbolic payoff makes the first session feel useful before the memory fades.",
        font(int(24 * scale), "regular"),
        PALETTE["white_soft"],
        int(860 * scale),
        int(8 * scale),
    )
    draw_forecast_card(draw, content_left, top + int(360 * scale), int(960 * scale), int(1040 * scale), scale, locked=False)


def draw_signals_screen(draw, shell, scale):
    left, top, _, _ = shell
    x = left + int(54 * scale)
    y = top + int(170 * scale)
    draw.text((x, y), "Signals Board", font=font(int(54 * scale), "demi"), fill=PALETTE["white"])
    draw_text_block(
        draw,
        x,
        y + int(70 * scale),
        "Recurring symbols and moods turn separate mornings into a ritual worth tracking.",
        font(int(24 * scale), "regular"),
        PALETTE["white_soft"],
        int(860 * scale),
        int(8 * scale),
    )

    section_y = top + int(332 * scale)
    panel(draw, x, section_y, int(960 * scale), int(466 * scale), int(34 * scale), 228, 34, (19, 24, 50))
    draw.text((x + int(28 * scale), section_y + int(28 * scale)), "Top symbols", font=font(int(30 * scale), "demi"), fill=PALETTE["white"])
    rows = [
        ("Threshold", "A transition is close and you already feel it.", 4, PALETTE["mist"]),
        ("Animal Guide", "Instinct is outrunning the rational script.", 3, PALETTE["amber"]),
        ("Access", "Something closed is ready to open.", 3, PALETTE["cyan"]),
    ]
    row_y = section_y + int(92 * scale)
    for title, meaning, count, accent in rows:
        rounded_panel(draw, (x + int(24 * scale), row_y, x + int(936 * scale), row_y + int(102 * scale)), radius=int(22 * scale), fill=(26, 31, 62, 230), outline=(255, 255, 255, 24))
        draw.ellipse((x + int(46 * scale), row_y + int(28 * scale), x + int(74 * scale), row_y + int(56 * scale)), fill=accent + (255,))
        draw.text((x + int(96 * scale), row_y + int(22 * scale)), title, font=font(int(24 * scale), "demi"), fill=PALETTE["white"])
        draw.text((x + int(96 * scale), row_y + int(54 * scale)), meaning, font=font(int(20 * scale), "regular"), fill=PALETTE["white_soft"])
        draw.text((x + int(858 * scale), row_y + int(32 * scale)), f"x{count}", font=font(int(28 * scale), "demi"), fill=PALETTE["white"])
        row_y += int(118 * scale)

    mood_y = section_y + int(500 * scale)
    panel(draw, x, mood_y, int(960 * scale), int(388 * scale), int(34 * scale), 228, 34, (19, 24, 50))
    draw.text((x + int(28 * scale), mood_y + int(28 * scale)), "Mood radar", font=font(int(30 * scale), "demi"), fill=PALETTE["white"])
    bars = [("Curious", 0.86, PALETTE["amber"]), ("Electric", 0.58, (155, 114, 255)), ("Calm", 0.34, PALETTE["mist"]), ("Anxious", 0.26, PALETTE["ember"])]
    bar_y = mood_y + int(94 * scale)
    for label, amount, accent in bars:
        draw.text((x + int(28 * scale), bar_y), label, font=font(int(22 * scale), "demi"), fill=PALETTE["white"])
        rounded_panel(draw, (x + int(238 * scale), bar_y + int(8 * scale), x + int(896 * scale), bar_y + int(34 * scale)), radius=int(13 * scale), fill=(255, 255, 255, 26))
        rounded_panel(draw, (x + int(238 * scale), bar_y + int(8 * scale), x + int(238 * scale) + int(658 * amount * scale), bar_y + int(34 * scale)), radius=int(13 * scale), fill=accent + (255,))
        bar_y += int(64 * scale)

    pro_y = mood_y + int(422 * scale)
    panel(draw, x, pro_y, int(960 * scale), int(226 * scale), int(34 * scale), 228, 34, (19, 24, 50))
    draw.text((x + int(28 * scale), pro_y + int(28 * scale)), "Weekly recap unlocks after 5 saved dreams", font=font(int(28 * scale), "demi"), fill=PALETTE["white"])
    draw_text_block(draw, x + int(28 * scale), pro_y + int(76 * scale), "Capture 2 more dreams to make the recap and enhanced signals feel earned instead of fake.", font(int(23 * scale), "regular"), PALETTE["white_soft"], int(690 * scale), int(6 * scale))
    rounded_panel(draw, (x + int(696 * scale), pro_y + int(64 * scale), x + int(904 * scale), pro_y + int(138 * scale)), radius=int(22 * scale), fill=(*PALETTE["violet"], 255))
    draw.text((x + int(744 * scale), pro_y + int(88 * scale)), "Open Pro", font=font(int(24 * scale), "demi"), fill=PALETTE["white"])


def draw_archive_screen(draw, shell, scale):
    left, top, _, _ = shell
    x = left + int(54 * scale)
    y = top + int(170 * scale)
    draw.text((x, y), "Archive", font=font(int(54 * scale), "demi"), fill=PALETTE["white"])
    draw_text_block(
        draw,
        x,
        y + int(70 * scale),
        "Every entry becomes a collectible forecast card. The archive keeps the habit feeling alive instead of disposable.",
        font(int(24 * scale), "regular"),
        PALETTE["white_soft"],
        int(900 * scale),
        int(8 * scale),
    )
    entries = [
        ("The hallway with the fox", "Curious", "Mar 16", "A hidden door is already ajar", ["Threshold", "Animal Guide", "Access"], False),
        ("Train under black water", "Electric", "Mar 15", "Momentum returns through one small move", ["Transit", "Water"], False),
        ("Mirror room without exits", "Anxious", "Mar 13", "Something unfinished wants daylight", ["Reflection", "Access"], True),
    ]
    card_y = top + int(346 * scale)
    for title, mood, date, headline, tags, locked in entries:
        card_h = int(304 * scale) if len(tags) > 2 else int(284 * scale)
        panel(draw, x, card_y, int(960 * scale), card_h, int(34 * scale), 228, 34, (19, 24, 50))
        draw.text((x + int(28 * scale), card_y + int(28 * scale)), title, font=font(int(30 * scale), "demi"), fill=PALETTE["white"])
        draw.text((x + int(28 * scale), card_y + int(68 * scale)), date, font=font(int(20 * scale), "regular"), fill=PALETTE["white_soft"])
        mood_fill = {"Curious": PALETTE["amber"], "Electric": (155, 114, 255), "Anxious": PALETTE["ember"]}[mood]
        draw.text((x + int(720 * scale), card_y + int(30 * scale)), mood, font=font(int(20 * scale), "demi"), fill=mood_fill)
        chip = "Teaser saved" if locked else "Full forecast"
        rounded_panel(draw, (x + int(782 * scale), card_y + int(58 * scale), x + int(914 * scale), card_y + int(98 * scale)), radius=int(18 * scale), fill=(255, 255, 255, 24))
        draw.text((x + int(802 * scale), card_y + int(68 * scale)), chip, font=font(int(15 * scale), "demi"), fill=PALETTE["white"])
        draw.text((x + int(28 * scale), card_y + int(116 * scale)), headline, font=font(int(24 * scale), "demi"), fill=PALETTE["white"])
        excerpt = "I followed the impossible hallway until moonlit water spilled under every door and the fox waited beside the final key."
        draw_text_block(draw, x + int(28 * scale), card_y + int(156 * scale), excerpt, font(int(20 * scale), "regular"), PALETTE["white_soft"], int(876 * scale), int(6 * scale))
        tag_x = x + int(28 * scale)
        tag_y = card_y + int(card_h - 66 * scale)
        for tag in tags:
            width = int(draw.textlength(tag, font=font(int(18 * scale), "demi"))) + int(44 * scale)
            rounded_panel(draw, (tag_x, tag_y, tag_x + width, tag_y + int(42 * scale)), radius=int(21 * scale), fill=(255, 255, 255, 24))
            draw.text((tag_x + int(18 * scale), tag_y + int(10 * scale)), tag, font=font(int(18 * scale), "demi"), fill=PALETTE["white"])
            tag_x += width + int(12 * scale)
        card_y += card_h + int(22 * scale)


def draw_paywall_screen(draw, shell, scale):
    left, top, _, _ = shell
    x = left + int(54 * scale)
    y = top + int(170 * scale)
    draw.text((x, y), "Night Forecast Pro", font=font(int(54 * scale), "demi"), fill=PALETTE["white"])
    draw_text_block(
        draw,
        x,
        y + int(70 * scale),
        "Keep the ritual going with unlimited forecasts, weekly recap cards, enhanced signals, and a clear restore path.",
        font(int(24 * scale), "regular"),
        PALETTE["white_soft"],
        int(900 * scale),
        int(8 * scale),
    )

    panel(draw, x, top + int(338 * scale), int(960 * scale), int(446 * scale), int(34 * scale), 228, 34, (19, 24, 50))
    perks = [
        "Unlimited captures and forecasts",
        "Weekly recap card",
        "Enhanced signals",
        "Restore purchases",
    ]
    py = top + int(372 * scale)
    for perk in perks:
        draw.ellipse((x + int(28 * scale), py + int(8 * scale), x + int(56 * scale), py + int(36 * scale)), fill=PALETTE["cyan"] + (255,))
        draw.text((x + int(84 * scale), py), perk, font=font(int(24 * scale), "demi"), fill=PALETTE["white"])
        py += int(88 * scale)

    prices = [
        ("ANNUAL", "$29.99", "Best launch offer - 7-day trial", True),
        ("MONTHLY", "$6.99", "Lower-friction fallback", False),
        ("LIFETIME", "$59.99", "One-time unlock for collectors", False),
    ]
    cy = top + int(824 * scale)
    for title, price, note, featured in prices:
        fill_alpha = 236 if featured else 224
        panel(draw, x, cy, int(960 * scale), int(152 * scale), int(30 * scale), fill_alpha, 32, (28, 34, 66) if featured else (19, 24, 50))
        draw.text((x + int(28 * scale), cy + int(24 * scale)), title, font=font(int(18 * scale), "demi"), fill=(255, 255, 255, 164))
        draw.text((x + int(28 * scale), cy + int(54 * scale)), price, font=font(int(40 * scale), "demi"), fill=PALETTE["white"])
        draw.text((x + int(432 * scale), cy + int(66 * scale)), note, font=font(int(20 * scale), "demi"), fill=PALETTE["cyan"])
        cy += int(168 * scale)

    cta_y = top + int(1356 * scale)
    rounded_panel(draw, (x, cta_y, x + int(960 * scale), cta_y + int(110 * scale)), radius=int(26 * scale), fill=(*PALETTE["violet"], 255))
    draw.text((x + int(186 * scale), cta_y + int(32 * scale)), "Unlock Night Forecast Pro", font=font(int(31 * scale), "demi"), fill=PALETTE["white"])
    rounded_panel(draw, (x + int(300 * scale), cta_y + int(136 * scale), x + int(660 * scale), cta_y + int(212 * scale)), radius=int(24 * scale), fill=(255, 255, 255, 12), outline=(255, 255, 255, 34))
    draw.text((x + int(382 * scale), cta_y + int(160 * scale)), "Restore Purchases", font=font(int(24 * scale), "demi"), fill=PALETTE["white"])


def render_shot(size, label, headline, subhead, tab, drawer, output_path):
    width, height = size
    image, draw, scale = screen_canvas(width, height)
    draw_brand_header(draw, scale, label, headline, subhead)
    shell = draw_device_shell(draw, scale, width, height)
    draw_screen_background(image, shell, scale)
    draw = ImageDraw.Draw(image, "RGBA")
    draw_nav(draw, shell, scale, tab, "+" if tab == "Ritual" else None)
    drawer(draw, shell, scale)
    draw_tabs(draw, shell, scale, tab)
    image.save(output_path)


def create_icon():
    size = 1024
    image = vertical_gradient((size, size), PALETTE["bg_top"], PALETTE["bg_mid"], PALETTE["bg_bottom"])
    image = add_glow(image, (790, 212), 220, (100, 77, 243), 170)
    image = add_glow(image, (246, 782), 180, (58, 221, 210), 120)
    draw = ImageDraw.Draw(image, "RGBA")

    orb_box = (202, 158, 822, 778)
    draw.ellipse(orb_box, fill=(36, 42, 92, 210), outline=(255, 255, 255, 42), width=4)
    draw.arc((218, 174, 806, 762), start=210, end=342, fill=(255, 255, 255, 70), width=6)
    draw.ellipse((258, 222, 766, 730), fill=(255, 255, 255, 14))

    moon_layer = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    moon_draw = ImageDraw.Draw(moon_layer, "RGBA")
    moon_draw.ellipse((316, 214, 646, 544), fill=PALETTE["white"])
    moon_cut = Image.new("RGBA", (size, size), (0, 0, 0, 0))
    cut_draw = ImageDraw.Draw(moon_cut, "RGBA")
    cut_draw.ellipse((398, 188, 714, 516), fill=(0, 0, 0, 255))
    crescent = ImageChops.subtract(moon_layer, moon_cut)
    crescent = crescent.filter(ImageFilter.GaussianBlur(radius=1))
    image = Image.alpha_composite(image, crescent)

    draw = ImageDraw.Draw(image, "RGBA")
    for idx, y in enumerate([644, 708, 772]):
        tone = PALETTE["cyan"] if idx == 1 else PALETTE["white"]
        alpha = 220 - idx * 42
        draw.arc((246, y, 778, y + 146), start=204, end=338, fill=tone + (alpha,), width=12)

    draw.line((500, 418, 500, 566), fill=PALETTE["cyan"], width=10)
    draw.line((426, 492, 574, 492), fill=PALETTE["cyan"], width=10)
    draw.line((454, 448, 546, 536), fill=PALETTE["cyan"], width=10)
    draw.line((454, 536, 546, 448), fill=PALETTE["cyan"], width=10)

    draw.text((716, 182), "+", font=font(76, "demi"), fill=PALETTE["cyan"])
    image.save(ICON_DIR / "night-forecast-1024.png")


def main():
    ensure_dirs()
    create_icon()

    shots = [
        (
            "01-ritual.png",
            "MORNING RITUAL",
            "Log the dream before it fades",
            "Fast capture, instant payoff, and zero onboarding sludge once you're inside.",
            "Ritual",
            draw_ritual_screen,
        ),
        (
            "02-forecast.png",
            "INSTANT PAYOFF",
            "Get your instant forecast",
            "The card has to feel specific enough that the app makes sense in one glance.",
            "Ritual",
            draw_forecast_screen,
        ),
        (
            "03-signals.png",
            "RECURRING PATTERNS",
            "See recurring symbols and moods",
            "Signals should feel earned, not fake: pattern tracking over mystical clutter.",
            "Signals",
            draw_signals_screen,
        ),
        (
            "04-archive.png",
            "COLLECT THE STRANGE",
            "Build a private archive of strange mornings",
            "Saved entries need to look like collectible artifacts, not disposable notes.",
            "Archive",
            draw_archive_screen,
        ),
        (
            "05-pro.png",
            "DEEPER RITUAL",
            "Unlock Pro for unlimited reads and deeper patterns",
            "The paid story sells more depth and continuity, not just the removal of limits.",
            "Pro",
            draw_paywall_screen,
        ),
    ]

    for folder, size in [("iphone-6.9", (1290, 2796)), ("iphone-6.5", (1242, 2688))]:
        for filename, label, headline, subhead, tab, drawer in shots:
            output = SCREENSHOT_DIR / folder / filename
            render_shot(size, label, headline, subhead, tab, drawer, output)


if __name__ == "__main__":
    main()
