-- Class "practice" quests that need Spell Practice Credit 44175 and never gave it.
-- Same cause as the Ammen Vale dummy (_71, confirmed): the generic npc_training_dummy script
-- gives no credit. TDB 8.3.7 has the same gaps (it only scripts Shadowglen and Deathknell).

-- 1) Shadowglen 44614 (Frost Nova 26940), Camp Narache 44848 (The First Lesson 27020, Charge),
--    New Tinkertown 44171 (The Power of a Warlock 26201, Corruption x5): the start-zone dummy
--    script, as on Northshire 44548 and Ammen Vale 44703. Its spell list has Frost Nova 122,
--    Charge 100 and Corruption 172. Immunity mask back to TDB 8.3.7 (32).
UPDATE `creature_template` SET `ScriptName`='npc_training_dummy_start_zones', `mechanic_immune_mask`=32 WHERE `entry` IN (44614,44848,44171);

-- 2) Kezan 48304 (Charge 14013, Eviscerate 14010 x3, Learning the Word 14009 x3): the C++
--    dummy checks Eviscerate as 2098, which is Dispatch in 8.3.7; the rogue's Eviscerate is
--    196819. Use TDB's Shadowglen SmartAI dummy pattern instead, with the 8.3.7 spell ids.
UPDATE `creature_template` SET `ScriptName`='', `AIName`='SmartAI', `mechanic_immune_mask`=32 WHERE `entry`=48304;
DELETE FROM `smart_scripts` WHERE `entryorguid`=48304 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(48304,0,0,0,8,0,100,512,100,0,0,0,0,'',33,44175,0,0,0,0,0,7,0,0,0,0,0,0,0,'Training Dummy - On spell hit Charge - Credit practice'),
(48304,0,1,0,8,0,100,512,196819,0,0,0,0,'',33,44175,0,0,0,0,0,7,0,0,0,0,0,0,0,'Training Dummy - On spell hit Eviscerate - Credit practice'),
(48304,0,2,0,8,0,100,512,589,0,0,0,0,'',33,44175,0,0,0,0,0,7,0,0,0,0,0,0,0,'Training Dummy - On spell hit Shadow Word: Pain - Credit practice'),
(48304,0,3,0,8,0,100,512,122,0,0,0,0,'',33,44175,0,0,0,0,0,7,0,0,0,0,0,0,0,'Training Dummy - On spell hit Frost Nova - Credit practice'),
(48304,0,4,0,8,0,100,512,172,0,0,0,0,'',33,44175,0,0,0,0,0,7,0,0,0,0,0,0,0,'Training Dummy - On spell hit Corruption - Credit practice'),
(48304,0,5,0,6,0,100,512,0,0,0,0,0,'',70,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Training Dummy - On death - Respawn');

-- 3) Gilneas: Charge 14266, Frost Nova 14281, Eviscerate 14272, Corruption 14274 are practiced on
--    Bloodfang Worgen 35118, which had no spell-hit credit at all (TDB neither).
DELETE FROM `smart_scripts` WHERE `entryorguid`=35118 AND `source_type`=0 AND `id` BETWEEN 10 AND 13;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(35118,0,10,0,8,0,100,512,100,0,0,0,0,'',33,44175,0,0,0,0,0,7,0,0,0,0,0,0,0,'Bloodfang Worgen - On spell hit Charge - Credit practice'),
(35118,0,11,0,8,0,100,512,122,0,0,0,0,'',33,44175,0,0,0,0,0,7,0,0,0,0,0,0,0,'Bloodfang Worgen - On spell hit Frost Nova - Credit practice'),
(35118,0,12,0,8,0,100,512,196819,0,0,0,0,'',33,44175,0,0,0,0,0,7,0,0,0,0,0,0,0,'Bloodfang Worgen - On spell hit Eviscerate - Credit practice'),
(35118,0,13,0,8,0,100,512,172,0,0,0,0,'',33,44175,0,0,0,0,0,7,0,0,0,0,0,0,0,'Bloodfang Worgen - On spell hit Corruption - Credit practice');
