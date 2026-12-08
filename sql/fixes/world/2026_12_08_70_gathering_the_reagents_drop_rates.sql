-- Gathering the Reagents (9801, Zangarmarsh): 4 Sporebat Eyes (24426) and
-- 4 Fen Strider Tentacles (24427). Four (2026-12-07): no eyes from sporebats,
-- tentacles about 1 in 10.
-- Eyes: Sporebat 18128 18%, Young Sporebat 20387 20%, but Greater Sporebat
-- 18129 (the most common sporebat, 95 spawns) only 1%. TDB 8.3.7 has the eye
-- on Sporebat 18128 only (20%). Tentacle: Fen Strider 18134 20.6% (TDB 20%).
-- Raised all three sporebats and the Fen Strider to 50%, as for Withered Flesh.
-- Marsh Walker (tentacle 3.6%) and the rare elites are left alone.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24426 AND `Entry` IN (18128,18129,20387);
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24427 AND `Entry`=18134;
