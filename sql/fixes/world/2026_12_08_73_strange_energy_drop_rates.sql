-- Strange Energy (9968, Terokkar Forest): needs 4 Teromoth Samples (25672, Teromoth 18468,
-- 38 spawns) and 4 Vicious Teromoth Samples (24279, Vicious Teromoth 18437, 24 spawns).
-- Our dump had 38% and 36%; TDB 8.3.7 has 35% and 80%. Four cleared the Vicious Teromoths
-- (2026-12-11) without a single sample. Loot link, quest objective and item data all check
-- out, so the rate is the only difference from TDB.
-- Vicious Teromoth Sample: TDB's 80%. Teromoth Sample: 50%, as for other sparse common-mob
-- collect drops (Withered Flesh, Gathering the Reagents).
UPDATE `creature_loot_template` SET `Chance`=80 WHERE `Entry`=18437 AND `Item`=24279;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=18468 AND `Item`=25672;
SELECT `Entry`,`Item`,`Chance`,`QuestRequired` FROM `creature_loot_template` WHERE `Item` IN (24279,25672) AND `Entry` IN (18437,18468);
