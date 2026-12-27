-- The Steamvault (map 545): spawns where TDB 8.3.7 and AzerothCore agree, 2026-12-16.
--
-- Four (2026-12-16): Pandaria weighs less than TDB and AzerothCore; where those two agree, go with them.
-- Compared entry by entry, two differ from the dump while TDB and AzerothCore agree spot for spot:
-- - Dreghood Slave (17799): 15 in both (slave pens by the Slavemasters), 6 in the dump.
-- - Coilfang Engineer (17721): 12 in both, 7 in the dump.
-- The dump's spawns of these two are parked (zr_parked_sv_align_creatures) and TDB's are added as guids
-- 376000-376026, with TDB's links that keep trash dead once its boss is (linked_respawn).
-- Everything else either matches or TDB and AzerothCore disagree with each other (left as it is).
--
-- Safe to run again.
-- Undo: DELETE FROM `linked_respawn` WHERE `guid` BETWEEN 376000 AND 376099;
--       DELETE FROM `creature` WHERE `guid` BETWEEN 376000 AND 376099;
--       REPLACE INTO `creature` SELECT * FROM `zr_parked_sv_align_creatures`;

CREATE TABLE IF NOT EXISTS `zr_parked_sv_align_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_sv_align_creatures` SELECT * FROM `creature` WHERE `map` = 545 AND `id` IN (17799, 17721) AND NOT `guid` BETWEEN 376000 AND 376099;
DELETE FROM `creature_formations` WHERE `leaderGUID` IN (SELECT `guid` FROM `zr_parked_sv_align_creatures`) OR `memberGUID` IN (SELECT `guid` FROM `zr_parked_sv_align_creatures`);
DELETE FROM `creature_addon` WHERE `guid` IN (SELECT `guid` FROM `zr_parked_sv_align_creatures`);
DELETE FROM `linked_respawn` WHERE `linkType` = 0 AND `guid` IN (SELECT `guid` FROM `zr_parked_sv_align_creatures`);
DELETE FROM `creature` WHERE `map` = 545 AND `id` IN (17799, 17721) AND NOT `guid` BETWEEN 376000 AND 376099;
DELETE FROM `creature_formations` WHERE `leaderGUID` BETWEEN 376000 AND 376099 OR `memberGUID` BETWEEN 376000 AND 376099;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 376000 AND 376099;
DELETE FROM `linked_respawn` WHERE `linkType` = 0 AND `guid` BETWEEN 376000 AND 376099;
DELETE FROM `waypoint_data` WHERE `id` BETWEEN 93760000 AND 93760999;
DELETE FROM `creature` WHERE `guid` BETWEEN 376000 AND 376099;
INSERT INTO `creature` (`guid`, `id`, `map`, `zoneId`, `areaId`, `spawnDifficulties`, `phaseUseFlags`, `PhaseId`, `PhaseGroup`, `terrainSwapMap`, `modelid`, `equipment_id`, `position_x`, `position_y`, `position_z`, `orientation`, `spawntimesecs`, `spawndist`, `currentwaypoint`, `curhealth`, `curmana`, `MovementType`, `npcflag`, `unit_flags`, `unit_flags2`, `unit_flags3`, `dynamicflags`, `ScriptName`, `VerifiedBuild`) VALUES
(376000, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -13.8918, -179.746, -22.5681, 3.19395, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 452),
(376001, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -50.1679, -382.556, -7.40377, 4.41568, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 12660),
(376002, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -42.0492, -372.102, -7.41123, 6.07375, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 12662),
(376003, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 29.0264, -239.563, -22.6156, 5.2709, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 12676),
(376004, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 8.40569, -147.05, -21.8826, 3.87463, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 12677),
(376005, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 14.2811, -213.334, -22.3567, 3.4383, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 12678),
(376006, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -5.29896, -131.391, -21.1734, 4.81711, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 12686),
(376007, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -21.9336, -126.73, -21.7157, 4.93928, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 12687),
(376008, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 45.6033, -236.226, -22.5299, 4.90438, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 12691),
(376009, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 59.8831, -131.581, -22.6599, 5.8294, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 12709),
(376010, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, 8.37782, -204.823, -22.3658, 4.27606, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 12715),
(376011, 17721, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -28.1346, -118.882, -21.8344, 5.24482, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Coilfang Engineer (TDB 12716),
(376012, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -218.676, -239.394, -7.91658, 0.523599, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12584),
(376013, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -219.655, -234.762, -7.94058, 1.97222, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12585),
(376014, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -223.27, -232.322, -7.94317, 0.191986, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12586),
(376015, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -235.776, -189.595, -6.33245, 3.01942, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12589),
(376016, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -209.454, -266.228, -8.00466, 5.63741, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12592),
(376017, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -206.161, -268.93, -7.9983, 2.60054, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12593),
(376018, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -251.138, -230.641, -7.94669, 2.86234, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12608),
(376019, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -253.681, -233.512, -7.88687, 1.71042, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12609),
(376020, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -255.897, -235.144, -7.85494, 2.6529, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12610),
(376021, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -256.31, -238.535, -7.77721, 2.1293, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12612),
(376022, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -240.237, -267.888, -7.68922, 5.0091, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12629),
(376023, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -236.979, -263.096, -7.71983, 5.67232, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12630),
(376024, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -235.532, -268.635, -7.70069, 3.59538, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12633),
(376025, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -213.91, -241.29, -7.94406, 1.98968, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0), -- Dreghood Slave (TDB 12634),
(376026, 17799, 545, 0, 0, '1,2', 0, 0, 0, -1, 0, 1, -233.483, -264.914, -7.73545, 2.82743, 7200, 0, 0, 20259, 0, 0, 0, 0, 0, 0, 0, '', 0); -- Dreghood Slave (TDB 12635)
INSERT INTO `linked_respawn` (`guid`, `linkedGuid`, `linkType`) VALUES
(376000, 91083, 0),
(376012, 91128, 0),
(376013, 91128, 0),
(376014, 91128, 0),
(376015, 91128, 0),
(376016, 91128, 0),
(376017, 91128, 0),
(376018, 91128, 0),
(376019, 91128, 0),
(376020, 91128, 0),
(376021, 91128, 0),
(376022, 91128, 0),
(376023, 91128, 0),
(376024, 91128, 0),
(376026, 91128, 0),
(376001, 91128, 0),
(376002, 91128, 0),
(376003, 91083, 0),
(376004, 91083, 0),
(376005, 91083, 0),
(376006, 91083, 0),
(376007, 91083, 0),
(376008, 91083, 0),
(376009, 91083, 0),
(376010, 91083, 0),
(376011, 91083, 0);

SELECT CONCAT('slaves ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 545 AND `id` = 17799),
    ', engineers ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 545 AND `id` = 17721),
    ', linked ', (SELECT COUNT(*) FROM `linked_respawn` WHERE `guid` BETWEEN 376000 AND 376099)) AS `check`;
