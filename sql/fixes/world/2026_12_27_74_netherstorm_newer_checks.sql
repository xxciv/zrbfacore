-- Netherstorm: findings of directive checks 14-22 (run 2026-12-27, on top of the earlier Netherstorm files).

-- (16) Quest-starting items from one named NPC each drop 100% (TDB 8.3.7 100%, ours 69-90%):
-- Dathric's Blade (10182), Belmara's Tome (10305), Luminrath's Mantle (10306), Cohlien's Cap (10307),
-- Vial of Void Horror Ooze (10413, Congealed Void Horror).
UPDATE `creature_loot_template` SET `Chance`=100 WHERE (`Entry`,`Item`) IN ((19543,29233),(19546,29234),(19544,29235),(19545,29236),(20779,29738));

-- (17) Captain Tyralius (quest 10422) was never spawned. His prison's script only gives credit when he stands
-- inside it, so the quest could not be finished. Spawn him at TDB's spot, with TDB's faction and civilian flag.
UPDATE `creature_template` SET `faction`=1797, `flags_extra`=`flags_extra`|2, `AIName`='' WHERE `entry`=20787;
DELETE FROM `smart_scripts` WHERE `entryorguid`=20787 AND `source_type`=0;
DELETE FROM `creature` WHERE `guid`=735499002;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,
  `position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,
  `unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(735499002,20787,530,3523,3878,'0',0,0,0,-1,0,0,3916.31,2511.86,105.199,3.85911,300,0,0,1,0,0,0,0,0,0,0,'',0);

-- (18) Invaluable Asset Zapping (10203): the Hyper Rotational Dig-A-Matic and the Servo-Pneumatic Dredging Claw
-- stood about 25 yd from TDB's spots. Move them there.
UPDATE `gameobject` SET `position_x`=2715.88, `position_y`=3192.04, `position_z`=147.597, `orientation`=4.18879,
  `rotation0`=0, `rotation1`=0, `rotation2`=-0.866024, `rotation3`=0.500002 WHERE `guid`=39513 AND `id`=183805;
UPDATE `gameobject` SET `position_x`=2787.98, `position_y`=3172.17, `position_z`=146.042, `orientation`=4.86947,
  `rotation0`=0, `rotation1`=0, `rotation2`=-0.649449, `rotation3`=0.760405 WHERE `guid`=39511 AND `id`=183806;

SELECT 'netherstorm_newer_checks' AS `check`,
  (SELECT COUNT(*) FROM `creature_loot_template` WHERE `Chance`=100 AND (`Entry`,`Item`) IN ((19543,29233),(19546,29234),(19544,29235),(19545,29236),(20779,29738))) AS `starter_drops_100`,
  (SELECT COUNT(*) FROM `creature` WHERE `id`=20787) AS `tyralius`,
  (SELECT COUNT(*) FROM `gameobject` WHERE `guid` IN (39511,39513) AND (ABS(`position_y`-3192.04)<0.01 OR ABS(`position_y`-3172.17)<0.01)) AS `asset_objects_moved`;
