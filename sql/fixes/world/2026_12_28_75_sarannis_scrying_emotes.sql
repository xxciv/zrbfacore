-- Finding the Keymaster (10256): the scrying event (12857) summons the Image of Commander Sarannis 19938 by the orb
-- and gives the credit, but the image said nothing, so nothing told the player who she is. AzerothCore's event:
-- on summon she runs an action list with two emotes (broadcast 17529, 17530), the lines the wiki quotes. Imported
-- without AC's extra credit row (event 12857 already credits). AIName back to SmartAI (2026_12_28_73 cleared it).
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19938;

DELETE FROM `creature_text` WHERE `CreatureID`=19938;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(19938,0,0,'A flickering image of a female blood elf commander appears. From the surroundings, you can tell she must be inside Tempest Keep.',16,0,100,1,0,0,17529,0,'Image of Commander Sarannis'),
(19938,1,0,'The blood elf doesn\'t appear to be a magister, but perhaps she holds something that is the key to the tower\'s curse.',16,0,100,25,0,0,17530,0,'Image of Commander Sarannis');

DELETE FROM `smart_scripts` WHERE `entryorguid`=19938 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=1993800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19938,0,0,0,54,0,100,0,0,0,0,0,0,'',80,1993800,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of Commander Sarannis - On Just Summoned - Run Script'),
(1993800,9,0,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Image of Commander Sarannis - Actionlist - Say Line 0'),
(1993800,9,1,0,0,0,100,0,5000,5000,0,0,0,'',1,1,0,0,0,0,0,23,0,0,0,0,0,0,0,'Image of Commander Sarannis - Actionlist - Say Line 1');

SELECT 'sarannis_scrying' AS `check`,
 (SELECT COUNT(*) FROM `creature_text` WHERE `CreatureID`=19938) AS `emotes`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE (`entryorguid`=19938 AND `source_type`=0) OR (`entryorguid`=1993800 AND `source_type`=9)) AS `sai_rows`,
 (SELECT `AIName` FROM `creature_template` WHERE `entry`=19938) AS `ai`;
