-- Zangarmarsh quest pass (Four, 2026-11-30). Herald.

-- Balance Must Be Preserved (9720): the four Steam Pump Credit Markers gave
-- their credit with target NONE, which in this core means "loot recipients",
-- and nobody loots a marker, so planting Ironvine Seeds never counted. The
-- rows were also not repeatable, so a marker could only fire once per server
-- run, and the Umbrafen marker despawned instead of calling its overseer.
-- TDB 8.3.7 rows: credit the invoker, summon a Steam Pump Overseer.
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (17998,17999,18000,18002) AND `source_type`=0;

INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17998,0,0,0,8,0,100,512,31736,0,0,0,0,'',33,17998,0,0,0,0,0,7,0,0,0,0,0,0,0,'Umbrafen Steam Pump Credit Marker - On Spellhit \'Ironvine Seeds\' - Quest Credit \'Balance Must Be Preserved\' (No Repeat) (Dungeon)'),
(17998,0,1,0,8,0,100,0,31736,0,0,0,0,'',12,18340,4,30000,0,0,0,8,0,0,0,-752.349,5940.81,18.261,4.4444,'Umbrafen Steam Pump Credit Marker - On Spellhit \'Ironvine Seeds\' - Summon Creature \'Steam Pump Overseer\''),
(17999,0,0,0,8,0,100,512,31736,0,0,0,0,'',33,17999,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lagoon Steam Pump Credit Marker - On Spellhit \'Ironvine Seeds\' - Quest Credit \'Balance Must Be Preserved\' (No Repeat) (Dungeon)'),
(17999,0,1,0,8,0,100,0,31736,0,0,0,0,'',12,18340,4,30000,0,0,0,8,0,0,0,-227.935,6307.86,21.967,5.71962,'Lagoon Steam Pump Credit Marker - On Spellhit \'Ironvine Seeds\' - Summon Creature \'Steam Pump Overseer\''),
(18000,0,0,0,8,0,100,512,31736,0,0,0,0,'',33,18000,0,0,0,0,0,7,0,0,0,0,0,0,0,'Serpent Steam Pump Credit Marker - On Spellhit \'Ironvine Seeds\' - Quest Credit \'Balance Must Be Preserved\' (No Repeat) (Dungeon)'),
(18000,0,1,0,8,0,100,0,31736,0,0,0,0,'',12,18340,4,30000,0,0,0,8,0,0,0,579.913,6342.9,23.849,2.15906,'Serpent Steam Pump Credit Marker - On Spellhit \'Ironvine Seeds\' - Summon Creature \'Steam Pump Overseer\''),
(18002,0,0,0,8,0,100,512,31736,0,0,0,0,'',33,18002,0,0,0,0,0,7,0,0,0,0,0,0,0,'Marshlight Steam Pump Credit Marker - On Spellhit \'Ironvine Seeds\' - Quest Credit \'Balance Must Be Preserved\' (No Repeat) (Dungeon)'),
(18002,0,1,0,8,0,100,0,31736,0,0,0,0,'',12,18340,4,30000,0,0,0,8,0,0,0,477.12,8189.8,21.985,0.486592,'Marshlight Steam Pump Credit Marker - On Spellhit \'Ironvine Seeds\' - Summon Creature \'Steam Pump Overseer\'');


-- Fhwoor Smash! (9729): Fhwoor's escort script was a stand-in that paused at
-- waypoint 16 and waited for a "waypoint 20 ended" credit on a 61-point path,
-- so it never completed. TDB 8.3.7 script: Fhwoor walks to the Ark of Ssslith,
-- takes it, Ssslith with a Bloodscale Enchantress and Slavedriver ambush at
-- waypoint 43, and the quest completes back at Sporeggar (fails if he dies).
-- The ambushers get their TDB "just summoned" walk rows (appended after their
-- own combat rows).
DELETE FROM `smart_scripts` WHERE `entryorguid`=17877 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (1787700,1787701) AND `source_type`=9;

INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17877,0,0,1,19,0,100,512,9729,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fhwoor - On Quest Accept (Fhwoor Smash) - Store Targetlist'),
(17877,0,1,18,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fhwoor - On Quest Accept (Fhwoor Smash) - Say Line 0'),
(17877,0,2,0,6,0,100,512,0,0,0,0,0,'',6,9729,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fhwoor - On Death - Fail Quest Fhwoor Smash'),
(17877,0,3,4,40,0,100,0,11,17877,0,0,0,'',1,1,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fhwoor - On Reached WP11 - Say Line 1'),
(17877,0,4,0,61,0,100,512,0,0,0,0,0,'',54,20000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - On Reached WP11 - Pause WP (20 seconds)'),
(17877,0,5,0,40,0,100,0,12,17877,0,0,0,'',1,2,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fhwoor - On Reached WP12 - Say Line 2'),
(17877,0,6,7,40,0,100,0,27,17877,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - On Reached WP27 - Say Line 3'),
(17877,0,7,8,61,0,100,512,0,0,0,0,0,'',54,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - On Reached WP27 - Pause WP (5 seconds)'),
(17877,0,8,0,61,0,100,512,0,0,0,0,0,'',70,120,0,0,0,0,0,20,182082,0,0,0,0,0,0,'Fhwoor - On Reached WP27 - Despawn The Ark of Ssslith'),
(17877,0,9,10,40,0,100,0,43,17877,0,0,0,'',1,4,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fhwoor - On Reached WP43 - Say Line 4'),
(17877,0,10,11,61,0,100,512,0,0,0,0,0,'',54,20000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - On Reached WP43 - Pause WP (20 seconds)'),
(17877,0,11,12,61,0,100,512,0,0,0,0,0,'',12,18154,1,300000,0,0,0,8,0,0,0,168.547,8207.52,22.9772,4.46765,'Fhwoor - On Reached WP43 - Summon Ssslith'),
(17877,0,12,13,61,0,100,512,0,0,0,0,0,'',12,18088,1,300000,0,0,0,8,0,0,0,172.866,8214.89,22.3114,4.19824,'Fhwoor - On Reached WP43 - Summon Bloodscale Enchantress'),
(17877,0,13,0,61,0,100,512,0,0,0,0,0,'',12,18089,1,300000,0,0,0,8,0,0,0,166.766,8215.02,22.6331,4.60475,'Fhwoor - On Reached WP43 - Summon Bloodscale Slavedriver'),
(17877,0,14,0,11,0,100,512,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - On Spawn Set Active'),
(17877,0,15,0,40,0,100,0,44,17877,0,0,0,'',1,5,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fhwoor - On Reached WP44 - Say Line 5'),
(17877,0,16,0,40,0,100,512,45,17877,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - On Reached WP45 - Set Run On'),
(17877,0,17,0,40,0,100,512,60,17877,0,0,0,'',80,1787701,2,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - On Reached WP60 - Run Script 2'),
(17877,0,18,0,61,0,100,512,0,0,0,0,0,'',80,1787700,2,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - On Quest Accept - Run Script 1'),
(17877,0,19,20,40,0,100,512,61,17877,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,2.04204,'Fhwoor - On Reached WP61 - Set Orientation'),
(17877,0,20,21,61,0,100,512,0,0,0,0,0,'',81,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - On Reached WP61 - Set Npc Flags'),
(17877,0,21,22,61,0,100,512,0,0,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - On Reached WP61 - Turn Run Off'),
(17877,0,22,23,61,0,100,512,0,0,0,0,0,'',1,7,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fhwoor - On Reached WP61 - Say Line 7'),
(17877,0,23,24,61,0,100,512,0,0,0,0,0,'',2,1709,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - On Reached WP61 - Set Faction'),
(17877,0,24,0,61,0,100,512,0,0,0,0,0,'',15,9729,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fhwoor - On Reached WP61 - Complete Quest'),
(17877,0,25,0,9,0,100,512,0,10,20000,30000,0,'',11,31277,2,0,0,0,0,7,0,0,0,0,0,0,0,'Fhwoor - On Range - Cast Stomp'),
(1787700,9,0,0,0,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - Script - Set NPC Flags'),
(1787700,9,1,0,0,0,100,0,0,0,0,0,0,'',2,250,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - Script - Set Faction'),
(1787700,9,2,0,0,0,100,0,10000,10000,0,0,0,'',53,0,17877,0,0,0,2,1,0,0,0,0,0,0,0,'Fhwoor - Script - Start WP'),
(1787701,9,0,0,0,0,100,0,0,0,0,0,0,'',54,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - Script 2 - Pause WP (5 Seconds)'),
(1787701,9,1,0,0,0,100,0,0,0,0,0,0,'',1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fhwoor - Script 2 - Say Line 6'),
(1787701,9,2,0,0,0,100,0,0,0,0,0,0,'',50,182082,180,0,0,0,0,8,0,0,0,249.717,8482.18,22.9652,3.15906,'Fhwoor - Script 2 - Summon The Ark of Ssslith');

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND ((`entryorguid`=18088 AND `id` IN (5,6)) OR (`entryorguid`=18089 AND `id` IN (1,2)) OR (`entryorguid`=18154 AND `id` IN (2,3)));

INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18088,0,5,0,54,0,100,512,0,0,0,0,0,'',53,0,18088,0,0,0,2,1,0,0,0,0,0,0,0,'Bloodscale Enchantress - On Just Summoned - Start WP'),
(18088,0,6,0,40,0,100,512,6,18088,0,0,0,'',66,0,0,0,0,0,0,19,17877,0,0,0,0,0,0,'Bloodscale Enchantress - On Reached WP12 - Face Fhwoor'),
(18089,0,1,0,54,0,100,512,0,0,0,0,0,'',53,0,18089,0,0,0,2,1,0,0,0,0,0,0,0,'Bloodscale Slavedriver - On Just Summoned - Start WP'),
(18089,0,2,0,40,0,100,512,8,18089,0,0,0,'',66,0,0,0,0,0,0,19,17877,0,0,0,0,0,0,'Bloodscale Slavedriver - On Reached WP12 - Face Fhwoor'),
(18154,0,2,0,54,0,100,512,0,0,0,0,0,'',53,0,18154,0,0,0,2,1,0,0,0,0,0,0,0,'Ssslith - On Just Summoned - Start WP'),
(18154,0,3,0,40,0,100,512,12,18154,0,0,0,'',66,0,0,0,0,0,0,19,17877,0,0,0,0,0,0,'Ssslith - On Reached WP12 - Face Fhwoor');


-- Have You Ever Seen One of These? (9816): the Murloc Cage spell (31949) sends
-- event 11424, which had no script, so releasing the murlocs did nothing.
-- TDB 8.3.7 event: open the cage (TDB guid 6781 = our 26360) for 3 minutes,
-- summon a Baby Murloc for 3 hours, give the credit.
DELETE FROM `event_scripts` WHERE `id`=11424;
INSERT INTO `event_scripts` (`id`,`delay`,`command`,`datalong`,`datalong2`,`dataint`,`x`,`y`,`z`,`o`) VALUES
(11424,1,9,26360,180,0,0,0,0,0),
(11424,5,10,18152,10800,0,1176.53,8130.83,20.13,1.86),
(11424,5,8,18152,0,0,0,0,0,0);

-- A Spirit Ally? (9847): placing the Feralfen Totem (spell 32037, event 11413)
-- summoned the Serpent Spirit, but nothing gave the "Summon Serpent Spirit"
-- credit (TDB 8.3.7 has the same gap). Add the credit to the event.
DELETE FROM `event_scripts` WHERE `id`=11413 AND `command`=8;
INSERT INTO `event_scripts` (`id`,`delay`,`command`,`datalong`,`datalong2`,`dataint`,`x`,`y`,`z`,`o`) VALUES
(11413,1,8,18185,0,0,0,0,0,0);

-- The Ward of Wakening (10961) turn-in at Morthis Whisperwing (Cenarion
-- Refuge): only the linked half of his script was here, so it never ran.
-- TDB 8.3.7 rows and action list 2283200.
DELETE FROM `smart_scripts` WHERE `entryorguid`=22832 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2283200 AND `source_type`=9;

INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22832,0,0,1,20,0,100,0,10961,0,0,0,0,'',80,2283200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Morthis Whisperwing - On Quest \'The Ward of Wakening\' Finished - Run Script'),
(22832,0,1,0,61,0,100,0,10961,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Morthis Whisperwing - On Quest \'The Ward of Wakening\' Finished - Store Targetlist'),
(2283200,9,0,0,0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Morthis Whisperwing - On Script - Remove Npc Flag Questgiver'),
(2283200,9,1,0,0,0,100,0,1000,1000,0,0,0,'',1,0,5000,0,0,0,0,12,1,0,0,0,0,0,0,'Morthis Whisperwing - On Script - Say Line 0'),
(2283200,9,2,0,0,0,100,0,5000,5000,0,0,0,'',90,8,0,0,0,0,0,0,0,0,0,0,0,0,0,'Morthis Whisperwing - On Script - Set Flag Standstate Kneel'),
(2283200,9,3,0,0,0,100,0,2000,2000,0,0,0,'',1,1,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Morthis Whisperwing - On Script - Say Line 1'),
(2283200,9,4,0,0,0,100,0,3000,3000,0,0,0,'',91,8,0,0,0,0,0,0,0,0,0,0,0,0,0,'Morthis Whisperwing - On Script - Set Remove Standstate Kneel'),
(2283200,9,5,0,0,0,100,0,3000,3000,0,0,0,'',1,2,4000,0,0,0,0,1,0,0,0,0,0,0,0,'Morthis Whisperwing - On Script - Say Line 2'),
(2283200,9,6,0,0,0,100,0,4000,4000,0,0,0,'',1,3,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Morthis Whisperwing - On Script - Say Line 3'),
(2283200,9,7,0,0,0,100,0,1000,1000,0,0,0,'',82,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Morthis Whisperwing - On Script - Add Npc Flag Questgiver');
-- TDB's kneel/stand steps use target NONE, which does nothing here; point them at Morthis himself.
UPDATE `smart_scripts` SET `target_type`=1 WHERE `entryorguid`=2283200 AND `source_type`=9 AND `action_type` IN (90,91);
