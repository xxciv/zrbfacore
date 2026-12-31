-- Besieged! (10562 Alliance, 10595 Horde): Infernal Attackers.
-- TDB 8.3.7 and AzerothCore spawn no Infernal Attacker 21419 at all: the 91 Invis Infernal Casters 21417
-- each summon one (C++ npc_invis_infernal_caster) and drop it from the sky with Summon Infernal 37277.
-- The dump had 72 static Infernal Attackers. npc_infernal_attacker hides every one on Reset and only
-- the caster's own summon ever gets the spell, so the statics wandered invisible forever (and with
-- besieged-infernal-attackers.patch they also can't be targeted, so they'd just be dead weight).
-- Also: 21 of our casters stood off the TDB spots (12 ~1000 yd south in area 3753, 9 rounded copies on
-- the same spot as another caster); they move to the 21 TDB spots that had no caster. Count stays 91.
-- The template's SmartAI row never ran (ScriptName wins); AIName cleared as in TDB.
-- Safe to run twice.

DELETE FROM `creature` WHERE `id`=21419 AND `guid` IN (71276,71277,71284,71286,71287,71291,72626,72627,72646,72647,72648,72651,72653,72654,72655,72658,72683,72684,72687,72689,72691,72693,72702,72720,72813,72818,72819,72822,72823,72826,72828,72907,72908,72914,72916,72920,72921,72939,72942,72946,72953,72954,72960,72961,72994,72995,73015,73016,73021,73022,73033,73034,73035,73944,73948,73958,73960,73971,73987,73989,73992,73996,73999,74003,74007,74012,74017,74020,74027,74029,74101,74107);
DELETE FROM `creature_addon` WHERE `guid` IN (71276,71277,71284,71286,71287,71291,72626,72627,72646,72647,72648,72651,72653,72654,72655,72658,72683,72684,72687,72689,72691,72693,72702,72720,72813,72818,72819,72822,72823,72826,72828,72907,72908,72914,72916,72920,72921,72939,72942,72946,72953,72954,72960,72961,72994,72995,73015,73016,73021,73022,73033,73034,73035,73944,73948,73958,73960,73971,73987,73989,73992,73996,73999,74003,74007,74012,74017,74020,74027,74029,74101,74107);

