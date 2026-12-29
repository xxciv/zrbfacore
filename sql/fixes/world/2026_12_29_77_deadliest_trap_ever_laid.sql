-- The Deadliest Trap Ever Laid (Netherwing: Aldor 11101 from Commander Arcus, Scryer 11097 from Commander Hobb).
-- The quest completes on an event (SpecialFlags 2) that nothing in our DB or TDB 8.3.7 ever sent: accepting it did
-- nothing and the quest could never be finished. Ported AzerothCore's event to our SmartAI:
-- * Accepting the quest: the commander stops offering it, runs down to the altar / Sanctum ledge, a defender squad
--   (manual spawn group) appears, then 9 Dragonmaw Skybreakers on nether drakes (manual spawn group, 5 s respawn)
--   that fly in at the defenders. Every Skybreaker that dies counts; at 20 the party gets the quest event,
--   the commander cheers, both groups vanish and the commander resets.
-- * Differences from AC: the commander does not join the fight (passive and immune to NPCs during the event),
--   because our SmartAI clears its kill counter on every evade (AC added an evade-proof data counter for this);
--   a 15 min timeout fails the quest and resets the event if the party leaves. After the event the commander
--   despawns and is back at his post 30 s later (commanders respawn 30 s).
-- * Templates as TDB/AC: Skybreaker 23441 faction 14 -> 1877, Altar Defender 23453 1743 -> 1875; Skybreakers
--   fly (AC Flight=1, hover anim tier), defenders hold their bows ready (AC addon).
-- * The dump's 18 static Skybreakers 23440 hovering over the Sanctum of the Stars (TDB and AC have none, 2 per
--   spot) become the Sanctum group (9 kept on AC's spots, 9 removed). New spawns 735409000-735409028.
-- * Commander Hobb moved to the TDB/AC spot (19 yd off); Commander Arcus already moved in _76.
-- Spawn groups are read at startup: restart the worldserver after running this.

UPDATE `creature_template` SET `faction`=1877, `InhabitType`=5 WHERE `entry`=23441;
UPDATE `creature_template` SET `InhabitType`=7 WHERE `entry`=23440;
UPDATE `creature_template` SET `faction`=1875 WHERE `entry`=23453;
UPDATE `creature_template_addon` SET `bytes1`=50331648 WHERE `entry` IN (23440,23441);
DELETE FROM `creature_template_addon` WHERE `entry` IN (23435,23453);
INSERT INTO `creature_template_addon` (`entry`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`auras`) VALUES
(23435,0,0,0,2,376,''),(23453,0,0,0,2,376,'');
UPDATE `creature` SET `position_x`=-4106.57, `position_y`=1126.79, `position_z`=43.6441, `orientation`=5.65259, `spawndist`=0, `MovementType`=0, `spawntimesecs`=30 WHERE `guid`=126543 AND `id`=23434;
UPDATE `creature` SET `spawntimesecs`=30 WHERE `guid`=126542 AND `id`=23452;

-- Sanctum Skybreakers: 9 statics onto AC's spots, 5 s respawn, the 9 duplicates removed
UPDATE `creature` SET `position_x`=-4063.1, `position_y`=963.119, `position_z`=61.478, `orientation`=1.54963, `spawntimesecs`=5, `spawndist`=0, `MovementType`=0 WHERE `guid`=315299 AND `id`=23440;
UPDATE `creature` SET `position_x`=-4050.16, `position_y`=963.041, `position_z`=53.9515, `orientation`=1.31123, `spawntimesecs`=5, `spawndist`=0, `MovementType`=0 WHERE `guid`=315312 AND `id`=23440;
UPDATE `creature` SET `position_x`=-4020.26, `position_y`=970.384, `position_z`=60.9015, `orientation`=0.900896, `spawntimesecs`=5, `spawndist`=0, `MovementType`=0 WHERE `guid`=315314 AND `id`=23440;
UPDATE `creature` SET `position_x`=-3999.58, `position_y`=981.117, `position_z`=50.5607, `orientation`=4.40536, `spawntimesecs`=5, `spawndist`=0, `MovementType`=0 WHERE `guid`=315310 AND `id`=23440;
UPDATE `creature` SET `position_x`=-4038.31, `position_y`=965.812, `position_z`=56.5516, `orientation`=1.58452, `spawntimesecs`=5, `spawndist`=0, `MovementType`=0 WHERE `guid`=315313 AND `id`=23440;
UPDATE `creature` SET `position_x`=-4088.26, `position_y`=962.833, `position_z`=60.1892, `orientation`=1.56443, `spawntimesecs`=5, `spawndist`=0, `MovementType`=0 WHERE `guid`=315301 AND `id`=23440;
UPDATE `creature` SET `position_x`=-4114.44, `position_y`=973.545, `position_z`=70.2496, `orientation`=1.75282, `spawntimesecs`=5, `spawndist`=0, `MovementType`=0 WHERE `guid`=315316 AND `id`=23440;
UPDATE `creature` SET `position_x`=-4074.84, `position_y`=962.567, `position_z`=54.4364, `orientation`=1.43261, `spawntimesecs`=5, `spawndist`=0, `MovementType`=0 WHERE `guid`=315300 AND `id`=23440;
UPDATE `creature` SET `position_x`=-4100.31, `position_y`=965.028, `position_z`=64.3558, `orientation`=1.52528, `spawntimesecs`=5, `spawndist`=0, `MovementType`=0 WHERE `guid`=315309 AND `id`=23440;
DELETE FROM `creature_addon` WHERE `guid` IN (315284,315286,315288,315298,315304,315305,315307,315311,315315);
DELETE FROM `creature` WHERE `guid` IN (315284,315286,315288,315298,315304,315305,315307,315311,315315) AND `id`=23440;

DELETE FROM `creature_addon` WHERE `guid` BETWEEN 735409000 AND 735409028;
DELETE FROM `creature` WHERE `guid` BETWEEN 735409000 AND 735409028;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(735409000,23435,530,3520,3938,'0',0,0,0,-1,0,0,-4063.52,1079.07,32.3287,5.46288,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409001,23435,530,3520,3938,'0',0,0,0,-1,0,0,-4086.24,1060.34,31.0915,5.3058,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409002,23435,530,3520,3938,'0',0,0,0,-1,0,0,-4077.01,1070.7,31.1217,5.37561,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409003,23435,530,3520,3938,'0',0,0,0,-1,0,0,-4070.82,1074.81,31.3968,5.39307,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409004,23435,530,3520,3938,'0',0,0,0,-1,0,0,-4084.22,1066.3,31.4409,5.42797,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409005,23435,530,3520,3938,'0',0,0,0,-1,0,0,-4056.84,1079.57,32.5032,5.5676,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409006,23435,530,3520,3938,'0',0,0,0,-1,0,0,-4074.19,1076.39,31.9625,5.35816,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409007,23435,530,3520,3938,'0',0,0,0,-1,0,0,-4064.42,1074.61,31.133,5.32325,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409008,23435,530,3520,3938,'0',0,0,0,-1,0,0,-4078.46,1065.29,31.1739,5.35816,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409009,23435,530,3520,3938,'0',0,0,0,-1,0,0,-4071.45,1070.08,30.6569,5.35816,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409010,23453,530,3520,3754,'0',0,0,0,-1,0,0,-3083.6,687.388,-17.0363,3.08923,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409011,23453,530,3520,3754,'0',0,0,0,-1,0,0,-3085.62,692.253,-17.6563,3.08923,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409012,23453,530,3520,3754,'0',0,0,0,-1,0,0,-3088.42,684.481,-17.5697,3.14159,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409013,23453,530,3520,3754,'0',0,0,0,-1,0,0,-3086.17,680.568,-15.9425,2.98451,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409014,23453,530,3520,3754,'0',0,0,0,-1,0,0,-3096.63,667.763,-13.7902,2.77507,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409015,23453,530,3520,3754,'0',0,0,0,-1,0,0,-3093.32,673.408,-15.203,2.87979,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409016,23453,530,3520,3754,'0',0,0,0,-1,0,0,-3091.12,678.402,-16.3597,3.03687,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409017,23453,530,3520,3754,'0',0,0,0,-1,0,0,-3094.99,662.722,-12.762,2.58309,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409018,23453,530,3520,3754,'0',0,0,0,-1,0,0,-3091.11,668.166,-14.1371,2.74017,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409019,23453,530,3520,3754,'0',0,0,0,-1,0,0,-3088.57,674.317,-14.8953,2.75762,300,0,0,1,0,0,0,0,0,0,0,'',0),
(735409020,23441,530,3520,3754,'0',0,0,0,-1,0,0,-3259.42,708.535,38.9112,6.23338,5,0,0,1,0,0,0,0,0,0,0,'',0),
(735409021,23441,530,3520,3754,'0',0,0,0,-1,0,0,-3006.45,564.188,48.4722,2.2111,5,0,0,1,0,0,0,0,0,0,0,'',0),
(735409022,23441,530,3520,3754,'0',0,0,0,-1,0,0,-3247.28,681.793,46.7587,6.04716,5,0,0,1,0,0,0,0,0,0,0,'',0),
(735409023,23441,530,3520,3754,'0',0,0,0,-1,0,0,-3271.62,722.745,48.8112,6.08771,5,0,0,1,0,0,0,0,0,0,0,'',0),
(735409024,23441,530,3520,3754,'0',0,0,0,-1,0,0,-3030.63,557.13,34.2455,2.11345,5,0,0,1,0,0,0,0,0,0,0,'',0),
(735409025,23441,530,3520,3754,'0',0,0,0,-1,0,0,-3268.52,750.768,33.4352,5.96455,5,0,0,1,0,0,0,0,0,0,0,'',0),
(735409026,23441,530,3520,3754,'0',0,0,0,-1,0,0,-3268.25,731.87,32.2483,6.27489,5,0,0,1,0,0,0,0,0,0,0,'',0),
(735409027,23441,530,3520,3754,'0',0,0,0,-1,0,0,-2987.54,575.979,58.8215,2.24026,5,0,0,1,0,0,0,0,0,0,0,'',0),
(735409028,23441,530,3520,3754,'0',0,0,0,-1,0,0,-3260.45,692.089,43.3793,6.01873,5,0,0,1,0,0,0,0,0,0,0,'',0);

-- Manual spawn groups (flag 4): spawned and despawned by the commanders' scripts only
DELETE FROM `spawn_group` WHERE `groupId` BETWEEN 5300 AND 5303;
DELETE FROM `spawn_group` WHERE `spawnType`=0 AND (`spawnId` BETWEEN 735409000 AND 735409028 OR `spawnId` IN (315299,315312,315314,315310,315313,315301,315316,315300,315309));
DELETE FROM `spawn_group_template` WHERE `groupId` BETWEEN 5300 AND 5303;
INSERT INTO `spawn_group_template` (`groupId`,`groupName`,`groupFlags`) VALUES
(5300,'Sanctum of the Stars - Defenders (The Deadliest Trap Ever Laid)',4),
(5301,'Sanctum of the Stars - Dragonmaw Skybreakers (The Deadliest Trap Ever Laid)',4),
(5302,'Altar of Sha''tar - Defenders (The Deadliest Trap Ever Laid)',4),
(5303,'Altar of Sha''tar - Dragonmaw Skybreakers (The Deadliest Trap Ever Laid)',4);
INSERT INTO `spawn_group` (`groupId`,`spawnType`,`spawnId`) VALUES
(5300,0,735409000),
(5300,0,735409001),
(5300,0,735409002),
(5300,0,735409003),
(5300,0,735409004),
(5300,0,735409005),
(5300,0,735409006),
(5300,0,735409007),
(5300,0,735409008),
(5300,0,735409009),
(5301,0,315299),
(5301,0,315312),
(5301,0,315314),
(5301,0,315310),
(5301,0,315313),
(5301,0,315301),
(5301,0,315316),
(5301,0,315300),
(5301,0,315309),
(5302,0,735409010),
(5302,0,735409011),
(5302,0,735409012),
(5302,0,735409013),
(5302,0,735409014),
(5302,0,735409015),
(5302,0,735409016),
(5302,0,735409017),
(5302,0,735409018),
(5302,0,735409019),
(5303,0,735409020),
(5303,0,735409021),
(5303,0,735409022),
(5303,0,735409023),
(5303,0,735409024),
(5303,0,735409025),
(5303,0,735409026),
(5303,0,735409027),
(5303,0,735409028);

-- SmartAI: commanders run the event, Skybreakers fly in at the defenders and report their deaths
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (23434,23452,23440,23441);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (23434,23452,23440,23441);
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` IN (2343400,2343402,2343403,2345200,2345202,2345203);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23434,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,41440,64,0,0,0,0,2,0,0,0,0,0,0,0,'Commander Hobb - In Combat - Cast Shoot'),
(23434,0,1,0,0,0,100,0,6000,9000,27000,28000,0,'',11,41448,0,0,0,0,0,2,0,0,0,0,0,0,0,'Commander Hobb - In Combat - Cast Multi-Shot'),
(23434,0,2,0,0,0,100,0,5000,5000,18000,18000,0,'',11,38370,0,0,0,0,0,2,0,0,0,0,0,0,0,'Commander Hobb - In Combat - Cast Aimed Shot'),
(23434,0,3,0,19,0,100,0,11097,0,0,0,0,'',80,2343400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - On Quest ''The Deadliest Trap Ever Laid'' Taken - Run Script (start event)'),
(23434,0,4,0,38,0,100,0,1,1,0,0,0,'',63,1,1,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - On Data Set 1 1 (Skybreaker died) - Add 1 to Counter 1'),
(23434,0,5,0,77,0,100,0,1,20,0,0,0,'',80,2343402,2,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - On Counter 1 = 20 - Run Script (victory)'),
(23434,0,6,0,59,0,100,0,1,0,0,0,0,'',80,2343403,2,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - On Timed Event 1 (15 min) - Run Script (timeout)'),
(2343400,9,0,0,0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Remove Npc Flag Questgiver'),
(2343400,9,1,0,0,0,100,0,0,0,0,0,0,'',63,1,0,1,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Reset Counter 1'),
(2343400,9,2,0,0,0,100,0,0,0,0,0,0,'',64,1,0,0,0,0,0,16,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Store Targetlist (invoker party)'),
(2343400,9,3,0,0,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Set React Passive'),
(2343400,9,4,0,0,0,100,0,0,0,0,0,0,'',18,512,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Set Unit Flag Immune To NPC'),
(2343400,9,5,0,0,0,100,0,0,0,0,0,0,'',67,1,900000,900000,0,0,100,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Create Timed Event 1 (15 min timeout)'),
(2343400,9,6,0,0,0,100,0,2200,2200,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Say Line 0'),
(2343400,9,7,0,0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Set Run On'),
(2343400,9,8,0,0,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,8,0,0,0,-4066.64,1067.34,30.2811,0,'Commander Hobb - Actionlist - Move To Point 1'),
(2343400,9,9,0,0,0,100,0,8000,8000,0,0,0,'',131,5300,0,0,1,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Spawn Defenders Group'),
(2343400,9,10,0,0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Say Line 1'),
(2343400,9,11,0,0,0,100,0,4000,4000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.34071,'Commander Hobb - Actionlist - Set Orientation'),
(2343400,9,12,0,0,0,100,0,1200,1200,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Set Sheath Ranged'),
(2343400,9,13,0,0,0,100,0,0,0,0,0,0,'',17,214,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Set Emote State 214 (ready bow)'),
(2343400,9,14,0,0,0,100,0,2100,2100,0,0,0,'',131,5301,0,0,1,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Spawn Dragonmaw Skybreakers Group'),
(2343400,9,15,0,0,0,100,0,1200,1200,0,0,0,'',1,0,0,0,0,0,0,19,23440,250,0,0,0,0,0,'Commander Hobb - Actionlist - Say Line 0 (Dragonmaw Skybreaker)'),
(2343402,9,0,0,0,0,100,0,0,0,0,0,0,'',74,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Remove Timed Event 1'),
(2343402,9,1,0,0,0,100,0,0,0,0,0,0,'',132,5300,0,0,4,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Despawn Defenders Group'),
(2343402,9,2,0,0,0,100,0,0,0,0,0,0,'',132,5301,0,0,4,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Despawn Skybreakers Group'),
(2343402,9,3,0,0,0,100,0,0,0,0,0,0,'',26,11097,0,0,0,0,0,12,1,0,0,0,0,0,0,'Commander Hobb - Actionlist - Quest Credit ''The Deadliest Trap Ever Laid'' (stored party)'),
(2343402,9,4,0,0,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Say Line 2'),
(2343402,9,5,0,0,0,100,0,5000,5000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Despawn (respawns home in 30 s, questgiver again)'),
(2343403,9,0,0,0,0,100,0,0,0,0,0,0,'',132,5300,0,0,4,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Despawn Defenders Group'),
(2343403,9,1,0,0,0,100,0,0,0,0,0,0,'',132,5301,0,0,4,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Despawn Skybreakers Group'),
(2343403,9,2,0,0,0,100,0,0,0,0,0,0,'',6,11097,0,0,0,0,0,12,1,0,0,0,0,0,0,'Commander Hobb - Actionlist - Fail Quest ''The Deadliest Trap Ever Laid'' (stored party)'),
(2343403,9,3,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Hobb - Actionlist - Despawn (respawns home in 30 s)'),
(23452,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,41440,64,0,0,0,0,2,0,0,0,0,0,0,0,'Commander Arcus - In Combat - Cast Shoot'),
(23452,0,1,0,0,0,100,0,6000,9000,27000,28000,0,'',11,41448,0,0,0,0,0,2,0,0,0,0,0,0,0,'Commander Arcus - In Combat - Cast Multi-Shot'),
(23452,0,2,0,0,0,100,0,5000,5000,18000,18000,0,'',11,38370,0,0,0,0,0,2,0,0,0,0,0,0,0,'Commander Arcus - In Combat - Cast Aimed Shot'),
(23452,0,3,0,19,0,100,0,11101,0,0,0,0,'',80,2345200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - On Quest ''The Deadliest Trap Ever Laid'' Taken - Run Script (start event)'),
(23452,0,4,0,38,0,100,0,1,1,0,0,0,'',63,1,1,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - On Data Set 1 1 (Skybreaker died) - Add 1 to Counter 1'),
(23452,0,5,0,77,0,100,0,1,20,0,0,0,'',80,2345202,2,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - On Counter 1 = 20 - Run Script (victory)'),
(23452,0,6,0,59,0,100,0,1,0,0,0,0,'',80,2345203,2,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - On Timed Event 1 (15 min) - Run Script (timeout)'),
(2345200,9,0,0,0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Remove Npc Flag Questgiver'),
(2345200,9,1,0,0,0,100,0,0,0,0,0,0,'',63,1,0,1,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Reset Counter 1'),
(2345200,9,2,0,0,0,100,0,0,0,0,0,0,'',64,1,0,0,0,0,0,16,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Store Targetlist (invoker party)'),
(2345200,9,3,0,0,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Set React Passive'),
(2345200,9,4,0,0,0,100,0,0,0,0,0,0,'',18,512,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Set Unit Flag Immune To NPC'),
(2345200,9,5,0,0,0,100,0,0,0,0,0,0,'',67,1,900000,900000,0,0,100,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Create Timed Event 1 (15 min timeout)'),
(2345200,9,6,0,0,0,100,0,2900,2900,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Say Line 0'),
(2345200,9,7,0,0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Set Run On'),
(2345200,9,8,0,0,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,8,0,0,0,-3096.21,680.706,-17.9634,0,'Commander Arcus - Actionlist - Move To Point 1'),
(2345200,9,9,0,0,0,100,0,23000,23000,0,0,0,'',131,5302,0,0,1,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Spawn Defenders Group'),
(2345200,9,10,0,0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Say Line 1'),
(2345200,9,11,0,0,0,100,0,4700,4700,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,2.94961,'Commander Arcus - Actionlist - Set Orientation'),
(2345200,9,12,0,0,0,100,0,1200,1200,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Set Sheath Ranged'),
(2345200,9,13,0,0,0,100,0,0,0,0,0,0,'',17,214,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Set Emote State 214 (ready bow)'),
(2345200,9,14,0,0,0,100,0,2100,2100,0,0,0,'',131,5303,0,0,1,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Spawn Dragonmaw Skybreakers Group'),
(2345200,9,15,0,0,0,100,0,1200,1200,0,0,0,'',1,0,0,0,0,0,0,19,23441,250,0,0,0,0,0,'Commander Arcus - Actionlist - Say Line 0 (Dragonmaw Skybreaker)'),
(2345202,9,0,0,0,0,100,0,0,0,0,0,0,'',74,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Remove Timed Event 1'),
(2345202,9,1,0,0,0,100,0,0,0,0,0,0,'',132,5302,0,0,4,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Despawn Defenders Group'),
(2345202,9,2,0,0,0,100,0,0,0,0,0,0,'',132,5303,0,0,4,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Despawn Skybreakers Group'),
(2345202,9,3,0,0,0,100,0,0,0,0,0,0,'',26,11101,0,0,0,0,0,12,1,0,0,0,0,0,0,'Commander Arcus - Actionlist - Quest Credit ''The Deadliest Trap Ever Laid'' (stored party)'),
(2345202,9,4,0,0,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Say Line 2'),
(2345202,9,5,0,0,0,100,0,5000,5000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Despawn (respawns home in 30 s, questgiver again)'),
(2345203,9,0,0,0,0,100,0,0,0,0,0,0,'',132,5302,0,0,4,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Despawn Defenders Group'),
(2345203,9,1,0,0,0,100,0,0,0,0,0,0,'',132,5303,0,0,4,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Despawn Skybreakers Group'),
(2345203,9,2,0,0,0,100,0,0,0,0,0,0,'',6,11101,0,0,0,0,0,12,1,0,0,0,0,0,0,'Commander Arcus - Actionlist - Fail Quest ''The Deadliest Trap Ever Laid'' (stored party)'),
(2345203,9,3,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Commander Arcus - Actionlist - Despawn (respawns home in 30 s)'),
(23440,0,0,0,0,0,100,0,1000,1000,3500,3500,0,'',11,41440,64,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - In Combat - Cast Shoot'),
(23440,0,1,0,0,0,100,0,6000,6000,12000,12000,0,'',11,38370,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - In Combat - Cast Aimed Shot'),
(23440,0,2,0,0,0,100,0,8000,8000,15000,15000,0,'',11,41448,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - In Combat - Cast Multi-Shot'),
(23440,0,3,0,6,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,23434,250,0,0,0,0,0,'Dragonmaw Skybreaker - On Just Died - Set Data 1 1 on Commander (kill count)'),
(23440,0,4,0,4,0,15,0,0,0,0,0,0,'',1,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - On Aggro - Say Line 1'),
(23440,0,5,0,1,0,100,0,1000,3000,5000,5000,0,'',49,0,0,0,0,0,0,19,23435,200,0,0,0,0,0,'Dragonmaw Skybreaker - Out of Combat - Attack Closest Defender'),
(23441,0,0,0,0,0,100,0,1000,1000,3500,3500,0,'',11,41440,64,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - In Combat - Cast Shoot'),
(23441,0,1,0,0,0,100,0,6000,6000,12000,12000,0,'',11,38370,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - In Combat - Cast Aimed Shot'),
(23441,0,2,0,0,0,100,0,8000,8000,15000,15000,0,'',11,41448,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - In Combat - Cast Multi-Shot'),
(23441,0,3,0,6,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,23452,250,0,0,0,0,0,'Dragonmaw Skybreaker - On Just Died - Set Data 1 1 on Commander (kill count)'),
(23441,0,4,0,4,0,15,0,0,0,0,0,0,'',1,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dragonmaw Skybreaker - On Aggro - Say Line 1'),
(23441,0,5,0,1,0,100,0,1000,3000,5000,5000,0,'',49,0,0,0,0,0,0,19,23453,200,0,0,0,0,0,'Dragonmaw Skybreaker - Out of Combat - Attack Closest Defender');

DELETE FROM `creature_text` WHERE `CreatureID` IN (23434,23452,23440,23441);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(23434,0,0,'Defenders, show these mongrels the fury of a Scryer!',14,0,100,22,0,0,21632,0,'The Deadliest Trap Ever Laid'),
(23434,1,0,'Stand tall, soldiers. Show them no quarter!',14,0,100,1,0,0,0,0,'The Deadliest Trap Ever Laid'),
(23434,2,0,'Victory to the Scryers! The Dragonmaw have been defeated!',14,0,100,0,0,0,21663,0,'The Deadliest Trap Ever Laid'),
(23452,0,0,'The Dragonmaw must be stopped...',14,0,100,22,0,0,21685,0,'The Deadliest Trap Ever Laid'),
(23452,1,0,'Stand tall, soldiers. Show them no quarter!',12,0,100,5,0,0,21633,0,'The Deadliest Trap Ever Laid'),
(23452,2,0,'Victory to the Aldor! The Dragonmaw have been defeated!',14,0,100,0,0,0,21728,0,'The Deadliest Trap Ever Laid'),
(23440,0,0,'BURN IT DOWN!',14,0,100,0,0,0,21656,0,'The Deadliest Trap Ever Laid'),
(23440,0,1,'KILL THEM ALL!',14,0,100,0,0,0,1690,0,'The Deadliest Trap Ever Laid'),
(23440,1,0,'For the Dragonmaw!',12,0,100,0,0,0,1937,0,'The Deadliest Trap Ever Laid'),
(23440,1,1,'Long live the Dragonmaw! Die you worthless $N!',12,0,100,0,0,0,0,0,'The Deadliest Trap Ever Laid'),
(23440,1,2,'Your bones will break under my boot, $N',12,0,100,0,0,0,0,0,'The Deadliest Trap Ever Laid'),
(23441,0,0,'BURN IT DOWN!',14,0,100,0,0,0,21656,0,'The Deadliest Trap Ever Laid'),
(23441,0,1,'KILL THEM ALL!',14,0,100,0,0,0,1690,0,'The Deadliest Trap Ever Laid'),
(23441,1,0,'For the Dragonmaw!',12,0,100,0,0,0,1937,0,'The Deadliest Trap Ever Laid'),
(23441,1,1,'Long live the Dragonmaw! Die you worthless $N!',12,0,100,0,0,0,0,0,'The Deadliest Trap Ever Laid'),
(23441,1,2,'Your bones will break under my boot, $N',12,0,100,0,0,0,0,0,'The Deadliest Trap Ever Laid');

SELECT 'deadliest_trap' AS `check`,
 (SELECT COUNT(*) FROM `spawn_group` WHERE `groupId` BETWEEN 5300 AND 5303) AS `group_members_38`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=23440) AS `sanctum_skybreakers_9`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (23434,23452) AND `source_type`=0 AND `event_type`=19) AS `quest_starts_2`,
 (SELECT `faction` FROM `creature_template` WHERE `entry`=23441) AS `skybreaker_faction_1877`;
