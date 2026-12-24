-- Blade's Edge: the four Ogri'la nest dragons (Rivendark 23061, Furywing 23261, Insidion 23281, Obsidia 23282)
-- can be hurt. Every attack on Obsidia showed "Immune" (Four, 2026-12-24). The dump gave all four a template
-- aura 39991 that TDB 8.3.7 doesn't have (no other creature or script uses it), plus sniffed fields TDB
-- doesn't have: unit_flags3 1, flags_extra 2 (Rivendark, Obsidia), dynamicflags 132 (Rivendark: 0x4/0x80
-- block interaction) and flying stand bytes. All set to TDB's values. Safe to run twice.

UPDATE creature_template_addon SET bytes1 = 33554432, bytes2 = 4097, auras = '' WHERE entry IN (23061, 23261, 23281, 23282);
UPDATE creature_template SET unit_flags3 = 0, flags_extra = 0, dynamicflags = 0, mechanic_immune_mask = 612581375
WHERE entry IN (23061, 23261, 23281, 23282);

SELECT t.entry, t.unit_flags3, t.flags_extra, t.dynamicflags, a.auras FROM creature_template t
LEFT JOIN creature_template_addon a ON a.entry = t.entry WHERE t.entry IN (23061, 23261, 23281, 23282);
