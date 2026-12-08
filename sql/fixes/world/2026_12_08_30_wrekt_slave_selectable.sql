-- Zangarmarsh: Wrekt Slaves (18123) aggro but can't be selected or attacked.
-- The dump gave the template UNIT_FLAG_NOT_SELECTABLE (0x2000000) and unit_flags3 1;
-- TDB 8.3.7 has unit_flags 32768 and unit_flags3 0. Their idle emote also follows TDB
-- (template addon bytes2 4097, emote 173 = mining work), which slaves without a spawn addon use.
UPDATE creature_template SET unit_flags=32768, unit_flags3=0 WHERE entry=18123;
UPDATE creature_template_addon SET bytes2=4097, emote=173 WHERE entry=18123;
SELECT unit_flags, unit_flags3 FROM creature_template WHERE entry=18123;
SELECT bytes2, emote FROM creature_template_addon WHERE entry=18123;
