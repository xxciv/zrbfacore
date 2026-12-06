-- The Underbog (map 546): Earthbinder Rayge is a friendly NPC you talk to, 2026-12-06.
--
-- Found (Four, 2026-12-06): "left clicking on Earthbinder Rayge gives you credit, but it also acts like you can
-- attack him. the mouse over is a sword instead of gossip/talk". Our template had faction 7 (attackable creature),
-- no gossip flag, and a script that gave the Rescuing the Expedition (29570) credit to anyone within 20 yards.
-- Pandaria and AzerothCore have him friendly (Cenarion Expedition prisoner faction 1660) with gossip: talking to
-- him gives the credit. Changed to match: faction 1660, gossip flag, credit on gossip hello (his menu 7521 / text
-- 9121 is already there). Safe to run again.
-- Undo: UPDATE `creature_template` SET `faction` = 7, `npcflag` = 0 WHERE `entry` = 17885;
--       UPDATE `smart_scripts` SET `event_type` = 10, `event_param1` = 20, `event_param2` = 20, `event_param3` = 100,
--           `event_param4` = 0 WHERE `entryorguid` = 17885 AND `source_type` = 0 AND `id` = 0;

UPDATE `creature_template` SET `faction` = 1660, `npcflag` = `npcflag` | 1 WHERE `entry` = 17885;
DELETE FROM `smart_scripts` WHERE `entryorguid` = 17885 AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17885,0,0,0,64,0,100,0,0,0,0,0,0,'',33,17885,0,0,0,0,0,7,0,0,0,0,0,0,0,'Earthbinder Rayge - On Gossip Hello - Quest Credit Rescuing the Expedition');
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` = 17885;

-- Check: expect faction 1660, gossip 1, script event 64
SELECT CONCAT('Faction ', `faction`, ', gossip ', `npcflag` & 1,
    ', script event ', (SELECT `event_type` FROM `smart_scripts` WHERE `entryorguid` = 17885 AND `source_type` = 0 AND `id` = 0)) AS `check`
FROM `creature_template` WHERE `entry` = 17885;
