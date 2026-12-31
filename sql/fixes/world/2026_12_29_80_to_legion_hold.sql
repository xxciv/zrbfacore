-- To Legion Hold (10563 Alliance / 10596 Horde): the meeting never happened.
-- Crate Disguise (37097) triggers 37492, a server-side spell the 8.3.7 client data lacks, so Deathbringer Jovaan
-- 21633 was never summoned. to-legion-hold-disguise.patch adds AzerothCore's aura script (stun while disguised,
-- summon Jovaan, credit when the disguise ends); this file binds it and fixes the scene's data:
--  * Jovaan faction 14 -> 954 (TDB). 14 is hostile to everyone; 954 is the faction the disguise makes friendly.
--  * Image of Warbringer Razuun 21502 faction 7 -> 35 (TDB).
--  * Jovaan's SmartAI as TDB: also lights the communicator's infernal hologram (TDB guid 25737 = our 68785;
--    TDB's second set-data target 25738 exists in no data and is left out).
--  * His script turned toward GO guid 10997, a Thorium Vein in our data (TDB guid 25736 = our device 68784).
-- Safe to run twice.

DELETE FROM `spell_script_names` WHERE `spell_id`=37097;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (37097,'spell_q10563_q10596_to_legion_hold_aura');

UPDATE `creature_template` SET `faction`=954 WHERE `entry`=21633;
UPDATE `creature_template` SET `faction`=35 WHERE `entry`=21502;

DELETE FROM `smart_scripts` WHERE `entryorguid`=21633 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21633,0,0,1,11,0,100,0,0,0,0,0,11,34427,0,0,0,0,0,1,0,0,0,0,0,0,0,'Deathbringer Jovaan - Just summoned - Cast Ethereal Teleport'),
(21633,0,1,3,61,0,100,0,0,0,0,0,45,0,1,0,0,0,0,14,68785,184834,0,0,0,0,0,'Deathbringer Jovaan - Just summoned - Set data 0 1 on the communicator infernal'),
(21633,0,3,0,61,0,100,0,0,0,0,0,53,0,21633,0,0,0,0,1,0,0,0,0,0,0,0,'Deathbringer Jovaan - Just summoned - Start WP movement'),
(21633,0,4,5,40,0,100,0,4,21633,0,0,54,45000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Deathbringer Jovaan - On WP 4 reached - Pause 45 seconds'),
(21633,0,5,0,61,0,100,0,0,0,0,0,80,2163300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Deathbringer Jovaan - On WP 4 reached - Run script');

UPDATE `smart_scripts` SET `target_param1`=68784,`target_param2`=184833 WHERE `entryorguid`=2163300 AND `source_type`=9 AND `id`=0;

SELECT 'to_legion_hold' AS `check`,
 (SELECT COUNT(*) FROM `spell_script_names` WHERE `spell_id`=37097) AS `script_1`,
 (SELECT `faction` FROM `creature_template` WHERE `entry`=21633) AS `jovaan_faction_954`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=21633 AND `source_type`=0) AS `jovaan_rows_5`;
