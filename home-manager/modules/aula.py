#!/usr/bin/env python3
"""aula: лёгкий терминальный контроллер подсветки Aula Win60 HE.

Использует protocol.py из проекта Aether-HE (GPLv3, MrWhosNexus).
Перед запуском закрой Aether: интерфейс клавиатуры открывает один процесс.

  aula                  интерфейс в терминале
  aula list             режимы, которые поддерживает клавиатура
  aula set РЕЖИМ R G B [СКОРОСТЬ] [ЯРКОСТЬ] [НАПРАВЛЕНИЕ]
  aula color RRGGBB     сменить цвет, остальное как в прошлый раз
  aula on | off         включить / выключить подсветку
"""
import curses
import json
import os
import sys

AETHER_DIR = os.environ.get("AETHER_DIR", os.path.expanduser("~/Aether-HE"))
sys.path.insert(0, AETHER_DIR)
try:
    import hid
    import protocol
except ImportError as e:
    sys.exit(f"Не удалось импортировать модуль: {e}\n"
             f"Проверь AETHER_DIR={AETHER_DIR} и пакет hidapi.")

VID, PID = 0x2E3C, 0xC365
CONF_DIR = os.path.expanduser("~/.config/aula")
STATE_FILE = os.path.join(CONF_DIR, "state.json")
NAMES_FILE = os.path.join(CONF_DIR, "modes.json")  # необязательно: {"6": "волна"}
DIR_MAX = 3  # предел направления неизвестен, 0..3 как безопасное значение

FIELDS = [
    ("mode", "Режим"), ("r", "Красный"), ("g", "Зелёный"), ("b", "Синий"),
    ("bright", "Яркость"), ("speed", "Скорость"), ("dir", "Направление"),
]
PRESETS = {
    "1": (255, 0, 0), "2": (255, 136, 0), "3": (255, 230, 0), "4": (0, 255, 80),
    "5": (0, 220, 255), "6": (40, 80, 255), "7": (180, 0, 255), "8": (255, 255, 255),
}


def clampn(v, lo, hi):
    return max(lo, min(hi, int(v)))


def open_device():
    ms = hid.enumerate(VID, PID)
    if not ms:
        sys.exit("Клавиатура Aula Win60 HE не найдена (подключена ли она?).")
    info = max(ms, key=lambda m: m["interface_number"])  # служебный интерфейс = старший
    d = hid.device()
    try:
        d.open_path(info["path"])
    except OSError:
        sys.exit("Не удалось открыть клавиатуру. Закрой Aether "
                 "(flatpak kill io.github.mrwhosnexus.AetherHE) и проверь права udev.")
    d.set_nonblocking(False)
    return d


def get_info(d):
    d.write(protocol.build_read_light_list())
    for _ in range(40):
        r = d.read(64, timeout_ms=200)
        info = protocol.parse_light_list(r) if r else None
        if info:
            return info
    return {"modes": [], "max_speed": 4, "max_brightness": 4}


def load_names():
    try:
        with open(NAMES_FILE, encoding="utf-8") as f:
            return {int(k): v for k, v in json.load(f).items()}
    except (OSError, ValueError):
        return {}


def clamp_state(st, info):
    for k in ("r", "g", "b"):
        st[k] = clampn(st[k], 0, 255)
    st["bright"] = clampn(st["bright"], 0, info["max_brightness"])
    st["speed"] = clampn(st["speed"], 0, info["max_speed"])
    st["dir"] = clampn(st["dir"], 0, DIR_MAX)
    modes = sorted(info["modes"])
    if modes and st["mode"] not in modes:
        st["mode"] = modes[0]
    return st


def load_state(info):
    modes = sorted(info["modes"])
    st = {"mode": modes[0] if modes else 1, "r": 255, "g": 136, "b": 0,
          "bright": info["max_brightness"], "speed": min(3, info["max_speed"]),
          "dir": 0, "on": True}
    try:
        with open(STATE_FILE, encoding="utf-8") as f:
            st.update(json.load(f))
    except (OSError, ValueError):
        pass
    return clamp_state(st, info)


def save_state(st):
    os.makedirs(CONF_DIR, exist_ok=True)
    with open(STATE_FILE, "w", encoding="utf-8") as f:
        json.dump(st, f)


def send(d, st):
    d.write(protocol.build_light(
        st["mode"], st["bright"], st["speed"], (st["r"], st["g"], st["b"]),
        direction=st["dir"], power_on=st["on"]))


# ---------------- интерфейс ----------------

def bar(v, vmax, width=20):
    n = round(v / vmax * width) if vmax else 0
    return "█" * n + "░" * (width - n)


def put(win, y, x, s, attr=0):
    try:
        win.addstr(y, x, s, attr)
    except curses.error:
        pass


