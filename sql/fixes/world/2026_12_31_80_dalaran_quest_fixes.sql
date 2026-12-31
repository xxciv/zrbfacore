-- Herald 2026-12-31: Dalaran (571/4395) quest pass, part 1. Runs on top of Wayfarer's Dalaran passes (PR #183, #196).
-- Safe to run twice.

-- Blood Is Thicker 13833 (fishing daily, part of Chasing Marcia): the Pool of Blood 194479 that Animal Blood
-- leaves in Borean Tundra water had no loot, so Bloodtooth Frenzy 45905 could not be caught. TDB 8.3.7 loot 27003.
UPDATE `gameobject_template` SET `Data1`=27003 WHERE `entry`=194479; -- whatever loot id it had (0 in our dump, 194479 on the live server)
DELETE FROM `gameobject_loot_template` WHERE `Entry`=27003 AND `Item`=45905;
INSERT INTO `gameobject_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(27003,45905,0,100,1,1,0,2,3,'Pool of Blood - Bloodtooth Frenzy');
-- Four Borean beasts cast Animal Blood on death without the triggered flag (a dead caster can't cast), = TDB 2.
UPDATE `smart_scripts` SET `action_param2`=2 WHERE `source_type`=0 AND `entryorguid` IN (25487,25489,25680,25829) AND `event_type`=6 AND `action_type`=11 AND `action_param1`=46221;

-- A Suitable Disguise 20438/24556: Shandy Glossgleam's laundry event summons the Clean Laundry 201384 (60 s).
-- A standing copy 7 yd away let the quest skip the event. TDB and AzerothCore spawn none.
DELETE FROM `gameobject` WHERE `guid`=52508 AND `id`=201384;

-- What The Dragons Know (Horde 24555): Krasus's Horde option lacked TDB's quest condition (showed to everyone).
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=10199 AND `SourceEntry`=1 AND `ConditionTypeOrReference`=9;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,10199,1,0,0,9,0,24555,0,0,0,0,0,'','Show gossip option 1 if player has quest 24555 (Horde)');

-- The Sunreaver Plan 14457 / The Silver Covenant's Scheme 24557: the two agents get TDB's script (Hooked Net on aggro,
-- TDB timers). Katherine Lee 28705: TDB script (pauses her walk while you talk to her).
DELETE FROM `smart_scripts` WHERE `entryorguid`=28705 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28705,0,0,0,11,0,100,512,0,0,0,0,0,'',53,0,28705,1,0,0,0,1,0,0,0,0,0,0,0,'Katherine Lee - On Respawn - Start Waypoint'),
(28705,0,1,2,40,0,100,512,5,28705,0,0,0,'',54,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Katherine Lee - On Waypoint 5 Reached - Pause Waypoint'),
(28705,0,2,0,61,0,100,512,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.837758,'Katherine Lee - On Waypoint 5 Reached - Set Orientation 1'),
(28705,0,3,4,40,0,100,512,10,28705,0,0,0,'',54,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Katherine Lee - On Waypoint 10 Reached - Pause Waypoint'),
(28705,0,4,0,61,0,100,512,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,2.40855,'Katherine Lee - On Waypoint 10 Reached - Set Orientation 2'),
(28705,0,5,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Katherine Lee - On Gossip Hello - Pause Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=36774 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(36774,0,0,0,4,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Silver Covenant Agent - On Aggro - Say Line 0'),
(36774,0,1,0,4,0,100,0,0,0,0,0,0,'',11,59260,0,0,0,0,0,2,0,0,0,0,0,0,0,'Silver Covenant Agent - On Aggro - Cast \'Hooked Net\''),
(36774,0,2,0,67,0,100,0,1000,3000,0,0,0,'',11,71410,0,0,0,0,0,2,0,0,0,0,0,0,0,'Silver Covenant Agent - On Behind Target - Cast \'Backstab\''),
(36774,0,3,0,0,0,100,0,1000,1500,3000,3000,0,'',11,60195,0,0,0,0,0,2,0,0,0,0,0,0,0,'Silver Covenant Agent - In Combat - Cast \'Sinister Strike\''),
(36774,0,4,0,0,0,100,1,4000,6000,0,0,0,'',11,71400,1,0,0,0,0,2,0,0,0,0,0,0,0,'Silver Covenant Agent - In Combat - Cast \'Vanish\''),
(36774,0,5,0,0,0,100,0,9000,13000,20000,20000,0,'',11,15691,0,0,0,0,0,2,0,0,0,0,0,0,0,'Silver Covenant Agent - In Combat - Cast \'Eviscerate\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=36776 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(36776,0,0,0,4,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunreaver Agent - On Aggro - Say Line 0'),
(36776,0,1,0,4,0,100,0,0,0,0,0,0,'',11,59260,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunreaver Agent - On Aggro - Cast \'Hooked Net\''),
(36776,0,2,0,67,0,100,0,1000,3000,0,0,0,'',11,71410,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunreaver Agent - On Behind Target - Cast \'Backstab\''),
(36776,0,3,0,0,0,100,0,1000,1500,3000,3000,0,'',11,60195,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunreaver Agent - In Combat - Cast \'Sinister Strike\''),
(36776,0,4,0,0,0,100,1,4000,6000,0,0,0,'',11,71400,1,0,0,0,0,2,0,0,0,0,0,0,0,'Sunreaver Agent - In Combat - Cast \'Vanish\''),
(36776,0,5,0,0,0,100,0,9000,13000,20000,20000,0,'',11,15691,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunreaver Agent - In Combat - Cast \'Eviscerate\'');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=36774 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=36776 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28705 AND `ScriptName`='';
