-- Bloodgem Crystals (10204): using the Bloodgem Shard starts the Siphon Bloodgem channel (34367) on a
-- Netherstorm Crystal Target (19421), but the channel stops at once and no credit comes. Credit only comes
-- from the channel's own periodic trigger (Bloodgem Infusion 34379, quest complete effect) after the full
-- 10 seconds. Our target data, spawns and spell condition already match TDB 8.3.7, so the break is on the
-- core side. Like Blessing of Incineratus, give the credit when the siphon hits the crystal target.
-- The dump's only SAI row on the target (cast Red Beam with no target, does nothing; TDB has none) goes.
DELETE FROM `smart_scripts` WHERE `entryorguid`=19421 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19421,0,0,0,8,0,100,0,34367,0,0,0,0,'',15,10204,0,0,0,0,0,7,0,0,0,0,0,0,0,'Netherstorm Crystal Target - On Spellhit Siphon Bloodgem - Quest Credit Bloodgem Crystals');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19421;

-- TDB prerequisite: Bloodgem Crystals follows Manaforge B'naar (10189), like the quest text says.
UPDATE `quest_template_addon` SET `PrevQuestID`=10189 WHERE `ID`=10204;

SELECT 'bloodgem_crystals' AS `check`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=19421 AND `source_type`=0 AND `event_type`=8 AND `action_type`=15) AS `credit_rows`,
  (SELECT `PrevQuestID` FROM `quest_template_addon` WHERE `ID`=10204) AS `prev_quest`;
