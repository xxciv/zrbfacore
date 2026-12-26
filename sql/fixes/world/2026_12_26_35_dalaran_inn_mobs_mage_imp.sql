-- Dalaran (Northrend) follow-up from Four's walk, 2026-12-26.
-- 1. Two hostile mobs standing in A Hero's Welcome (the Alliance inn): Frostbrood Whelp 31718
--    and Magmoth Shaman 25428. Neither TDB 8.3.7 nor AzerothCore has them in Dalaran.
--    The Shaman is a kill target of quest 11639 in Borean Tundra; its 39 Borean spawns stay.
DELETE FROM `creature_addon` WHERE `guid` IN (111385,97343);
DELETE FROM `creature` WHERE (`guid`=111385 AND `id`=31718) OR (`guid`=97343 AND `id`=25428);

-- 2. Silver Covenant Guardian Mage 95120 stood 0.3 yd under the floor; moved to the spot
--    Four set in game (TDB 102397 sits at 645.24).
UPDATE `creature` SET `position_x`=5740.05,`position_y`=677.145,`position_z`=645.102 WHERE `guid`=95120 AND `id`=29254;

-- 3. Summoner Nolric 50156 walks his TDB patrol; a dump-only spawn script summoned an imp
--    (Fizzle, spell 44163) that ran back and forth after him. TDB has no AI on Nolric.
DELETE FROM `smart_scripts` WHERE `entryorguid`=50156 AND `source_type`=0;
UPDATE `creature_template` SET `AIName`='' WHERE `entry`=50156;

SELECT
  (SELECT COUNT(*) FROM `creature` WHERE `guid` IN (111385,97343)) AS inn_mobs,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=50156 AND `source_type`=0) AS nolric_imp_rows;
