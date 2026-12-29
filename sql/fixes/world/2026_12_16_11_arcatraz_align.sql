-- The Arcatraz (map 552): spawns where TDB 8.3.7 and AzerothCore agree, 2026-12-16.
--
-- Four (2026-12-16): Pandaria weighs less than TDB and AzerothCore; where those two agree, go with them.
-- Entries where both have the same number of spawns and the dump does not:
-- - Arcatraz Defender (20857) 3, dump 2; Arcatraz Warder (20859) 4, dump 2; Eredar Soul-Eater (20879) 3, dump 2.
-- - Death Watcher (20867) 2, dump 3; Soul Devourer (20866) 2, dump 3.
-- - Destroyed Sentinel (21761, broken decor) 0, dump 5.
-- The dump's spawns of these entries are parked (zr_parked_arc_align_creatures) and TDB's are added as guids
-- 376300-376313, with TDB's addons, patrol paths (93763000+) and boss links (linked_respawn).
--
-- Safe to run again.
-- Undo: DELETE FROM `linked_respawn` WHERE `guid` BETWEEN 376300 AND 376399;
--       DELETE FROM `waypoint_data` WHERE `id` BETWEEN 93763000 AND 93763999;
--       DELETE FROM `creature_addon` WHERE `guid` BETWEEN 376300 AND 376399;
--       DELETE FROM `creature` WHERE `guid` BETWEEN 376300 AND 376399;
--       REPLACE INTO `creature` SELECT * FROM `zr_parked_arc_align_creatures`;

