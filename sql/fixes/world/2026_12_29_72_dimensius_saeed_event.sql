-- Dimensius the All-Devouring (10439, Netherstorm): Captain Saeed only gave the 'Speak to' credit; no escort, no army,
-- and Dimensius stayed unselectable/immune forever. TDB 8.3.7 has no script for any of it; AzerothCore runs it in C++
-- (npc_captain_saeed). Rebuilt in SAI from AC's script, waypoints and texts:
-- * Option 0 ("I am that fleshling"): credit, MOVE OUT, Saeed runs AC's 19-point path up to Manaforge Ultris with his
--   4 Avengers + 3 Defenders following (each spawn at its own angle), fighting anything on the way.
-- * At the manaforge entrance he waits for you ("Tell me when you are ready"); option 1 ("I am ready. Let's make history!",
--   AC text) sends them in. Below Dimensius he yells, Dimensius becomes attackable, the army attacks.
-- * Dimensius (AC): yells/laughs on aggro, Shadow Spiral / Shadow Vault, at 75% four Spawns of Dimensius channel into him.
--   On death an Avenger calls the victory. Evade puts Dimensius back to immune. Soldiers despawn at the end.
-- * Gossip options/texts switch by distance to Dimensius (150 yd): start spot vs manaforge.
-- Saeed respawn 600 -> 300 s (TDB).
UPDATE `creature` SET `spawntimesecs`=300 WHERE `guid`=57509;
UPDATE `creature_template` SET `AIName`='SmartAI', `ScriptName`='' WHERE `entry` IN (20985,19554,21780,21805,20984);

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (20985,19554,21780) AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2098500 AND `source_type`=9;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-57500,-57501,-57504,-57505,-57499,-57503,-57506) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20985,0,0,0,9,0,100,0,0,5,8000,12000,0,'',11,15496,0,0,0,0,0,2,0,0,0,0,0,0,0,'Captain Saeed - Within 0-5 Range - Cast Cleave'),
(20985,0,1,2,62,0,100,0,8228,0,0,0,0,'',33,20985,0,0,0,0,0,7,0,0,0,0,0,0,0,'Captain Saeed - On Gossip Option 0 - Quest Credit ''Speak to Captain Saeed'''),
(20985,0,2,3,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Captain Saeed - Link - Close Gossip'),
(20985,0,3,4,61,0,100,0,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Captain Saeed - Link - Store Player'),
(20985,0,4,5,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Captain Saeed - Link - Say 0 (MOVE OUT)'),
(20985,0,5,6,61,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Saeed - Link - Remove npcflags'),
(20985,0,6,7,61,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,9,21805,0,30,0,0,0,0,'Captain Saeed - Link - Set Data 1 1 Protectorate Avengers (follow)'),
(20985,0,7,8,61,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,9,20984,0,30,0,0,0,0,'Captain Saeed - Link - Set Data 1 1 Protectorate Defenders (follow)'),
(20985,0,8,0,61,0,100,0,0,0,0,0,0,'',53,1,20985,0,0,5000,2,7,0,0,0,0,0,0,0,'Captain Saeed - Link - Start Escort (run, aggressive, despawn 5 s at end)'),
(20985,0,9,10,40,0,100,0,16,20985,0,0,0,'',54,900000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Saeed - On WP 16 (manaforge entrance) - Pause'),
(20985,0,10,11,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,12,1,0,0,0,0,0,0,'Captain Saeed - Link - Say 1 (Tell me when you are ready)'),
(20985,0,11,0,61,0,100,0,0,0,0,0,0,'',81,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Saeed - Link - Set npcflag gossip'),
(20985,0,12,13,62,0,100,0,8228,1,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Captain Saeed - On Gossip Option 1 - Close Gossip'),
(20985,0,13,14,61,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Saeed - Link - Remove npcflags'),
(20985,0,14,15,61,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Saeed - Link - Say 2 (Now or never)'),
(20985,0,15,0,61,0,100,0,0,0,0,0,0,'',65,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Saeed - Link - Resume Escort'),
(20985,0,16,17,40,0,100,0,18,20985,0,0,0,'',54,900000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Saeed - On WP 18 (below Dimensius) - Pause'),
(20985,0,17,0,61,0,100,0,0,0,0,0,0,'',80,2098500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Saeed - Link - Run Attack Script'),
(20985,0,18,0,7,0,100,0,0,0,0,0,0,'',65,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Saeed - On Evade - Resume Escort (after the fight)'),
(20985,0,19,20,40,0,100,0,19,20985,0,0,0,'',45,3,3,0,0,0,0,9,21805,0,80,0,0,0,0,'Captain Saeed - On WP 19 - Set Data 3 3 Avengers (despawn)'),
(20985,0,20,0,61,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,9,20984,0,80,0,0,0,0,'Captain Saeed - Link - Set Data 3 3 Defenders (despawn)'),
(20985,0,21,22,6,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,9,21805,0,80,0,0,0,0,'Captain Saeed - On Death / escort lost - Set Data 3 3 Avengers (despawn)'),
(20985,0,22,0,61,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,9,20984,0,80,0,0,0,0,'Captain Saeed - Link - Set Data 3 3 Defenders (despawn)'),
(2098500,9,0,0,0,0,100,0,0,0,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Saeed - Actionlist - Say 3 (Your destruction has come)'),
(2098500,9,1,0,0,0,100,0,3000,3000,0,0,0,'',19,33555200,0,0,0,0,0,19,19554,60,0,0,0,0,0,'Captain Saeed - Actionlist - Dimensius remove Not Selectable / Immune'),
(2098500,9,2,0,0,0,100,0,0,0,0,0,0,'',18,4,0,0,0,0,0,19,19554,60,0,0,0,0,0,'Captain Saeed - Actionlist - Dimensius set Disable Move'),
(2098500,9,3,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,9,21805,0,60,0,0,0,0,'Captain Saeed - Actionlist - Set Data 2 2 Avengers (attack)'),
(2098500,9,4,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,9,20984,0,60,0,0,0,0,'Captain Saeed - Actionlist - Set Data 2 2 Defenders (attack)'),
(2098500,9,5,0,0,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,19,19554,60,0,0,0,0,0,'Captain Saeed - Actionlist - Attack Dimensius'),
(19554,0,0,1,4,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dimensius - On Aggro - Yell 1 (Dimensius is infinite)'),
(19554,0,1,0,61,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dimensius - Link - Emote 2 (laughs)'),
(19554,0,2,0,0,0,100,0,3000,4000,7000,10000,0,'',11,37500,64,0,0,0,0,2,0,0,0,0,0,0,0,'Dimensius - In Combat - Cast Shadow Spiral'),
(19554,0,3,0,0,0,100,0,5000,7000,10000,16000,0,'',11,37412,0,0,0,0,0,5,50,1,0,0,0,0,0,'Dimensius - In Combat - Cast Shadow Vault'),
(19554,0,4,5,2,0,100,1,0,75,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dimensius - At 75% Health - Yell 3 (I hunger) (No Repeat)'),
(19554,0,5,6,61,0,100,0,0,0,0,0,0,'',12,21780,4,30000,0,0,0,1,0,0,0,28,0,0,0,'Dimensius - Link - Summon Spawn of Dimensius'),
(19554,0,6,7,61,0,100,0,0,0,0,0,0,'',12,21780,4,30000,0,0,0,1,0,0,0,-28,0,0,0,'Dimensius - Link - Summon Spawn of Dimensius'),
(19554,0,7,8,61,0,100,0,0,0,0,0,0,'',12,21780,4,30000,0,0,0,1,0,0,0,0,28,0,0,'Dimensius - Link - Summon Spawn of Dimensius'),
(19554,0,8,0,61,0,100,0,0,0,0,0,0,'',12,21780,4,30000,0,0,0,1,0,0,0,0,-28,0,0,'Dimensius - Link - Summon Spawn of Dimensius'),
(19554,0,9,10,7,0,100,0,0,0,0,0,0,'',18,33555200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dimensius - On Evade - Set Not Selectable / Immune again'),
(19554,0,10,0,61,0,100,0,0,0,0,0,0,'',19,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dimensius - Link - Remove Disable Move'),
(19554,0,11,0,6,0,100,0,0,0,0,0,0,'',45,4,4,0,0,0,0,19,21805,100,0,0,0,0,0,'Dimensius - On Death - Set Data 4 4 closest Protectorate Avenger (victory line)'),
(21780,0,0,0,37,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spawn of Dimensius - On AI Init - Set React Passive'),
(21780,0,1,2,60,0,100,257,0,0,0,0,0,'',11,37450,2,0,0,0,0,19,19554,50,0,0,0,0,0,'Spawn of Dimensius - On Update - Cast Dimensius Feeding (No Repeat)'),
(21780,0,2,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spawn of Dimensius - Link - Emote 0 (channelling power)'),
(-57500,0,0,0,0,0,100,0,0,1000,3000,4000,0,'',11,36500,64,0,0,0,0,2,0,0,0,0,0,0,0,'Protectorate Avenger - In Combat - Cast Glaive'),
(-57500,0,1,0,38,0,100,0,1,1,0,0,0,'',29,3,45,0,0,0,0,19,20985,40,0,0,0,0,0,'Protectorate Avenger - On Data 1 1 - Follow Captain Saeed'),
(-57500,0,2,0,38,0,100,0,2,2,0,0,0,'',49,0,0,0,0,0,0,19,19554,80,0,0,0,0,0,'Protectorate Avenger - On Data 2 2 - Attack Dimensius'),
(-57500,0,3,0,38,0,100,0,3,3,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Avenger - On Data 3 3 - Despawn'),
(-57500,0,4,0,38,0,100,0,4,4,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Avenger - On Data 4 4 - Say 0 (victorious)'),
(-57501,0,0,0,0,0,100,0,0,1000,3000,4000,0,'',11,36500,64,0,0,0,0,2,0,0,0,0,0,0,0,'Protectorate Avenger - In Combat - Cast Glaive'),
(-57501,0,1,0,38,0,100,0,1,1,0,0,0,'',29,3,100,0,0,0,0,19,20985,40,0,0,0,0,0,'Protectorate Avenger - On Data 1 1 - Follow Captain Saeed'),
(-57501,0,2,0,38,0,100,0,2,2,0,0,0,'',49,0,0,0,0,0,0,19,19554,80,0,0,0,0,0,'Protectorate Avenger - On Data 2 2 - Attack Dimensius'),
(-57501,0,3,0,38,0,100,0,3,3,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Avenger - On Data 3 3 - Despawn'),
(-57501,0,4,0,38,0,100,0,4,4,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Avenger - On Data 4 4 - Say 0 (victorious)'),
(-57504,0,0,0,0,0,100,0,0,1000,3000,4000,0,'',11,36500,64,0,0,0,0,2,0,0,0,0,0,0,0,'Protectorate Avenger - In Combat - Cast Glaive'),
(-57504,0,1,0,38,0,100,0,1,1,0,0,0,'',29,3,150,0,0,0,0,19,20985,40,0,0,0,0,0,'Protectorate Avenger - On Data 1 1 - Follow Captain Saeed'),
(-57504,0,2,0,38,0,100,0,2,2,0,0,0,'',49,0,0,0,0,0,0,19,19554,80,0,0,0,0,0,'Protectorate Avenger - On Data 2 2 - Attack Dimensius'),
(-57504,0,3,0,38,0,100,0,3,3,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Avenger - On Data 3 3 - Despawn'),
(-57504,0,4,0,38,0,100,0,4,4,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Avenger - On Data 4 4 - Say 0 (victorious)'),
(-57505,0,0,0,0,0,100,0,0,1000,3000,4000,0,'',11,36500,64,0,0,0,0,2,0,0,0,0,0,0,0,'Protectorate Avenger - In Combat - Cast Glaive'),
(-57505,0,1,0,38,0,100,0,1,1,0,0,0,'',29,3,200,0,0,0,0,19,20985,40,0,0,0,0,0,'Protectorate Avenger - On Data 1 1 - Follow Captain Saeed'),
(-57505,0,2,0,38,0,100,0,2,2,0,0,0,'',49,0,0,0,0,0,0,19,19554,80,0,0,0,0,0,'Protectorate Avenger - On Data 2 2 - Attack Dimensius'),
(-57505,0,3,0,38,0,100,0,3,3,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Avenger - On Data 3 3 - Despawn'),
(-57505,0,4,0,38,0,100,0,4,4,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Avenger - On Data 4 4 - Say 0 (victorious)'),
(-57499,0,0,0,0,0,100,0,0,1000,3000,4000,0,'',11,36500,64,0,0,0,0,2,0,0,0,0,0,0,0,'Protectorate Defender - In Combat - Cast Glaive'),
(-57499,0,1,0,0,0,100,0,5000,10000,10000,20000,0,'',11,31553,0,0,0,0,0,2,0,0,0,0,0,0,0,'Protectorate Defender - In Combat - Cast Hamstring'),
(-57499,0,2,0,38,0,100,0,1,1,0,0,0,'',29,3,255,0,0,0,0,19,20985,40,0,0,0,0,0,'Protectorate Defender - On Data 1 1 - Follow Captain Saeed'),
(-57499,0,3,0,38,0,100,0,2,2,0,0,0,'',49,0,0,0,0,0,0,19,19554,80,0,0,0,0,0,'Protectorate Defender - On Data 2 2 - Attack Dimensius'),
(-57499,0,4,0,38,0,100,0,3,3,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Defender - On Data 3 3 - Despawn'),
(-57503,0,0,0,0,0,100,0,0,1000,3000,4000,0,'',11,36500,64,0,0,0,0,2,0,0,0,0,0,0,0,'Protectorate Defender - In Combat - Cast Glaive'),
(-57503,0,1,0,0,0,100,0,5000,10000,10000,20000,0,'',11,31553,0,0,0,0,0,2,0,0,0,0,0,0,0,'Protectorate Defender - In Combat - Cast Hamstring'),
(-57503,0,2,0,38,0,100,0,1,1,0,0,0,'',29,3,305,0,0,0,0,19,20985,40,0,0,0,0,0,'Protectorate Defender - On Data 1 1 - Follow Captain Saeed'),
(-57503,0,3,0,38,0,100,0,2,2,0,0,0,'',49,0,0,0,0,0,0,19,19554,80,0,0,0,0,0,'Protectorate Defender - On Data 2 2 - Attack Dimensius'),
(-57503,0,4,0,38,0,100,0,3,3,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Defender - On Data 3 3 - Despawn'),
(-57506,0,0,0,0,0,100,0,0,1000,3000,4000,0,'',11,36500,64,0,0,0,0,2,0,0,0,0,0,0,0,'Protectorate Defender - In Combat - Cast Glaive'),
(-57506,0,1,0,0,0,100,0,5000,10000,10000,20000,0,'',11,31553,0,0,0,0,0,2,0,0,0,0,0,0,0,'Protectorate Defender - In Combat - Cast Hamstring'),
(-57506,0,2,0,38,0,100,0,1,1,0,0,0,'',29,3,350,0,0,0,0,19,20985,40,0,0,0,0,0,'Protectorate Defender - On Data 1 1 - Follow Captain Saeed'),
(-57506,0,3,0,38,0,100,0,2,2,0,0,0,'',49,0,0,0,0,0,0,19,19554,80,0,0,0,0,0,'Protectorate Defender - On Data 2 2 - Attack Dimensius'),
(-57506,0,4,0,38,0,100,0,3,3,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Protectorate Defender - On Data 3 3 - Despawn');

DELETE FROM `waypoints` WHERE `entry`=20985;
INSERT INTO `waypoints` (`entry`,`pointid`,`position_x`,`position_y`,`position_z`,`point_comment`) VALUES
(20985,1,4254.23,2108.69,144.247,'Captain Saeed'),
(20985,2,4239.06,2114.86,146.952,'Captain Saeed'),
(20985,3,4225.45,2118.14,152.244,'Captain Saeed'),
(20985,4,4211.32,2107.93,156.698,'Captain Saeed'),
(20985,5,4206.56,2104.48,160.319,'Captain Saeed'),
(20985,6,4178.02,2075.21,163.157,'Captain Saeed'),
(20985,7,4175.38,2061.21,167.984,'Captain Saeed'),
(20985,8,4188.63,2023.8,184.663,'Captain Saeed'),
(20985,9,4173.8,1993.33,204.116,'Captain Saeed'),
(20985,10,4142.52,1973.01,218.002,'Captain Saeed'),
(20985,11,4101.52,2007.56,230.967,'Captain Saeed'),
(20985,12,4092.63,2026.51,236.429,'Captain Saeed'),
(20985,13,4059.49,2060.78,250.161,'Captain Saeed'),
(20985,14,4032.52,2077.06,254.449,'Captain Saeed'),
(20985,15,4001.34,2099.2,254.212,'Captain Saeed'),
(20985,16,3993.95,2090.21,254.32,'Captain Saeed'),
(20985,17,3989.37,2083.43,256.391,'Captain Saeed'),
(20985,18,3951.24,2024.99,257.005,'Captain Saeed'),
(20985,19,3936.4,2003,255.68,'Captain Saeed');

DELETE FROM `creature_text` WHERE (`CreatureID`=20985 AND `GroupID` IN (0,1,2,3)) OR (`CreatureID`=19554 AND `GroupID` IN (1,2,3)) OR (`CreatureID` IN (21780,21805) AND `GroupID`=0);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(20985,0,0,'You heard the fleshling! MOVE OUT!',12,0,100,15,0,0,18642,0,'Dimensius the All-Devouring event'),
(20985,1,0,'Tell me when you are ready, $n. We will attack on your command.',12,0,100,0,0,0,18643,0,'Dimensius the All-Devouring event'),
(20985,2,0,'It''s now or never, soldiers! Let''s do this! For K''aresh! For the Protectorate!',12,0,100,0,0,0,18644,0,'Dimensius the All-Devouring event'),
(20985,3,0,'The time for your destruction has finally come, Dimensius!',12,0,100,0,0,0,18645,0,'Dimensius the All-Devouring event'),
(19554,1,0,'Time only has meaning to mortals, insect. Dimensius is infinite!',14,0,100,0,0,0,18647,0,'Dimensius the All-Devouring event'),
(19554,2,0,'%s laughs.',16,0,100,0,0,0,18646,0,'Dimensius the All-Devouring event'),
(19554,3,0,'I hunger! Feed me the power of this forge, my children!',14,0,100,0,0,0,19420,0,'Dimensius the All-Devouring event'),
(21780,0,0,'%s begins channelling power into Dimensius.',16,0,100,0,0,0,19694,0,'Dimensius the All-Devouring event'),
(21805,0,0,'We are victorious! Dimensius is no more! Report back to the Professor, hero.',12,0,100,0,0,0,18649,0,'Dimensius the All-Devouring event');

DELETE FROM `gossip_menu_option` WHERE `MenuId`=8228 AND `OptionIndex`=1;
INSERT INTO `gossip_menu_option` (`MenuId`,`OptionIndex`,`OptionIcon`,`OptionText`,`OptionBroadcastTextId`,`OptionType`,`OptionNpcFlag`,`VerifiedBuild`) VALUES
(8228,1,0,'I am ready. Let''s make history!',18641,1,1,0);
DELETE FROM `gossip_menu` WHERE `MenuId`=8228 AND `TextId`=10232;
INSERT INTO `gossip_menu` (`MenuId`,`TextId`,`VerifiedBuild`) VALUES (8228,10232,0);
DELETE FROM `conditions` WHERE (`SourceTypeOrReferenceId`=15 AND `SourceGroup`=8228) OR (`SourceTypeOrReferenceId`=14 AND `SourceGroup`=8228);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(15,8228,0,0,0,9,0,10439,0,0,0,0,0,'','Captain Saeed - option 0 needs Dimensius the All-Devouring in the log'),
(15,8228,0,0,0,29,1,19554,150,0,1,0,0,'','Captain Saeed - option 0 only at his camp (not near Dimensius)'),
(15,8228,1,0,0,9,0,10439,0,0,0,0,0,'','Captain Saeed - option 1 needs Dimensius the All-Devouring in the log'),
(15,8228,1,0,0,29,1,19554,150,0,0,0,0,'','Captain Saeed - option 1 only at the manaforge (near Dimensius)'),
(14,8228,10229,0,0,29,1,19554,150,0,1,0,0,'','Captain Saeed - camp text'),
(14,8228,10232,0,0,29,1,19554,150,0,0,0,0,'','Captain Saeed - manaforge text (This is it, $n)');

SELECT 'dimensius_event' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=20985 AND `source_type`=0) AS `saeed_rows`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=2098500 AND `source_type`=9) AS `attack_list`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (-57500,-57501,-57504,-57505,-57499,-57503,-57506) AND `source_type`=0) AS `soldier_rows`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (19554,21780) AND `source_type`=0) AS `dimensius_rows`,
 (SELECT COUNT(*) FROM `waypoints` WHERE `entry`=20985) AS `waypoints`,
 (SELECT COUNT(*) FROM `creature_text` WHERE `CreatureID` IN (20985,19554,21780,21805)) AS `texts`,
 (SELECT COUNT(*) FROM `conditions` WHERE `SourceGroup`=8228 AND `SourceTypeOrReferenceId` IN (14,15)) AS `conditions`;
