-- Terokkar Forest, Blackwind Landing: Skyguard Windchargers (23257) float, glow, and one lies "dead"
--
-- Found (Four, 2026-12-12): Windchargers float above the ground, guid 92142 holds a glowing beam, and guid
-- 92143 lies feign-dead though it is alive.
-- Causes:
--  * All 7 stand exactly 1 yard higher than TDB 8.3.7's spawns at the same spots.
--  * The dump has per-spawn SmartAI scripts on these guids that belong to other creatures that once had
--    them: "Minchar Beam Stalker - Channel beam" (72302/72303/72304) on 92142, 92144 and 92145, "Spawn, cast
--    feign death" (228659) on 92143, and "Combat, cast War Stomp" on 92147. TDB 8.3.7 has no script on
--    any Windcharger spawn.
--  * TDB's 8th Windcharger (mounted, its guid 79026, -3399.93 3583.59) is missing.
-- Not changed: the work animation (emote 234) with weapons drawn on 92141, 92142 and 92144 is TDB 8.3.7's.
-- Revert: re-import guids 92141-92148 and their smart_scripts rows from the dump; delete guid 735402561.

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-92142, -92143, -92144, -92145, -92147) AND `source_type` = 0;

UPDATE `creature` SET `position_z` = 272.559 WHERE `guid` = 92141 AND `id` = 23257;
UPDATE `creature` SET `position_z` = 275.316 WHERE `guid` = 92142 AND `id` = 23257;
UPDATE `creature` SET `position_z` = 276.18  WHERE `guid` = 92143 AND `id` = 23257;
UPDATE `creature` SET `position_x` = -3399.24, `position_y` = 3580.59, `position_z` = 276.738 WHERE `guid` = 92144 AND `id` = 23257;
UPDATE `creature` SET `position_z` = 276.223 WHERE `guid` = 92145 AND `id` = 23257;
UPDATE `creature` SET `position_z` = 278.664 WHERE `guid` = 92147 AND `id` = 23257;
UPDATE `creature` SET `position_z` = 278.095 WHERE `guid` = 92148 AND `id` = 23257;

DELETE FROM `creature_addon` WHERE `guid` = 735402561;
DELETE FROM `creature` WHERE `guid` = 735402561;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(735402561,23257,530,3519,3679,'0',0,0,0,-1,0,0,-3399.93,3583.59,276.743,3.52301,300,0,0,1,0,0,0,0,0,0,0,'',0);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(735402561,0,21156,0,4097,0,0,0,0,0,NULL);

SELECT (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (-92142, -92143, -92144, -92145, -92147)) AS `stray_scripts`,
       (SELECT COUNT(*) FROM `creature` WHERE `id` = 23257 AND `map` = 530 AND `position_y` < 4000) AS `windchargers`;
