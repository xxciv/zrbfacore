-- Zuluhed the Whacked (10866), Four 2026-12-31: several Zuluheds in the Dragonmaw Fortress arena.
-- TDB 8.3.7 and AzerothCore spawn no Zuluhed: Karynaku summons him for 5 minutes when you take the quest
-- (our Karynaku script already does that). Ours also had a permanent custom copy (guid 30000015), and our
-- Zuluhed script summoned 8 more Dragonmaw Elites every time he spawned, so every pickup stacked more.
--  * static Zuluhed 30000015 removed;
--  * Zuluhed 11980 and Dragonmaw Elite 22331 scripts as TDB (TDB and AzerothCore agree): on summon he speaks,
--    Rain of Fire / Demon Portal in combat, Nether Infusion and a yell at 25%; the elites keep TDB's ranged AI
--    (our dump rows also failed the quest when an elite or Zuluhed killed you, which neither has).
-- Safe to run twice.

DELETE FROM `creature_addon` WHERE `guid`=30000015;
DELETE FROM `creature` WHERE `guid`=30000015 AND `id`=11980;

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (11980,22331);
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` IN (1198000,1198001);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11980,0,0,0,54,0,100,512,0,0,0,0,0,'',80,1198000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Zuluhed the Whacked - Just Summoned - action list'),
(11980,0,1,0,0,0,100,0,12000,12000,12000,12000,0,'',11,19717,0,0,0,0,0,5,0,0,0,0,0,0,0,'Zuluhed the Whacked - IC - Cast rain'),
(11980,0,2,0,0,0,100,0,30000,30000,60000,60000,0,'',11,38876,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zuluhed the Whacked - IC - Summon portal'),
(11980,0,3,0,2,0,100,513,0,25,0,0,0,'',80,1198001,2,0,0,0,0,1,0,0,0,0,0,0,0,'Zuluhed the Whacked - On 25% health - ActionList'),
(22331,0,0,1,1,0,100,513,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Out of Combat - Disable Combat Movement (No Repeat)'),
(22331,0,1,0,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Out of Combat - Stop Attacking (No Repeat)'),
(22331,0,2,3,4,0,100,1,0,0,0,0,0,'',11,38858,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Elite - On Aggro - Cast ''Shoot'' (No Repeat)'),
(22331,0,3,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - On Aggro - Increment Phase By 1 (No Repeat)'),
(22331,0,4,5,9,1,100,0,5,80,2300,3900,0,'',11,38858,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Elite - Within 5-80 Range - Cast ''Shoot'' (Phase 1)'),
(22331,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Within 5-80 Range - Set Sheath Ranged (Phase 1)'),
(22331,0,6,7,9,1,100,0,45,80,2000,2000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Within 45-80 Range - Enable Combat Movement (Phase 1)'),
(22331,0,7,0,61,1,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Within 45-80 Range - Start Attacking (Phase 1)'),
(22331,0,8,9,9,1,100,0,0,5,2000,2000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Within 0-5 Range - Enable Combat Movement (Phase 1)'),
(22331,0,9,10,61,1,100,512,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Within 0-5 Range - Set Sheath Melee (Phase 1)'),
(22331,0,10,0,61,1,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Within 0-5 Range - Start Attacking (Phase 1)'),
(22331,0,11,12,9,1,100,0,5,15,2000,2000,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Within 5-15 Range - Disable Combat Movement (Phase 1)'),
(22331,0,12,0,61,1,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Within 5-15 Range - Stop Attacking (Phase 1)'),
(22331,0,13,14,0,0,100,0,6000,9000,12000,16000,0,'',11,38861,1,0,0,0,0,5,0,0,0,0,0,0,0,'Dragonmaw Elite - In Combat - Cast ''Aimed Shot'''),
(22331,0,14,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - In Combat - Set Sheath Ranged'),
(22331,0,15,0,0,0,100,0,4000,6000,12000,16000,0,'',11,38859,32,0,0,0,0,5,0,0,0,0,0,0,0,'Dragonmaw Elite - In Combat - Cast ''Serpent Sting'''),
(22331,0,16,17,2,0,100,513,0,15,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Between 0-15% Health - Increment Phase By 1 (No Repeat)'),
(22331,0,17,18,61,0,100,512,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - Between 0-15% Health - Enable Combat Movement (No Repeat)'),
(22331,0,18,0,61,0,100,512,0,0,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Dragonmaw Elite - Between 0-15% Health - Flee For Assist (No Repeat)'),
(22331,0,19,0,7,0,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Elite - On Evade - Set Sheath Melee (No Repeat)'),
(1198000,9,0,0,0,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zuluhed the Whacked - action list - text'),
(1198000,9,1,0,0,0,100,0,5000,5000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zuluhed the Whacked - action list - text'),
(1198000,9,2,0,0,0,100,0,4000,4000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zuluhed the Whacked - action list - text'),
(1198001,9,0,0,0,0,100,0,0,0,0,0,0,'',11,38853,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zuluhed the Whacked - ActionList - Cast Infusion'),
(1198001,9,1,0,0,0,100,0,0,0,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zuluhed the Whacked - ActionList - Text');

SELECT 'zuluhed_single' AS `check`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=11980) AS `static_zuluhed_0`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (11980,22331,1198000,1198001)) AS `rows_29`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=22112 AND `source_type`=0 AND `event_type`=19 AND `action_type`=12 AND `action_param1`=11980) AS `karynaku_summon_1`;
