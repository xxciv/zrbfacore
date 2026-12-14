#!/usr/bin/env python3
"""Edit the world map's zone level ranges in UiMap.db2 (8.3.7, WDC3, file ID 1957206).

Northrend's quests and mobs start 10 levels later on this server (sql/fixes/world/
2026_12_13_90_northrend_level_window.sql), and Outland ends at 70. The map label ("Borean Tundra
(58-80)") comes from UiMap's LevelRangeMin/LevelRangeMax, so:
  Outland zones:   minimum unchanged, maximum 80 -> 70
  Northrend zones: minimum 58-67 -> +10 (68-77), maximum 80

Usage:
  python3 zr_casc_inject.py "<client>" extract ~/Downloads/zr_uimap 1957206
  python3 uimap_levels.py ~/Downloads/zr_uimap/1957206.bin ~/Downloads/UiMap_1957206.db2
  python3 zr_casc_inject.py "<client>" inject file 1957206=$HOME/Downloads/UiMap_1957206.db2 [other files]
"""
import struct
import sys

OUTLAND, NORTHREND = 101, 113
F_ID, F_PARENT, F_MIN, F_MAX = 1, 2, 6, 7


def bits_get(b, off, n):
    v = int.from_bytes(b[off // 8:(off + n + 7) // 8 + 1], "little")
    return (v >> (off % 8)) & ((1 << n) - 1)


def bits_set(b, off, n, val):
    if val >> n:
        raise SystemExit("value %d does not fit in %d bits" % (val, n))
    lo, hi = off // 8, (off + n + 7) // 8 + 1
    v = int.from_bytes(b[lo:hi], "little")
    mask = ((1 << n) - 1) << (off % 8)
    v = (v & ~mask) | (val << (off % 8))
    b[lo:hi] = v.to_bytes(hi - lo, "little")


def rows(d):
    h = struct.unpack_from("<4s9IHH7I", d, 0)
    if h[0] != b"WDC3" or h[5] != 0x89927BF7:
        raise SystemExit("not UiMap.db2 (WDC3)")
    rs, fc, nsec = h[3], h[2], h[18]
    secs = [struct.unpack_from("<Q8I", d, 72 + 40 * i) for i in range(nsec)]
    p = 72 + 40 * nsec + 4 * fc
    fsi = [struct.unpack_from("<HHIIIII", d, p + 24 * i) for i in range(h[15] // 24)]
    for f in (F_ID, F_PARENT, F_MIN, F_MAX):
        if fsi[f][3] not in (1, 5):
            raise SystemExit("field %d is not bit-packed; layout differs from 8.3.7.35662" % f)
    out = []
    for s in secs:
        fo, rc = s[1], s[2]
        for r in range(rc):
            at = fo + r * rs
            if at + rs > len(d):
                break
            rec = d[at:at + rs] + bytes(8)
            out.append((at, {f: bits_get(rec, fsi[f][0], fsi[f][5]) for f in (F_ID, F_PARENT, F_MIN, F_MAX)}))
    return rs, fsi, out


def main(src, dst):
    d = bytearray(open(src, "rb").read())
    rs, fsi, rr = rows(d)
    parent = {v[F_ID]: v[F_PARENT] for _, v in rr}

    def continent(i):
        for _ in range(20):
            if i in (OUTLAND, NORTHREND):
                return i
            if i not in parent:
                return None
            i = parent[i]
        return None

    changed = 0
    for at, v in rr:
        cont = continent(v[F_ID])
        if v[F_ID] in (OUTLAND, NORTHREND) or cont is None or not v[F_MAX]:
            continue
        lo, hi = v[F_MIN], v[F_MAX]
        if cont == OUTLAND and hi == 80:
            nlo, nhi = lo, 70
        elif cont == NORTHREND and 58 <= lo <= 67:
            nlo, nhi = lo + 10, hi
        else:
            continue
        rec = bytearray(d[at:at + rs] + bytes(8))
        bits_set(rec, fsi[F_MIN][0], fsi[F_MIN][5], nlo)
        bits_set(rec, fsi[F_MAX][0], fsi[F_MAX][5], nhi)
        d[at:at + rs] = rec[:rs]
        print("UiMap %4d  %s  %d-%d -> %d-%d" % (v[F_ID], "Outland  " if cont == OUTLAND else "Northrend", lo, hi, nlo, nhi))
        changed += 1
    if not changed:
        raise SystemExit("nothing to change (already edited?)")
    open(dst, "wb").write(d)
    print("%d zones changed, written to %s" % (changed, dst))


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit(__doc__)
    main(sys.argv[1], sys.argv[2])
