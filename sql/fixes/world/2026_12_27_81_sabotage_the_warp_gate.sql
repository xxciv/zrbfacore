-- Sabotage the Warp-Gate! (10310): Drijya 20281 never walked. The dump mixed TDB's escort rows with its own action
-- lists: on accept it ran a dump list that summoned imps and said "That should do it. The teleporter should blow
-- any second now" on the spot, and nothing ever started his path. Now TDB 8.3.7's whole escort: Drijya SAI and
-- lists 2028100-2028103 (start path after 10 s, three work stops, explosion, credit at the end), and TDB's rows for
-- the Teleporter Explosion Trigger 20296 and the three attacker types.
-- TDB's trigger summons the waves with spells 35142/35145/35146, which the 8.3.7 client lacks, so those three
-- rows summon directly: data 2 = Terror Imp 20399 (9, first stop), data 3 = Legion Shocktrooper 20402 (3, second
-- stop), data 4 = Legion Destroyer 20403 (1, last stop), matching the order on warcraft.wiki.gg.
-- Replaces the Drijya rows of 2026_12_27_71 (PR #186), which kept the broken dump lists.
DELETE FROM `smart_scripts` WHERE `entryorguid`=20281 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20281,0,0,0,19,0,100,0,10310,0,0,0,0,'',80,2028100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On Quest Accept - Action list'),
(20281,0,1,2,40,0,100,0,5,0,0,0,0,'',54,7000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - WP Pause'),
(20281,0,2,0,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,12,1,0,0,0,0,0,0,'Drijya - On WP Reached - Talk'),
(20281,0,3,4,40,0,100,0,6,0,0,0,0,'',54,40000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - WP Pause'),
(20281,0,4,0,61,0,100,0,0,0,0,0,0,'',80,2028101,2,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - Script9'),
(20281,0,5,15,56,0,100,0,6,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Resume - Talk'),
(20281,0,6,7,40,0,100,0,9,0,0,0,0,'',54,40000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - WP Pause'),
(20281,0,7,0,61,0,100,0,0,0,0,0,0,'',80,2028102,2,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - Script9'),
(20281,0,8,15,56,0,100,0,9,0,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Resume - Talk'),
(20281,0,9,10,40,0,100,0,12,0,0,0,0,'',54,40000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - WP Pause'),
(20281,0,10,11,61,0,100,0,0,0,0,0,0,'',45,1,4,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - WP reached - Set data'),
(20281,0,11,0,61,0,100,0,0,0,0,0,0,'',17,28,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - WP reached - Set Emote State'),
(20281,0,12,15,56,0,100,0,12,0,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Resume - Talk'),
(20281,0,13,14,40,0,100,0,13,0,0,0,0,'',45,1,1,0,0,0,0,19,20296,100,0,0,0,0,0,'Drijya - On WP Reached - Set Data'),
(20281,0,14,0,61,0,100,0,0,0,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Resume - Talk'),
(20281,0,15,0,61,0,100,0,0,0,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - Linked - Remove Emote State'),
(20281,0,16,0,4,0,100,0,0,0,0,0,0,'',1,7,0,0,0,0,0,12,1,0,0,0,0,0,0,'Drijya - On Aggro - Talk'),
(20281,0,17,0,40,0,100,0,16,0,0,0,0,'',80,2028103,2,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - Action list');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20296 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20296,0,0,1,38,0,100,0,1,1,0,0,0,'',11,34602,0,0,0,0,0,1,0,0,0,0,0,0,0,'Teleporter Explosion Trigger - On Data Set - Cast Spell'),
(20296,0,1,0,61,0,100,0,0,0,0,0,0,'',11,56274,0,0,0,0,0,1,0,0,0,0,0,0,0,'Teleporter Explosion Trigger - On Data Set - Cast Spell'),
(20296,0,2,0,38,0,100,0,1,2,0,0,0,'',12,20399,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Teleporter Explosion Trigger - On Data Set 1 2 - Summon Terror Imp (TDB spell 35142 not in client)'),
(20296,0,3,0,38,0,100,0,1,3,0,0,0,'',12,20402,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Teleporter Explosion Trigger - On Data Set 1 3 - Summon Legion Shocktrooper (TDB spell 35145 not in client)'),
(20296,0,4,0,38,0,100,0,1,4,0,0,0,'',12,20403,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Teleporter Explosion Trigger - On Data Set 1 4 - Summon Legion Destroyer (TDB spell 35146 not in client)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20399 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20399,0,0,0,54,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,19,20281,80,0,0,0,0,0,'Terror ImpJust summoned  - Start attack');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20402 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20402,0,0,0,54,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,19,20281,80,0,0,0,0,0,'Legion Shocktrooper - Just summoned  - Start attack'),
(20402,0,1,0,1,0,100,0,2000,8000,10000,17000,0,'',11,35144,0,0,0,0,0,2,0,0,0,0,0,0,0,'Legion Shocktrooper - IC - Cast Vicious Rend');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20403 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20403,0,0,0,54,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,19,20281,80,0,0,0,0,0,'Just summoned  - Start attack'),
(20403,0,1,0,0,0,100,0,2000,8000,7000,10000,0,'',11,13737,0,0,0,0,0,2,0,0,0,0,0,0,0,'Legion Destroyer - IC - Cast Mortal Strike'),
(20403,0,2,0,0,0,100,0,2000,5000,9000,13000,0,'',11,11428,0,0,0,0,0,2,0,0,0,0,0,0,0,'Legion Destroyer - IC  - Cast Knockdown');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2028100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2028100,9,0,0,0,0,100,0,0,0,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - Action list - Remove unit Flag'),
(2028100,9,1,0,0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - Action list - remove npc flag'),
(2028100,9,2,0,0,0,100,0,0,0,0,0,0,'',1,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - Action list - Talk'),
(2028100,9,3,0,0,0,100,0,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Drijya - Action list - Store target'),
(2028100,9,4,0,0,0,100,0,10000,10000,0,0,0,'',53,1,20281,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - Action list - Start WP'),
(2028100,9,5,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - Action list - Talk');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2028101 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2028101,9,0,0,0,0,100,0,0,0,0,0,0,'',17,28,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - Script9 - Set Emote State'),
(2028101,9,1,0,0,0,100,1,4000,4000,0,0,0,'',45,1,2,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - Script9 - Set data'),
(2028101,9,2,0,0,0,100,1,4000,4000,0,0,0,'',45,1,2,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - Script9 - Set data'),
(2028101,9,3,0,0,0,100,1,4000,4000,0,0,0,'',45,1,2,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - Script9 - Set data'),
(2028101,9,4,0,0,0,100,1,4000,4000,0,0,0,'',45,1,2,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - Script9 - Set data'),
(2028101,9,5,0,0,0,100,1,4000,4000,0,0,0,'',45,1,2,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - Script9 - Set data'),
(2028101,9,6,0,0,0,100,1,4000,4000,0,0,0,'',45,1,2,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - Script9 - Set data'),
(2028101,9,7,0,0,0,100,1,4000,4000,0,0,0,'',45,1,2,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - Script9 - Set data'),
(2028101,9,8,0,0,0,100,1,4000,4000,0,0,0,'',45,1,2,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - Script9 - Set data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2028102 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2028102,9,0,0,0,0,100,0,0,0,0,0,0,'',17,28,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - Script9 - Set Emote State'),
(2028102,9,1,0,0,0,100,1,7000,7000,0,0,0,'',45,1,3,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - Script9 - Set Data'),
(2028102,9,2,0,0,0,100,1,10000,10000,0,0,0,'',45,1,3,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - Script9 - Set Data'),
(2028102,9,3,0,0,0,100,1,10000,10000,0,0,0,'',45,1,3,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - Script9 - Set Data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2028103 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2028103,9,0,0,0,0,100,0,4000,4000,0,0,0,'',1,6,0,0,0,0,0,12,1,0,0,0,0,0,0,'Drijya - Action list - Talk'),
(2028103,9,1,0,0,0,100,0,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - Action list - Set Flag'),
(2028103,9,2,0,0,0,100,0,0,0,0,0,0,'',81,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - Action list - Set NPC Flag'),
(2028103,9,3,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.174533,'Drijya - Action list- Orientation'),
(2028103,9,4,0,0,0,100,0,0,0,0,0,0,'',15,10310,0,0,0,0,0,12,1,0,0,0,0,0,0,'Drijya - Action list - Credit quest');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20281 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20296 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20399 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20402 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20403 AND `ScriptName`='';
-- Dump-only list the old trigger rows called.
DELETE FROM `smart_scripts` WHERE `entryorguid`=2029600 AND `source_type`=9;
-- Static copies of the summoned attackers standing in the warp-gate (TDB has none; they only come with the escort).
DELETE FROM `creature` WHERE `guid` IN (314113,314114,314115,314116) AND `id` IN (20399,20402,20403);
DELETE FROM `creature_addon` WHERE `guid` IN (314113,314114,314115,314116);

SELECT 'warp_gate' AS `check`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=2028100 AND `source_type`=9 AND `action_type`=53) AS `start_path_rows`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=20296 AND `source_type`=0 AND `action_type`=12) AS `wave_summons`,
  (SELECT COUNT(*) FROM `creature` WHERE `id` IN (20399,20402,20403)) AS `static_attackers_left`;
