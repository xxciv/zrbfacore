-- A Fel Whip For Gahk 11079 (Ogri'la): the whip (32733) drops at 100% from the four demons a Fel Crystal Prism
-- summons for 35 Apexis Shards (Galvanoth 22281, Braxxus 23353, Mo'arg Incinerator 23354, Zarcsin 23355).
-- Our prisms had no SmartAI, so "Place 35 Apexis Shards into the prism." did nothing, and the dump instead had
-- Braxxus, the Mo'arg Incinerator and Zarcsin standing as static spawns at Forge Camp: Wrath where TDB 8.3.7 has
-- three prisms (Four, 2026-12-24: the static Incinerator charged and killed on pull). TDB has no static demons.

-- The three Forge Camp: Wrath prisms, as TDB 8.3.7 (guids free in our data).
DELETE FROM `gameobject` WHERE `guid` IN (21036,21037,21038);
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`ScriptName`,`VerifiedBuild`) VALUES
(21036,185927,530,3522,3785,'0',0,0,0,-1,2909.89,6797.16,365.72,2.3911,0,0,0.930417,0.366502,120,255,1,'',0),
(21037,185927,530,3522,3785,'0',0,0,0,-1,2988.61,7129.96,368.975,1.02974,0,0,0.492422,0.870357,120,255,1,'',0),
(21038,185927,530,3522,3785,'0',0,0,0,-1,3080.93,6914.94,369.326,4.32842,0,0,0.829037,-0.559194,120,255,1,'',0);

-- Static demons the prisms summon (dump only).
DELETE FROM `creature_addon` WHERE `guid` IN (372361,318185,318186);
DELETE FROM `creature` WHERE `guid` IN (372361,318185,318186);

-- Prism and demon SmartAI from TDB 8.3.7: the prism's option stores the player, casts the summon trigger, and
-- runs one of four random lists that summon one demon, close the window and despawn the prism for 5 minutes.
-- Demons: hostile on spawn, TDB ability timings (the dump's Incinerator charged on aggro).
DELETE FROM `smart_scripts` WHERE `entryorguid`=22281 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22281,0,0,0,11,0,100,512,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Galvanoth - On Spawn - Set Faction'),
(22281,0,1,0,9,0,100,0,0,30,8000,11000,0,'',11,39139,0,0,0,0,0,7,0,0,0,0,0,0,0,'Galvanoth - On Range - Cast Fel Flamestike'),
(22281,0,2,0,9,0,100,0,0,10,13000,23000,0,'',11,38750,0,0,0,0,0,1,0,0,0,0,0,0,0,'Galvanoth - On Range - Cast War Stomp'),
(22281,0,3,0,9,0,100,0,0,5,11000,18000,0,'',11,15708,0,0,0,0,0,7,0,0,0,0,0,0,0,'Galvanoth - On Range - Cast Mortal Strike');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23353 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23353,0,0,0,11,0,100,512,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Braxxus - On Spawn - Set Faction'),
(23353,0,1,0,9,0,100,0,0,5,4000,8000,0,'',11,41437,0,0,0,0,0,7,0,0,0,0,0,0,0,'Braxxus - On Range - Cast Double Breath'),
(23353,0,2,0,9,0,100,512,0,10,15000,25000,0,'',11,41439,2,0,0,0,0,7,0,0,0,0,0,0,0,'Braxxus - On Range - Cast Mangle'),
(23353,0,3,0,0,0,100,0,5000,8000,7000,11000,0,'',11,41436,0,0,0,0,0,1,0,0,0,0,0,0,0,'Braxxus - IC - Cast Panic');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23354 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23354,0,0,0,11,0,100,512,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mo arg Incinerator - On Spawn - Set Faction'),
(23354,0,1,0,9,0,100,0,0,40,5000,8000,0,'',11,44431,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mo arg Incinerator - On Range - Cast Acid Geyser'),
(23354,0,2,0,9,0,100,0,10,60,10000,15000,0,'',11,36606,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mo arg Incinerator - On Range - Cast Mighty Charge'),
(23354,0,3,0,9,0,100,512,0,5,15000,25000,0,'',11,25174,2,0,0,0,0,7,0,0,0,0,0,0,0,'Mo arg Incinerator - On Range - Cast Sundering Cleave');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23355 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23355,0,0,0,11,0,100,512,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zarcsin - On Spawn - Set Faction'),
(23355,0,1,0,9,0,100,0,0,5,5000,8000,0,'',11,41444,0,0,0,0,0,7,0,0,0,0,0,0,0,'Zarcsin - On Range - Cast Fel Flames'),
(23355,0,2,0,2,0,100,1,0,50,5000,8000,0,'',11,41447,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zarcsin - 50% HP - Cast Enrage');
DELETE FROM `smart_scripts` WHERE `entryorguid`=185927 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(185927,1,0,1,62,0,100,0,8671,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fel Crystal Prism - On Gossip Option 0 Selected - Store Targetlist'),
(185927,1,1,2,61,0,100,0,0,0,0,0,0,'',85,40958,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fel Crystal Prism - On Gossip Option 0 Selected - Invoker Cast Blades Edge Terrace Demon Boss Summon Trigger'),
(185927,1,2,3,61,0,100,0,0,0,0,0,0,'',85,40962,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fel Crystal Prism - On Gossip Option 0 Selected - Invoker Cast Blades Edge Terrace Demon Boss Summon Branch'),
(185927,1,3,0,61,0,100,0,0,0,0,0,0,'',87,18592700,18592701,18592702,18592703,0,0,1,0,0,0,0,0,0,0,'Fel Crystal Prism - On Gossip Option 0 Selected - Run Random Timed Action list');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18592700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18592700,9,0,0,0,0,100,0,0,0,0,0,0,'',85,40957,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 1 - Invoker Cast Blades Edge Terrace Demon Boss Summon 1'),
(18592700,9,1,0,0,0,100,0,0,0,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fel Crystal Prism - Script 1 - Despawn GO'),
(18592700,9,2,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 1 - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18592701 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18592701,9,0,0,0,0,100,0,0,0,0,0,0,'',85,40959,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 2 - Invoker Cast Blades Edge Terrace Demon Boss Summon 2'),
(18592701,9,1,0,0,0,100,0,0,0,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fel Crystal Prism - Script 2 - Despawn GO'),
(18592701,9,2,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 2 - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18592702 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18592702,9,0,0,0,0,100,0,0,0,0,0,0,'',85,40960,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 3 - Invoker Cast Blades Edge Terrace Demon Boss Summon 3'),
(18592702,9,1,0,0,0,100,0,0,0,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fel Crystal Prism - Script 3 - Despawn GO'),
(18592702,9,2,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 3 - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18592703 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18592703,9,0,0,0,0,100,0,0,0,0,0,0,'',85,40961,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 4 - Invoker Cast Blades Edge Terrace Demon Boss Summon 4'),
(18592703,9,1,0,0,0,100,0,0,0,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fel Crystal Prism - Script 4 - Despawn GO'),
(18592703,9,2,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 4 - Close Gossip');
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=185927 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22281 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23353 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23354 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23355 AND `ScriptName`='';
