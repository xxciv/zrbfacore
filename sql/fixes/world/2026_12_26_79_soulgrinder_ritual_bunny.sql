-- Herald 2026-12-26: Into the Soulgrinder (11000). Reading Vim'gol's Grimoire (spell 40328) at Soulgrinder's
-- Barrow said "You have no target": the spell's second effect needs a Soulgrinder Ritual Bunny (23037) nearby
-- (conditions), and our dump never had TDB's static bunny at the altar (TDB guid 12481). Its first effect
-- sends event 14739, which summons The Soulgrinder (23019) and starts the ritual.
DELETE FROM `creature` WHERE `guid`=12481;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(12481,23037,530,3522,0,'0',0,0,0,-1,0,0,3535.15,5590.77,0.177,3.89,180,0,0,42,0,0,0,0,0,0,0,'',0);
-- TDB template flags: invisible trigger, not selectable, flying (ours had none, so players saw and could click it)
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|128, `unit_flags`=`unit_flags`|33587968, `unit_flags2`=`unit_flags2`|2048, `InhabitType`=4 WHERE `entry`=23037;
-- The altar focus object shows its placeholder name; name it like the Altar of Goc.
UPDATE `gameobject_template` SET `name`='Soulgrinder\'s Altar' WHERE `entry`=300127;
SELECT 'soulgrinder_bunny' AS `check`, COUNT(*) AS n FROM `creature` WHERE `id`=23037;
