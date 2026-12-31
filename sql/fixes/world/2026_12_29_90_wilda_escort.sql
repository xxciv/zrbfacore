-- Escape from Coilskar Cistern (10451), Shadowmoon Valley: AzerothCore's Earthmender Wilda event.
-- Ours ran an old C++ escort (npc_earthmender_wilda) that never touched the Captured Water Spirits 21029, and TDB put the
-- nine spirits on the surface by Oronok with no event. AzerothCore (with Blizzard's own spirit line "Thank you,
-- earthmender.", broadcast 18664): Wilda floats in a Watery Prison held by Earthmender Wilda Triggers 21041 inside the
-- cistern; killing the Keeper of the Cistern 20795 frees her; she then leads the player to five spirits in water bubbles,
-- breaks their prison (they thank her and follow), and walks out of the cistern. Naga assassins ambush on the way
-- (AC's serverside 35937 is not in 8.3.7: summon Coilskar Assassin 21044 instead, which attacks its summoner).
-- Ported here: Wilda SAI (C++ ScriptName dropped), lists 2102700-05, paths 2102700-02, texts as AC, trigger SAI +
-- 3 missing AC triggers (Herald guids 735409029-031), Keeper to AC's spot + death set-data, 5 spirits to AC's spots with
-- per-spawn SAI (lists 2102900-04), the 4 other surface spirits removed. AC's MoveFall (action 205) has no equivalent
-- here and is left out. Safe to run twice.

UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry`=21027;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (21041,21029,20795,21044);
UPDATE `creature_template_addon` SET `auras`='' WHERE `entry`=21027;
UPDATE `creature` SET `position_x`=-2616.36, `position_y`=1372.07, `position_z`=46.0286, `orientation`=3.85718, `MovementType`=0, `spawndist`=0, `spawntimesecs`=300 WHERE `guid`=77662 AND `id`=21027;
UPDATE `creature` SET `position_x`=-2594.66, `position_y`=1384.33, `position_z`=44.3154, `orientation`=6.12077, `MovementType`=1, `spawndist`=5, `spawntimesecs`=300 WHERE `guid`=77859 AND `id`=20795;
UPDATE `creature` SET `position_x`=-2729.85, `position_y`=1215.23, `position_z`=48.2141, `orientation`=1.5708, `MovementType`=0, `spawndist`=0, `spawntimesecs`=300 WHERE `guid`=77223 AND `id`=21029;
UPDATE `creature` SET `position_x`=-2721.25, `position_y`=1216.49, `position_z`=41.7782, `orientation`=1.79769, `MovementType`=0, `spawndist`=0, `spawntimesecs`=300 WHERE `guid`=77224 AND `id`=21029;
UPDATE `creature` SET `position_x`=-2713.19, `position_y`=1221.69, `position_z`=38.1432, `orientation`=2.0944, `MovementType`=0, `spawndist`=0, `spawntimesecs`=300 WHERE `guid`=77225 AND `id`=21029;
UPDATE `creature` SET `position_x`=-2711.53, `position_y`=1230.92, `position_z`=37.3221, `orientation`=2.54818, `MovementType`=0, `spawndist`=0, `spawntimesecs`=300 WHERE `guid`=77226 AND `id`=21029;
UPDATE `creature` SET `position_x`=-2708.88, `position_y`=1239.1, `position_z`=38.1921, `orientation`=3.08923, `MovementType`=0, `spawndist`=0, `spawntimesecs`=300 WHERE `guid`=77227 AND `id`=21029;
DELETE FROM `creature_addon` WHERE `guid` IN (77228,77229,77230,77231);
DELETE FROM `creature` WHERE `guid` IN (77228,77229,77230,77231) AND `id`=21029;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-77228,-77229,-77230,-77231) AND `source_type`=0;
DELETE FROM `creature` WHERE `guid` IN (735409029,735409030,735409031);
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(735409029,21041,530,3520,3749,'0',0,0,0,-1,0,0,-2614.51,1381.27,51.6831,5.55015,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409030,21041,530,3520,3749,'0',0,0,0,-1,0,0,-2610.76,1377.7,41.1437,3.50811,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409031,21041,530,3520,3749,'0',0,0,0,-1,0,0,-2590.76,1387.65,55.0794,4.10152,300,0,0,1,0,0,0,0,0,0,0,'',0);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (21027,21041,-77223,-77224,-77225,-77226,-77227);
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` IN (2102700,2102701,2102702,2102703,2102704,2102705,2102900,2102901,2102902,2102903,2102904);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (21044,20795) AND `id`=10;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-77227,0,0,0,38,0,100,0,1,1,0,0,0,'',80,2102904,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Data Set 1 1 - Run Script'),
(-77227,0,1,0,38,0,100,0,2,2,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Data Set 2 2 - Despawn Instant'),
(-77227,0,2,3,11,0,100,512,0,0,0,0,0,'',11,35929,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Respawn - Cast \'Water Bubble\''),
(-77227,0,3,0,61,0,100,512,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Respawn - Set Fly Off'),
(-77226,0,0,0,38,0,100,0,1,1,0,0,0,'',80,2102903,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Data Set 1 1 - Run Script'),
(-77226,0,1,0,38,0,100,0,2,2,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Data Set 2 2 - Despawn Instant'),
(-77226,0,2,3,11,0,100,512,0,0,0,0,0,'',11,35929,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Respawn - Cast \'Water Bubble\''),
(-77226,0,3,0,61,0,100,512,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Respawn - Set Fly Off'),
(-77225,0,0,0,38,0,100,0,1,1,0,0,0,'',80,2102902,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Data Set 1 1 - Run Script'),
(-77225,0,1,0,38,0,100,0,2,2,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Data Set 2 2 - Despawn Instant'),
(-77225,0,2,3,11,0,100,512,0,0,0,0,0,'',11,35929,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Respawn - Cast \'Water Bubble\''),
(-77225,0,3,0,61,0,100,512,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Respawn - Set Fly Off'),
(-77224,0,0,0,38,0,100,0,1,1,0,0,0,'',80,2102901,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Data Set 1 1 - Run Script'),
(-77224,0,1,0,38,0,100,0,2,2,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Data Set 2 2 - Despawn Instant'),
(-77224,0,2,3,11,0,100,512,0,0,0,0,0,'',11,35929,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Respawn - Cast \'Water Bubble\''),
(-77224,0,3,0,61,0,100,512,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Respawn - Set Fly Off'),
(-77223,0,0,0,38,0,100,0,1,1,0,0,0,'',80,2102900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Data Set 1 1 - Run Script'),
(-77223,0,1,0,38,0,100,0,2,2,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Data Set 2 2 - Despawn Instant'),
(-77223,0,2,3,11,0,100,512,0,0,0,0,0,'',11,35929,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Respawn - Cast \'Water Bubble\''),
(-77223,0,3,0,61,0,100,512,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - On Respawn - Set Fly Off'),
(21027,0,0,0,11,0,100,512,0,0,0,0,0,'',80,2102700,2,1,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - On Respawn - Run Script'),
(21027,0,1,0,38,0,100,0,1,1,0,0,0,'',80,2102701,2,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - On Data Set 1 1 - Run Script'),
(21027,0,2,3,19,0,100,0,10451,0,0,0,0,'',64,1,0,0,0,0,0,16,0,0,0,0,0,0,0,'Earthmender Wilda - On Quest \'Escape from Coilskar Cistern\' Taken - Store Targetlist'),
(21027,0,3,0,61,0,100,0,0,0,0,0,0,'',80,2102702,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - On Quest \'Escape from Coilskar Cistern\' Taken - Run Script'),
(21027,0,4,0,58,0,100,0,9,2102700,0,0,0,'',80,2102703,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - On Waypoint Finished - Run Script'),
(21027,0,5,0,58,0,100,0,19,2102701,0,0,0,'',80,2102704,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - On Waypoint Finished - Run Script'),
(21027,0,6,0,58,0,100,0,9,2102702,0,0,0,'',80,2102705,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - On Waypoint Finished - Run Script'),
(21027,0,7,0,40,0,8,0,0,0,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - On Waypoint 0 Reached - Say Line 5'),
(21027,0,8,0,40,0,10,0,0,0,0,0,0,'',12,21044,4,15000,0,0,0,1,0,0,0,8,6,0,0,'Earthmender Wilda - On Waypoint Reached - Summon Coilskar Assassin (ambush)'),
(21027,0,9,0,4,0,50,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - On Aggro - Say Line 2'),
(21027,0,10,0,0,0,100,0,1000,3500,1500,4500,0,'',11,16006,64,0,0,0,0,2,0,0,0,0,0,0,0,'Earthmender Wilda - In Combat - Cast \'Chain Lightning\''),
(21027,0,11,0,0,0,100,0,10000,20000,15000,30000,0,'',11,15786,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - In Combat - Cast \'Earthbind Totem\''),
(21027,0,12,0,14,0,100,0,1000,30,5000,15000,0,'',11,12491,64,0,0,0,0,7,0,0,0,0,0,0,0,'Earthmender Wilda - Friendly At 1000 Health - Cast \'Healing Wave\''),
(21027,0,13,0,0,0,100,0,7500,15000,12000,21000,0,'',11,12548,64,0,0,0,0,2,0,0,0,0,0,0,0,'Earthmender Wilda - In Combat - Cast \'Frost Shock\''),
(21027,0,14,0,6,0,100,0,0,0,0,0,0,'',6,10451,0,0,0,0,0,12,1,0,0,0,0,0,0,'Earthmender Wilda - On Just Died - Fail Quest \'Escape from Coilskar Cistern\''),
(21041,0,0,0,38,0,100,0,1,1,0,0,0,'',11,35928,0,0,0,0,0,10,77662,21027,0,0,0,0,0,'Earthmender Wilda Trigger - On Data Set 1 1 - Cast \'Watery Prison\''),
(21041,0,1,0,38,0,100,0,2,2,0,0,0,'',92,0,35928,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda Trigger - On Data Set 2 2 - Interrupt Spell \'Watery Prison\''),
(2102700,9,0,0,0,0,100,512,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Disable Gravity'),
(2102700,9,1,0,0,0,100,512,0,0,0,0,0,'',2,35,0,0,0,0,0,0,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Set Faction 35'),
(2102700,9,2,0,0,0,100,512,0,0,0,0,0,'',83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Remove Npc Flags Questgiver'),
(2102700,9,3,0,0,0,100,512,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Set Reactstate Passive'),
(2102700,9,4,0,0,0,100,512,0,0,0,0,0,'',11,35921,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Cast \'Water Bubble\''),
(2102700,9,5,0,0,0,100,512,1200,1200,0,0,0,'',45,1,1,0,0,0,0,9,21041,0,40,0,0,0,0,'Earthmender Wilda - Actionlist - Set Data 1 1'),
(2102701,9,0,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,9,21041,0,50,0,0,0,0,'Earthmender Wilda - Actionlist - Set Data 2 2'),
(2102701,9,1,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,10,315412,21041,0,0,0,0,0,'Earthmender Wilda - Actionlist - Move To Closest Creature \'Earthmender Wilda Trigger\''),
(2102701,9,2,0,0,0,100,0,12000,12000,0,0,0,'',28,35921,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Remove Aura \'Water Bubble\''),
(2102701,9,3,0,0,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Set Fly Off'),
(2102701,9,5,0,0,0,100,0,2400,2400,0,0,0,'',66,0,0,0,0,0,0,21,100,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Set Orientation Closest Player'),
(2102701,9,6,0,0,0,100,0,1200,1200,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Say Line 0'),
(2102701,9,7,0,0,0,100,0,5000,5000,0,0,0,'',82,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Add Npc Flags Questgiver'),
(2102702,9,0,0,0,0,100,0,2400,2400,0,0,0,'',83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Remove Npc Flags Questgiver'),
(2102702,9,1,0,0,0,100,0,0,0,0,0,0,'',2,495,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Set Faction 495'),
(2102702,9,2,0,0,0,100,0,1300,1300,0,0,0,'',1,1,0,1,0,0,0,12,1,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Say Line 1'),
(2102702,9,3,0,0,0,100,0,3600,3600,0,0,0,'',53,1,2102700,0,0,0,2,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Start Waypoint'),
(2102703,9,0,0,0,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Set Reactstate Passive'),
(2102703,9,1,0,0,0,100,0,3600,3600,0,0,0,'',1,3,0,1,0,0,0,12,1,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Say Line 3'),
(2102703,9,2,0,0,0,100,0,0,0,0,0,0,'',11,35933,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Cast \'Break Water Prison\''),
(2102703,9,3,0,0,0,100,0,15800,15800,0,0,0,'',66,0,0,0,0,0,0,21,40,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Set Orientation Closest Player'),
(2102703,9,4,0,0,0,100,0,1200,1200,0,0,0,'',45,1,1,0,0,0,0,9,21029,0,100,0,0,0,0,'Earthmender Wilda - Actionlist - Set Data 1 1'),
(2102703,9,5,0,0,0,100,0,5000,5000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Say Line 4'),
(2102703,9,6,0,0,0,100,0,6000,6000,0,0,0,'',53,1,2102701,0,0,0,2,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Start Waypoint'),
(2102703,9,7,0,0,0,100,0,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Set Reactstate Aggressive'),
(2102704,9,0,0,0,0,100,0,0,0,0,0,0,'',1,6,0,1,0,0,0,12,1,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Say Line 6'),
(2102704,9,1,0,0,0,100,0,3300,3300,0,0,0,'',53,1,2102702,0,0,0,2,12,1,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Start Waypoint'),
(2102705,9,0,0,0,0,100,0,0,0,0,0,0,'',1,7,0,1,0,0,0,12,1,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Say Line 7'),
(2102705,9,1,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,9,21029,0,100,0,0,0,0,'Earthmender Wilda - Actionlist - Set Data 2 2'),
(2102705,9,2,0,0,0,100,0,2400,2400,0,0,0,'',5,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Play Emote 5'),
(2102705,9,3,0,0,0,100,0,0,0,0,0,0,'',26,10451,0,0,0,0,0,12,1,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Quest Credit \'Escape from Coilskar Cistern\''),
(2102705,9,4,0,0,0,100,0,3600,3600,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Earthmender Wilda - Actionlist - Despawn Instant'),
(2102900,9,0,0,0,0,100,0,0,0,0,0,0,'',28,35929,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Remove Aura \'Water Bubble\''),
(2102900,9,1,0,0,0,100,0,0,0,0,0,0,'',2,495,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Set Faction 495'),
(2102900,9,2,0,0,0,100,0,0,0,0,0,0,'',29,1,90,0,0,0,0,10,77226,21029,0,0,0,0,0,'Captured Water Spirit - Actionlist - Start Follow Closest Creature \'Captured Water Spirit\''),
(2102900,9,3,0,0,0,100,0,3600,3600,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Set Fly Off'),
(2102900,9,4,0,0,0,100,0,800,800,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Say Line 0'),
(2102900,9,5,0,0,0,100,0,2400,2400,0,0,0,'',29,2,215,0,0,0,0,10,77226,21029,0,0,0,0,0,'Captured Water Spirit - Actionlist - Start Follow Closest Creature \'Captured Water Spirit\''),
(2102901,9,0,0,0,0,100,0,0,0,0,0,0,'',28,35929,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Remove Aura \'Water Bubble\''),
(2102901,9,1,0,0,0,100,0,0,0,0,0,0,'',2,495,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Set Faction 495'),
(2102901,9,2,0,0,0,100,0,0,0,0,0,0,'',29,1,120,0,0,0,0,10,77226,21029,0,0,0,0,0,'Captured Water Spirit - Actionlist - Start Follow Closest Creature \'Captured Water Spirit\''),
(2102901,9,3,0,0,0,100,0,3600,3600,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Set Fly Off'),
(2102901,9,4,0,0,0,100,0,800,800,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Say Line 0'),
(2102901,9,5,0,0,0,100,0,2400,2400,0,0,0,'',29,2,215,0,0,0,0,10,77223,21029,0,0,0,0,0,'Captured Water Spirit - Actionlist - Start Follow Closest Creature \'Captured Water Spirit\''),
(2102902,9,0,0,0,0,100,0,0,0,0,0,0,'',28,35929,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Remove Aura \'Water Bubble\''),
(2102902,9,1,0,0,0,100,0,0,0,0,0,0,'',2,495,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Set Faction 495'),
(2102902,9,2,0,0,0,100,0,0,0,0,0,0,'',29,1,150,0,0,0,0,10,77226,21029,0,0,0,0,0,'Captured Water Spirit - Actionlist - Start Follow Closest Creature \'Captured Water Spirit\''),
(2102902,9,3,0,0,0,100,0,3600,3600,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Set Fly Off'),
(2102902,9,4,0,0,0,100,0,800,800,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Say Line 0'),
(2102902,9,5,0,0,0,100,0,2400,2400,0,0,0,'',29,2,135,0,0,0,0,10,77226,21029,0,0,0,0,0,'Captured Water Spirit - Actionlist - Start Follow Closest Creature \'Captured Water Spirit\''),
(2102903,9,0,0,0,0,100,0,0,0,0,0,0,'',28,35929,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Remove Aura \'Water Bubble\''),
(2102903,9,1,0,0,0,100,0,0,0,0,0,0,'',2,495,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Set Faction 495'),
(2102903,9,2,0,0,0,100,0,0,0,0,0,0,'',29,1,0,0,0,0,0,10,77662,21027,0,0,0,0,0,'Captured Water Spirit - Actionlist - Start Follow Closest Creature \'Earthmender Wilda\''),
(2102903,9,3,0,0,0,100,0,3600,3600,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Set Fly Off'),
(2102903,9,4,0,0,0,100,0,800,800,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Say Line 0'),
(2102903,9,5,0,0,0,100,0,2400,2400,0,0,0,'',29,2,180,0,0,0,0,10,77662,21027,0,0,0,0,0,'Captured Water Spirit - Actionlist - Start Follow Closest Creature \'Earthmender Wilda\''),
(2102904,9,0,0,0,0,100,0,0,0,0,0,0,'',28,35929,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Remove Aura \'Water Bubble\''),
(2102904,9,1,0,0,0,100,0,0,0,0,0,0,'',2,495,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Set Faction 495'),
(2102904,9,2,0,0,0,100,0,0,0,0,0,0,'',29,1,90,0,0,0,0,10,77226,21029,0,0,0,0,0,'Captured Water Spirit - Actionlist - Start Follow Closest Creature \'Captured Water Spirit\''),
(2102904,9,3,0,0,0,100,0,3600,3600,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Set Fly Off'),
(2102904,9,4,0,0,0,100,0,800,800,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Water Spirit - Actionlist - Say Line 0'),
(2102904,9,5,0,0,0,100,0,2400,2400,0,0,0,'',29,2,135,0,0,0,0,10,77225,21029,0,0,0,0,0,'Captured Water Spirit - Actionlist - Start Follow Closest Creature \'Captured Water Spirit\''),
(21044,0,10,0,54,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Coilskar Assassin - On Just Summoned - Attack Summoner (Wilda ambush)'),
(20795,0,10,0,6,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,21027,100,0,0,0,0,0,'Keeper of the Cistern - On Just Died - Set Data 1 1 on Earthmender Wilda');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND ((`SourceEntry`=21041 AND `SourceGroup` IN (1,2)) OR (`SourceEntry`=20795 AND `SourceGroup`=11));
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,21041,0,0,31,1,3,21041,315412,1,0,0,'','Earthmender Wilda Trigger guid 315412 is a movement target, does not cast'),
(22,2,21041,0,0,31,1,3,21041,315412,1,0,0,'','Earthmender Wilda Trigger guid 315412 is a movement target, does not cast'),
(22,11,20795,0,0,29,1,21027,35,0,0,0,0,'','Keeper of the Cistern - only if Earthmender Wilda is within 35 yd');
DELETE FROM `waypoints` WHERE `entry` IN (2102700,2102701,2102702);
INSERT INTO `waypoints` (`entry`,`pointid`,`position_x`,`position_y`,`position_z`,`point_comment`) VALUES
(2102700,1,-2673.4,1347.09,34.451,'Earthmender Wilda'),
(2102700,2,-2698.36,1336.27,34.4367,'Earthmender Wilda'),
(2102700,3,-2717.75,1327.24,33.7274,'Earthmender Wilda'),
(2102700,4,-2750.5,1308.48,33.5149,'Earthmender Wilda'),
(2102700,5,-2758.46,1291.12,33.2118,'Earthmender Wilda'),
(2102700,6,-2749.86,1271.73,33.18,'Earthmender Wilda'),
(2102700,7,-2735.68,1250.09,33.4818,'Earthmender Wilda'),
(2102700,8,-2728.05,1239.6,33.5559,'Earthmender Wilda'),
(2102700,9,-2724.77,1235.36,33.3629,'Earthmender Wilda'),
(2102701,1,-2747.92,1267.63,33.1852,'Earthmender Wilda'),
(2102701,2,-2759.83,1286.53,33.2273,'Earthmender Wilda'),
(2102701,3,-2756.96,1306.51,33.3852,'Earthmender Wilda'),
(2102701,4,-2725.83,1321.67,33.3997,'Earthmender Wilda'),
(2102701,5,-2713.26,1311.89,33.8825,'Earthmender Wilda'),
(2102701,6,-2703.68,1297.76,32.953,'Earthmender Wilda'),
(2102701,7,-2696.51,1290.15,34.049,'Earthmender Wilda'),
(2102701,8,-2676.73,1285.51,30.5295,'Earthmender Wilda'),
(2102701,9,-2654.96,1274.19,25.2051,'Earthmender Wilda'),
(2102701,10,-2644.62,1264.01,23.5245,'Earthmender Wilda'),
(2102701,11,-2638.54,1253.47,21.1017,'Earthmender Wilda'),
(2102701,12,-2646.68,1220.61,7.95927,'Earthmender Wilda'),
(2102701,13,-2656.3,1203.65,6.29202,'Earthmender Wilda'),
(2102701,14,-2672.95,1186.23,3.17851,'Earthmender Wilda'),
(2102701,15,-2686.1,1175.73,5.34694,'Earthmender Wilda'),
(2102701,16,-2697.55,1163.48,5.50978,'Earthmender Wilda'),
(2102701,17,-2712.25,1149.66,4.13103,'Earthmender Wilda'),
(2102701,18,-2731.74,1141.2,2.04956,'Earthmender Wilda'),
(2102701,19,-2755.19,1145.89,6.09108,'Earthmender Wilda'),
(2102702,1,-2775.92,1163.65,6.2431,'Earthmender Wilda'),
(2102702,2,-2785.04,1176.49,5.94468,'Earthmender Wilda'),
(2102702,3,-2805.22,1203.58,6.28922,'Earthmender Wilda'),
(2102702,4,-2823.84,1230.32,6.26481,'Earthmender Wilda'),
(2102702,5,-2841.98,1247.98,6.79606,'Earthmender Wilda'),
(2102702,6,-2850.04,1263.78,7.05594,'Earthmender Wilda'),
(2102702,7,-2842.13,1282.3,8.04148,'Earthmender Wilda'),
(2102702,8,-2845.81,1293.17,6.37102,'Earthmender Wilda'),
(2102702,9,-2870.98,1302.02,6.79606,'Earthmender Wilda');
DELETE FROM `creature_text` WHERE `CreatureID` IN (21027,21029);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(21027,0,0,'Thank you, kind soul. You have freed me from the watery prison of Coilskar but many more are being held prisoner nearby. Will you assist me in freeing them as well?',12,0,100,2,0,0,18665,0,'Earthmender Wilda - Freed'),
(21027,1,0,'I sense the tortured spirits, $n. They are this way. Come quickly!',12,0,100,0,0,0,18668,0,'Earthmender Wilda - Escort Start'),
(21027,2,0,'Watch out!',12,0,100,0,0,0,18687,0,'Earthmender Wilda - Aggro'),
(21027,2,1,'Naga attackers! Defend yourself!',12,0,100,0,0,0,18688,0,'Earthmender Wilda - Aggro'),
(21027,3,0,'Grant me protection, $n. I must break through their foul magic!',12,0,100,0,0,0,18669,0,'Earthmender Wilda - Free Water Spirits'),
(21027,4,0,'Now we must find the exit.',12,0,100,1,0,0,18670,0,'Earthmender Wilda - Finished Water Spirits'),
(21027,5,0,'The naga of Coilskar are exceptionally cruel to their prisoners. It is a miracle that I survived inside that watery prison for as long as I did. Earthmother be praised.',12,0,100,0,0,0,18685,0,'Earthmender Wilda - Say Random'),
(21027,5,1,'Lady Vashj must answer for these atrocities. She must be brought to justice!',12,0,100,0,0,0,18684,0,'Earthmender Wilda - Say Random'),
(21027,5,2,'The tumultuous nature of the great waterways of Azeroth and Draenor are a direct result of tormented water spirits.',12,0,100,0,0,0,18675,0,'Earthmender Wilda - Say Random'),
(21027,5,3,'The naga do not respect nature. They twist and corrupt it to meet their needs. They live to agitate the spirits.',12,0,100,0,0,0,18673,0,'Earthmender Wilda - Say Random'),
(21027,6,0,'It shouldn\'t be much further, $n. The exit is just up ahead.',12,0,100,1,0,0,18671,0,'Earthmender Wilda - Escort Progress'),
(21027,7,0,'Thank you, $n. Please return to my brethren at the Altar of Damnation, near the Hand of Gul\'dan, and tell them that Wilda is safe. May the Earthmother watch over you...',12,0,100,0,0,0,18672,0,'Earthmender Wilda - Escort End'),
(21029,0,0,'Thank you, earthmender.',12,12,100,0,0,0,18664,0,'Captured Water Spirit - Earthmender Wilda Escort');

SELECT 'wilda_escort' AS `check`,
 (SELECT `ScriptName` FROM `creature_template` WHERE `entry`=21027) AS `script_empty`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=21029) AS `spirits_5`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=21041) AS `triggers_6`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (21027,2102700,2102701,2102702,2102703,2102704,2102705)) AS `wilda_rows_47`,
 (SELECT COUNT(*) FROM `waypoints` WHERE `entry` IN (2102700,2102701,2102702)) AS `path_points_37`,
 (SELECT COUNT(*) FROM `creature_text` WHERE `CreatureID`=21027) AS `texts_12`;
