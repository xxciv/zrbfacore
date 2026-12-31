-- Shadowmoon Valley quest spawns the dump moved away from the spot TDB 8.3.7 and AzerothCore agree on
-- (directive check 23 quest map area fit + single-spawn pass). Moved to the TDB/AC spot with TDB movement,
-- respawn at most 5 min; walkers get their TDB patrol path (already in our waypoint_data, same points as TDB).
-- Groups: Val'zareq's 4 Blood Knight guards, 6 Crazed Murkblood Miners + 2 Foremen (they stood outside the
-- Netherwing Mines; Wayfarer's pass already placed the other 4 miners), 2 Deathforge Tinkerers.
-- Objects: Fel Reaver Power Core (Setting Up the Bomb, 38 yd off), The Doctor's Strongbox (54 yd off).
-- Alandien (Varedis Must Be Stopped) had 6 extra copies (TDB/AC 1, nothing summons them): extras removed,
-- the one on the TDB spot (76743) stays.
-- Stacked on quest NPCs (directive check 19): Dragonmaw Foreman 126545 (starts Dragons are the Least of Our Problems)
-- stood inside Illidari Lord Balthas, 110 yd from its TDB/AC spot -> moved there; a Cataclysm-era Wildhammer Guard 51909
-- (TDB/AC have none) stood inside Ordinn Thunderfist -> that one removed.
-- Left as ours on purpose: Shadowlord Deathwail (TDB flies him on a 195 yd high path with no script; ours stands on
-- the terrace where he can be killed for The Ata'mal Terrace).
UPDATE `creature` SET `position_x`=5100.75, `position_y`=2970.8, `position_z`=80.0953, `orientation`=0.130239, `spawndist`=0, `MovementType`=2, `spawntimesecs`=160 WHERE `guid`=76932 AND `id`=20931; -- Tyrantus (89 yd off)
UPDATE `creature` SET `position_x`=-4118.16, `position_y`=685.157, `position_z`=3.20918, `orientation`=2.09439, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=123712 AND `id`=21096; -- Credit Marker: Air (171 yd off)
UPDATE `creature` SET `position_x`=-3561.76, `position_y`=388.402, `position_z`=31.2717, `orientation`=1.71558, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=126761 AND `id`=21166; -- Illidari Dreadlord (24 yd off)
UPDATE `creature` SET `position_x`=-3761.74, `position_y`=1081.67, `position_z`=125.316, `orientation`=4.5238, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=73715 AND `id`=21315; -- Ruul the Darkener (625 yd off)
UPDATE `creature` SET `position_x`=-3334.17, `position_y`=2837.7, `position_z`=135.984, `orientation`=1.83354, `spawndist`=0, `MovementType`=2, `spawntimesecs`=120 WHERE `guid`=71331 AND `id`=21501; -- Makazradon (167 yd off)
UPDATE `creature` SET `position_x`=-3396.21, `position_y`=1568.68, `position_z`=47.824, `orientation`=6.1106, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=81200 AND `id`=21710; -- Uylaru (39 yd off)
UPDATE `creature` SET `position_x`=-5140.63, `position_y`=537.607, `position_z`=225.587, `orientation`=0.0201144, `spawndist`=0, `MovementType`=2, `spawntimesecs`=300 WHERE `guid`=83279 AND `id`=21801; -- Vhel'kur (153 yd off)
UPDATE `creature` SET `position_x`=-3749.31, `position_y`=1033.3, `position_z`=89.7322, `orientation`=3.78612, `spawndist`=0, `MovementType`=2, `spawntimesecs`=300 WHERE `guid`=71214 AND `id`=21827; -- Zandras (54 yd off)
UPDATE `creature` SET `position_x`=-3833.27, `position_y`=383.63, `position_z`=120.656, `orientation`=0.733038, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=123627 AND `id`=21892; -- Azaloth Credit Marker (43 yd off)
UPDATE `creature` SET `position_x`=-4328.18, `position_y`=1386.51, `position_z`=143.896, `orientation`=2.92223, `spawndist`=0, `MovementType`=2, `spawntimesecs`=300 WHERE `guid`=73845 AND `id`=21979; -- Val'zareq the Conqueror (160 yd off)
UPDATE `creature` SET `position_x`=-4501.33, `position_y`=1312.93, `position_z`=124.729, `orientation`=5.25344, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=77282 AND `id`=22011; -- Corok the Mighty (127 yd off)
UPDATE `creature` SET `position_x`=-4496.98, `position_y`=1307.31, `position_z`=124.579, `orientation`=2.28638, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=77234 AND `id`=22012; -- Chancellor Bloodleaf (29 yd off)
UPDATE `creature` SET `position_x`=-3023.25, `position_y`=2044.44, `position_z`=96.9412, `orientation`=3.63741, `spawndist`=0, `MovementType`=2, `spawntimesecs`=300 WHERE `guid`=73148 AND `id`=22025; -- Asghar (42 yd off)
UPDATE `creature` SET `position_x`=-1470.79, `position_y`=9695.28, `position_z`=201.915, `orientation`=2.14272, `spawndist`=0, `MovementType`=2, `spawntimesecs`=300 WHERE `guid`=77057 AND `id`=22357; -- Reth'hedron the Subduer (42 yd off)
UPDATE `creature` SET `position_x`=-5161.06, `position_y`=288.167, `position_z`=-27.1133, `orientation`=5.07891, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=125615 AND `id`=23166; -- Ronag the Slave Driver (315 yd off)
UPDATE `creature` SET `position_x`=-5115.44, `position_y`=144.561, `position_z`=130.161, `orientation`=1.37753, `spawndist`=0, `MovementType`=2, `spawntimesecs`=300 WHERE `guid`=124459 AND `id`=23267; -- Arvoar the Rapacious (217 yd off)
UPDATE `creature` SET `position_x`=-5028.41, `position_y`=385.658, `position_z`=171.015, `orientation`=2.01292, `spawndist`=0, `MovementType`=2, `spawntimesecs`=300 WHERE `guid`=124460 AND `id`=23269; -- Barash the Den Mother (248 yd off)
UPDATE `creature` SET `position_x`=2441.4, `position_y`=6027.56, `position_z`=154.114, `orientation`=5.17346, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=125597 AND `id`=23280; -- Agadai (80 yd off)
UPDATE `creature` SET `position_x`=-3023.1, `position_y`=793.828, `position_z`=-8.82144, `orientation`=2.63891, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=126542 AND `id`=23452; -- Commander Arcus (57 yd off)
UPDATE `creature` SET `position_x`=-4321.97, `position_y`=1385.13, `position_z`=144.007, `orientation`=2.92507, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=73843 AND `id`=19795; -- Eclipsion Blood Knight (150 yd off)
UPDATE `creature` SET `position_x`=-4329.42, `position_y`=1380.64, `position_z`=144.32, `orientation`=2.92226, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=73844 AND `id`=19795; -- Eclipsion Blood Knight (167 yd off)
UPDATE `creature` SET `position_x`=-4326.81, `position_y`=1392.35, `position_z`=144.007, `orientation`=2.92238, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=73846 AND `id`=19795; -- Eclipsion Blood Knight (154 yd off)
UPDATE `creature` SET `position_x`=-4333.69, `position_y`=1387.7, `position_z`=143.698, `orientation`=2.9069, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=73847 AND `id`=19795; -- Eclipsion Blood Knight (170 yd off)
UPDATE `creature` SET `position_x`=-5178.91, `position_y`=173.927, `position_z`=-11.5406, `orientation`=1.13044, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=124512 AND `id`=23324; -- Crazed Murkblood Miner (488 yd off)
UPDATE `creature` SET `position_x`=-5236.02, `position_y`=198.761, `position_z`=-13.9391, `orientation`=1.10017, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=124513 AND `id`=23324; -- Crazed Murkblood Miner (460 yd off)
UPDATE `creature` SET `position_x`=-5210.28, `position_y`=207.824, `position_z`=-12.7915, `orientation`=1.51252, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=124514 AND `id`=23324; -- Crazed Murkblood Miner (318 yd off)
UPDATE `creature` SET `position_x`=-5230.44, `position_y`=213.072, `position_z`=-12.7647, `orientation`=4.86818, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=124515 AND `id`=23324; -- Crazed Murkblood Miner (284 yd off)
UPDATE `creature` SET `position_x`=-5254.5, `position_y`=210.487, `position_z`=-13.7562, `orientation`=5.22833, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=124516 AND `id`=23324; -- Crazed Murkblood Miner (137 yd off)
UPDATE `creature` SET `position_x`=-5224.81, `position_y`=227.146, `position_z`=-10.9794, `orientation`=5.06882, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=124517 AND `id`=23324; -- Crazed Murkblood Miner (257 yd off)
UPDATE `creature` SET `position_x`=-5223.8, `position_y`=139.136, `position_z`=-13.6459, `orientation`=5.91905, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=124444 AND `id`=23305; -- Crazed Murkblood Foreman (102 yd off)
UPDATE `creature` SET `position_x`=-5247.99, `position_y`=226.556, `position_z`=-12.5696, `orientation`=3.97075, `spawndist`=0, `MovementType`=0, `spawntimesecs`=300 WHERE `guid`=124445 AND `id`=23305; -- Crazed Murkblood Foreman (145 yd off)
UPDATE `creature` SET `position_x`=-3437.45, `position_y`=2248.48, `position_z`=33.6584, `orientation`=2.29266, `spawndist`=5, `MovementType`=1, `spawntimesecs`=300 WHERE `guid`=73076 AND `id`=19754; -- Deathforge Tinkerer (271 yd off)
UPDATE `creature` SET `position_x`=-3408.19, `position_y`=2264.77, `position_z`=33.8722, `orientation`=0.311879, `spawndist`=5, `MovementType`=1, `spawntimesecs`=300 WHERE `guid`=73077 AND `id`=19754; -- Deathforge Tinkerer (275 yd off)
DELETE FROM `creature_addon` WHERE `guid` IN (76932,71331,83279,71214,73845,73148,77057,124459,124460);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`auras`) VALUES
(76932,867480,0,0,1,NULL),
(71331,844910,0,0,0,NULL),
(83279,218010,0,33554432,1,'55971'),
(71214,764150,0,0,0,NULL),
(73845,767700,20675,0,4097,NULL),
(73148,771740,0,0,1,NULL),
(77057,867540,0,0,1,NULL),
(124459,406190,0,0,1,NULL),
(124460,406450,0,0,1,NULL);
UPDATE `creature` SET `position_x`=-5129.35, `position_y`=681.345, `position_z`=40.0699, `orientation`=1.04193, `spawndist`=0, `MovementType`=0, `spawntimesecs`=120 WHERE `guid`=126545 AND `id`=23376; -- Dragonmaw Foreman (110 yd off, inside Balthas)
DELETE FROM `creature_addon` WHERE `guid`=353991;
DELETE FROM `creature` WHERE `guid`=353991 AND `id`=51909; -- Wildhammer Guard inside Ordinn Thunderfist
-- Vhel'kur flies his TDB path (Eagle Flight aura above); TDB InhabitType 4.
UPDATE `creature_template` SET `InhabitType`=4 WHERE `entry`=21801;
UPDATE `gameobject` SET `position_x`=-3461.17, `position_y`=2778.33, `position_z`=107.658, `orientation`=-1.72788, `rotation0`=0, `rotation1`=0, `rotation2`=-0.760407, `rotation3`=0.649446 WHERE `guid`=36625 AND `id`=184859;
UPDATE `gameobject` SET `position_x`=-2662.02, `position_y`=2059.37, `position_z`=116.422, `orientation`=-2.47837, `rotation0`=0, `rotation1`=0, `rotation2`=-0.945519, `rotation3`=0.325567 WHERE `guid`=39497 AND `id`=184947;
DELETE FROM `creature_addon` WHERE `guid` IN (77152,77153,77154,77155,77156,77157);
DELETE FROM `creature` WHERE `guid` IN (77152,77153,77154,77155,77156,77157) AND `id`=21171;

SELECT 'shadowmoon_quest_spots' AS `check`,
 (SELECT COUNT(*) FROM `creature` WHERE `guid` IN (76932,123712,126761,73715,71331,81200,83279,71214,123627,73845,77282,77234,73148,77057,125615,124459,124460,125597,126542,73843,73844,73846,73847,124512,124513,124514,124515,124516,124517,124444,124445,73076,73077) AND `spawntimesecs`<=300) AS `moved_of_33`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=21171) AS `alandien_1`,
 (SELECT COUNT(*) FROM `creature_addon` a JOIN `waypoint_data` w ON w.`id`=a.`path_id` AND w.`point`=1 WHERE a.`guid` IN (76932,71331,83279,71214,73845,73148,77057,124459,124460)) AS `paths_9`;