def draw(win, st, info, sel, msg, names, use_color):
    win.erase()
    put(win, 0, 2, "aula · Aula Win60 HE", curses.A_BOLD)
    put(win, 1, 2, "↑↓ поле   ←→ значение (H/L крупнее)   1-8 цвета   o вкл/выкл   q выход",
        curses.A_DIM)
    for i, (key, label) in enumerate(FIELDS):
        y = 3 + i
        attr = curses.A_REVERSE if i == sel else 0
        if key == "mode":
            val = f"{st['mode']}  {names.get(st['mode'], '')}"
        elif key in ("r", "g", "b"):
            val = f"{st[key]:3d}  {bar(st[key], 255)}"
        elif key == "bright":
            val = f"{st[key]}/{info['max_brightness']}  {bar(st[key], info['max_brightness'], 10)}"
        elif key == "speed":
            val = f"{st[key]}/{info['max_speed']}  {bar(st[key], info['max_speed'], 10)}"
        else:
            val = str(st["dir"])
        put(win, y, 2, f"{label:<13}", attr)
        put(win, y, 16, val)
    put(win, 11, 2, "Подсветка: " + ("включена" if st["on"] else "выключена"))
    if use_color:
        cube = lambda v: round(v / 255 * 5)
        idx = 16 + 36 * cube(st["r"]) + 6 * cube(st["g"]) + cube(st["b"])
        curses.init_pair(1, 0, idx)
        put(win, 3, 58, "          ", curses.color_pair(1))
        put(win, 4, 58, "          ", curses.color_pair(1))
    put(win, 13, 2, msg)
    win.refresh()


def run_tui(win, d, info, st):
    os.environ.setdefault("ESCDELAY", "25")
    curses.curs_set(0)
    win.keypad(True)
    use_color = curses.has_colors() and curses.COLORS >= 256
    if use_color:
        curses.use_default_colors()
    modes = sorted(info["modes"]) or [st["mode"]]
    names = load_names()
    sel, msg = 0, "готово"

    def apply():
        nonlocal msg
        try:
            send(d, st)
            msg = "отправлено"
        except (OSError, IOError) as e:
            msg = f"ошибка: {e}"

    apply()
    while True:
        draw(win, st, info, sel, msg, names, use_color)
        k = win.getch()
        if k in (ord("q"), 27):
            break
        if k in (curses.KEY_UP, ord("k")):
            sel = (sel - 1) % len(FIELDS)
        elif k in (curses.KEY_DOWN, ord("j")):
            sel = (sel + 1) % len(FIELDS)
        elif k in (curses.KEY_LEFT, curses.KEY_RIGHT, ord("h"), ord("l"), ord("H"), ord("L")):
            sign = -1 if k in (curses.KEY_LEFT, ord("h"), ord("H")) else 1
            big = k in (ord("H"), ord("L"))
            key = FIELDS[sel][0]
            if key == "mode":
                i = modes.index(st["mode"]) if st["mode"] in modes else 0
                st["mode"] = modes[(i + sign) % len(modes)]
            elif key in ("r", "g", "b"):
                st[key] = clampn(st[key] + sign * (25 if big else 5), 0, 255)
            elif key == "bright":
                st[key] = clampn(st[key] + sign, 0, info["max_brightness"])
            elif key == "speed":
                st[key] = clampn(st[key] + sign, 0, info["max_speed"])
            else:
                st[key] = clampn(st[key] + sign, 0, DIR_MAX)
            apply()
        elif 0 <= k < 256 and chr(k) in PRESETS:
            st["r"], st["g"], st["b"] = PRESETS[chr(k)]
            apply()
        elif k == ord("o"):
            st["on"] = not st["on"]
            apply()
    save_state(st)


def main():
    args = sys.argv[1:]
    if args and args[0] in ("-h", "--help", "help"):
        print(__doc__)
        return
    d = open_device()
    try:
        info = get_info(d)
        st = load_state(info)
        if not args:
            curses.wrapper(run_tui, d, info, st)
            return
        cmd = args[0]
        if cmd == "list":
            print("режимы прошивки:", sorted(info["modes"]))
            print("макс. скорость:", info["max_speed"], " макс. яркость:", info["max_brightness"])
            return
        if cmd in ("on", "off"):
            st["on"] = cmd == "on"
        elif cmd == "color" and len(args) == 2:
            h = args[1].lstrip("#")
            st["r"], st["g"], st["b"] = (int(h[i:i + 2], 16) for i in (0, 2, 4))
            st["on"] = True
        elif cmd == "set" and len(args) >= 5:
            st["mode"] = int(args[1])
            st["r"], st["g"], st["b"] = int(args[2]), int(args[3]), int(args[4])
            if len(args) > 5:
                st["speed"] = int(args[5])
            if len(args) > 6:
                st["bright"] = int(args[6])
            if len(args) > 7:
                st["dir"] = int(args[7])
            st["on"] = True
        else:
            print(__doc__)
            return
        st = clamp_state(st, info)
        send(d, st)
        save_state(st)
        print("отправлено:", st)
    finally:
        d.close()


if __name__ == "__main__":
    main()