UPDATE `creature` SET `position_x`=-3848.73,`position_y`=2218.54,`position_z`=115.873,`orientation`=5.72468,`areaId`=3520 WHERE `guid`=123227 AND `id`=21417; -- TDB 213375
UPDATE `creature` SET `position_x`=-3750.13,`position_y`=1982.46,`position_z`=110.636,`orientation`=0.20944,`areaId`=3520 WHERE `guid`=123231 AND `id`=21417; -- TDB 213378
UPDATE `creature` SET `position_x`=-3847.75,`position_y`=2182.98,`position_z`=118.241,`orientation`=2.87979,`areaId`=3745 WHERE `guid`=123228 AND `id`=21417; -- TDB 213380
UPDATE `creature` SET `position_x`=-3717.34,`position_y`=2150.09,`position_z`=102.483,`orientation`=4.86947,`areaId`=3949 WHERE `guid`=123232 AND `id`=21417; -- TDB 213384
UPDATE `creature` SET `position_x`=-3848.53,`position_y`=2249.43,`position_z`=117.77,`orientation`=0.383972,`areaId`=3520 WHERE `guid`=123230 AND `id`=21417; -- TDB 213385
UPDATE `creature` SET `position_x`=-3716.86,`position_y`=2184.77,`position_z`=100.334,`orientation`=3.38594,`areaId`=3949 WHERE `guid`=123233 AND `id`=21417; -- TDB 213386
UPDATE `creature` SET `position_x`=-3782.92,`position_y`=2216.47,`position_z`=106.744,`orientation`=4.20624,`areaId`=3520 WHERE `guid`=123234 AND `id`=21417; -- TDB 213388
UPDATE `creature` SET `position_x`=-3151.26,`position_y`=2384.2,`position_z`=75.5486,`orientation`=1.01229,`areaId`=3520 WHERE `guid`=123222 AND `id`=21417; -- TDB 213390
UPDATE `creature` SET `position_x`=-3816.52,`position_y`=2183.86,`position_z`=111.585,`orientation`=3.54302,`areaId`=3745 WHERE `guid`=123223 AND `id`=21417; -- TDB 213412
UPDATE `creature` SET `position_x`=-3782.36,`position_y`=2150.69,`position_z`=96.6612,`orientation`=4.85202,`areaId`=3745 WHERE `guid`=123235 AND `id`=21417; -- TDB 213415
UPDATE `creature` SET `position_x`=-3250.52,`position_y`=2415.47,`position_z`=74.2758,`orientation`=4.29351,`areaId`=3520 WHERE `guid`=123236 AND `id`=21417; -- TDB 213435
UPDATE `creature` SET `position_x`=-3716.39,`position_y`=1983.24,`position_z`=103.94,`orientation`=1.67552,`areaId`=3520 WHERE `guid`=123237 AND `id`=21417; -- TDB 213442
UPDATE `creature` SET `position_x`=-3816.28,`position_y`=2217.19,`position_z`=111.539,`orientation`=0.558505,`areaId`=3520 WHERE `guid`=123238 AND `id`=21417; -- TDB 213447
UPDATE `creature` SET `position_x`=-3782.79,`position_y`=2048.17,`position_z`=109.419,`orientation`=0.10472,`areaId`=3745 WHERE `guid`=123241 AND `id`=21417; -- TDB 213448
UPDATE `creature` SET `position_x`=-3783.97,`position_y`=2183.78,`position_z`=100.273,`orientation`=6.10865,`areaId`=3520 WHERE `guid`=123239 AND `id`=21417; -- TDB 213449
UPDATE `creature` SET `position_x`=-3782.85,`position_y`=1949.92,`position_z`=115.209,`orientation`=3.1765,`areaId`=3520 WHERE `guid`=123244 AND `id`=21417; -- TDB 213450
UPDATE `creature` SET `position_x`=-3716.97,`position_y`=2117.05,`position_z`=102.136,`orientation`=0.523599,`areaId`=3949 WHERE `guid`=123245 AND `id`=21417; -- TDB 213459
UPDATE `creature` SET `position_x`=-3783.13,`position_y`=1918.5,`position_z`=118.92,`orientation`=0.10472,`areaId`=3520 WHERE `guid`=123240 AND `id`=21417; -- TDB 213461
UPDATE `creature` SET `position_x`=-3749.31,`position_y`=1949.23,`position_z`=119.26,`orientation`=0.628318,`areaId`=3520 WHERE `guid`=123243 AND `id`=21417; -- TDB 213462
UPDATE `creature` SET `position_x`=-3715.78,`position_y`=2084.16,`position_z`=101.084,`orientation`=2.61799,`areaId`=3949 WHERE `guid`=123242 AND `id`=21417; -- TDB 213463
UPDATE `creature` SET `position_x`=-3782.97,`position_y`=2082.78,`position_z`=107.031,`orientation`=5.49779,`areaId`=3745 WHERE `guid`=123246 AND `id`=21417; -- TDB 213464
UPDATE `creature` SET `spawntimesecs`=180,`MovementType`=0,`spawndist`=0 WHERE `id`=21417 AND `map`=530 AND `zoneId`=3520;

UPDATE `creature_template` SET `AIName`='' WHERE `entry`=21419;
DELETE FROM `smart_scripts` WHERE `entryorguid`=21419 AND `source_type`=0;

SELECT 'besieged_infernals' AS `check`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=21419) AS `static_attackers_0`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=21417 AND `zoneId`=3520) AS `casters_91`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=21417 AND `guid` IN (123227,123231,123228,123232,123230,123233,123234,123222,123223,123235,123236,123237,123238,123241,123239,123244,123245,123240,123243,123242,123246) AND `position_y`>1800) AS `moved_21`;