CREATE TABLE IF NOT EXISTS `zr_parked_arc_align_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_arc_align_creatures` SELECT * FROM `creature` WHERE `map` = 552 AND `id` IN (20857, 20859, 21761, 20879, 20867, 20866) AND NOT `guid` BETWEEN 376300 AND 376399;
DELETE FROM `creature_formations` WHERE `leaderGUID` IN (SELECT `guid` FROM `zr_parked_arc_align_creatures`) OR `memberGUID` IN (SELECT `guid` FROM `zr_parked_arc_align_creatures`);
DELETE FROM `creature_addon` WHERE `guid` IN (SELECT `guid` FROM `zr_parked_arc_align_creatures`);
DELETE FROM `linked_respawn` WHERE `linkType` = 0 AND `guid` IN (SELECT `guid` FROM `zr_parked_arc_align_creatures`);
DELETE FROM `creature` WHERE `map` = 552 AND `id` IN (20857, 20859, 21761, 20879, 20867, 20866) AND NOT `guid` BETWEEN 376300 AND 376399;
DELETE FROM `creature_formations` WHERE `leaderGUID` BETWEEN 376300 AND 376399 OR `memberGUID` BETWEEN 376300 AND 376399;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 376300 AND 376399;
DELETE FROM `linked_respawn` WHERE `linkType` = 0 AND `guid` BETWEEN 376300 AND 376399;
DELETE FROM `waypoint_data` WHERE `id` BETWEEN 93763000 AND 93763999;
DELETE FROM `creature` WHERE `guid` BETWEEN 376300 AND 376399;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `dynamicflags`, `ScriptName`, `VerifiedBuild`) VALUES
(376300, 20857, 552, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 101.977, -2.98757, -10.1691, 0.20944, 7200, 0, 0, 19626, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Arcatraz Defender (TDB 79395),
(376301, 20857, 552, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 103.497, 1.23046, -10.1701, 6.21804, 7200, 0, 0, 19626, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Arcatraz Defender (TDB 79399),
(376302, 20857, 552, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 101.624, 6.57745, -10.1856, 5.8294, 7200, 0, 0, 19626, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Arcatraz Defender (TDB 79400),
(376303, 20859, 552, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 69.6491, -14.8739, -10.0332, 0.541052, 7200, 0, 0, 15699, 8973, 0, 0, 0, 0, 0, 0, '', 0), -- Arcatraz Warder (TDB 79392),
(376304, 20859, 552, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 73.3906, -16.7659, -10.0612, 0.541052, 7200, 0, 0, 15699, 8973, 0, 0, 0, 0, 0, 0, '', 0), -- Arcatraz Warder (TDB 79393),
(376305, 20859, 552, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 76.9442, 18.8223, -10.1055, 5.68977, 7200, 0, 0, 15699, 8973, 0, 0, 0, 0, 0, 0, '', 0), -- Arcatraz Warder (TDB 79396),
(376306, 20859, 552, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 73.8442, 17.5507, -10.0701, 5.89921, 7200, 0, 0, 15699, 8973, 0, 0, 0, 0, 0, 0, '', 0), -- Arcatraz Warder (TDB 79397),
(376307, 20866, 552, 0, 0, '1,2', 0, 0, 0, -1, 0, 0, 207.708, -129.074, -10.1095, 6.26082, 7200, 0, 0, 45409, 0, 2, 0, 0, 0, 0, 0, '', 0), -- Soul Devourer (TDB 79477),
(376308, 20866, 552, 0, 0, '1,2', 0, 0, 0, -1, 0, 0, 221.871, -152.577, -10.1123, 3.94511, 7200, 0, 0, 1, 12620, 2, 0, 0, 0, 0, 0, '', 0), -- Soul Devourer (TDB 86053),
(376309, 20867, 552, 0, 0, '1,2', 0, 0, 0, -1, 0, 0, 244.258, -156.479, -10.104, 4.38315, 7200, 0, 0, 45409, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Death Watcher (TDB 79481),
(376310, 20867, 552, 0, 0, '1,2', 0, 0, 0, -1, 0, 0, 266.335, -187.128, -10.1051, 4.02795, 7200, 0, 0, 45409, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Death Watcher (TDB 79486),
(376311, 20879, 552, 0, 0, '1,2', 0, 0, 0, -1, 19950, 0, 280.787, 145.315, 22.2259, 0.005122, 7200, 0, 0, 39123, 12620, 0, 0, 0, 0, 0, 8, '', 0), -- Eredar Soul-Eater (TDB 52355),
(376312, 20879, 552, 0, 0, '1,2', 0, 0, 0, -1, 19950, 0, 307.477, 150.934, 24.8584, 3.95906, 7200, 0, 0, 39123, 12620, 0, 0, 0, 0, 0, 8, '', 0), -- Eredar Soul-Eater (TDB 52356),
(376313, 20879, 552, 0, 0, '1,2', 0, 169, 0, -1, 0, 0, 285.519, 146.155, 22.3118, 5.79449, 7200, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, '', 0); -- Eredar Soul-Eater (TDB 213222)
INSERT INTO `creature_addon` (`guid`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`) VALUES
(376304, 0, 0, 0, 4098, 376, 0, 0, 0, 0, NULL),
(376302, 0, 0, 0, 4097, 333, 0, 0, 0, 0, NULL),
(376307, 93763070, 0, 0, 1, 0, 0, 0, 0, 0, ''),
(376308, 93763080, 0, 0, 1, 0, 0, 0, 0, 0, '');
INSERT INTO `waypoint_data` (`id`, `point`, `position_x`, `position_y`, `position_z`, `orientation`, `delay`, `move_type`, `action`, `action_chance`, `wpguid`) VALUES
(93763070, 1, 207.708, -129.074, -10.1095, 0, 0, 0, 0, 100, 0),
(93763070, 2, 245.431, -128.669, -10.1177, 0, 0, 0, 0, 100, 0),
(93763070, 3, 245.109, -143.026, -10.1103, 0, 0, 0, 0, 100, 0),
(93763070, 4, 256.171, -143.827, -10.1109, 0, 0, 0, 0, 100, 0),
(93763070, 5, 276.794, -145.29, -10.1165, 0, 0, 0, 0, 100, 0),
(93763070, 6, 256.171, -143.827, -10.1109, 0, 0, 0, 0, 100, 0),
(93763070, 7, 245.109, -143.026, -10.1103, 0, 0, 0, 0, 100, 0),
(93763070, 8, 245.431, -128.669, -10.1177, 0, 0, 0, 0, 100, 0),
(93763070, 9, 207.708, -129.074, -10.1095, 0, 0, 0, 0, 100, 0),
(93763070, 10, 221.386, -128.955, -10.1145, 0, 0, 0, 0, 100, 0),
(93763080, 1, 221.871, -152.577, -10.1123, 0, 0, 0, 0, 100, 0),
(93763080, 2, 237.184, -152.618, -10.1052, 0, 0, 0, 0, 100, 0),
(93763080, 3, 253.953, -152.812, -10.1066, 0, 0, 0, 0, 100, 0),
(93763080, 4, 253.278, -175.503, -10.1036, 0, 0, 0, 0, 100, 0),
(93763080, 5, 253.953, -152.812, -10.1066, 0, 0, 0, 0, 100, 0),
(93763080, 6, 237.184, -152.618, -10.1052, 0, 0, 0, 0, 100, 0),
(93763080, 7, 221.871, -152.577, -10.1123, 0, 0, 0, 0, 100, 0),
(93763080, 8, 208.535, -152.279, -10.1125, 0, 0, 0, 0, 100, 0);
INSERT INTO `linked_respawn` (`guid`, `linkedGuid`, `linkType`) VALUES
(376303, 84766, 0),
(376304, 84766, 0),
(376300, 84766, 0),
(376305, 84766, 0),
(376306, 84766, 0),
(376301, 84766, 0),
(376302, 84766, 0),
(376307, 84766, 0),
(376309, 84766, 0),
(376310, 84766, 0);

SELECT CONCAT('defenders ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 552 AND `id` = 20857),
    ', warders ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 552 AND `id` = 20859),
    ', soul-eaters ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 552 AND `id` = 20879),
    ', watchers ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 552 AND `id` = 20867),
    ', devourers ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 552 AND `id` = 20866),
    ', destroyed sentinels ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 552 AND `id` = 21761),
    ', paths ', (SELECT COUNT(DISTINCT `id`) FROM `waypoint_data` WHERE `id` BETWEEN 93763000 AND 93763999)) AS `check`;
