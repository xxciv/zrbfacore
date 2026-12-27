-- Herald 2026-12-27: TDB 8.3.7 SmartAI for creatures and gameobjects that have AIName SmartAI /
-- SmartGameObjectAI and no ScriptName, but no smart_scripts rows at all (they do nothing),
-- while TDB 8.3.7 has a script for them. Example: Multi-Spectrum Light Trap Bunny 21926
-- (Trapping the Light Fantastic, fixed on the Blade's Edge PR) was found this way.
-- 550 creatures + 96 gameobjects get TDB rows, plus 184 action lists TDB's rows call.
-- Left out: entries any open PR already scripts (BEM, Netherstorm, Shadowmoon, Azuremyst, Shattrath),
-- Karsius 21877 (our Teron event), Invisible Location Trigger 19656 (TDB lists missing),
-- Netherstorm transponder/teleport pad/transporter panel GOs 183877/184073/184383 (static Images kept).
-- Rows dropped: spells not in the 8.3.7 client (old class ranks), quests not in our DB,
-- guid targets with no matching spawn of ours within 20 yd, target type 13 (broken here).
-- Guid targets were mapped to our nearest spawn of the same entry. Client-missing credit spells
-- are replaced as in the zone passes (tk/subst.json).
DELETE FROM `smart_scripts` WHERE `entryorguid`=251 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(251,0,0,0,20,0,100,512,114,0,0,0,0,'',80,25100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Maybell Maclure - On Quest \'The Escape\' Finished - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=264 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(264,0,0,0,1,0,100,0,1000,15000,150000,180000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Althea Ebonlocke - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=265 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(265,0,0,0,1,0,100,0,1000,15000,150000,180000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Madame Eva - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=273 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(273,0,0,0,1,0,100,0,45000,60000,150000,180000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tavernkeep Smitts - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=276 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(276,0,0,0,1,0,100,0,1000,15000,150000,180000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Viktori Prism\'Antras - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=348 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(348,0,0,0,1,0,100,0,1000,15000,150000,180000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zem Leeward - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=450 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(450,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Defias Renegade Mage - Between 0-15% Health - Flee For Assist (No Repeat)'),
(450,0,2,0,0,0,100,0,19200,21200,63900,68200,0,'',11,134,1,0,0,0,0,1,0,0,0,0,0,0,0,'Defias Renegade Mage - In Combat - Cast \'Fire Shield\''),
(450,0,1,0,0,0,100,0,16400,18400,12300,17200,0,'',11,4979,0,0,0,0,0,1,0,0,0,0,0,0,0,'Defias Renegade Mage - In Combat - Cast \'Quick Flame Ward\''),
(450,0,0,0,0,0,100,0,0,0,3400,4700,0,'',11,20793,64,0,0,0,0,2,0,0,0,0,0,0,0,'Defias Renegade Mage - In Combat CMC - Cast \'Fireball\' (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=639 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(639,0,0,0,4,0,100,3,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Edwin VanCleef - On Aggro - Say Line 0 (No Repeat) (Normal Dungeon)'),
(639,0,1,0,0,0,100,3,0,0,0,0,0,'',11,674,0,0,0,0,0,1,0,0,0,0,0,0,0,'Edwin VanCleef - In Combat - Cast \'Dual Wield\' (No Repeat) (Normal Dungeon)'),
(639,0,2,0,0,0,100,2,2200,14200,8000,17500,0,'',11,12787,0,0,0,0,0,1,0,0,0,0,0,0,0,'Edwin VanCleef - In Combat - Cast \'Thrash\' (No Repeat) (Normal Dungeon)'),
(639,0,3,0,2,0,100,3,34,66,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Edwin VanCleef - Between 34-66% Health - Say Line 1 (No Repeat) (Normal Dungeon)'),
(639,0,4,5,2,0,100,3,26,50,0,0,0,'',11,5200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Edwin VanCleef - Between 26-50% Health - Cast \'VanCleef\'s Allies\' (No Repeat) (Normal Dungeon)'),
(639,0,5,0,61,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Edwin VanCleef - Between 26-50% Health - Say Line 2 (No Repeat) (Normal Dungeon)'),
(639,0,6,0,2,0,100,3,0,33,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Edwin VanCleef - Between 0-33% Health - Say Line 3 (No Repeat) (Normal Dungeon)'),
(639,0,7,8,2,0,100,3,0,25,0,0,0,'',11,5200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Edwin VanCleef - Between 0-25% Health - Cast \'VanCleef\'s Allies\' (No Repeat) (Normal Dungeon)'),
(639,0,8,0,61,0,100,0,0,25,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Edwin VanCleef - Between 0-25% Health - Say Line 2 (No Repeat) (Normal Dungeon)'),
(639,0,9,0,5,0,100,2,0,0,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Edwin VanCleef - On Killed Unit - Say Line 4 (No Repeat) (Normal Dungeon)'),
(639,0,10,0,6,0,100,3,0,0,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Edwin VanCleef - On Just Died - Say Line 5 (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=683 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=698 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(698,0,0,0,2,0,50,513,0,30,0,0,0,'',11,8599,2,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodscalp Tiger - Between 0-30% Health - Cast \'Enrage\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=736 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=813 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(813,0,0,0,0,0,100,0,8000,12000,18000,25000,0,'',11,8817,0,0,0,0,0,1,0,0,0,0,0,0,0,'Colonel Kurzen - In Combat - Cast \'Smoke Bomb\''),
(813,0,1,0,24,0,100,0,8817,0,100,100,0,'',11,8818,32,0,0,0,0,2,0,0,0,0,0,0,0,'Colonel Kurzen - On Target Has \'Smoke Bomb\' Aura - Cast \'Garrote\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=873 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(873,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Saltscale Oracle - In Combat CMC - Cast \'Lightning Bolt\''),
(873,0,1,0,14,0,100,0,700,40,25000,35000,0,'',11,11986,1,0,0,0,0,7,0,0,0,0,0,0,0,'Saltscale Oracle - Friendly At 700 Health - Cast \'Healing Wave\''),
(873,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Saltscale Oracle - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=875 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(875,0,0,0,0,0,100,0,1000,1000,1800000,1800000,0,'',11,12544,0,0,0,0,0,1,0,0,0,0,0,0,0,'Saltscale Tide Lord - Out of Combat - Cast \'Frost Armor\''),
(875,0,1,0,0,0,100,0,0,0,2400,3800,0,'',11,9672,64,0,0,0,0,2,0,0,0,0,0,0,0,'Saltscale Tide Lord - In Combat CMC - Cast \'Frostbolt\''),
(875,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Saltscale Tide Lord - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1043 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1043,0,0,0,0,0,100,0,0,0,3600,5300,0,'',11,11839,64,0,0,0,0,2,0,0,0,0,0,0,0,'Lost Whelp - In Combat CMC - Cast \'Fireball\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1044 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1044,0,0,0,0,0,100,0,0,0,3600,5300,0,'',11,11839,64,0,0,0,0,2,0,0,0,0,0,0,0,'Flamesnorting Whelp - In Combat CMC - Cast \'Fireball\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1051 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1051,0,0,0,4,0,15,1,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dark Iron Dwarf - On Aggro - Say Line 0 (No Repeat)'),
(1051,0,1,0,0,0,100,512,2000,8300,18000,34200,0,'',11,7891,3,0,0,0,0,5,0,0,0,0,0,0,0,'Dark Iron Dwarf - In Combat - Cast \'Gift of Ragnaros\' (No Repeat)'),
(1051,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Dark Iron Dwarf - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1052 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1052,0,0,0,0,0,100,512,2100,7300,18000,26000,0,'',11,7891,3,0,0,0,0,5,0,0,0,0,0,0,0,'Dark Iron Saboteur - In Combat - Cast \'Gift of Ragnaros\' (No Repeat)'),
(1052,0,1,0,2,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Saboteur - Between 0-15% Health - Say Line 0 (No Repeat)'),
(1052,0,2,0,2,0,100,1,0,15,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Saboteur - Between 0-15% Health - Say Line 1 (No Repeat)'),
(1052,0,3,0,2,0,100,1,0,15,0,0,0,'',11,3204,1,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Saboteur - Between 0-15% Health - Cast \'Sapper Explode\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1053 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1053,0,0,0,4,0,15,1,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dark Iron Tunneler - On Aggro - Say Line 0 (No Repeat)'),
(1053,0,1,0,0,0,100,0,500,1000,1300,5000,0,'',11,7164,33,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Tunneler - In Combat - Cast \'Defensive Stance\' (No Repeat)'),
(1053,0,2,0,0,0,100,512,2000,8500,18000,22000,0,'',11,7891,3,0,0,0,0,5,0,0,0,0,0,0,0,'Dark Iron Tunneler - In Combat - Cast \'Gift of Ragnaros\' (No Repeat)'),
(1053,0,3,0,0,0,100,0,3100,12400,8900,15900,0,'',11,11971,1,0,0,0,0,2,0,0,0,0,0,0,0,'Dark Iron Tunneler - In Combat - Cast \'Sunder Armor\' (No Repeat)'),
(1053,0,4,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Dark Iron Tunneler - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1054 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1054,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Demolitionist - Between 0-15% Health - Flee For Assist (No Repeat)'),
(1054,0,2,0,0,0,100,512,1200,8300,8200,20100,0,'',11,7891,3,0,0,0,0,5,0,0,0,0,0,0,0,'Dark Iron Demolitionist - In Combat - Cast \'Gift of Ragnaros\''),
(1054,0,1,0,0,0,100,0,0,0,3600,3800,0,'',11,8858,64,0,0,0,0,2,0,0,0,0,0,0,0,'Dark Iron Demolitionist - In Combat CMC - Cast \'Bomb\''),
(1054,0,0,0,4,0,15,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dark Iron Demolitionist - On Aggro - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1222 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1222,0,0,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Sapper - On Aggro - Say Line 0'),
(1222,0,1,2,2,0,100,1,0,15,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Sapper - Between 0-15% Health - Say Line 1 (No Repeat)'),
(1222,0,2,3,61,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Sapper - Between 0-15% Health - Say Line 2 (No Repeat)'),
(1222,0,3,0,61,0,100,0,0,0,0,0,0,'',11,3204,1,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Sapper - Between 0-15% Health - Cast \'Sapper Explode\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1263 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1263,0,0,0,1,0,100,0,1000,15000,30000,45000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Yarlyn Amberstill - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1328 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1328,0,0,0,25,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elly Langston - On Reset - Set Event Phase 1'),
(1328,0,1,0,22,0,100,0,5,5000,5000,0,0,'',80,362600,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elly Langston - On Received Emote Applaud - Run Script'),
(1328,0,2,0,22,0,100,0,17,5000,5000,0,0,'',80,362600,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elly Langston - On Received Emote Bow - Run Script'),
(1328,0,3,0,22,0,100,0,34,12000,12000,0,0,'',80,362601,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elly Langston - On Received Emote Dance - Run Script'),
(1328,0,4,0,22,0,100,0,41,5000,5000,0,0,'',80,362602,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elly Langston - On Received Emote Flex - Run Script'),
(1328,0,5,0,22,0,100,0,58,5000,5000,0,0,'',80,362603,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elly Langston - On Received Emote Kiss - Run Script'),
(1328,0,6,0,22,0,100,0,77,5000,5000,0,0,'',80,362604,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elly Langston - On Received Emote Rude - Run Script'),
(1328,0,7,0,22,0,100,0,84,5000,5000,0,0,'',80,362605,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elly Langston - On Received Emote Shy - Run Script'),
(1328,0,8,0,22,0,100,0,101,8000,8000,0,0,'',80,362606,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elly Langston - On Received Emote Wave - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1364 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1364,0,0,0,1,0,100,1,1000,1000,0,0,0,'',11,12746,0,0,0,0,0,1,0,0,0,0,0,0,0,'Balgaras the Foul - Out of Combat - Cast \'Summon Voidwalker\''),
(1364,0,1,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Balgaras the Foul - On Aggro - Say Line 0'),
(1364,0,2,0,0,0,100,0,4800,7700,21100,21100,0,'',11,9081,0,0,0,0,0,2,0,0,0,0,0,0,0,'Balgaras the Foul - In Combat - Cast \'Shadow Bolt Volley\''),
(1364,0,3,0,0,0,100,0,6400,12500,19600,38000,0,'',11,11831,0,0,0,0,0,1,0,0,0,0,0,0,0,'Balgaras the Foul - In Combat - Cast \'Frost Nova\''),
(1364,0,4,0,0,0,100,0,13400,16400,182200,182400,0,'',11,3586,0,0,0,0,0,2,0,0,0,0,0,0,0,'Balgaras the Foul - In Combat - Cast \'Volatile Infection\''),
(1364,0,5,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Balgaras the Foul - Between 0-15% Health - Flee For Assist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1373 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=1377 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1377,0,0,0,1,0,100,0,0,30000,60000,90000,0,'',87,137700,137701,137702,137703,0,0,1,0,0,0,0,0,0,0,'Pilot Stonegear - Out Of Combat - Run Random Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1418 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1418,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bluegill Raider - Between 0-15% Health - Flee For Assist (No Repeat)'),
(1418,0,1,0,0,0,100,0,11000,14300,16500,33300,0,'',11,12024,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bluegill Raider - In Combat - Cast \'Net\''),
(1418,0,0,0,0,0,100,0,0,0,2700,4900,0,'',11,10277,64,0,0,0,0,2,0,0,0,0,0,0,0,'Bluegill Raider - In Combat CMC - Cast \'Throw\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1506 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1506,0,0,0,4,0,50,0,0,0,0,0,0,'',1,0,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Convert - On Aggro - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1507 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1507,0,10,0,23,0,100,0,12544,0,5000,10000,0,'',11,12544,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Initiate - On Has Aura \'Frost Armor\' - Cast \'Frost Armor\''),
(1507,0,7,0,0,0,100,0,0,0,3500,5000,0,'',11,20793,64,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Initiate - In Combat - Cast \'Fireball\''),
(1507,0,11,0,4,0,50,0,0,0,0,0,0,'',1,0,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Initiate - On Aggro - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1508 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1508,0,0,1,1,0,100,0,30000,600000,120000,600000,0,'',4,1018,0,0,0,0,0,1,0,0,0,0,0,0,0,'Young Scavenger - Out of Combat - Play Sound 1018'),
(1508,0,1,0,61,0,100,0,0,0,0,0,0,'',5,393,0,0,0,0,0,1,0,0,0,0,0,0,0,'Young Scavenger - Out of Combat - Play Emote 393');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1667 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1667,0,0,0,25,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Meven Korgal - On Reset - Say Line 1'),
(1667,0,1,0,1,0,100,0,10000,30000,45000,120000,0,'',1,0,0,0,0,0,0,17,1,30,0,0,0,0,0,'Meven Korgal - Out of Combat - Say Line 0'),
(1667,0,2,0,4,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,2,0,0,0,0,0,0,0,'Meven Korgal - On Aggro - Say Line 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1679 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=1696 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1696,0,0,0,4,0,100,3,0,0,0,0,0,'',11,674,0,0,0,0,0,1,0,0,0,0,0,0,0,'Targorr the Dread - On Aggro - Cast \'Dual Wield\' (No Repeat)'),
(1696,0,1,0,0,0,100,2,3500,9100,9100,15500,0,'',11,12787,0,0,0,0,0,1,0,0,0,0,0,0,0,'Targorr the Dread - In Combat - Cast \'Thrash\' (No Repeat)'),
(1696,0,2,0,2,0,100,3,0,30,0,0,0,'',11,8599,0,0,0,0,0,1,0,0,0,0,0,0,0,'Targorr the Dread - Between 0-30% Health - Cast \'Enrage\' (No Repeat)'),
(1696,0,3,0,2,0,100,3,0,30,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Targorr the Dread - Between 0-30% Health - Say Line 0 (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1716 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1716,0,0,0,0,0,100,3,0,0,0,0,0,'',11,674,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bazil Thredd - In Combat - Cast \'Dual Wield\' (No Repeat)'),
(1716,0,1,0,0,0,20,3,1000,1000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bazil Thredd - In Combat - Say Line 0 (No Repeat)'),
(1716,0,2,0,0,0,100,2,8000,10700,15100,25900,0,'',11,7964,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bazil Thredd - In Combat - Cast \'Smoke Bomb\' (No Repeat)'),
(1716,0,3,0,0,0,100,2,8500,10200,26300,30500,0,'',11,9128,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bazil Thredd - In Combat - Cast \'Battle Shout\' (No Repeat)'),
(1716,0,4,0,2,0,100,3,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Bazil Thredd - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1725 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1725,0,0,0,0,0,100,2,0,0,2200,3800,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Defias Watchman - In Combat CMC - Cast \'Shoot\' (Normal Dungeon)'),
(1725,0,1,0,2,0,100,3,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Defias Watchman - Between 0-15% Health - Flee For Assist (Normal Dungeon) (No Repeat)'),
(1725,0,2,0,0,0,100,0,0,0,2200,3800,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Defias Watchman - In Combat CMC - Cast \'Shoot\''),
(1725,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Defias Watchman - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1763 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1763,0,0,0,1,0,100,2,120000,120000,120000,120000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gilnid - Out of Combat - Say Line 0 (No Repeat) (Normal Dungeon)'),
(1763,0,1,0,0,0,100,2,2100,4800,23300,44900,0,'',11,5213,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gilnid - In Combat - Cast \'Molten Metal\' (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1785 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1785,0,0,0,0,0,100,0,5000,9000,18000,26000,0,'',11,12542,0,0,0,0,0,5,0,0,0,0,0,0,0,'Skeletal Flayer - In Combat - Cast Fear');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1789 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1789,0,2,0,2,0,100,1,0,30,0,0,0,'',11,16588,1,0,0,0,0,1,0,0,0,0,0,0,0,'Skeletal Acolyte - Between 0-30% Health - Cast \'Dark Mending\' (No Repeat)'),
(1789,0,1,0,0,0,100,0,5000,8000,11000,15000,0,'',11,14887,0,0,0,0,0,5,0,0,0,0,0,0,0,'Skeletal Acolyte - In Combat - Cast \'Shadow Bolt Volley\''),
(1789,0,0,0,0,0,100,0,0,0,1500,2800,0,'',11,20825,64,0,0,0,0,2,0,0,0,0,0,0,0,'Skeletal Acolyte - In Combat CMC - Cast \'Shadow Bolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1826 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1826,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Mage - Between 0-15% Health - Flee For Assist (No Repeat)'),
(1826,0,1,0,0,0,100,0,9000,12000,9000,12000,0,'',11,20822,1,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Mage - In Combat - Cast \'Frostbolt\''),
(1826,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,20823,64,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Mage - In Combat CMC - Cast \'Fireball\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1832 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1832,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Magus - Between 0-15% Health - Flee For Assist (No Repeat)'),
(1832,0,2,0,0,0,100,0,5000,10000,14000,19000,0,'',11,17203,1,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Magus - In Combat - Cast \'Fireball Volley\''),
(1832,0,1,0,0,0,100,0,10000,12000,18000,25000,0,'',11,15744,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Magus - In Combat - Cast \'Blast Wave\''),
(1832,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,9053,64,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Magus - In Combat CMC - Cast \'Fireball\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1836 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1836,0,0,0,9,0,100,0,0,5,5000,9000,0,'',11,15284,1,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Cavalier - Within 0-5 Range - Cast Cleave'),
(1836,0,1,0,9,0,100,0,0,5,9000,14000,0,'',11,16856,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Cavalier - Within 0-5 Range - Cast Mortal Strike'),
(1836,0,2,0,0,0,100,0,6000,11000,12000,15000,0,'',11,6253,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Cavalier - In Combat - Cast Backhand'),
(1836,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Cavalier - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1838 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1838,0,0,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Interrogator - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1842 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1842,0,10,0,4,0,100,1,0,0,0,0,0,'',11,17232,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Taelan Fordring - On Aggro - Cast Devotion Aura'),
(1842,0,11,0,9,0,100,0,0,5,7000,12000,0,'',11,14518,0,0,0,0,0,2,0,0,0,0,0,0,0,'Highlord Taelan Fordring - Within 0-5 Range - Cast Crusader Strike'),
(1842,0,12,0,0,0,100,0,6000,8000,9000,14000,0,'',11,17143,0,0,0,0,0,2,0,0,0,0,0,0,0,'Highlord Taelan Fordring - In Combat - Cast Holy Strike'),
(1842,0,13,0,0,0,100,0,11000,15000,11000,13000,0,'',11,18819,0,0,0,0,0,2,0,0,0,0,0,0,0,'Highlord Taelan Fordring - In Combat - Cast Holy Cleave'),
(1842,0,14,0,14,0,100,0,1800,40,10000,13000,0,'',11,15493,0,0,0,0,0,7,0,0,0,0,0,0,0,'Highlord Taelan Fordring - On Friendly At 1800 Health - Cast Holy Light'),
(1842,0,15,0,2,0,100,1,0,15,0,0,0,'',11,17233,1,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Taelan Fordring - Between 0-15% Health - Cast Lay on Hands');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1845 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1845,0,0,0,13,0,100,1,1000,1000,0,0,0,'',11,8242,0,0,0,0,0,2,0,0,0,0,0,0,0,'High Protector Tarsen - Target Casting - Cast Shield Slam (No Repeat)'),
(1845,0,1,0,9,0,100,0,0,5,12000,16000,0,'',11,10833,0,0,0,0,0,2,0,0,0,0,0,0,0,'High Protector Tarsen - Within 0-5 Range - Cast Arcane Blast'),
(1845,0,2,0,9,0,100,0,0,5,8000,11000,0,'',11,13953,0,0,0,0,0,2,0,0,0,0,0,0,0,'High Protector Tarsen - Within 0-5 Range - Cast Holy Strike'),
(1845,0,3,0,0,0,100,0,1000,3000,240000,240000,0,'',11,8258,0,0,0,0,0,1,0,0,0,0,0,0,0,'High Protector Tarsen - In Combat - Cast Devotion Aura'),
(1845,0,4,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'High Protector Tarsen - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1846 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1846,0,0,0,13,0,100,1,1000,1000,0,0,0,'',11,15655,0,0,0,0,0,2,0,0,0,0,0,0,0,'High Protector Lorik - Target Casting - Cast Shield Slam (No Repeat)'),
(1846,0,1,0,9,0,100,0,0,5,7000,12000,0,'',11,10833,0,0,0,0,0,2,0,0,0,0,0,0,0,'High Protector Lorik - Within 0-5 Range - Cast Arcane Blast'),
(1846,0,2,0,11,0,100,0,0,0,0,0,0,'',11,8990,0,0,0,0,0,1,0,0,0,0,0,0,0,'High Protector Lorik - On Respawn - Cast Retribution Aura'),
(1846,0,3,0,0,0,100,0,16000,21000,18000,21000,0,'',11,13874,0,0,0,0,0,1,0,0,0,0,0,0,0,'High Protector Lorik - In Combat - Cast Divine Shield'),
(1846,0,4,0,14,0,100,1,1300,40,0,0,0,'',11,15493,1,0,0,0,0,7,0,0,0,0,0,0,0,'High Protector Lorik - On Friendly Between 0-40% Health - Cast Holy Light'),
(1846,0,5,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'High Protector Lorik - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1884 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1884,0,0,0,9,0,100,0,0,5,7000,11000,0,'',11,15496,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Lumberjack - Within 0-5 Range - Cast Cleave'),
(1884,0,1,0,0,0,100,0,8000,13000,17000,21000,0,'',11,11977,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Lumberjack - In Combat - Cast Rend'),
(1884,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Lumberjack - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2001 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2001,0,0,0,0,0,100,0,3000,7000,13000,17000,0,'',11,11918,0,0,0,0,0,2,0,0,0,0,0,0,0,'Giant Webwood Spider - In Combat - Cast Poison');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2102 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2102,0,0,0,4,0,15,1,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dragonmaw Grunt - On Aggro - Say Line 0'),
(2102,0,1,0,0,0,100,0,5200,11100,7300,20900,0,'',11,8242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Grunt - In Combat - Cast \'Shield Slam\''),
(2102,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Dragonmaw Grunt - Between 0-15% Health - Flee For Assist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2103 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2103,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Scout - Between 0-15% Health - Flee For Assist (No Repeat)'),
(2103,0,1,0,0,0,100,0,0,0,2400,3600,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Scout - In Combat CMC - Cast \'Shoot\''),
(2103,0,0,0,4,0,15,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dragonmaw Scout - On Aggro - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2157 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2157,0,0,0,0,0,100,0,5000,11000,13000,16000,0,'',11,5810,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stone Behemoth - In Combat - Cast Stone Skin');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2167 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2167,0,0,0,9,0,100,0,0,30,30000,35000,0,'',11,6950,0,0,0,0,0,2,0,0,0,0,0,0,0,'Blackwood Pathfinder - Within 0-30 Range - Cast Faerie Fire'),
(2167,0,1,0,4,0,100,0,0,0,0,0,0,'',75,54913,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blackwood Pathfinder - Within 0-5 Range - Cast Thrash');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2168 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2168,0,0,0,9,0,100,0,0,8,8000,13000,0,'',11,8078,0,0,0,0,0,2,0,0,0,0,0,0,0,'Blackwood Warrior - Within 0-8 Range - Cast Thunderclap'),
(2168,0,1,0,4,0,100,0,0,0,0,0,0,'',11,7165,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blackwood Warrior - Out of Combat - Cast Battle Stance (No Repeat)'),
(2168,0,2,0,11,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,15,0,0,0,0,0,0,'Blackwood Warrior - On Respawn - Start Attacking');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2169 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2169,0,0,0,0,0,100,0,3000,6000,18000,23000,0,'',11,5605,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blackwood Totemic - In Combat - Cast Healing Ward');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2170 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2171 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2171,0,0,0,0,0,100,0,1000,2000,3000,3400,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Blackwood Shaman - In Combat CMC - Cast Lightning Bolt'),
(2171,0,1,0,0,0,100,0,9000,14000,11000,15000,0,'',11,2606,0,0,0,0,0,2,0,0,0,0,0,0,0,'Blackwood Shaman - In Combat - Cast Shock');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2176 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2176,0,0,0,0,0,100,0,5000,9000,10000,13000,0,'',11,5884,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cursed Highborne - In Combat - Cast Banshee Curse');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2177 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2177,0,0,0,0,0,100,0,5000,9000,10000,13000,0,'',11,5884,0,0,0,0,0,5,0,0,0,0,0,0,0,'Writhing Highborne - In Combat - Cast Banshee Curse');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2178 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2178,0,0,0,0,0,100,0,5000,9000,10000,13000,0,'',11,5884,0,0,0,0,0,5,0,0,0,0,0,0,0,'Wailing Highborne - In Combat - Cast Banshee Curse');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2179 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2179,0,0,0,0,0,100,0,8000,13000,12000,16000,0,'',11,13586,0,0,0,0,0,2,0,0,0,0,0,0,0,'Stormscale Wave Rider - In Combat - Cast Aqua Jet');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2180 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2180,0,0,0,0,0,100,0,1000,2000,2600,3000,0,'',11,9734,64,0,0,0,0,2,0,0,0,0,0,0,0,'Stormscale Siren - In Combat - Cast Holy Smite'),
(2180,0,1,0,2,0,100,0,0,50,18000,25000,0,'',11,11642,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormscale Siren - Between 0-50% Health - Cast Heal'),
(2180,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2181 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2181,0,0,0,0,0,100,0,4000,7000,8000,13000,0,'',11,5164,0,0,0,0,0,2,0,0,0,0,0,0,0,'Stormscale Myrmidon - Update In Combat - Cast \'Knockdown\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2182 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2182,0,0,0,0,0,100,0,1000,2000,3000,3400,0,'',11,20792,64,0,0,0,0,2,0,0,0,0,0,0,0,'Stormscale Sorceress - ic -Cast bolt'),
(2182,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormscale Sorceress - Flee at 15% HP'),
(2182,0,2,0,23,0,100,0,12544,0,1000,1000,0,'',11,12544,1,0,0,0,0,1,0,0,0,0,0,0,0,'Stormscale Sorceress - Cast Frost Armor on Spawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2183 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2183,0,0,0,0,0,100,0,4000,8000,10000,12000,0,'',11,3248,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormscale Warrior - In Combat - Cast Improved Blocking');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2185 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2185,0,0,0,9,0,100,0,0,5,18000,20000,0,'',11,6016,0,0,0,0,0,2,0,0,0,0,0,0,0,'Darkshore Thresher - Within 0-5 Range - Cast Pierce Armor');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2187 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2187,0,0,0,9,0,100,0,0,5,19000,21000,0,'',11,6016,0,0,0,0,0,2,0,0,0,0,0,0,0,'Elder Darkshore Thresher - Within 0-5 Range - Cast Pierce Armor');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2189 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2189,0,0,0,0,0,100,0,4000,9000,8000,17000,0,'',11,744,32,0,0,0,0,2,0,0,0,0,0,0,0,'Vile Sprite - In Combat - Cast Poison');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2190 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2190,0,0,0,2,0,100,0,0,30,60000,60000,0,'',11,5915,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wild Grell - Between 0-30% Health - Cast Crazed');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2201 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2201,0,0,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Greymist Raider - Between 0-15% Health - Flee For Assist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2202 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2202,0,0,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Greymist Coastrunner - Between 0-15% Health - Flee For Assist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2203 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2203,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Greymist Seer - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2204 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2204,0,0,0,9,0,100,0,0,20,8000,14000,0,'',11,12024,0,0,0,0,0,2,0,0,0,0,0,0,0,'Greymist Netter - Within 0-20 Range - Cast Net'),
(2204,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Greymist Netter - Between 0-15% Health - Flee For Assist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2205 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2205,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Greymist Warrior - Between 0-15% Health - Flee For Assist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2208 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2208,0,0,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Greymist Tidehunter - Between 0-15% Health - Flee For Assist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2212 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2212,0,0,0,0,0,100,0,1000,2000,3500,4100,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Dethryll Satyr - In Combat - Cast Shoot');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2234 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2234,0,0,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Young Reef Crawler - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2235 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2235,0,0,0,0,0,100,0,3000,5000,5000,8000,0,'',11,12166,0,0,0,0,0,2,0,0,0,0,0,0,0,'Reef Crawler- Update In Combat - Cast \'Muscle Tear\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2236 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2236,0,0,0,4,0,100,1,0,0,0,0,0,'',75,12787,0,0,0,0,0,1,0,0,0,0,0,0,0,'Raging Reef Crawler - Cast Thrash - on Aggro');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2261 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2261,0,0,0,0,0,100,0,2000,7000,20000,30000,0,'',11,3582,0,0,0,0,0,2,0,0,0,0,0,0,0,'Syndicate Watchman - IC - Cast Torch Burst');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2324 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2324,0,0,0,0,0,100,0,7000,11000,16000,21000,0,'',11,6982,0,0,0,0,0,1,0,0,0,0,0,0,0,'Blackwood Windtalker - In Combat - Cast Gust of Wind');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2337 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2337,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Strand Voidcaller - Between 0-15% Health - Flee For Assist (No Repeat)'),
(2337,0,1,0,0,0,100,0,0,0,2400,3800,0,'',11,20807,64,0,0,0,0,2,0,0,0,0,0,0,0,'Dark Strand Voidcaller - In Combat CMC - Cast \'Shadow Bolt\''),
(2337,0,0,0,1,0,100,1,1000,1000,0,0,0,'',11,12746,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Strand Voidcaller - Out of Combat - Cast \'Summon Voidwalker\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2338 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2338,0,0,0,4,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Twilight Disciple - On Aggro - Talk 0'),
(2338,0,3,0,6,0,30,0,0,0,0,0,0,'',1,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Twilight Disciple - On Death - Talk 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2339 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2339,0,0,0,4,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Twilight Thug - On Aggro - Talk 0'),
(2339,0,1,0,0,0,100,0,2000,12000,35000,45000,0,'',11,6713,1,0,0,0,0,2,0,0,0,0,0,0,0,'Twilight Thug - In Combat - Cast \'Disarm\''),
(2339,0,2,0,6,0,30,0,0,0,0,0,0,'',1,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Twilight Thug - On Death - Talk 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2534 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2534,0,0,0,0,0,100,513,0,0,0,0,0,'',11,8832,2,0,0,0,0,1,0,0,0,0,0,0,0,'Zanzil the Outcast - In Combat - Cast \'Ward of Zanzil\' (No Repeat)'),
(2534,0,1,0,0,0,100,0,3000,4000,5000,6000,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Zanzil the Outcast - In Combat CMC - Cast \'Lightning Bolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2616 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2616,0,0,0,1,0,100,0,1000,15000,150000,180000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Privateer Groy - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2634 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2634,0,0,0,20,0,100,0,26603,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Princess Poobah - On Quest \'Message in a Bottle\' Finished - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2649 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2649,0,0,0,0,0,100,0,0,0,2100,4800,0,'',11,10277,64,0,0,0,0,2,0,0,0,0,0,0,0,'Witherbark Scalper - In Combat CMC - Cast Throw'),
(2649,0,1,0,12,0,100,1,0,20,0,0,0,'',11,7160,1,0,0,0,0,2,0,0,0,0,0,0,0,'Witherbark Scalper - Target Between 0-20% Health - Cast Execute (No Repeat)'),
(2649,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Witherbark Scalper - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2650 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2650,0,0,0,2,0,100,1,0,30,0,0,0,'',11,8599,1,0,0,0,0,1,0,0,0,0,0,0,0,'Witherbark Zealot - Between 0-30% Health - Cast Enrage (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2651 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2651,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Witherbark Hideskinner - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2652 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2652,0,0,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Witherbark Venomblood - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2653 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2653,0,0,0,1,0,100,1,1000,1000,0,0,0,'',11,7165,0,0,0,0,0,1,0,0,0,0,0,0,0,'Witherbark Sadist - Out of Combat - Cast Battle Stance (No Repeat)'),
(2653,0,1,0,9,0,100,0,0,5,6000,9000,0,'',11,25710,0,0,0,0,0,2,0,0,0,0,0,0,0,'Witherbark Sadist - Within 0-5 Range - Cast Heroic Strike (No Repeat)'),
(2653,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Witherbark Sadist - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2654 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2654,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,20825,64,0,0,0,0,2,0,0,0,0,0,0,0,'Witherbark Caller - Combat CMC - Cast Shadow Bolt'),
(2654,0,1,0,4,0,100,0,0,0,0,0,0,'',11,11017,0,0,0,0,0,1,0,0,0,0,0,0,0,'Witherbark Caller - On Aggro - Summon Witherbark Felhunter'),
(2654,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Witherbark Caller - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2686 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2686,0,0,0,6,0,100,0,0,0,0,0,0,'',11,11018,0,0,0,0,0,7,0,0,0,0,0,0,0,'Witherbark Broodguard - On Death - Summon Witherbark Bloodlings');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2691 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2691,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Highvale Outrunner - In Combat CMC - Cast Shoot'),
(2691,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highvale Outrunner - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2692 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2692,0,0,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highvale Scout - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2693 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2693,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Highvale Marksman - In Combat CMC - Cast Shoot'),
(2693,0,1,0,9,0,100,0,5,30,9000,13000,0,'',11,14443,1,0,0,0,0,2,0,0,0,0,0,0,0,'Highvale Marksman - Within 5-30 Range - Cast Multi-Shot'),
(2693,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highvale Marksman - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2694 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2694,0,0,0,9,0,100,0,0,30,30000,35000,0,'',11,6950,0,0,0,0,0,2,0,0,0,0,0,0,0,'Highvale Ranger - Within 0-30 Range - Cast Faerie Fire');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2700 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2700,0,0,0,20,0,100,0,26095,0,0,0,0,'',80,270000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Nials - On Quest \'Stromgarde Badges\' Finished - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2744 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2853 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2853,0,0,0,54,0,100,512,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,10342.3,1201.52,1472.23,3.2734,'Freed Druid of the Talon - On just summoned  - move to pos');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2953 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2953,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Bristleback Shaman - In Combat CMC - Cast \'Lightning Bolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2983 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2983,0,1,0,40,0,100,512,50,2983,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Plains Vision - On Waypoint 50 Reached - Despawn In 1000 ms'),
(2983,0,0,0,54,0,100,512,0,0,0,0,0,'',53,1,2983,0,0,0,0,1,0,0,0,0,0,0,0,'The Plains Vision - On Just Summoned - Start Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2986 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=3120 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3120,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kolkar Outrunner - Between 0-15% Health - Flee For Assist (No Repeat)'),
(3120,0,0,0,0,0,100,0,0,0,2200,3800,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Kolkar Outrunner - In Combat CMC - Cast \'Shoot\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3263 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3263,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bristleback Geomancer - HP@15 - Flee For Assist (No Repeat)'),
(3263,0,2,0,0,0,100,0,8000,13000,18000,25000,0,'',11,20794,1,0,0,0,0,2,0,0,0,0,0,0,0,'Bristleback Geomancer - In Combat - Cast Flamestrike'),
(3263,0,1,0,0,0,100,0,5000,6500,17000,22000,0,'',11,4979,1,0,0,0,0,1,0,0,0,0,0,0,0,'Bristleback Geomancer - In Combat - Cast Quick Flame Ward'),
(3263,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,20793,64,0,0,0,0,2,0,0,0,0,0,0,0,'Bristleback Geomancer - In Combat CMC - Cast Fireball');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3289 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3289,0,0,0,54,0,100,512,0,0,0,0,0,'',80,328900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Spirit of Minshina - On Just Summoned - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3344 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3344,0,0,0,1,0,100,0,1000,3000,3000,5000,0,'',5,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kardris Dreamseeker - Out of Combat - Play Emote 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3390 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3390,0,0,1,20,0,100,0,848,0,0,0,0,'',80,339000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Apothecary Helbrim - On Quest \'Fungal Spores\' Finished - Run Script'),
(3390,0,1,0,61,0,100,0,848,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Apothecary Helbrim - On Quest \'Fungal Spores\' Finished - Store Targetlist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3436 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3436,0,2,0,0,0,100,0,8000,12000,12000,16000,0,'',11,11831,1,0,0,0,0,2,0,0,0,0,0,0,0,'Kuz - In Combat - Cast \'Frost Nova\''),
(3436,0,1,0,0,0,100,0,5000,9000,9000,12000,0,'',11,20795,0,0,0,0,0,2,0,0,0,0,0,0,0,'Kuz - In Combat - Cast \'Fire Blast\''),
(3436,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,20792,64,0,0,0,0,2,0,0,0,0,0,0,0,'Kuz - In Combat CMC - Cast \'Frostbolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3456 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3456,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pathfinder - Between 0-15% Health - Flee For Assist (No Repeat)'),
(3456,0,1,0,0,0,100,0,4000,6000,5000,7000,0,'',11,12787,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razormane Pathfinder - In Combat - Cast \'Thrash\''),
(3456,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Razormane Pathfinder - In Combat CMC - Cast \'Shoot\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3473 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3473,0,0,0,0,0,100,0,7000,15000,10000,18000,0,'',11,6254,0,0,0,0,0,2,0,0,0,0,0,0,0,'Owatanka - In Combat - Cast \'Chained Bolt\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3585 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3585,0,0,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Therysil - Between 0-15% Health - Flee For Assist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3616 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=3644 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3644,0,0,0,11,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Spawn - Set Phase 1'),
(3644,0,1,0,1,1,100,0,15000,15000,15000,15000,0,'',5,18,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - Out of Combat (Phase 1) - Play Emote 18');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3660 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3660,0,0,0,5,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Athrikus Narassin - On Killed Unit - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3662 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3662,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Delmanis the Hated - Between 0-15% Health - Flee For Assist (No Repeat)'),
(3662,0,1,0,0,0,100,0,6000,10000,12000,16000,0,'',11,7101,1,0,0,0,0,2,0,0,0,0,0,0,0,'Delmanis the Hated - In Combat - Cast \'Flame Blast\''),
(3662,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,20792,64,0,0,0,0,2,0,0,0,0,0,0,0,'Delmanis the Hated - In Combat CMC - Cast \'Frostbolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3664 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3664,0,2,0,2,0,100,0,0,50,66500,76300,0,'',11,6487,1,0,0,0,0,1,0,0,0,0,0,0,0,'Ilkrud Magthrull - Between 0-50% Health - Cast \'Ilkrud\'s Guardians\''),
(3664,0,1,0,0,0,100,0,0,0,3400,4800,0,'',11,20791,64,0,0,0,0,2,0,0,0,0,0,0,0,'Ilkrud Magthrull - In Combat CMC - Cast \'Shadow Bolt\''),
(3664,0,0,0,1,0,100,1,1000,1000,0,0,0,'',11,8722,1,0,0,0,0,1,0,0,0,0,0,0,0,'Ilkrud Magthrull - Out of Combat - Cast \'Summon Succubus\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3740 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3740,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Saltspittle Muckdweller - Between 0-15% Health - Flee For Assist (No Repeat)'),
(3740,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,10277,64,0,0,0,0,2,0,0,0,0,0,0,0,'Saltspittle Muckdweller - In Combat CMC - Cast \'Throw\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3808 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3808,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Forsaken Dark Stalker - Between 0-15% Health - Flee For Assist (No Repeat)'),
(3808,0,1,0,0,0,100,0,0,0,2300,3900,0,'',11,10277,64,0,0,0,0,2,0,0,0,0,0,0,0,'Forsaken Dark Stalker - In Combat CMC - Cast \'Throw\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3811 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=3914 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3914,0,0,0,0,0,100,2,1300,14600,14200,36000,0,'',11,7295,0,0,0,0,0,2,0,0,0,0,0,0,0,'Rethilgore - In Combat - Cast \'Soul Drain\''),
(3914,0,1,0,4,0,100,515,0,0,0,0,0,'',34,2,1,0,0,0,0,1,0,0,0,0,0,0,0,'Rethilgore - On Aggro - Set Instance Data 2 to 1'),
(3914,0,2,0,6,0,100,515,0,0,0,0,0,'',34,2,3,0,0,0,0,1,0,0,0,0,0,0,0,'Rethilgore - On Just Died - Set Instance Data 2 to 3'),
(3914,0,3,0,7,0,100,515,0,0,0,0,0,'',34,2,2,0,0,0,0,1,0,0,0,0,0,0,0,'Rethilgore - On Evade - Set Instance Data 2 to 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3927 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3927,0,5,0,7,0,100,515,0,0,0,0,0,'',34,4,2,0,0,0,0,1,0,0,0,0,0,0,0,'Wolf Master Nandos - On Evade - Set Instance Data 4 to 2 (No Repeat)'),
(3927,0,4,0,6,0,100,515,0,0,0,0,0,'',34,4,3,0,0,0,0,1,0,0,0,0,0,0,0,'Wolf Master Nandos - On Just Died - Set Instance Data 4 to 3 (No Repeat)'),
(3927,0,3,0,4,0,100,515,0,0,0,0,0,'',34,4,1,0,0,0,0,1,0,0,0,0,0,0,0,'Wolf Master Nandos - On Aggro - Set Instance Data 4 to 1 (No Repeat)'),
(3927,0,2,0,2,0,100,3,0,80,69500,69500,0,'',11,7489,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wolf Master Nandos - Between 0-80% Health - Cast \'Call Lupine Horror\' (No Repeat)'),
(3927,0,1,0,2,0,100,3,0,80,45400,51700,0,'',11,7488,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wolf Master Nandos - Between 0-80% Health - Cast \'Call Slavering Worg\' (No Repeat)'),
(3927,0,0,0,2,0,100,3,0,80,33700,48800,0,'',11,7487,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wolf Master Nandos - Between 0-80% Health - Cast \'Call Bleak Worg\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3939 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=3940 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=3988 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3988,0,0,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Venture Co. Operator - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3989 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3989,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,10277,64,0,0,0,0,2,0,0,0,0,0,0,0,'Venture Co. Logger - In Combat CMC - Cast Throw'),
(3989,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Venture Co. Logger - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3991 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3991,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,20793,64,0,0,0,0,2,0,0,0,0,0,0,0,'Venture Co. Deforester - In Combat - Cast Fireball'),
(3991,0,1,0,0,0,100,0,9000,16000,18000,24000,0,'',11,5740,0,0,0,0,0,2,0,0,0,0,0,0,0,'Venture Co. Deforester - In Combat - Cast Rain of Fire'),
(3991,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Venture Co. Deforester - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4001 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4001,0,0,0,0,0,100,0,4000,11000,7000,15000,0,'',11,8139,32,0,0,0,0,2,0,0,0,0,0,0,0,'Windshear Tunnel Rat - In Combat - Cast Fevered Fatigue');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4002 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4002,0,0,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Windshear Stonecutter - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4003 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4003,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,20792,64,0,0,0,0,2,0,0,0,0,0,0,0,'Windshear Geomancer - In Combat CMC - Cast Frostbolt'),
(4003,0,1,0,0,0,100,0,4000,11000,7000,15000,0,'',11,8139,32,0,0,0,0,2,0,0,0,0,0,0,0,'Windshear Geomancer - In Combat - Cast Fevered Fatigue'),
(4003,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Windshear Geomancer - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4004 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4004,0,0,0,0,0,100,0,1000,3000,30000,45000,0,'',11,3631,0,0,0,0,0,1,0,0,0,0,0,0,0,'Windshear Overlord - In Combat - Cast Battle Fury'),
(4004,0,1,0,0,0,100,0,4000,11000,7000,15000,0,'',11,8139,32,0,0,0,0,2,0,0,0,0,0,0,0,'Windshear Overlord - In Combat - Cast Fevered Fatigue'),
(4004,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Windshear Overlord - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4009 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4009,0,0,0,4,0,100,0,0,0,0,0,0,'',11,6268,0,0,0,0,0,2,0,0,0,0,0,0,0,'Raging Cliff Stormer - On Aggro - Cast Rushing Charge'),
(4009,0,1,0,9,0,100,0,0,8,12000,15000,0,'',11,8078,0,0,0,0,0,1,0,0,0,0,0,0,0,'Raging Cliff Stormer - Within 0-8 Range - Cast Thunderclap');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4011 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4011,0,0,0,0,0,100,0,5000,8000,12000,18000,0,'',11,81376,32,0,0,0,0,2,0,0,0,0,0,0,0,'Young Pridewing - In Combat - Cast Poison');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4013 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4013,0,0,0,0,0,100,0,3000,5000,12000,18000,0,'',11,744,32,0,0,0,0,2,0,0,0,0,0,0,0,'Pridewing Skyhunter - In Combat - Cast Poison'),
(4013,0,1,0,0,0,100,0,5000,8000,9000,12000,0,'',11,5708,0,0,0,0,0,2,0,0,0,0,0,0,0,'Pridewing Skyhunter - In Combat - Cast Swoop');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4015 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4015,0,0,0,0,0,100,0,5000,8000,12000,18000,0,'',11,744,32,0,0,0,0,2,0,0,0,0,0,0,0,'Pridewing Patriarch - In Combat - Cast Poison');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4027 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4027,0,1,0,0,0,100,0,6000,10000,40000,45000,0,'',11,6535,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodfury Storm Witch - In Combat - Cast \'Lightning Cloud\''),
(4027,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodfury Storm Witch - In Combat CMC - Cast \'Lightning Bolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4028 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4028,0,0,0,9,0,100,0,0,30,14000,20000,0,'',11,12747,0,0,0,0,0,2,0,0,0,0,0,0,0,'Charred Ancient - Within 0-30 Range - Cast Entangling Roots');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4030 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4030,0,0,0,9,0,100,0,0,5,17000,25000,0,'',11,6909,32,0,0,0,0,2,0,0,0,0,0,0,0,'Vengeful Ancient - Within 0-5 Range - Cast Curse of Thorns');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4031 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4031,0,0,0,9,0,100,0,0,30,8000,16000,0,'',11,3396,32,0,0,0,0,2,0,0,0,0,0,0,0,'Fledgling Chimaera - Within 0-30 Range - Cast Corrosive Poison');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4032 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4032,0,0,0,0,0,100,0,3000,4000,6000,8000,0,'',11,9532,0,0,0,0,0,2,0,0,0,0,0,0,0,'Young Chimaera - In Combat CMC - Cast Lightning Bolt');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4036 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=4037 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4037,0,0,0,0,0,100,0,1000,3000,60000,65000,0,'',11,184,0,0,0,0,0,1,0,0,0,0,0,0,0,'BurnIng Ravager - In Combat - Cast Fire Shield II');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4038 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4038,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,9053,64,0,0,0,0,2,0,0,0,0,0,0,0,'Burning Destroyer - In Combat CMC - Cast Fireball'),
(4038,0,1,0,0,0,100,0,7000,11000,13000,16000,0,'',11,8000,0,0,0,0,0,2,0,0,0,0,0,0,0,'Burning Destroyer - In Combat CMC - Cast Area Burn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4093 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4093,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Galak Wrangler - Between 0-15% Health - Flee For Assist (No Repeat)'),
(4093,0,1,0,0,0,100,0,3000,5500,9000,15000,0,'',11,6533,1,0,0,0,0,2,0,0,0,0,0,0,0,'Galak Wrangler - In Combat - Cast \'Net\''),
(4093,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Galak Wrangler - In Combat CMC - Cast \'Shoot\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4094 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4094,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Galak Scout - Between 0-15% Health - Flee For Assist (No Repeat)'),
(4094,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Galak Scout - In Combat CMC - Cast \'Shoot\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4095 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4095,0,0,0,0,0,100,0,1000,3000,32000,37000,0,'',11,13730,0,0,0,0,0,2,0,0,0,0,0,0,0,'Galak Mauler - In Combat - Cast \'Demoralizing Shout\' (No Repeat)'),
(4095,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Galak Mauler - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4097 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4097,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Galak Stormer - Between 0-15% Health - Flee For Assist (No Repeat)'),
(4097,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Galak Stormer - In Combat CMC - Cast \'Lightning Bolt\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4099 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4099,0,0,0,4,0,100,1,0,0,0,0,0,'',11,6268,0,0,0,0,0,1,0,0,0,0,0,0,0,'Galak Marauder - On Aggro - Cast \'Rushing Charge\' (No Repeat)'),
(4099,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Galak Marauder - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4100 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4100,0,0,0,0,0,100,0,5000,8000,17000,25000,0,'',11,3589,0,0,0,0,0,2,0,0,0,0,0,0,0,'Screeching Harpy - In Combat - Cast \'Deafening Screech\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4101 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4101,0,0,0,0,0,100,0,2000,4000,10000,15000,0,'',11,6595,0,0,0,0,0,2,0,0,0,0,0,0,0,'Screeching Roguefeather - In Combat - Cast \'Exploit Weakness\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4104 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4104,0,0,0,0,0,100,0,4500,7500,35000,40000,0,'',11,6982,0,0,0,0,0,1,0,0,0,0,0,0,0,'Screeching Windcaller - In Combat - Cast \'Gust of Wind\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4109 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4109,0,0,0,25,0,100,1,0,0,0,0,0,'',11,3616,1,0,0,0,0,1,0,0,0,0,0,0,0,'Highperch Consort - On Reset - Cast \'Poison Proc\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4110 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4110,0,0,0,25,0,100,1,0,0,0,0,0,'',11,3616,1,0,0,0,0,1,0,0,0,0,0,0,0,'Highperch Patriarch - On Reset - Cast \'Poison Proc\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4111 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4111,0,0,0,0,0,100,0,3000,5000,4000,7000,0,'',11,11976,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gravelsnout Kobold - In Combat - Cast \'Strike\' (No Repeat)'),
(4111,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Gravelsnout Kobold - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4112 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4112,0,0,0,0,0,100,0,6000,12000,8000,13000,0,'',11,3427,32,0,0,0,0,2,0,0,0,0,0,0,0,'Gravelsnout Vermin - In Combat - Cast \'Infected Wound\' (No Repeat)'),
(4112,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Gravelsnout Vermin - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4113 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4113,0,0,0,0,0,100,0,2000,3000,7000,10000,0,'',11,3551,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gravelsnout Digger - In Combat - Cast \'Skull Crack\' (No Repeat)'),
(4113,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Gravelsnout Digger - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4114 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4114,0,0,0,0,0,100,1,1000,3000,0,0,0,'',11,8245,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gravelsnout Forager - In Combat - Cast \'Corrosive Acid\' (No Repeat)'),
(4114,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Gravelsnout Forager - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4116 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4116,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gravelsnout Surveyor - Between 0-15% Health - Flee For Assist (No Repeat)'),
(4116,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,20806,64,0,0,0,0,2,0,0,0,0,0,0,0,'Gravelsnout Surveyor - In Combat CMC - Cast \'Frostbolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4119 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=4126 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4126,0,0,0,1,0,100,1,1000,1000,0,0,0,'',11,30831,0,0,0,0,0,1,0,0,0,0,0,0,0,'Crag Stalker - Out of Combat - Cast \'Stealth\' (Phase 1) (No Repeat)'),
(4126,0,1,0,0,0,100,1,1000,1000,0,0,0,'',11,8151,0,0,0,0,0,2,0,0,0,0,0,0,0,'Crag Stalker - In Combat - Cast \'Surprise Attack\' (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4131 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4131,0,1,0,0,0,100,1,10000,16000,0,0,0,'',11,8137,0,0,0,0,0,2,0,0,0,0,0,0,0,'Silithid Invader - IC - Cast Pierce Armor'),
(4131,0,0,0,0,0,100,1,4000,7000,22000,25000,0,'',11,6016,0,0,0,0,0,2,0,0,0,0,0,0,0,'Silithid Invader - IC - Cast Pierce Armor'),
(4131,0,2,0,2,0,100,1,0,15,0,0,0,'',39,20,1,0,0,0,0,1,0,0,0,0,0,0,0,'Silithid Invader - on hp below 15 % - call for help');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4133 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4133,0,2,0,2,0,100,1,0,15,0,0,0,'',39,20,1,0,0,0,0,1,0,0,0,0,0,0,0,'Silithid Hive Drone - on hp below 15 % - call for help');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4142 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4142,0,0,0,1,0,100,1,0,0,1000,1000,0,'',11,7273,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sparkleshell Tortoise - Out of Combat - Cast \'Lightning Hide\' (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4143 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4143,0,0,0,1,0,100,1,0,0,1000,1000,0,'',11,7273,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sparkleshell Snapper - Out of Combat - Cast \'Lightning Hide\' (Phase 1) (No Repeat)'),
(4143,0,1,0,0,0,60,0,5000,5000,15000,15000,0,'',11,6730,0,0,0,0,0,5,0,0,0,0,0,0,0,'Sparkleshell Snapper - In Combat - Cast \'Head Butt\' (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4144 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4144,0,0,0,1,0,100,1,0,0,1000,1000,0,'',11,7273,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sparkleshell Borer - Out of Combat - Cast \'Lightning Hide\' (Phase 1) (No Repeat)'),
(4144,0,1,0,0,0,100,0,5000,5000,26000,30000,0,'',11,6016,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sparkleshell Borer - In Combat - Cast \'Pierce Armor\' (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4147 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4147,0,0,0,0,0,75,0,8000,8000,30000,30000,0,'',11,3636,0,0,0,0,0,2,0,0,0,0,0,0,0,'Saltstone Basilisk - In Combat - Cast \'Crystalline Slumber\' (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4150 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4150,0,0,0,0,0,75,0,12000,12000,15000,15000,0,'',11,3635,0,0,0,0,0,2,0,0,0,0,0,0,0,'Saltstone Gazer - In Combat - Cast \'Crystal Gaze\' (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4151 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=4263 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4263,0,0,0,2,0,50,1,0,30,0,0,0,'',11,6536,0,0,0,0,0,1,0,0,0,0,0,0,0,'Deepmoss Hatchling - At 30% HP - Summon Deepmoss Matriarch');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4274 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4274,0,3,0,7,0,100,515,0,0,0,0,0,'',34,3,2,0,0,0,0,1,0,0,0,0,0,0,0,'Fenrus the Devourer - On Evade - Set Instance Data 3 to 2 (No Repeat)'),
(4274,0,2,0,6,0,100,515,0,0,0,0,0,'',34,3,3,0,0,0,0,1,0,0,0,0,0,0,0,'Fenrus the Devourer - On Just Died - Set Instance Data 3 to 3 (No Repeat)'),
(4274,0,1,0,4,0,100,515,0,0,0,0,0,'',34,3,1,0,0,0,0,1,0,0,0,0,0,0,0,'Fenrus the Devourer - On Aggro - Set Instance Data 3 to 1 (No Repeat)'),
(4274,0,0,0,0,0,100,2,2600,7200,23300,49000,0,'',11,7125,0,0,0,0,0,5,0,0,0,0,0,0,0,'Fenrus the Devourer - In Combat - Cast \'Toxic Saliva\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4276 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4276,0,1,0,61,0,100,0,0,0,0,0,0,'',80,427600,0,0,0,0,0,1,0,0,0,0,0,0,0,'Piznik - On Quest \'Gerenzo\'s Orders\' accepted - Run Actionlist'),
(4276,0,2,0,6,0,100,0,0,0,0,0,0,'',6,1090,0,0,0,0,0,12,1,0,0,0,0,0,0,'Piznik - On Death - Fail quest \'Gerenzo\'s Orders\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4417 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4417,0,1,0,0,0,100,2,32000,39000,32000,39000,0,'',11,6685,1,0,0,0,0,2,0,0,0,0,0,0,0,'Defias Taskmaster - In Combat - Cast \'Piercing Shot\' (Normal Dungeon)'),
(4417,0,0,0,0,0,100,2,0,0,2200,3800,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Defias Taskmaster - In Combat CMC - Cast \'Shoot\' (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4418 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4418,0,3,0,2,0,100,3,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Defias Wizard - Between 0-15% Health - Flee For Assist (No Repeat) (Normal Dungeon)'),
(4418,0,2,0,0,0,100,2,3300,7800,9600,14200,0,'',11,113,32,0,0,0,0,2,0,0,0,0,0,0,0,'Defias Wizard - In Combat - Cast \'Chains of Ice\' (Normal Dungeon)'),
(4418,0,1,0,0,0,100,2,1100,1100,42600,63500,0,'',11,4979,1,0,0,0,0,1,0,0,0,0,0,0,0,'Defias Wizard - In Combat - Cast \'Quick Flame Ward\' (Normal Dungeon)'),
(4418,0,0,0,0,0,100,2,0,0,3300,5600,0,'',11,9053,64,0,0,0,0,2,0,0,0,0,0,0,0,'Defias Wizard - In Combat CMC - Cast \'Fireball\' (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4468 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4468,0,0,0,9,0,100,0,0,10,15000,29000,0,'',11,6814,0,0,0,0,0,2,0,0,0,0,0,0,0,'Jade Sludge - Within 0-10 Range - Cast Sludge Toxin');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4469 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4469,0,0,0,9,0,100,0,0,5,12000,19000,0,'',11,8245,0,0,0,0,0,2,0,0,0,0,0,0,0,'Emerald Ooze - Within 0-5 Range - Cast Corrosive Acid');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4484 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4484,0,28,0,61,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,19,3893,50,0,0,0,0,0,'Feero Ironhand - On Link - Say Line 0 (Forsaken Scout)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4489 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4489,0,0,0,31,0,100,0,6766,0,0,0,0,'',82,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Braug Dimspirit - on Target Spellhit \'Test of Lore\' - Add npcflag Gossip & Questgiver'),
(4489,0,1,0,62,0,100,0,4763,0,0,0,0,'',80,448900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Braug Dimspirit - on Gossip Option 0 selected - Run Script'),
(4489,0,2,0,62,0,100,0,4763,2,0,0,0,'',80,448900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Braug Dimspirit - on Gossip Option 2 selected - Run Script'),
(4489,0,3,0,62,0,100,0,4763,3,0,0,0,'',80,448900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Braug Dimspirit - on Gossip Option 3 selected - Run Script'),
(4489,0,4,5,62,0,100,0,4763,1,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Braug Dimspirit - on Gossip Option 1 selected - Close Gossip'),
(4489,0,6,7,61,0,100,0,0,0,0,0,0,'',5,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Braug Dimspirit - on Gossip Option 1 selected - Play Emote 4 (ONESHOT_CHEER)'),
(4489,0,7,0,61,0,100,0,0,0,0,0,0,'',5,21,0,0,0,0,0,1,0,0,0,0,0,0,0,'Braug Dimspirit - on Gossip Option 1 selected - Play Emote 21 (ONESHOT_APPLAUD)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4494 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4494,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Spellbinder - Between 0-15% Health - Flee For Assist'),
(4494,0,2,0,0,0,100,0,4000,6000,20000,25000,0,'',11,11436,1,0,0,0,0,5,0,0,0,0,0,0,0,'Scarlet Spellbinder - In Combat - Cast \'Slow\''),
(4494,0,1,0,0,0,100,0,6000,9000,15000,18500,0,'',11,11831,1,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Spellbinder - In Combat - Cast \'Frost Nova\''),
(4494,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,20822,64,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Spellbinder - In Combat CMC - Cast \'Frostbolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4509 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4509,0,0,0,1,0,100,1,1000,1000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sargath - Out of Combat - Say Line 0 (No Repeat)'),
(4509,0,1,0,1,0,100,1,5000,5000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sargath - Out of Combat - Say Line 1 (No Repeat)'),
(4509,0,2,0,1,0,100,1,10000,10000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sargath - Out of Combat - Say Line 2 (No Repeat)'),
(4509,0,3,0,1,0,100,1,15000,15000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sargath - Out of Combat - Say Line 3 (No Repeat)'),
(4509,0,4,0,1,0,100,1,20000,20000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sargath - Out of Combat - Say Line 4 (No Repeat)'),
(4509,0,5,0,1,0,100,1,28000,28000,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sargath - Out of Combat - Say Line 5 (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4633 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4633,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Kolkar Scout - In Combat CMC - Cast Shoot');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4634 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4634,0,0,0,0,0,100,0,8000,12000,15000,20000,0,'',11,3391,2,0,0,0,0,2,0,0,0,0,0,0,0,'Kolkar Mauler - In Combat - Cast Thrash');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4635 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4635,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Kolkar Windchaser - In Combat CMC - Cast Lightning Bolt'),
(4635,0,1,0,0,0,100,0,7000,11000,15000,18000,0,'',11,6728,0,0,0,0,0,5,0,0,0,0,0,0,0,'Kolkar Windchaser - In Combat - Cast Enveloping Winds');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4636 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4636,0,0,0,0,0,100,0,1000,3000,240000,240000,0,'',11,8258,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kolkar Battle Lord - In Combat - Cast Devotion Aura'),
(4636,0,1,0,9,0,100,0,0,5,8000,12000,0,'',11,25710,0,0,0,0,0,2,0,0,0,0,0,0,0,'Kolkar Battle Lord - Within 0-5 Range - Cast Heroic Strike'),
(4636,0,2,0,11,0,100,0,0,0,0,0,0,'',11,7165,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kolkar Battle Lord - On Respawn - Cast Battle Stance'),
(4636,0,3,0,2,0,100,1,0,20,0,0,0,'',39,30,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kolkar Battle Lord - Between 0-20% Health - Call For Help (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4637 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4637,0,0,0,9,0,100,0,0,20,9000,14000,0,'',11,11824,0,0,0,0,0,2,0,0,0,0,0,0,0,'Kolkar Destroyer - In Combat - Cast Shock'),
(4637,0,1,0,12,0,100,1,0,20,30000,35000,0,'',11,7160,1,0,0,0,0,2,0,0,0,0,0,0,0,'Kolkar Destroyer - Target Between 0-20% Health - Cast Execute');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4644 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4644,0,0,0,9,0,100,0,0,5,8000,12000,0,'',11,15496,0,0,0,0,0,2,0,0,0,0,0,0,0,'Magram Marauder - Within 0-5 Range - Cast Cleave'),
(4644,0,1,0,4,0,100,1,0,0,0,0,0,'',11,7366,0,0,0,0,0,1,0,0,0,0,0,0,0,'Magram Marauder - On Aggro - Cast Berserker Stance');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4647 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4647,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Gelkis Scout - In Combat CMC - Cast Shoot');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4649 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4649,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Gelkis Windchaser - In Combat CMC - Cast Lightning Bolt');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4652 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4652,0,0,0,0,0,100,0,8000,12000,15000,20000,0,'',11,3391,2,0,0,0,0,2,0,0,0,0,0,0,0,'Gelkis Mauler - In Combat - Cast Thrash');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4676 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4676,0,0,0,0,0,100,0,1000,3000,30000,35000,0,'',11,2601,1,0,0,0,0,1,0,0,0,0,0,0,0,'Lesser Infernal - In Combat - Cast Fire Shield III');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4680 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4680,0,1,0,9,0,100,0,0,5,8000,12000,0,'',11,3261,32,0,0,0,0,4,0,0,0,0,0,0,0,'Doomwarder Captain - Within 0-5 Range - Cast Ignite');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4682 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=4685 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4685,0,0,0,9,0,100,0,0,30,9000,15000,0,'',11,22189,0,0,0,0,0,2,0,0,0,0,0,0,0,'Ley Hunter - Within 0-30 Range - Cast Mana Burn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4709 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=4721 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4721,0,0,0,68,0,100,512,25,0,0,0,0,'',53,0,4721,0,0,0,0,1,0,0,0,0,0,0,0,'Zangen Stonehoof - On Event Start - Start WP'),
(4721,0,1,2,40,0,100,512,1,4721,0,0,0,'',54,25000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zangen Stonehoof - On Reached WP1 - Pause WP'),
(4721,0,2,3,61,0,100,512,0,0,0,0,0,'',80,472100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Zangen Stonehoof - Linked with Previous Event - Run Script'),
(4721,0,3,0,61,0,100,512,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zangen Stonehoof - Linked with Previous Event - Set Phase 2'),
(4721,0,4,5,40,0,100,512,2,4721,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.74729,'Zangen Stonehoof - On Reached WP2 - Set Orientation'),
(4721,0,5,0,61,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zangen Stonehoof - Linked with Previous Event - Set Phase 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4798 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=4880 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4880,0,1,2,19,0,100,512,1222,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Quest Accept (Stinkys Escape - A) - Store Targetlist'),
(4880,0,0,2,19,0,100,512,1270,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Quest Accept (Stinkys Escape - H) - Store Targetlist'),
(4880,0,2,0,61,0,100,512,0,0,0,0,0,'',80,488000,2,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - Link - Run Script'),
(4880,0,3,4,40,0,100,512,8,0,0,0,0,'',54,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP8 - Pause WP (3 Seconds)'),
(4880,0,4,0,61,0,100,512,0,0,0,0,0,'',1,1,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP8 - Say Line 1'),
(4880,0,5,6,40,0,100,512,12,0,0,0,0,'',54,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP12 - Pause WP (3 Seconds)'),
(4880,0,6,0,61,0,100,512,0,0,0,0,0,'',1,2,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP12 - Say Line 2'),
(4880,0,7,0,40,0,100,0,26,0,0,0,0,'',1,3,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP26 - Say Line 3'),
(4880,0,8,9,40,0,100,512,27,0,0,0,0,'',54,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached 27 - Pause WP (6 Seconds)'),
(4880,0,9,0,61,0,100,512,0,0,0,0,0,'',1,4,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached 27 - Say Line 4'),
(4880,0,10,11,40,0,100,512,28,0,0,0,0,'',54,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP28 - Pause WP (6 Seconds)'),
(4880,0,11,0,61,0,100,512,0,0,0,0,0,'',1,5,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached 28 - Say Line 5'),
(4880,0,12,13,40,0,100,512,29,0,0,0,0,'',54,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP29 - Pause WP (6 Seconds)'),
(4880,0,13,14,61,0,100,512,0,0,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached 29 - Set Bytes 1'),
(4880,0,14,27,61,0,100,512,0,0,0,0,0,'',1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached 29 - Say Line 6'),
(4880,0,15,16,40,0,100,512,30,0,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP30 - Set Bytes 1'),
(4880,0,16,0,61,0,100,512,0,0,0,0,0,'',1,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP30 - Say Line 7'),
(4880,0,17,18,40,0,100,512,38,0,0,0,0,'',54,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP38 - Pause WP (6 Seconds)'),
(4880,0,18,19,61,0,100,512,0,0,0,0,0,'',1,8,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP38 - Say Line 8'),
(4880,0,19,20,61,0,100,512,0,0,0,0,0,'',15,1270,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP38 - Complete Quest'),
(4880,0,20,21,61,0,100,512,0,0,0,0,0,'',15,1222,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP38 - Complete Quest'),
(4880,0,21,0,61,0,100,512,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP38 - Set Run On'),
(4880,0,22,23,40,0,100,0,40,0,0,0,0,'',1,9,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP40 - Say Line 9'),
(4880,0,23,0,61,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Reached WP40 - Despawn'),
(4880,0,24,25,6,0,100,512,0,0,0,0,0,'',6,1270,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - On Death - Fail Quest'),
(4880,0,25,0,61,0,100,512,0,0,0,0,0,'',6,1222,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - On Death - Fail Quest'),
(4880,0,26,0,0,0,100,0,1000,1000,30000,30000,0,'',1,10,0,0,0,0,0,12,1,0,0,0,0,0,0,'"Stinky" Ignatz - IC  - Say Line 10'),
(4880,0,28,0,7,0,100,512,0,0,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - On Evade - Set Bytes 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4926 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=5232 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5232,0,0,0,0,0,100,512,3000,5000,8000,15000,0,'',11,10966,2,0,0,0,0,2,0,0,0,0,0,0,0,'Gordunni Brute - In Combat - Cast \'Uppercut\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5237 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5237,0,1,0,2,0,100,1,0,30,0,0,0,'',11,6742,1,0,0,0,0,1,0,0,0,0,0,0,0,'Gordunni Ogre Mage - Between 0-30% Health - Cast \'Bloodlust\' (No Repeat)'),
(5237,0,0,0,0,0,100,0,0,0,4000,4000,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Gordunni Ogre Mage - Combat CMC - Cast \'Lightning Bolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5238 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5238,0,0,0,4,0,100,512,0,0,0,0,0,'',11,13730,2,0,0,0,0,1,0,0,0,0,0,0,0,'Gordunni Battlemaster - On Aggro - Cast \'Demoralizing Shout\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5239 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5239,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,20823,64,0,0,0,0,2,0,0,0,0,0,0,0,'Gordunni Mage-Lord - In Combat CMC - Cast \'Fireball\''),
(5239,0,1,0,0,0,100,0,5000,9000,20000,26000,0,'',11,20827,1,0,0,0,0,2,0,0,0,0,0,0,0,'Gordunni Mage-Lord - In Combat - Cast \'Flamestrike\''),
(5239,0,2,0,2,0,100,1,0,30,0,0,0,'',11,6742,1,0,0,0,0,1,0,0,0,0,0,0,0,'Gordunni Mage-Lord - Between 0-30% Health - Cast \'Bloodlust\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5241 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5241,0,0,0,0,0,100,512,2000,4000,15000,20000,0,'',11,10967,2,0,0,0,0,1,0,0,0,0,0,0,0,'Gordunni Warlord - In Combat - Cast \'Echoing Roar\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5259 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5259,0,2,0,0,0,100,2,10900,26100,17100,35100,0,'',11,11641,1,0,0,0,0,5,0,0,0,0,0,0,0,'Atal\'ai Witch Doctor - In Combat - Cast \'Hex\' (Normal Dungeon)'),
(5259,0,3,0,14,0,100,2,1800,40,12700,23100,0,'',11,11986,1,0,0,0,0,7,0,0,0,0,0,0,0,'Atal\'ai Witch Doctor - Friendly At 1800 Health - Cast \'Healing Wave\' (Normal Dungeon)'),
(5259,0,4,0,2,0,100,3,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Atal\'ai Witch Doctor - Between 0-15% Health - Flee For Assist (No Repeat) (Normal Dungeon)'),
(5259,0,1,0,0,0,100,2,4900,13100,13100,18400,0,'',11,12058,1,0,0,0,0,2,0,0,0,0,0,0,0,'Atal\'ai Witch Doctor - In Combat - Cast \'Chain Lightning\' (Normal Dungeon)'),
(5259,0,0,0,0,0,100,2,0,0,3500,5200,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Atal\'ai Witch Doctor - In Combat CMC - Cast \'Lightning Bolt\' (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5262 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5262,0,0,0,0,0,100,512,2000,4000,10000,12000,0,'',11,8078,2,0,0,0,0,2,0,0,0,0,0,0,0,'Groddoc Thunderer - In Combat - Cast \'Thunderclap\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5267 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5267,0,0,0,0,0,100,2,7200,13300,14500,24200,0,'',11,12787,0,0,0,0,0,1,0,0,0,0,0,0,0,'Unliving Atal\'ai - In Combat - Cast \'Thrash\' (Normal Dungeon)'),
(5267,0,1,2,2,0,100,3,0,30,0,0,0,'',11,8269,1,0,0,0,0,1,0,0,0,0,0,0,0,'Unliving Atal\'ai - Between 0-30% Health - Cast \'Frenzy\' (No Repeat) (Normal Dungeon)'),
(5267,0,2,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Unliving Atal\'ai - Between 0-30% Health - Say Line 0 (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5295 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5295,0,0,0,4,0,100,512,0,0,0,0,0,'',11,11831,2,0,0,0,0,2,0,0,0,0,0,0,0,'Enraged Feral Scar - On Aggro - Cast \'Frost Nova\''),
(5295,0,1,0,0,0,100,0,3000,4000,3000,4000,0,'',11,8398,64,0,0,0,0,2,0,0,0,0,0,0,0,'Enraged Feral Scar - In Combat - Cast \'Frostbolt Volley\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5297 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5297,0,0,0,4,0,100,512,0,0,0,0,0,'',11,6507,2,0,0,0,0,1,0,0,0,0,0,0,0,'Elder Rage Scar - On Aggro - Cast \'Battle Roar\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5305 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5305,0,0,0,0,0,100,512,2000,4000,20000,25000,0,'',11,6535,2,0,0,0,0,2,0,0,0,0,0,0,0,'Frayfeather Skystormer - In Combat - Cast \'Lightning Cloud\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5317 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5317,0,0,0,4,0,100,0,0,0,0,0,0,'',11,20664,64,0,0,0,0,1,0,0,0,0,0,0,0,'Jademir Oracle - On Aggro - Cast \'Rejuvenation\''),
(5317,0,1,0,2,0,100,1,0,30,0,0,0,'',11,20665,64,0,0,0,0,1,0,0,0,0,0,0,0,'Jademir Oracle - Between 0-30% Health - Cast \'Regrowth\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5319 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5319,0,0,0,4,0,100,0,0,0,0,0,0,'',11,20656,64,0,0,0,0,2,0,0,0,0,0,0,0,'Jademir Tree Warder - On Aggro - Cast \'Faerie Fire\''),
(5319,0,1,0,0,0,100,0,4000,5000,20000,25000,0,'',11,20654,64,0,0,0,0,2,0,0,0,0,0,0,0,'Jademir Tree Warder - In Combat - Cast \'Entangling Roots\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5320 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5320,0,0,0,0,0,100,512,2000,5000,6000,10000,0,'',11,20666,2,0,0,0,0,2,0,0,0,0,0,0,0,'Jademir Boughguard - In Combat - Cast \'Cleave\''),
(5320,0,1,0,0,0,100,512,3000,8000,8000,12000,0,'',75,15708,0,0,0,0,0,2,0,0,0,0,0,0,0,'Jademir Boughguard - In Combat - Add Aura \'Mortal Strike\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5331 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5331,0,0,0,4,0,100,512,0,0,0,0,0,'',11,7164,2,0,0,0,0,1,0,0,0,0,0,0,0,'Hatecrest Warrior - On Aggro - Cast \'Defensive Stance\''),
(5331,0,1,0,0,0,100,512,4000,8000,5000,10000,0,'',11,6713,2,0,0,0,0,2,0,0,0,0,0,0,0,'Hatecrest Warrior - In Combat - Cast \'Disarm\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5332 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5332,0,0,0,0,0,100,512,3000,5000,8000,15000,0,'',11,10987,2,0,0,0,0,2,0,0,0,0,0,0,0,'Hatecrest Wave Rider - In Combat - Cast \'Geyser\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5333 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=5334 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5334,0,0,0,4,0,100,512,0,0,0,0,0,'',11,6533,2,0,0,0,0,2,0,0,0,0,0,0,0,'Hatecrest Myrmidon - On Aggro - Cast \'Net\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5335 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5335,0,1,0,0,0,100,512,4000,8000,4000,8000,0,'',11,8281,2,0,0,0,0,2,0,0,0,0,0,0,0,'Hatecrest Screamer - In Combat - Cast \'Sonic Burst\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5336 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5336,0,0,0,0,0,100,0,2000,4000,3000,4000,0,'',11,20822,64,0,0,0,0,2,0,0,0,0,0,0,0,'Hatecrest Sorceress - In Combat - Cast \'Frostbolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5337 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5337,0,0,0,0,0,100,0,2000,3000,3000,4000,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Hatecrest Siren - In Combat - Cast \'Lightning Bolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5422 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5422,0,0,0,0,0,100,0,6000,12000,9000,15000,0,'',11,7992,32,0,0,0,0,2,0,0,0,0,0,0,0,'Scorpid Hunter - In Combat - Cast Slowing Poison');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5469 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5469,0,0,0,0,0,100,0,9000,19000,24000,36000,0,'',11,9791,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dune Smasher - In Combat - Cast Head Crack');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5601 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5601,0,0,0,4,0,100,1,0,0,0,0,0,'',11,7164,0,0,0,0,0,1,0,0,0,0,0,0,0,'Khan Jehn - On Aggro - Cast Defensive Stance'),
(5601,0,1,0,13,0,100,0,13000,18000,0,0,0,'',11,11972,0,0,0,0,0,7,0,0,0,0,0,0,0,'Khan Jehn - Target Casting - Cast Shield Bash');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5617 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5617,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wastewander Shadow Mage - Between 0-15% Health - Flee For Assist (No Repeat)'),
(5617,0,2,0,0,0,100,0,6000,9000,19000,26000,0,'',11,20826,0,0,0,0,0,2,0,0,0,0,0,0,0,'Wastewander Shadow Mage - In Combat - Cast \'Immolate\''),
(5617,0,1,0,0,0,100,0,0,0,2400,3800,0,'',11,20825,64,0,0,0,0,2,0,0,0,0,0,0,0,'Wastewander Shadow Mage - In Combat CMC - Cast \'Shadow Bolt\''),
(5617,0,0,0,1,0,100,1,1000,1000,0,0,0,'',11,12746,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wastewander Shadow Mage - Out of Combat - Cast \'Summon Voidwalker\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5682 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=5715 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5715,0,0,1,1,0,100,515,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hukku - Out of Combat - Disable Combat Movement (No Repeat) (Normal Dungeon)'),
(5715,0,1,0,61,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hukku - Out of Combat - Set Event Phase 0 (No Repeat) (Normal Dungeon)'),
(5715,0,2,0,1,0,100,3,1000,1000,0,0,0,'',11,12790,1,0,0,0,0,1,0,0,0,0,0,0,0,'Hukku - Out of Combat - Cast \'Hukku\'s Guardians\' (No Repeat) (Normal Dungeon)'),
(5715,0,3,4,4,0,100,3,0,0,0,0,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Hukku - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(5715,0,4,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hukku - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(5715,0,5,0,9,1,100,2,0,40,3400,4800,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Hukku - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(5715,0,6,0,9,1,100,2,0,30,16400,29900,0,'',11,9081,0,0,0,0,0,5,0,0,0,0,0,0,0,'Hukku - Within 0-30 Range - Cast \'Shadow Bolt Volley\' (No Repeat) (Normal Dungeon)'),
(5715,0,7,8,3,1,100,515,0,7,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hukku - Between 0-7% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(5715,0,8,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hukku - Between 0-7% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(5715,0,9,0,9,1,100,515,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hukku - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(5715,0,10,0,9,1,100,515,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hukku - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(5715,0,11,0,9,1,100,515,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hukku - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(5715,0,12,0,3,0,100,514,15,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Hukku - Between 15-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(5715,0,13,0,0,0,100,2,9400,18200,21200,31300,0,'',11,12279,32,0,0,0,0,5,0,0,0,0,0,0,0,'Hukku - In Combat - Cast \'Curse of Blood\' (Phase 1) (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5726 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5726,0,0,0,11,0,100,0,0,0,0,0,0,'',89,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jezelles Felhunter - On Spawn  - Set Random Movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5727 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5727,0,0,0,11,0,100,0,0,0,0,0,0,'',89,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jezelles Felstead - On Spawn  - Set Random Movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5728 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5728,0,0,0,11,0,100,0,0,0,0,0,0,'',89,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jezelles Succubus - On Spawn  - Set Random Movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5729 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5729,0,0,0,11,0,100,0,0,0,0,0,0,'',89,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jezelles Voidwalker - On Spawn  - Set Random Movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5730 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5730,0,0,0,11,0,100,0,0,0,0,0,0,'',89,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jezelles Imp - On Spawn  - Set Random Movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5781 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5781,0,0,0,0,0,100,0,7500,7500,3000,3000,0,'',11,6588,0,0,0,0,0,1,0,0,0,0,0,0,0,'Silithid Creeper Egg - In Combat - Cast \'Summon Silithid Grub\''),
(5781,0,1,0,0,0,100,1,0,0,30000,30000,0,'',11,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Silithid Creeper Egg - In Combat - Cast \'Suicide\''),
(5781,0,2,0,0,0,100,512,0,0,100,100,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Silithid Creeper Egg - In Combat - Disable Combat Movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5888 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=5931 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5931,0,0,0,9,0,100,0,0,20,15500,25300,0,'',11,6533,0,0,0,0,0,2,0,0,0,0,0,0,0,'Foreman Rigger - Within 0-20 Range - Cast Net'),
(5931,0,1,0,9,0,100,0,0,5,45000,45000,0,'',11,6016,0,0,0,0,0,2,0,0,0,0,0,0,0,'Foreman Rigger - Within 0-5 Range - Cast Pierce Armor');
DELETE FROM `smart_scripts` WHERE `entryorguid`=6047 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=6523 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(6523,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dark Iron Rifleman - Between 0-15% Health - Flee For Assist (No Repeat)'),
(6523,0,2,0,0,0,100,512,16100,16100,20100,32200,0,'',11,7891,3,0,0,0,0,5,0,0,0,0,0,0,0,'Dark Iron Rifleman - In Combat - Cast \'Gift of Ragnaros\''),
(6523,0,1,0,0,0,100,0,0,0,2300,5000,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Dark Iron Rifleman - In Combat CMC - Cast \'Shoot\''),
(6523,0,0,0,4,0,15,1,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dark Iron Rifleman - On Aggro - Say Line 0 (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7007 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=7047 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7047,0,2,0,6,1,100,513,0,0,0,0,0,'',11,16027,7,0,0,0,0,1,0,0,0,0,0,0,0,'Black Broodling - On Just Died - Cast \'Create Broodling Essence\' (Phase 1)'),
(7047,0,1,0,8,0,100,513,16007,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Black Broodling - On Spellhit \'Draco-Incarcinatrix 900\' - Set Phase 1'),
(7047,0,0,0,0,0,100,0,0,0,2800,3600,0,'',11,13375,64,0,0,0,0,2,0,0,0,0,0,0,0,'Black Broodling - In Combat CMC - Cast \'Fireball\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7048 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7048,0,2,0,6,1,100,513,0,0,0,0,0,'',11,16027,7,0,0,0,0,1,0,0,0,0,0,0,0,'Scalding Broodling - On Just Died - Cast \'Create Broodling Essence\' (Phase 1)'),
(7048,0,1,0,8,0,100,513,16007,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scalding Broodling - On Spellhit \'Draco-Incarcinatrix 900\' - Set Phase 1'),
(7048,0,0,0,0,0,100,0,0,0,2800,3600,0,'',11,13375,64,0,0,0,0,2,0,0,0,0,0,0,0,'Scalding Broodling - In Combat CMC - Cast \'Fireball\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7098 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7098,0,0,0,9,0,100,0,0,10,13000,16000,0,'',11,3589,0,0,0,0,0,2,0,0,0,0,0,0,0,'Ironbeak Screecher - Within 0-10 Range - Cast Deafening Screech');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7101 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7101,0,0,0,0,0,100,0,8000,12000,15000,20000,0,'',11,3391,0,0,0,0,0,2,0,0,0,0,0,0,0,'Warpwood Shredder - In Combat - Cast Thrash'),
(7101,0,1,0,9,0,100,0,0,5,8000,12000,0,'',11,13444,0,0,0,0,0,2,0,0,0,0,0,0,0,'Warpwood Shredder - Within 0-5 Range - Cast Sunder Armor');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7107 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7107,0,0,0,0,0,100,0,5000,9000,21000,25000,0,'',11,13338,0,0,0,0,0,4,0,0,0,0,0,0,0,'Jadefire Trickster - In Combat - Cast Curse of Tongues'),
(7107,0,1,0,9,0,100,0,0,30,120000,125000,0,'',11,11980,0,0,0,0,0,2,0,0,0,0,0,0,0,'Jadefire Trickster - Within 0-30 Range - Cast Curse of Weakness'),
(7107,0,2,0,0,0,100,0,9000,14000,15000,18000,0,'',11,12888,0,0,0,0,0,5,0,0,0,0,0,0,0,'Jadefire Trickster - In Combat - Cast Cause Insanity'),
(7107,0,3,0,0,0,100,0,6000,9000,16000,19000,0,'',11,13578,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jadefire Trickster - In Combat - Cast Jadefire');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7108 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7108,0,0,0,9,0,100,0,0,5,7000,11000,0,'',11,15496,0,0,0,0,0,2,0,0,0,0,0,0,0,'Jadefire Betrayer - Within 0-5 Range - Cast Cleave'),
(7108,0,1,0,0,0,100,0,5000,8000,18000,22000,0,'',11,13443,0,0,0,0,0,2,0,0,0,0,0,0,0,'Jadefire Betrayer - In Combat - Cast Rend'),
(7108,0,2,0,0,0,100,0,6000,9000,16000,19000,0,'',11,13578,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jadefire Betrayer - In Combat - Cast Jadefire');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7111 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7111,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,20823,64,0,0,0,0,2,0,0,0,0,0,0,0,'Jadefire Hellcaller - In Combat CMC - Cast Fireball'),
(7111,0,1,0,0,0,100,0,9000,13000,18000,22000,0,'',11,11990,1,0,0,0,0,4,0,0,0,0,0,0,0,'Jadefire Hellcaller - In Combat - Cast Rain of Fire'),
(7111,0,2,0,0,0,100,0,6000,9000,16000,19000,0,'',11,13578,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jadefire Hellcaller - In Combat - Cast Jadefire');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7132 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7132,0,0,0,9,0,100,0,0,5,8000,16000,0,'',11,7947,0,0,0,0,0,2,0,0,0,0,0,0,0,'Toxic Horror - Within 0-5 Range - Cast Localized Toxin'),
(7132,0,1,0,0,0,100,0,6000,9000,12000,18000,0,'',11,13582,0,0,0,0,0,2,0,0,0,0,0,0,0,'Toxic Horror - In Combat - Cast Deadly Poison');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7167 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7167,0,1,0,8,0,100,512,9976,0,0,0,0,'',36,7168,0,0,0,0,0,1,0,0,0,0,0,0,0,'Polly - On Spell Hit Polly Eats the E.C.A.C - Change Entry to Polly JR '),
(7167,0,0,0,1,0,100,1,73000,73000,60000,60000,0,'',11,8822,0,0,0,0,0,1,0,0,0,0,0,0,0,'Polly - OOC - Cast Stealth');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7226 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7226,0,0,0,54,0,100,0,0,0,0,0,0,'',89,12,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sand Storm - just summoned - random movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7411 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7411,0,2,0,54,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spirit of Sathrah - Just Summoned - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7435 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7435,0,0,0,0,0,100,0,6000,9000,7000,10000,0,'',11,15580,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Wyrmkin - In Combat - Cast Strike'),
(7435,0,1,0,0,0,100,0,4000,6000,14000,18000,0,'',11,9080,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Wyrmkin - In Combat - Cast Hamstring');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7436 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7436,0,0,0,9,0,100,0,0,5,17000,21000,0,'',11,11977,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Scalebane - Within 0-5 Range - Cast Rend'),
(7436,0,1,0,9,0,100,0,0,5,9000,13000,0,'',11,6713,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Scalebane - Within 0-5 Range - Cast Disarm'),
(7436,0,2,0,13,0,100,1,0,0,0,0,0,'',11,15655,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Scalebane - Target Casting - Cast Shield Slam (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7437 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7437,0,0,0,0,0,100,0,0,0,3400,6200,0,'',11,15043,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Mageweaver - In Combat - Cast Frostbolt'),
(7437,0,1,0,1,0,100,0,1000,1000,1800000,1800000,0,'',11,12544,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Mageweaver - Out of Combat - Cast Frost Armor');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7445 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7445,0,0,0,9,0,100,0,0,5,12000,19000,0,'',11,15971,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elder Shardtooth - Within 0-5 Range - Cast Demoralizing Roar');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7447 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7447,0,0,0,0,0,100,0,4000,6000,8000,12000,0,'',11,16552,0,0,0,0,0,2,0,0,0,0,0,0,0,'Fledgling Chillwind - In Combat - Cast Venom Spit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7449 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7449,0,0,0,2,0,100,1,0,30,0,0,0,'',11,8599,0,0,0,0,0,1,0,0,0,0,0,0,0,'Chillwind Ravager - Between 0-30% Health - Cast Enrage (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7457 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7457,0,0,0,9,0,100,0,0,5,3000,6000,0,'',11,3604,32,0,0,0,0,2,0,0,0,0,0,0,0,'Rogue Ice Thistle - Within 0-5 Range - Cast Tendon Rip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7461 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7461,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,12739,64,0,0,0,0,2,0,0,0,0,0,0,0,'Hederine Initiate - In Combat - Cast Shadow Bolt');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7463 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7463,0,0,0,0,0,100,0,9000,12000,15000,18000,0,'',11,17547,0,0,0,0,0,2,0,0,0,0,0,0,0,'Hederine Slayer - In Combat - Cast Mortal Strike');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7564 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=7583 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7583,0,0,0,8,0,100,512,17166,0,0,0,0,'',80,758300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Sprinkle - On Spellhit \'Release Umi\'s Yeti\' - Run Script'),
(7583,0,1,0,40,0,100,512,7,7583,0,0,0,'',80,758301,2,0,0,0,0,1,0,0,0,0,0,0,0,'Sprinkle - On Waypoint 7 Reached - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7750 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=7767 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7767,0,0,0,9,0,100,0,0,10,8000,14000,0,'',11,2691,0,0,0,0,0,2,0,0,0,0,0,0,0,'Witherbark Felhunter - Within 0-10 Range - Cast Mana Burn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7847 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7847,0,0,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Caliph Scorpidsting - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7853 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=7856 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7856,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Southsea Freebooter - Between 0-15% Health - Flee For Assist (No Repeat)'),
(7856,0,0,0,0,0,100,512,0,0,2200,3800,0,'',11,6660,66,0,0,0,0,2,0,0,0,0,0,0,0,'Southsea Freebooter - In Combat CMC - Cast \'Shoot\' (Phase 1)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7879 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=7918 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7918,0,0,1,62,0,100,512,57005,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Stone Watcher of Norgannon - On Gossip Option 0 Selected - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7995 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7995,0,0,0,9,0,100,0,0,30,9000,12000,0,'',11,11639,0,0,0,0,0,2,0,0,0,0,0,0,0,'Vile Priestess Hexx - Within 0-30 Range - Cast Shadow Word: Pain'),
(7995,0,1,0,0,0,100,0,7000,12000,18000,25000,0,'',11,11641,1,0,0,0,0,2,0,0,0,0,0,0,0,'Vile Priestess Hexx - In Combat - Cast Hex'),
(7995,0,2,0,14,0,100,0,1200,40,12000,15000,0,'',11,11642,0,0,0,0,0,7,0,0,0,0,0,0,0,'Vile Priestess Hexx - Friendly At 1200 Health - Cast Heal'),
(7995,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vile Priestess Hexx - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=7996 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(7996,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,9613,64,0,0,0,0,2,0,0,0,0,0,0,0,'Qiaga the Keeper - In Combat CMC - Cast Shadow Bolt'),
(7996,0,1,0,0,0,100,0,4200,7700,7100,16200,0,'',11,11639,32,0,0,0,0,2,0,0,0,0,0,0,0,'Qiaga the Keeper - In Combat - Cast Shadow Word: Pain'),
(7996,0,2,0,14,0,100,0,1000,40,15000,19000,0,'',11,11640,1,0,0,0,0,7,0,0,0,0,0,0,0,'Qiaga the Keeper - Friendly At 40% Health - Cast Renew'),
(7996,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Qiaga the Keeperer - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8196 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8196,0,0,0,9,0,100,0,0,5,9000,14000,0,'',11,18144,0,0,0,0,0,2,0,0,0,0,0,0,0,'Occulus - Within 0-5 Range - Cast Swoop'),
(8196,0,1,0,0,0,100,0,12000,16000,14000,18000,0,'',11,20717,0,0,0,0,0,2,0,0,0,0,0,0,0,'Occulus - In Combat - Cast Sand Breath'),
(8196,0,2,0,0,0,100,0,9000,14000,11000,15000,0,'',11,10833,0,0,0,0,0,5,0,0,0,0,0,0,0,'Occulus - In Combat - Cast Arcane Blast');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8197 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8197,0,0,0,9,0,100,0,0,5,9000,16000,0,'',11,18144,0,0,0,0,0,2,0,0,0,0,0,0,0,'Chronalis - Within 0-5 Range - Cast Swoop'),
(8197,0,1,0,0,0,100,0,12000,16000,14000,18000,0,'',11,20717,0,0,0,0,0,2,0,0,0,0,0,0,0,'Chronalis - In Combat - Cast Sand Breath');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8198 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8198,0,0,0,0,0,100,0,8000,16000,12000,18000,0,'',11,21073,0,0,0,0,0,2,0,0,0,0,0,0,0,'Tick - In Combat - Cast Arcane Explosion'),
(8198,0,1,0,0,0,100,0,12000,16000,14000,18000,0,'',11,20717,0,0,0,0,0,2,0,0,0,0,0,0,0,'Tick - In Combat - Cast Sand Breath');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8208 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8208,0,0,0,0,0,100,0,8000,12000,15000,20000,0,'',11,3391,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murderous Blisterpaw - In Combat - Cast Thrash'),
(8208,0,1,0,0,0,100,0,12000,18000,15000,22000,0,'',11,13445,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murderous Blisterpaw - In Combat - Cast Rend');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8218 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8218,0,0,0,25,0,100,0,0,0,0,0,0,'',11,22766,0,0,0,0,0,1,0,0,0,0,0,0,0,'Witherheart the Stalker - On Reset - Cast Sneak'),
(8218,0,1,0,67,0,100,0,5000,9000,0,0,0,'',11,7159,0,0,0,0,0,2,0,0,0,0,0,0,0,'Witherheart the Stalker - On Behind Target - Cast Backstab');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8506 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8506,0,0,0,54,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Eranikus the Chained - Just summoned - Talk');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8518 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8518,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,10277,64,0,0,0,0,2,0,0,0,0,0,0,0,'Rynthariel the Keymaster - In Combat CMC - Cast Throw'),
(8518,0,1,0,9,0,100,0,0,30,10000,16000,0,'',11,7992,32,0,0,0,0,2,0,0,0,0,0,0,0,'Rynthariel the Keymaster - Within 0-30 Range - Cast Slowing Poison'),
(8518,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rynthariel the Keymaster - Between 0-15% Health - Flee for Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8580 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8580,0,0,0,11,0,100,3,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Atal\'alarion - On Respawn - Say Line 0 (No Repeat)'),
(8580,0,1,2,4,0,100,3,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Atal\'alarion - On Aggro - Say Line 1 (No Repeat) (Normal Dungeon)'),
(8580,0,2,0,61,0,100,512,0,0,0,0,0,'',34,1,1,0,0,0,0,1,0,0,0,0,0,0,0,'Atal\'alarion - On Aggro - Set Instance Data 1 to 1 (No Repeat) (Normal Dungeon)'),
(8580,0,3,0,0,0,100,2,10700,14900,21600,41600,0,'',11,12887,0,0,0,0,0,2,0,0,0,0,0,0,0,'Atal\'alarion - In Combat - Cast \'Sweeping Slam\' (No Repeat) (Normal Dungeon)'),
(8580,0,4,0,0,0,100,2,9700,18900,20500,32200,0,'',11,6524,1,0,0,0,0,1,0,0,0,0,0,0,0,'Atal\'alarion - In Combat - Cast \'Ground Tremor\' (No Repeat) (Normal Dungeon)'),
(8580,0,5,0,6,0,100,515,0,0,0,0,0,'',34,1,3,0,0,0,0,1,0,0,0,0,0,0,0,'Atal\'alarion - On Just Died - Set Instance Data 1 to 3 (No Repeat) (Normal Dungeon)'),
(8580,0,6,0,7,0,100,515,0,0,0,0,0,'',34,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Atal\'alarion - On Evade - Set Instance Data 1 to 0 (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8606 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8606,0,0,0,0,0,100,0,7000,12000,11000,18000,0,'',11,11442,32,0,0,0,0,2,0,0,0,0,0,0,0,'Living Decay - In Combat - Cast Withered Touch');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8612 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8612,0,2,0,61,0,100,512,0,0,0,0,0,'',41,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Screecher Spirit - On Gossip Hello - Despawn In 3000 ms'),
(8612,0,1,2,61,0,100,512,0,0,0,0,0,'',18,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Screecher Spirit - On Gossip Hello - Set Flag Not Selectable'),
(8612,0,0,1,64,0,100,512,0,0,0,0,0,'',33,8612,0,0,0,0,0,7,0,0,0,0,0,0,0,'Screecher Spirit - On Gossip Hello - Quest Credit \'Screecher Spirits\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8636 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8636,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,9613,64,0,0,0,0,2,0,0,0,0,0,0,0,'Morta\'gya the Keeper - In Combat CMC - Cast Shadow Bolt'),
(8636,0,1,0,0,0,100,0,4200,7700,7100,16200,0,'',11,11639,32,0,0,0,0,2,0,0,0,0,0,0,0,'Morta\'gya the Keeper - In Combat - Cast Shadow Word: Pain'),
(8636,0,2,0,14,0,100,0,1000,40,15000,19000,0,'',11,11640,1,0,0,0,0,7,0,0,0,0,0,0,0,'Morta\'gya the Keeper - Friendly At 40% Health - Cast Renew'),
(8636,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Morta\'gya the Keeper - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8776 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8776,0,0,0,0,0,100,0,3000,5000,3000,5000,0,'',11,9591,0,0,0,0,0,2,0,0,0,0,0,0,0,'Emerald Dragon Whelp - IC - Cast Acid Spit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8879 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8879,0,1,0,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Royal Historian Archesonus - On Gossip Option 0 Selected - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8957 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8957,0,0,1,2,0,100,1,0,30,0,0,0,'',11,8599,0,0,0,0,0,1,0,0,0,0,0,0,0,'Angerclaw Grizzly - Between 0-30% Health - Cast \'Enrage\' (No Repeat)'),
(8957,0,1,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Angerclaw Grizzly - Between 0-30% Health - Say Line 0 (No Repeat)'),
(8957,0,2,0,0,0,100,0,6000,8000,12000,16000,0,'',11,8716,0,0,0,0,0,2,0,0,0,0,0,0,0,'Angerclaw Grizzly - In Combat - Cast Low Swipe');
DELETE FROM `smart_scripts` WHERE `entryorguid`=8961 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(8961,0,0,0,0,0,100,0,8000,12000,15000,20000,0,'',11,3391,0,0,0,0,0,2,0,0,0,0,0,0,0,'Felpaw Ravager - In Combat - Cast Thrash'),
(8961,0,1,0,9,0,100,0,0,5,8000,14000,0,'',11,3427,32,0,0,0,0,2,0,0,0,0,0,0,0,'Felpaw Ravager - Within 0-5 Range - Cast Infected Wound');
DELETE FROM `smart_scripts` WHERE `entryorguid`=9021 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9021,0,0,0,10,0,100,0,0,20,0,0,0,'',1,0,3000,0,0,0,0,7,0,0,0,0,0,0,0,'Kharan Mighthammer - Within 0-20 Range Out of Combat LoS - Say Line 0'),
(9021,0,1,2,62,0,100,512,1823,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kharan Mighthammer - on Gossip option 0 selected - Close Gossip'),
(9021,0,3,4,62,0,100,512,1839,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kharan Mighthammer - on Gossip option 0 selected - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=9027 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9027,0,0,0,54,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,21,100,0,0,0,0,0,0,'@DredgeWorm - Just summoned - Start Attack'),
(9027,0,1,0,0,0,100,0,2000,4000,6000,8000,0,'',11,13736,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gorosh the Dervish - In Combat - Cast Whirlwind'),
(9027,0,2,0,0,0,100,0,4000,6000,5000,6000,0,'',11,15708,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gorosh the Dervish - In Combat - Cast Mortal Strike'),
(9027,0,3,0,0,0,100,1,10000,15000,10000,15000,0,'',11,21049,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gorosh the Dervish - In Combat - Cast Bloodlust');
DELETE FROM `smart_scripts` WHERE `entryorguid`=9028 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9028,0,0,0,54,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,21,100,0,0,0,0,0,0,'@DredgeWorm - Just summoned - Start Attack'),
(9028,0,1,0,0,0,100,0,2000,3000,4000,5000,0,'',11,40504,0,0,0,0,0,2,0,0,0,0,0,0,0,'Grizzle the Dervish - In Combat - Cast Cleave'),
(9028,0,2,0,0,0,100,0,4000,5000,8000,9000,0,'',11,6524,0,0,0,0,0,2,0,0,0,0,0,0,0,'Grizzle the Dervish - In Combat - Cast Ground Tremor'),
(9028,0,3,0,0,0,100,1,10000,15000,10000,15000,0,'',11,8269,0,0,0,0,0,1,0,0,0,0,0,0,0,'Grizzle the Dervish - In Combat - Cast Frenzy'),
(9028,0,4,0,0,0,100,0,6000,7000,6000,9000,0,'',11,24458,0,0,0,0,0,5,0,0,0,0,0,0,0,'Grizzle the Dervish - In Combat - Cast Shadow Shock');
DELETE FROM `smart_scripts` WHERE `entryorguid`=9031 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9031,0,0,0,54,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,21,100,0,0,0,0,0,0,'@DredgeWorm - Just summoned - Start Attack'),
(9031,0,1,0,0,0,100,0,5000,7000,10000,11000,0,'',11,8994,0,0,0,0,0,5,0,0,0,0,0,0,0,'Anubshiah - In Combat - Cast Banish'),
(9031,0,2,0,0,0,100,0,2000,3000,8000,9000,0,'',11,15470,0,0,0,0,0,5,0,0,0,0,0,0,0,'Anubshiah - In Combat - Cast Curse of Tongues'),
(9031,0,3,0,0,0,100,0,4000,5000,13000,15000,0,'',11,12493,0,0,0,0,0,5,0,0,0,0,0,0,0,'Anubshiah - In Combat - Cast Curse of Weakness'),
(9031,0,4,0,0,0,100,0,1000,1000,300000,300000,0,'',11,13787,0,0,0,0,0,1,0,0,0,0,0,0,0,'Anubshiah - In Combat - Cast Demon Armor'),
(9031,0,5,0,0,0,100,0,7000,8000,10000,13000,0,'',11,15471,0,0,0,0,0,5,0,0,0,0,0,0,0,'Anubshiah - In Combat - Cast Enveloping Web'),
(9031,0,6,0,0,0,100,0,3000,4000,4000,5000,0,'',11,15472,0,0,0,0,0,5,0,0,0,0,0,0,0,'Anubshiah - In Combat - Cast Shadow Bolt');
DELETE FROM `smart_scripts` WHERE `entryorguid`=9082 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9082,0,0,0,9,0,100,0,9,10,180000,180000,0,'',1,0,0,0,0,0,0,11,9079,10,0,0,0,0,0,'Thal\'trak Proudtusk - Within 9-10 Range - Say Line 0 (Phase 1) (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=9116 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=9165 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9165,0,0,0,0,0,100,0,8000,8000,15000,15000,0,'',11,5708,0,0,0,0,0,2,0,0,0,0,0,0,0,'Fledgling Pterrordax - In Combat - Cast \'Swoop\' (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=9464 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9464,0,0,0,9,0,100,0,0,5,5000,8000,0,'',11,15793,0,0,0,0,0,2,0,0,0,0,0,0,0,'Overlord Ror - Within 0-5 Range - Cast Maul'),
(9464,0,1,0,0,0,100,0,8000,12000,17000,21000,0,'',11,14100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Overlord Ror - In Combat - Cast Terrifying Roar'),
(9464,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Overlord Ror - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=9518 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9518,0,0,0,9,0,100,0,0,5,5000,9000,0,'',11,15968,0,0,0,0,0,2,0,0,0,0,0,0,0,'Rakaiah - Within 0-5 Range - Cast Lash of Pain'),
(9518,0,1,0,0,0,100,0,5000,8000,14000,19000,0,'',11,17227,32,0,0,0,0,2,0,0,0,0,0,0,0,'Rakaiah - In Combat - Cast Curse of Weakness');
DELETE FROM `smart_scripts` WHERE `entryorguid`=9878 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(9878,0,0,0,9,0,100,0,0,30,25000,28000,0,'',11,15661,0,0,0,0,0,2,0,0,0,0,0,0,0,'Entropic Beast - Within 0-30 Range - Cast Immolate');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10040 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10040,0,0,0,0,0,100,0,8000,8000,8000,12000,0,'',11,14120,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gorishi Hive Guard - In Combat - Cast \'Tunneler Acid\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10157 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10157,0,0,0,0,0,100,0,1000,2000,2000,2000,0,'',11,9739,64,0,0,0,0,2,0,0,0,0,0,0,0,'Moonkin Oracle - In Combat - Cast Wrath'),
(10157,0,1,0,0,0,100,0,7000,11000,12000,15000,0,'',11,15798,1,0,0,0,0,2,0,0,0,0,0,0,0,'Moonkin Oracle - In Combat - Cast Moonfire'),
(10157,0,2,0,14,0,100,0,200,40,25000,30000,0,'',11,16561,1,0,0,0,0,7,0,0,0,0,0,0,0,'Moonkin Oracle - Friendly At 200 Health - Cast Regrowth');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10158 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10158,0,0,0,4,0,100,0,0,0,0,0,0,'',75,12787,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moonkin Cast Thrash on reset');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10160 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10160,0,0,0,2,0,100,1,0,30,0,0,0,'',11,8599,1,0,0,0,0,1,0,0,0,0,0,0,0,'Raging Moonkin - Between 0-30% Health - Cast Enrage (No Repeat)'),
(10160,0,1,0,9,0,100,0,0,5,10000,15000,0,'',11,13443,0,0,0,0,0,2,0,0,0,0,0,0,0,'Raging Moonkin - Within 0-5 Range - Cast Rend');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10201 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10201,0,0,0,0,0,100,0,5000,7000,18000,24000,0,'',11,17146,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lady Hederine - In Combat - Cast Shadow Word: Pain');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10216 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10216,0,2,0,62,0,100,0,2562,1,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Gubber Blump - On Gossip Option 1 Selected - Say Line 0'),
(10216,0,3,0,62,0,100,0,2562,2,0,0,0,'',1,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Gubber Blump - On Gossip Option 2 Selected - Say Line 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10373 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10373,0,0,0,0,0,100,0,3000,5000,20000,23000,0,'',11,11639,0,0,0,0,0,2,0,0,0,0,0,0,0,'Xabraxxis - In Combat - Cast \'Shadow Word: Pain\''),
(10373,0,1,0,0,0,100,0,8000,12000,15000,20000,0,'',11,11980,33,0,0,0,0,2,0,0,0,0,0,0,0,'Xabraxxis - In Combat - Cast \'Curse of Weakness\''),
(10373,0,2,3,2,0,100,0,0,30,120000,120000,0,'',11,8599,1,0,0,0,0,1,0,0,0,0,0,0,0,'Xabraxxis - Between 0-30% Health - Cast \'Enrage\''),
(10373,0,3,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Xabraxxis - Between 0-30% Health - Say Line 0'),
(10373,0,4,0,6,0,100,513,0,0,0,0,0,'',11,19127,3,0,0,0,0,1,0,0,0,0,0,0,0,'Xabraxxis - On Just Died - Cast \'Xabraxxis Demon Bag\''),
(10373,0,5,0,54,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Xabraxxis - Just Summoned - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10580 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10580,0,0,0,11,0,100,1,0,0,0,0,0,'',11,8713,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fetid Zombie - On Respawn - Cast Overwhelming Musk (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10608 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10608,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,15498,64,0,0,0,0,2,0,0,0,0,0,0,0,'Scarlet Priest - In Combat - Cast Holy Smite'),
(10608,0,1,0,16,0,100,0,13864,30,3000,6000,0,'',11,13864,0,0,0,0,0,7,0,0,0,0,0,0,0,'Scarlet Priest - On Friendly Unit Missing Buff Power Word: Fortitude - Cast Power Word: Fortitude'),
(10608,0,2,0,14,0,100,0,2000,40,12000,15000,0,'',11,12039,1,0,0,0,0,7,0,0,0,0,0,0,0,'Scarlet Priest - Friendly At 2000 Health - Cast Heal'),
(10608,0,3,0,14,0,100,0,1200,40,16000,19000,0,'',11,8362,1,0,0,0,0,7,0,0,0,0,0,0,0,'Scarlet Priest - Friendly At 1200 Health - Cast Renew'),
(10608,0,4,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Priest - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10659 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10659,0,0,0,0,0,100,0,4000,6000,12000,16000,0,'',11,15089,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Whelp - In Combat - Cast Frost Shock'),
(10659,0,1,0,0,0,100,0,7000,10000,18000,22000,0,'',11,13443,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Whelp - In Combat - Cast Rend');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10660 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10660,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,9672,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Broodling - In Combat - Cast Frostbolt'),
(10660,0,1,0,9,0,100,0,0,10,10000,15000,0,'',11,17008,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Broodling - Within 0-10 Range - Cast Drain Mana'),
(10660,0,2,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Broodling - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10661 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10661,0,0,0,0,0,100,0,6000,8000,14000,20000,0,'',11,16340,0,0,0,0,0,2,0,0,0,0,0,0,0,'Spell Eater - In Combat - Cast Frost Breath');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10662 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10662,0,2,0,0,0,100,0,8000,10000,18000,21000,0,'',11,17012,0,0,0,0,0,2,0,0,0,0,0,0,0,'Spellmaw - In Combat - Cast Devour Magic'),
(10662,0,1,0,0,0,100,0,6000,8000,20000,24000,0,'',11,16099,0,0,0,0,0,2,0,0,0,0,0,0,0,'Spellmaw - In Combat - Cast Frost Breath'),
(10662,0,0,0,25,0,100,0,0,0,0,0,0,'',11,34304,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spellmaw - On Reset - Cast Damage Immunity: Arcane');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10663 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10663,0,1,0,0,0,100,0,6000,8000,16000,20000,0,'',11,16099,0,0,0,0,0,2,0,0,0,0,0,0,0,'Manaclaw - In Combat - Cast Frost Breath'),
(10663,0,0,0,25,0,100,0,0,0,0,0,0,'',11,34304,0,0,0,0,0,1,0,0,0,0,0,0,0,'Manaclaw - On Reset - Cast Damage Immunity: Arcane');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10664 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10664,0,2,0,0,0,100,0,3000,6000,15000,20000,0,'',11,12738,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scryer - In Combat - Cast Amplify Damage'),
(10664,0,1,0,0,0,100,0,6000,8000,20000,24000,0,'',11,16099,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scryer - In Combat - Cast Frost Breath'),
(10664,0,0,0,25,0,100,0,0,0,0,0,0,'',11,34304,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scryer - On Reset - Cast Damage Immunity: Arcane');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10801 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10801,0,0,0,4,0,100,0,0,0,0,0,0,'',11,15716,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jabbering Ghoul - On Aggro - Cast Enrage'),
(10801,0,1,0,0,0,100,0,4000,7000,9000,13000,0,'',11,12097,1,0,0,0,0,2,0,0,0,0,0,0,0,'Jabbering Ghoul - In Combat - Cast Pierce Armor'),
(10801,0,2,0,11,0,100,1,0,0,0,0,0,'',11,26047,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jabbering Ghoul - On Respawn - Cast Birth');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10802 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10802,0,0,0,9,0,100,0,0,30,21000,25000,0,'',11,11639,0,0,0,0,0,2,0,0,0,0,0,0,0,'Hitah\'ya the Keeper - Within 0-30 Range - Cast Shadow Word: Pain'),
(10802,0,1,0,0,0,100,0,0,0,3400,4800,0,'',11,9613,0,0,0,0,0,2,0,0,0,0,0,0,0,'Hitah\'ya the Keeper - In Combat - Cast Shadow Bolt'),
(10802,0,2,0,14,0,100,0,1400,40,12000,18000,0,'',11,11640,0,0,0,0,0,7,0,0,0,0,0,0,0,'Hitah\'ya the Keeper - Friendly At 1400 Health - Cast Renew'),
(10802,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hitah\'ya the Keeper - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10816 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10816,0,0,0,0,0,75,0,1000,3000,3000,6000,0,'',11,17014,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wandering Skeleton - In Combat - Cast Bone Shards');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10836 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10836,0,0,0,1,0,100,1,0,0,0,0,0,'',11,26047,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farmer Dalson - Out of Combat - Cast Birth (No Repeat)'),
(10836,0,1,0,4,0,100,0,0,0,0,0,0,'',11,15716,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farmer Dalson - On Aggro - Cast Enrage'),
(10836,0,2,0,0,0,100,0,8000,12000,15000,20000,0,'',11,3391,0,0,0,0,0,2,0,0,0,0,0,0,0,'Farmer Dalson - In Combat - Cast Thrash'),
(10836,0,3,0,9,0,100,0,0,5,7000,12000,0,'',11,16128,33,0,0,0,0,2,0,0,0,0,0,0,0,'Farmer Dalson - In Combat - Cast Infected Bite');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10943 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10943,0,0,0,1,0,100,1,0,0,0,0,0,'',11,26047,0,0,0,0,0,1,0,0,0,0,0,0,0,'Decrepit Guardian - Out of Combat - Cast Birth (No Repeat)'),
(10943,0,1,0,9,0,100,0,0,30,16000,24000,0,'',11,16333,0,0,0,0,0,2,0,0,0,0,0,0,0,'Decrepit Guardian - Within 0-30 Range - Cast Debilitating Touch');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10979 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10979,0,1,0,0,0,100,0,5000,10000,22000,25000,0,'',11,59274,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Hound - IC - Furious Howl');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11075 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11075,0,0,0,9,0,100,0,0,5,7000,12000,0,'',11,3427,32,0,0,0,0,2,0,0,0,0,0,0,0,'Cauldron Lord Bilemaw - Within 0-5 Range - Cast Infected Wound'),
(11075,0,1,0,9,0,100,0,0,5,18000,22000,0,'',11,13445,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cauldron Lord Bilemaw - Within 0-5 Range - Cast Rend'),
(11075,0,2,0,0,0,100,0,8000,12000,15000,20000,0,'',11,3391,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cauldron Lord Bilemaw - In Combat - Cast Thrash'),
(11075,0,3,0,4,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Cauldron Lord Bilemaw - On Aggro - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11076 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11076,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,12471,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cauldron Lord Razarch - In Combat - Cast Shadow Bolt'),
(11076,0,1,0,0,0,100,0,11000,15000,20000,25000,0,'',11,17204,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cauldron Lord Razarch - In Combat - Cast Summon Skeleton'),
(11076,0,2,0,2,0,100,0,0,50,14000,18000,0,'',11,17173,1,0,0,0,0,2,0,0,0,0,0,0,0,'Cauldron Lord Razarch - Between 0-50% Health - Cast Drain Life'),
(11076,0,3,0,4,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Cauldron Lord Razarch - On Aggro - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11077 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11077,0,0,0,0,0,100,0,0,0,3400,4800,0,'',11,12471,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cauldron Lord Malvinious - In Combat - Cast Shadow Bolt'),
(11077,0,1,0,0,0,100,0,11000,15000,20000,25000,0,'',11,17204,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cauldron Lord Malvinious - In Combat - Cast Summon Skeleton'),
(11077,0,2,0,2,0,100,0,0,50,14000,18000,0,'',11,17173,1,0,0,0,0,2,0,0,0,0,0,0,0,'Cauldron Lord Malvinious - Between 0-50% Health - Cast Drain Life'),
(11077,0,3,0,4,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Cauldron Lord Malvinious - On Aggro - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11136 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11136,0,0,0,11,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Freed Soul - On Respawn - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11216 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11216,0,0,1,62,0,100,0,3310,1,0,0,0,'',85,17672,2,0,0,0,0,7,0,0,0,0,0,0,0,'Eva Sarkhoff - On Gossip Option 1 Selected - Cast Summon Spectral Essence'),
(11216,0,1,0,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Eva Sarkhoff - Link - Close Gossip'),
(11216,0,3,4,62,0,100,512,3301,0,0,0,0,'',7,5382,0,0,0,0,0,7,0,0,0,0,0,0,0,'Eva Sarkhoff - On Gossip Option 0 Selected - Add Quest Doctor Theolen Krastinov, the Butcher'),
(11216,0,4,0,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Eva Sarkhoff - Link - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11256 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11256,0,0,0,1,0,100,1,1000,1000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Manifestation of Water - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11282 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11282,0,0,0,25,0,100,0,0,0,0,0,0,'',53,1,11282,1,0,0,0,1,0,0,0,0,0,0,0,'Melia - On Reset - Start Waypoint'),
(11282,0,1,0,40,0,100,0,5,11282,0,0,0,'',80,1128200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Melia - On Waypoint 5 Reached - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11283 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11283,0,0,0,25,0,100,0,0,0,0,0,0,'',53,1,11283,1,0,0,0,1,0,0,0,0,0,0,0,'Sammy - On Reset - Start Waypoint'),
(11283,0,1,0,40,0,100,0,5,11283,0,0,0,'',54,30000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sammy - On Waypoint 5 Reached - Pause Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11439 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11439,0,0,0,0,0,100,2,2000,8000,5000,8000,0,'',11,15284,0,0,0,0,0,2,0,0,0,0,0,0,0,'Illusion of Jandice Barov - In Combat - Cast \'Cleave\' (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11600 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11600,0,3,0,2,0,100,3,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Shaman - 0-15% Health - Flee For Assist (No Repeat) (Normal Dungeon)'),
(11600,0,2,0,2,0,100,2,0,50,15000,20000,0,'',11,12492,1,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Shaman - 0-50% Health - Cast \'Healing Wave\' (Normal Dungeon)'),
(11600,0,1,0,0,0,100,2,7000,9000,55000,65000,0,'',11,15786,1,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Shaman - Combat - Cast \'Earthbind Totem\' (Normal Dungeon)'),
(11600,0,0,0,0,0,100,2,0,0,3400,4800,0,'',11,15801,64,0,0,0,0,2,0,0,0,0,0,0,0,'Irondeep Shaman - Combat CMC - Cast \'Lightning Bolt\' (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11604 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11604,0,2,0,2,0,100,3,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Whitewhisker Geomancer - 0-15% Health - Flee For Assist (No Repeat) (Normal Dungeon)'),
(11604,0,1,0,0,0,100,2,500,1000,600000,600000,0,'',11,18968,1,0,0,0,0,1,0,0,0,0,0,0,0,'Whitewhisker Geomancer - Combat - Cast \'Fire Shield\' (Normal Dungeon)'),
(11604,0,0,0,0,0,100,2,0,0,3400,4800,0,'',11,15228,64,0,0,0,0,2,0,0,0,0,0,0,0,'Whitewhisker Geomancer - Combat CMC - Cast \'Fireball\' (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11611 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11611,0,0,0,11,0,100,0,0,0,0,0,0,'',11,13008,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cavalier Durgen - On Respawn - Cast Retribution Aura'),
(11611,0,1,0,0,0,100,0,6000,8000,9000,14000,0,'',11,13953,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cavalier Durgen - In Combat - Cast Holy Strike'),
(11611,0,2,0,0,0,100,0,9000,14000,15000,18000,0,'',11,13005,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cavalier Durgen - In Combat - Cast Hammer of Justice'),
(11611,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cavalier Durgen - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11613 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11613,0,0,0,1,0,100,1,1000,1000,0,0,0,'',11,18262,0,0,0,0,0,1,0,0,0,0,0,0,0,'Huntsman Radley - On Respawn - Cast Call Bloodshot'),
(11613,0,1,0,9,0,100,0,5,30,9000,12000,0,'',11,14443,0,0,0,0,0,5,0,0,0,0,0,0,0,'Huntsman Radley - Within 5-30 Range - Cast Multi-Shot'),
(11613,0,2,0,9,0,100,0,0,5,5000,8000,0,'',11,11976,1,0,0,0,0,2,0,0,0,0,0,0,0,'Huntsman Radley - Within 0-5 Range - Cast Strike'),
(11613,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Huntsman Radley - Between 0-15% Health - Flee For Assist (No Repeat)'),
(11613,0,4,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Huntsman Radley - In Combat CMC - Cast Shoot');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11614 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11614,0,0,0,9,0,100,0,0,5,15000,18000,0,'',11,13692,1,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodshot - Within 0-5 Range - Cast Dire Growl');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11657 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11657,0,2,0,0,0,100,2,11000,14000,9000,15000,0,'',11,17228,0,0,0,0,0,2,0,0,0,0,0,0,0,'Morloch - Combat - Cast \'Shadow Bolt Volley\' (Normal Dungeon)'),
(11657,0,1,0,0,0,100,2,6000,9000,120000,130000,0,'',11,12741,1,0,0,0,0,2,0,0,0,0,0,0,0,'Morloch - Combat - Cast \'Curse of Weakness\' (Normal Dungeon)'),
(11657,0,0,0,0,0,100,2,0,0,3400,4800,0,'',11,15537,64,0,0,0,0,2,0,0,0,0,0,0,0,'Morloch - Combat CMC - Cast \'Shadow Bolt\' (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11675 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11675,0,1,0,0,0,100,2,5000,8000,12000,16000,0,'',11,9532,1,0,0,0,0,6,0,0,0,0,0,0,0,'Snowblind Windcaller - Combat - Cast \'Lightning Bolt\' (Normal Dungeon)'),
(11675,0,0,0,0,0,100,2,0,0,3400,4800,0,'',11,9532,64,0,0,0,0,2,0,0,0,0,0,0,0,'Snowblind Windcaller - Combat CMC - Cast \'Lightning Bolt\' (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11677 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11677,0,0,0,4,0,100,3,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Taskmaster Snivvle - On Aggro - Say Line 0 (Phase 1) (No Repeat) (Normal Dungeon)'),
(11677,0,1,0,0,0,100,2,3000,6000,6000,9000,0,'',11,14516,0,0,0,0,0,2,0,0,0,0,0,0,0,'Taskmaster Snivvle - In Combat - Cast \'Strike\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(11677,0,2,0,0,0,100,2,6000,8000,7000,11000,0,'',11,12787,1,0,0,0,0,1,0,0,0,0,0,0,0,'Taskmaster Snivvle - In Combat - Cast \'Thrash\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(11677,0,3,0,2,0,100,2,0,30,30000,35000,0,'',11,16170,1,0,0,0,0,1,0,0,0,0,0,0,0,'Taskmaster Snivvle - Between 0-30% Health - Cast \'Bloodlust\' (Phase 1) (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11680 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11680,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Scout - 0-15% Health - Flee For Assist (No Repeat)'),
(11680,0,2,0,9,0,100,0,5,30,12000,15000,0,'',11,18545,0,0,0,0,0,2,0,0,0,0,0,0,0,'Horde Scout - Within 5-30 Range - Cast \'Scorpid Sting\''),
(11680,0,1,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Horde Scout - Combat CMC - Cast \'Shoot\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11787 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11787,0,0,0,9,0,100,0,0,5,7000,12000,0,'',11,14120,0,0,0,0,0,2,0,0,0,0,0,0,0,'Rock Borer - Within 0-5 Range - Cast Tunneler Acid');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11838 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11838,0,2,0,2,0,100,2,0,50,12000,16000,0,'',11,11986,1,0,0,0,0,1,0,0,0,0,0,0,0,'Wildpaw Mystic - 0-50% Health - Cast \'Healing Wave\' (Normal Dungeon)'),
(11838,0,1,0,0,0,100,2,6000,9000,16000,19000,0,'',11,12058,1,0,0,0,0,2,0,0,0,0,0,0,0,'Wildpaw Mystic - Combat - Cast \'Chain Lightning\' (Normal Dungeon)'),
(11838,0,0,0,0,0,100,2,0,0,3400,4800,0,'',11,37361,64,0,0,0,0,2,0,0,0,0,0,0,0,'Wildpaw Mystic - Combat CMC - Cast \'Arcane Bolt\' (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11840 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11840,0,0,0,0,0,100,2,6000,9000,9000,13000,0,'',11,18072,0,0,0,0,0,2,0,0,0,0,0,0,0,'Wildpaw Alpha - In Combat - Cast \'Uppercut\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(11840,0,1,2,2,0,100,3,0,30,120000,120000,0,'',11,8599,1,0,0,0,0,1,0,0,0,0,0,0,0,'Wildpaw Alpha - Between 0-30% Health - Cast \'Enrage\' (No Repeat) (Normal Dungeon)'),
(11840,0,2,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wildpaw Alpha - Between 0-30% Health - Say Line 0 (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11875 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11875,0,0,0,1,0,100,513,100,100,0,0,0,'',75,42716,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mortar Team Target Dummy - Out of Combat - Add Aura \'Self Root Forever (No Visual)\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11876 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11876,0,0,0,54,0,100,513,0,0,0,0,0,'',49,0,0,0,0,0,0,21,100,0,0,0,0,0,0,'Demon Spirit - On Just Summoned - Start Attacking (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12046 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12046,0,0,0,0,0,100,0,7000,12000,6000,9000,0,'',11,15496,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gor\'marok the Ravager - In Combat - Cast \'Cleave\''),
(12046,0,1,0,0,0,100,0,5000,10000,9000,13000,0,'',11,16856,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gor\'marok the Ravager - In Combat - Cast \'Mortal Strike\''),
(12046,0,2,3,2,0,100,1,0,50,0,0,0,'',11,8599,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gor\'marok the Ravager - Between 0-50% Health - Cast \'Enrage\' (No Repeat)'),
(12046,0,3,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gor\'marok the Ravager - Between 0-50% Health - Say Line 0 (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12138 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12138,0,0,0,0,0,100,0,2000,2000,2500,4500,0,'',11,12787,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lunaclaw - In Combat - Cast \'Thrash\' (No Repeat) (Normal Dungeon)'),
(12138,0,1,0,6,0,100,513,0,0,0,0,0,'',11,18986,7,0,0,0,0,1,0,0,0,0,0,0,0,'Lunaclaw - On Just Died - Cast \'Lunaclaw Spirit\' (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12244 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12244,0,0,1,8,0,100,512,19250,0,120000,120000,0,'',33,12247,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Kill Credit'),
(12244,0,1,0,61,0,100,512,0,0,0,0,0,'',70,120,0,0,0,0,0,20,177668,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Despawn Mark of Detonation');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12249 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12249,0,0,1,8,0,100,512,19250,0,120000,120000,0,'',33,12247,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Kill Credit'),
(12249,0,1,0,61,0,100,512,0,0,0,0,0,'',70,120,0,0,0,0,0,20,177668,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Despawn Mark of Detonation');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12251 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12251,0,0,1,8,0,100,512,19250,0,120000,120000,0,'',33,12247,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Kill Credit'),
(12251,0,1,0,61,0,100,512,0,0,0,0,0,'',70,120,0,0,0,0,0,20,177668,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Despawn Mark of Detonation');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12252 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12252,0,0,1,8,0,100,512,19250,0,120000,120000,0,'',33,12247,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Kill Credit'),
(12252,0,1,0,61,0,100,512,0,0,0,0,0,'',70,120,0,0,0,0,0,20,177668,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Despawn Mark of Detonation');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12253 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12253,0,0,1,8,0,100,512,19250,0,120000,120000,0,'',33,12247,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Kill Credit'),
(12253,0,1,0,61,0,100,512,0,0,0,0,0,'',70,120,0,0,0,0,0,20,177668,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Despawn Mark of Detonation');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12254 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12254,0,0,1,8,0,100,512,19250,0,120000,120000,0,'',33,12247,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Kill Credit'),
(12254,0,1,0,61,0,100,512,0,0,0,0,0,'',70,120,0,0,0,0,0,20,177668,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Despawn Mark of Detonation');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12255 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12255,0,0,1,8,0,100,512,19250,0,120000,120000,0,'',33,12247,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Kill Credit'),
(12255,0,1,0,61,0,100,512,0,0,0,0,0,'',70,120,0,0,0,0,0,20,177668,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Despawn Mark of Detonation');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12256 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12256,0,0,1,8,0,100,512,19250,0,120000,120000,0,'',33,12247,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Kill Credit'),
(12256,0,1,0,61,0,100,512,0,0,0,0,0,'',70,120,0,0,0,0,0,20,177668,0,0,0,0,0,0,'Mark of Detonation - On Spellhit - Despawn Mark of Detonation');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12320 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=12369 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12369,0,1,0,13,0,100,0,10000,15000,0,0,0,'',11,12555,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lord Kragaru - Target Casting - Cast \'Pummel\''),
(12369,0,0,0,9,0,100,0,0,5,3000,4000,0,'',11,15496,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lord Kragaru - Within 0-5 Range - Cast \'Cleave\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12497 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12497,0,0,0,0,0,100,0,3000,8000,20000,25000,0,'',11,18435,64,0,0,0,0,2,0,0,0,0,0,0,0,'Dreamroarer - In Combat - Cast \'Flame Breath\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12579 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12579,0,0,0,0,0,85,0,5000,5000,23000,23000,0,'',11,13443,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodfury Ripper - In Combat - Cast \'Rend\''),
(12579,0,1,2,2,0,100,1,0,40,0,0,0,'',11,8599,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodfury Ripper - Between 0-40% Health - Cast \'Enrage\' (No Repeat)'),
(12579,0,2,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodfury Ripper - Between 0-40% Health - Say Line 0 (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12800 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12800,0,0,0,4,0,100,512,0,0,0,0,0,'',11,20629,2,0,0,0,0,2,0,0,0,0,0,0,0,'Chimaerok - On Aggro - Cast \'Corrosive Venom Spit\''),
(12800,0,2,0,0,0,100,512,10000,15000,10000,15000,0,'',11,18144,2,0,0,0,0,2,0,0,0,0,0,0,0,'Chimaerok - In Combat - Cast \'Swoop\''),
(12800,0,1,0,0,0,100,0,2000,4000,3000,4000,0,'',11,20627,64,0,0,0,0,2,0,0,0,0,0,0,0,'Chimaerok - In Combat - Cast \'Lightning Breath\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12801 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12801,0,0,0,0,0,100,0,2000,4000,3000,4000,0,'',11,20630,64,0,0,0,0,2,0,0,0,0,0,0,0,'Arcane Chimaerok - In Combat - Cast \'Lightning Breath\''),
(12801,0,1,0,2,0,100,513,0,50,0,0,0,'',11,20223,2,0,0,0,0,1,0,0,0,0,0,0,0,'Arcane Chimaerok - Between 0-50% Health - Cast \'Magic Reflection\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12862 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12862,0,1,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warsong Scout - 0-15% Health - Flee For Assist (No Repeat)'),
(12862,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Warsong Scout - Combat CMC - Cast \'Shoot\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12865 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12865,0,1,0,0,0,100,0,5000,9000,15000,25000,0,'',11,8282,32,0,0,0,0,2,0,0,0,0,0,0,0,'Ambassador Malcin - Combat - Cast \'Curse of Blood\''),
(12865,0,0,0,0,0,100,0,0,0,2400,3800,0,'',11,9613,64,0,0,0,0,2,0,0,0,0,0,0,0,'Ambassador Malcin - Combat CMC - Cast \'Shadow Bolt\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12899 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12899,0,0,0,0,0,100,0,6100,7100,16200,16200,0,'',11,20712,0,0,0,0,0,2,0,0,0,0,0,0,0,'Axtroz - In Combat - Cast \'Flame Breath\' (No Repeat)'),
(12899,0,1,0,0,0,100,0,8300,13300,7700,11400,0,'',11,16095,0,0,0,0,0,2,0,0,0,0,0,0,0,'Axtroz - In Combat - Cast \'Vicious Rend\' (No Repeat)'),
(12899,0,2,0,0,0,90,0,4600,5200,6400,11800,0,'',11,20714,0,0,0,0,0,2,0,0,0,0,0,0,0,'Axtroz - In Combat - Cast \'Fireball\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=12997 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(12997,0,2,0,1,0,100,0,50000,70000,540000,620000,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Monty - OOC - Say Line 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13083 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13083,0,0,0,1,0,100,3,15000,15000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Echo of Archimonde - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13099 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13099,0,0,0,1,0,100,515,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Explorer - Out of Combat - Disable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13099,0,1,0,1,0,100,515,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Explorer - Out of Combat - Set Event Phase 0 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13099,0,2,0,1,0,100,2,1000,1000,1800000,1800000,0,'',11,12544,1,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Explorer - Out of Combat - Cast \'Frost Armor\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13099,0,3,4,4,0,100,3,0,0,0,0,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Irondeep Explorer - On Aggro - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13099,0,4,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Explorer - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(13099,0,5,0,9,1,100,2,0,40,3400,4800,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Irondeep Explorer - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13099,0,6,7,3,1,100,515,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Explorer - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13099,0,7,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Explorer - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13099,0,8,0,9,1,100,515,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Explorer - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13099,0,9,0,9,1,100,515,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Explorer - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13099,0,10,0,9,1,100,515,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Explorer - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13099,0,11,0,3,0,100,514,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Explorer - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13099,0,12,0,0,0,100,2,9000,13000,10000,15000,0,'',11,14145,0,0,0,0,0,2,0,0,0,0,0,0,0,'Irondeep Explorer - In Combat - Cast \'Fire Blast\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13099,0,13,0,0,0,100,2,15000,19000,16000,21000,0,'',11,15244,1,0,0,0,0,1,0,0,0,0,0,0,0,'Irondeep Explorer - In Combat - Cast \'Cone of Cold\' (Phase 1) (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13219 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=13236 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13236,0,0,1,1,0,100,515,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Primalist Thurloga - Out of Combat - Disable Combat Movement (No Repeat) (Normal Dungeon)'),
(13236,0,1,0,61,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Primalist Thurloga - Out of Combat - Set Event Phase 0 (No Repeat) (Normal Dungeon)'),
(13236,0,2,3,4,0,100,3,0,0,0,0,0,'',11,15234,0,0,0,0,0,2,0,0,0,0,0,0,0,'Primalist Thurloga - On Aggro - Cast \'Lightning Bolt\' (No Repeat) (Normal Dungeon)'),
(13236,0,3,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Primalist Thurloga - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(13236,0,4,0,9,1,100,2,0,40,3400,4800,0,'',11,15234,0,0,0,0,0,2,0,0,0,0,0,0,0,'Primalist Thurloga - Within 0-40 Range - Cast \'Lightning Bolt\' (No Repeat) (Normal Dungeon)'),
(13236,0,5,6,3,1,100,515,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Primalist Thurloga - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13236,0,6,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Primalist Thurloga - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13236,0,7,0,9,1,100,515,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Primalist Thurloga - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13236,0,8,0,9,1,100,515,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Primalist Thurloga - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13236,0,9,0,9,1,100,515,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Primalist Thurloga - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13236,0,10,0,3,0,100,514,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Primalist Thurloga - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13236,0,11,0,0,0,100,2,9000,13000,11000,15000,0,'',11,16006,1,0,0,0,0,2,0,0,0,0,0,0,0,'Primalist Thurloga - In Combat - Cast \'Chain Lightning\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13236,0,12,0,0,0,100,2,7000,8000,14000,17000,0,'',11,15616,0,0,0,0,0,5,0,0,0,0,0,0,0,'Primalist Thurloga - In Combat - Cast \'Flame Shock\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13236,0,13,0,2,0,100,2,0,50,48000,60000,0,'',11,15786,1,0,0,0,0,1,0,0,0,0,0,0,0,'Primalist Thurloga - Between 0-50% Health - Cast \'Earthbind Totem\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13236,0,14,0,2,0,100,2,0,30,15000,22000,0,'',11,15982,1,0,0,0,0,1,0,0,0,0,0,0,0,'Primalist Thurloga - Between 0-30% Health - Cast \'Healing Wave\' (Phase 1) (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13256 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13256,0,0,1,1,0,100,515,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lokholar the Ice Lord - Out of Combat - Disable Combat Movement (No Repeat) (Normal Dungeon)'),
(13256,0,1,0,61,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lokholar the Ice Lord - Out of Combat - Set Event Phase 0 (No Repeat) (Normal Dungeon)'),
(13256,0,2,3,4,0,100,3,0,0,0,0,0,'',11,21369,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lokholar the Ice Lord - On Aggro - Cast \'Frostbolt\' (No Repeat) (Normal Dungeon)'),
(13256,0,3,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lokholar the Ice Lord - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(13256,0,4,0,9,1,100,2,0,40,3400,4800,0,'',11,21369,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lokholar the Ice Lord - Within 0-40 Range - Cast \'Frostbolt\' (No Repeat) (Normal Dungeon)'),
(13256,0,5,6,3,1,100,515,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lokholar the Ice Lord - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13256,0,6,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lokholar the Ice Lord - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13256,0,7,0,9,1,100,515,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lokholar the Ice Lord - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13256,0,8,0,9,1,100,515,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lokholar the Ice Lord - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13256,0,9,0,9,1,100,515,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lokholar the Ice Lord - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13256,0,10,0,3,0,100,514,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Lokholar the Ice Lord - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13256,0,11,0,0,0,100,2,9000,14000,16000,19000,0,'',11,14907,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lokholar the Ice Lord - In Combat - Cast \'Frost Nova\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13256,0,12,0,0,0,100,2,15000,20000,16000,19000,0,'',11,19133,0,0,0,0,0,5,0,0,0,0,0,0,0,'Lokholar the Ice Lord - In Combat - Cast \'Frost Shock\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13256,0,13,0,0,0,100,2,4000,6000,3400,4800,0,'',11,21367,1,0,0,0,0,6,0,0,0,0,0,0,0,'Lokholar the Ice Lord - In Combat - Cast \'Blizzard\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13256,0,14,0,0,0,100,2,11000,16000,10000,14000,0,'',11,16869,1,0,0,0,0,6,0,0,0,0,0,0,0,'Lokholar the Ice Lord - In Combat - Cast \'Ice Tomb\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13256,0,15,0,5,0,100,3,0,0,0,0,0,'',11,21307,1,0,0,0,0,1,0,0,0,0,0,0,0,'Lokholar the Ice Lord - On Killed Unit - Cast \'Swell of Souls\' (Phase 1) (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13358 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13358,0,0,1,1,0,100,515,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormpike Bowman - Out of Combat - Disable Combat Movement (No Repeat) (Normal Dungeon)'),
(13358,0,1,0,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormpike Bowman - Out of Combat - Stop Attacking (No Repeat) (Normal Dungeon)'),
(13358,0,2,0,4,0,100,3,0,0,0,0,0,'',11,22121,0,0,0,0,0,2,0,0,0,0,0,0,0,'Stormpike Bowman - On Aggro - Cast \'Shoot\' (No Repeat) (Normal Dungeon)'),
(13358,0,3,4,9,1,100,2,0,80,2300,3900,0,'',11,22121,0,0,0,0,0,2,0,0,0,0,0,0,0,'Stormpike Bowman - Within 0-80 Range - Cast \'Shoot\' (Phase 1) (Normal Dungeon)'),
(13358,0,4,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormpike Bowman - Within 0-80 Range - Set Sheath Ranged (Phase 1) (Normal Dungeon)'),
(13358,0,5,0,7,0,100,3,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormpike Bowman - On Evade - Set Sheath Melee (Phase 1) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13359 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13359,0,0,1,1,0,100,515,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frostwolf Bowman - Out of Combat - Disable Combat Movement (No Repeat) (Normal Dungeon)'),
(13359,0,1,0,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frostwolf Bowman - Out of Combat - Stop Attacking (No Repeat) (Normal Dungeon)'),
(13359,0,2,0,4,0,100,3,0,0,0,0,0,'',11,22121,0,0,0,0,0,2,0,0,0,0,0,0,0,'Frostwolf Bowman - On Aggro - Cast \'Shoot\' (No Repeat) (Normal Dungeon)'),
(13359,0,3,4,9,0,100,2,0,80,2300,3900,0,'',11,22121,0,0,0,0,0,2,0,0,0,0,0,0,0,'Frostwolf Bowman - Within 0-80 Range - Cast \'Shoot\' (Normal Dungeon)'),
(13359,0,4,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frostwolf Bowman - Within 0-80 Range - Set Sheath Ranged (Normal Dungeon)'),
(13359,0,5,0,7,0,100,3,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frostwolf Bowman - On Evade - Set Sheath Melee (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13540 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13540,0,0,1,1,0,100,515,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - Out of Combat - Disable Combat Movement (No Repeat) (Normal Dungeon)'),
(13540,0,1,0,61,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - Out of Combat - Set Event Phase 0 (No Repeat) (Normal Dungeon)'),
(13540,0,2,0,1,0,100,2,1000,1000,1800000,1800000,0,'',11,12544,1,0,0,0,0,1,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - Out of Combat - Cast \'Frost Armor\' (No Repeat) (Normal Dungeon)'),
(13540,0,3,4,4,0,100,3,0,0,0,0,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - On Aggro - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13540,0,4,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(13540,0,5,0,9,1,100,2,0,40,3400,4800,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13540,0,6,7,3,1,100,515,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13540,0,7,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13540,0,8,0,9,1,100,515,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13540,0,9,0,9,1,100,515,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13540,0,10,0,9,1,100,515,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13540,0,11,0,3,0,100,514,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13540,0,12,0,0,0,100,2,9000,13000,10000,15000,0,'',11,14145,0,0,0,0,0,2,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - In Combat - Cast \'Fire Blast\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13540,0,13,0,0,0,100,2,15000,19000,16000,21000,0,'',11,15244,1,0,0,0,0,1,0,0,0,0,0,0,0,'Seasoned Irondeep Explorer - In Combat - Cast \'Cone of Cold\' (Phase 1) (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13541 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13541,0,0,1,1,0,100,515,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - Out of Combat - Disable Combat Movement (No Repeat) (Normal Dungeon)'),
(13541,0,1,0,61,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - Out of Combat - Set Event Phase 0 (No Repeat) (Normal Dungeon)'),
(13541,0,2,0,1,0,100,2,1000,1000,1800000,1800000,0,'',11,12544,1,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - Out of Combat - Cast \'Frost Armor\' (No Repeat) (Normal Dungeon)'),
(13541,0,3,4,4,0,100,3,0,0,0,0,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - On Aggro - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13541,0,4,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(13541,0,5,0,9,1,100,2,0,40,3400,4800,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13541,0,6,7,3,1,100,515,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13541,0,7,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13541,0,8,0,9,1,100,515,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13541,0,9,0,9,1,100,515,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13541,0,10,0,9,1,100,515,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13541,0,11,0,3,0,100,514,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13541,0,12,0,0,0,100,2,9000,13000,10000,15000,0,'',11,14145,0,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - In Combat - Cast \'Fire Blast\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13541,0,13,0,0,0,100,2,15000,19000,16000,21000,0,'',11,15244,1,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Irondeep Explorer - In Combat - Cast \'Cone of Cold\' (Phase 1) (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13542 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13542,0,0,1,1,0,100,515,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Irondeep Explorer - Out of Combat - Disable Combat Movement (No Repeat) (Normal Dungeon)'),
(13542,0,1,0,61,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Irondeep Explorer - Out of Combat - Set Event Phase 0 (No Repeat) (Normal Dungeon)'),
(13542,0,2,0,1,0,100,2,1000,1000,1800000,1800000,0,'',11,12544,1,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Irondeep Explorer - Out of Combat - Cast \'Frost Armor\' (No Repeat) (Normal Dungeon)'),
(13542,0,3,4,4,0,100,3,0,0,0,0,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Champion Irondeep Explorer - On Aggro - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13542,0,4,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Irondeep Explorer - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(13542,0,5,0,9,1,100,2,0,40,3400,4800,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Champion Irondeep Explorer - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13542,0,6,7,3,1,100,515,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Irondeep Explorer - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13542,0,7,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Irondeep Explorer - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13542,0,8,0,9,1,100,515,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Irondeep Explorer - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13542,0,9,0,9,1,100,515,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Irondeep Explorer - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13542,0,10,0,9,1,100,515,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Irondeep Explorer - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13542,0,11,0,3,0,100,514,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Irondeep Explorer - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13542,0,12,0,0,0,100,2,9000,13000,10000,15000,0,'',11,14145,0,0,0,0,0,2,0,0,0,0,0,0,0,'Champion Irondeep Explorer - In Combat - Cast \'Fire Blast\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13542,0,13,0,0,0,100,2,15000,19000,16000,21000,0,'',11,15244,1,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Irondeep Explorer - In Combat - Cast \'Cone of Cold\' (Phase 1) (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13547 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13547,0,0,1,1,0,100,515,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - Out of Combat - Disable Combat Movement (No Repeat) (Normal Dungeon)'),
(13547,0,1,0,61,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - Out of Combat - Set Event Phase 0 (No Repeat) (Normal Dungeon)'),
(13547,0,2,0,1,0,100,2,1000,1000,1800000,1800000,0,'',11,12544,1,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - Out of Combat - Cast \'Frost Armor\' (No Repeat) (Normal Dungeon)'),
(13547,0,3,4,4,0,100,3,0,0,0,0,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - On Aggro - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13547,0,4,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(13547,0,5,0,9,1,100,2,0,40,3400,4800,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13547,0,6,7,3,1,100,515,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13547,0,7,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13547,0,8,0,9,1,100,515,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13547,0,9,0,9,1,100,515,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13547,0,10,0,9,1,100,515,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13547,0,11,0,3,0,100,514,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13547,0,12,0,0,0,100,2,9000,13000,10000,15000,0,'',11,14145,0,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - In Combat - Cast \'Fire Blast\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13547,0,13,0,0,0,100,2,15000,19000,16000,21000,0,'',11,15244,1,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Coldmine Explorer - In Combat - Cast \'Cone of Cold\' (Phase 1) (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13548 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13548,0,0,1,1,0,100,515,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Coldmine Explorer - Out of Combat - Disable Combat Movement (No Repeat) (Normal Dungeon)'),
(13548,0,1,0,61,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Coldmine Explorer - Out of Combat - Set Event Phase 0 (No Repeat) (Normal Dungeon)'),
(13548,0,2,0,1,0,100,2,1000,1000,1800000,1800000,0,'',11,12544,1,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Coldmine Explorer - Out of Combat - Cast \'Frost Armor\' (No Repeat) (Normal Dungeon)'),
(13548,0,3,4,4,0,100,3,0,0,0,0,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Champion Coldmine Explorer - On Aggro - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13548,0,4,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Coldmine Explorer - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(13548,0,5,0,9,1,100,2,0,40,3400,4800,0,'',11,15242,0,0,0,0,0,2,0,0,0,0,0,0,0,'Champion Coldmine Explorer - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(13548,0,6,7,3,1,100,515,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Coldmine Explorer - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13548,0,7,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Coldmine Explorer - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13548,0,8,0,9,1,100,515,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Coldmine Explorer - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13548,0,9,0,9,1,100,515,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Coldmine Explorer - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13548,0,10,0,9,1,100,515,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Coldmine Explorer - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Normal Dungeon)'),
(13548,0,11,0,3,0,100,514,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Coldmine Explorer - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(13548,0,12,0,0,0,100,2,9000,13000,10000,15000,0,'',11,14145,0,0,0,0,0,2,0,0,0,0,0,0,0,'Champion Coldmine Explorer - In Combat - Cast \'Fire Blast\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(13548,0,13,0,0,0,100,2,15000,19000,16000,21000,0,'',11,15244,1,0,0,0,0,1,0,0,0,0,0,0,0,'Champion Coldmine Explorer - In Combat - Cast \'Cone of Cold\' (Phase 1) (No Repeat) (Normal Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=13696 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(13696,0,1,0,63,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,20,0,0,0,0,0,0,'Noxxious Scion - On Just created - Attack');
DELETE FROM `smart_scripts` WHERE `entryorguid`=14469 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=14498 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(14498,0,0,0,1,0,100,0,1000,15000,150000,180000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tosamina - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=14522 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(14522,0,0,0,1,0,100,1,1000,1000,0,0,0,'',11,11939,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ur\'dan - Out of Combat - Cast Summon Imp (No Repeat)'),
(14522,0,1,0,0,0,100,0,0,0,2400,3800,0,'',11,9613,64,0,0,0,0,2,0,0,0,0,0,0,0,'Ur\'dan - In Combat CMC - Cast Shadow Bolt'),
(14522,0,2,0,2,0,100,1,0,30,0,0,0,'',11,8699,1,0,0,0,0,1,0,0,0,0,0,0,0,'Ur\'dan - Between 0-30% Health - Cast Unholy Frenzy (No Repeat)'),
(14522,0,3,0,2,0,100,1,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ur\'dan - Between 0-15% Health - Flee For Assist (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=14908 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(14908,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,14908,1,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Reset - Start Waypoint'),
(14908,0,1,0,40,0,100,0,5,14908,0,0,0,'',80,1490800,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Waypoint 5 Reached - Run Script'),
(14908,0,2,0,40,0,100,0,6,14908,0,0,0,'',80,1490801,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Waypoint 6 Reached - Run Script'),
(14908,0,3,0,40,0,100,0,7,14908,0,0,0,'',80,1490802,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Waypoint 7 Reached - Run Script'),
(14908,0,4,0,40,0,100,0,17,14908,0,0,0,'',80,1490803,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Waypoint 17 Reached - Run Script'),
(14908,0,5,0,40,0,100,0,27,14908,0,0,0,'',80,1490804,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Waypoint 27 Reached - Run Script'),
(14908,0,6,0,40,0,100,0,28,14908,0,0,0,'',80,1490805,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Waypoint 28 Reached - Run Script'),
(14908,0,7,8,40,0,100,0,29,14908,0,0,0,'',80,1490806,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Waypoint 29 Reached - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=14909 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(14909,0,0,0,38,0,100,0,1,1,0,0,0,'',80,1490900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Pooka - On Data Set 1 1 - Run Script'),
(14909,0,1,2,38,0,100,0,2,2,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pooka - On Data Set 2 2 - Set Run Off'),
(14909,0,2,3,61,0,100,0,2,2,0,0,0,'',53,0,14909,0,0,0,0,1,0,0,0,0,0,0,0,'Pooka - On Data Set 2 2 - Start Waypoint'),
(14909,0,3,0,61,0,100,0,2,2,0,0,0,'',1,1,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Pooka - On Data Set 2 2 - Say Line 1'),
(14909,0,4,0,40,0,100,0,6,14909,0,0,0,'',80,1490901,2,0,0,0,0,1,0,0,0,0,0,0,0,'Pooka - On Waypoint 6 Reached - Run Script'),
(14909,0,5,0,40,0,100,0,12,14909,0,0,0,'',89,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pooka - On Waypoint 12 Reached - Start Random Movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=15162 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(15162,0,0,0,25,0,100,0,0,0,0,0,0,'',11,9276,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Inquisitor - On Reset - Cast Immolate');
DELETE FROM `smart_scripts` WHERE `entryorguid`=15358 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(15358,0,2,3,25,0,100,512,0,0,0,0,0,'',11,24983,2,0,0,0,0,1,0,0,0,0,0,0,0,'Lurky - On Reset - Cast Baby Murloc Passive'),
(15358,0,3,0,61,0,100,512,0,0,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lurky - On Reset - Set Emote State'),
(15358,0,1,0,8,0,100,512,24984,0,0,0,0,'',80,1518600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Lurky - On Spellhit - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=15361 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(15361,0,2,3,25,0,100,512,0,0,0,0,0,'',11,24983,2,0,0,0,0,1,0,0,0,0,0,0,0,'Murki - On Reset - Cast Baby Murloc Passive'),
(15361,0,1,0,8,0,100,512,24984,0,0,0,0,'',80,1518600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Murki - On Spellhit - Run Script'),
(15361,0,3,0,61,0,100,512,0,0,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murki - On Reset - Set Emote State');
DELETE FROM `smart_scripts` WHERE `entryorguid`=15441 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(15441,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Ironforge Brigade Rifleman - In Combat - Cast Shoot');
DELETE FROM `smart_scripts` WHERE `entryorguid`=15491 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(15491,0,39,0,40,0,100,512,3,15491,0,0,0,'',91,2,3,0,0,0,0,1,0,0,0,0,0,0,0,'Eranikus, Tyrant of the Dream - On Waypoint 3 Reached - Remove Flag Hover'),
(15491,0,40,0,54,0,100,512,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eranikus, Tyrant of the Dream - On Just summoned - Set unitflag'),
(15491,0,41,0,40,0,100,512,4,15491,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eranikus, Tyrant of the Dream - On Waypoint 4 Reached - Remove unitflag');
DELETE FROM `smart_scripts` WHERE `entryorguid`=15710 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(15710,0,0,0,22,0,100,0,34,0,0,0,0,'',5,94,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tiny Snowman - Received Emote 34 - Play Emote 94');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16027 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16027,0,0,1,10,1,100,513,0,1,0,0,0,'',19,256,0,0,0,0,0,1,0,0,0,0,0,0,0,'Living Poison - OOC LOS - Remove Unit Flags Immune to PC (Phase 1)'),
(16027,0,1,0,61,1,100,513,0,0,0,0,0,'',11,28433,2,0,0,0,0,1,0,0,0,0,0,0,0,'Living Poison - OOC LOS - Cast Explode (Phase 1)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16033 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=16046 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16046,0,0,1,38,0,100,1,1,1,0,0,0,'',12,16101,8,0,0,0,0,1,0,0,0,0,0,0,0,'Jarien and Sothos Trigger - On Data Set - Spawn Jarien'),
(16046,0,1,0,61,0,100,1,1,1,0,0,0,'',12,16102,8,0,0,0,0,1,0,0,0,0,0,0,0,'Jarien and Sothos Trigger - Linked with Previous Event - Spawn Sothos');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16049 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16049,0,0,0,0,0,100,0,5000,5000,8000,8000,0,'',11,15503,0,0,0,0,0,1,0,0,0,0,0,0,0,'Heal'),
(16049,0,1,0,0,0,100,0,1000,1000,7500,7500,0,'',11,11428,0,0,0,0,0,2,0,0,0,0,0,0,0,'Stuneed'),
(16049,0,3,0,0,0,100,0,5000,5000,7000,7000,0,'',11,27673,0,0,0,0,0,2,0,0,0,0,0,0,0,''),
(16049,0,2,0,0,0,100,0,5000,5000,15000,15000,0,'',11,27620,0,0,0,0,0,5,0,0,0,0,0,0,0,'silence'),
(16049,0,5,0,6,0,100,512,0,0,0,0,0,'',63,1,1,0,0,0,0,20,181058,90,0,0,0,0,0,'On death - Add +1 to the gob counter'),
(16049,0,4,0,63,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,60,0,0,0,0,0,0,'Just summoned - Attack');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16050 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16050,0,1,0,0,0,100,0,1000,1000,7000,7000,0,'',11,12540,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gouge'),
(16050,0,0,0,0,0,100,512,3000,3000,5000,5000,0,'',11,27611,2,0,0,0,0,2,0,0,0,0,0,0,0,'Eviscerate'),
(16050,0,2,0,0,0,100,0,5000,5000,9000,9000,0,'',11,27613,0,0,0,0,0,2,0,0,0,0,0,0,0,'kick'),
(16050,0,3,0,0,0,100,0,5000,5000,9000,9000,0,'',11,27615,0,0,0,0,0,5,0,0,0,0,0,0,0,'Kidney Shot'),
(16050,0,4,0,0,0,100,0,8000,8000,8000,8000,0,'',11,14873,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sinister Strike'),
(16050,0,6,0,6,0,100,512,0,0,0,0,0,'',63,1,1,0,0,0,0,20,181058,90,0,0,0,0,0,'On death - Add +1 to the gob counter'),
(16050,0,5,0,63,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,60,0,0,0,0,0,0,'Just summoned - Attack');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16051 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16051,0,4,0,63,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,60,0,0,0,0,0,0,'Just summoned - Attack'),
(16051,0,5,0,6,0,100,512,0,0,0,0,0,'',63,1,1,0,0,0,0,20,181058,90,0,0,0,0,0,'On death - Add +1 to the gob counter'),
(16051,0,3,0,0,0,100,0,6000,8000,10000,15000,0,'',11,17273,0,0,0,0,0,2,0,0,0,0,0,0,0,'Pyroblast'),
(16051,0,2,0,0,0,100,0,12000,15000,20000,25000,0,'',11,13323,0,0,0,0,0,2,0,0,0,0,0,0,0,'Polymorph'),
(16051,0,0,0,0,0,100,0,1000,1000,6000,7000,0,'',11,15241,0,0,0,0,0,2,0,0,0,0,0,0,0,'Scorch'),
(16051,0,1,0,0,0,100,0,4000,4000,8000,9000,0,'',11,11829,0,0,0,0,0,2,0,0,0,0,0,0,0,'Flamestrike');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16052 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16052,0,2,0,0,0,100,0,5000,5000,9000,9000,0,'',11,27634,0,0,0,0,0,2,0,0,0,0,0,0,0,'Concussive Shot'),
(16052,0,0,0,0,0,100,0,5000,5000,8000,8000,0,'',11,15503,0,0,0,0,0,1,0,0,0,0,0,0,0,'Heal'),
(16052,0,1,0,0,0,100,0,3000,3000,7500,7500,0,'',11,27632,0,0,0,0,0,2,0,0,0,0,0,0,0,'Aimed Shot'),
(16052,0,6,0,6,0,100,512,0,0,0,0,0,'',63,1,1,0,0,0,0,20,181058,90,0,0,0,0,0,'On death - Add +1 to the gob counter'),
(16052,0,4,0,0,0,100,1,0,0,0,0,0,'',11,19561,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summon Gnashjaw'),
(16052,0,5,0,63,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,60,0,0,0,0,0,0,'Just summoned - Attack'),
(16052,0,3,0,0,0,100,0,5000,5000,7000,7000,0,'',11,18651,0,0,0,0,0,2,0,0,0,0,0,0,0,'Multi-Shot');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16053 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16053,0,1,0,0,0,100,0,1000,1000,15000,15000,0,'',11,27623,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fire totem'),
(16053,0,0,0,1,0,100,513,100,100,0,0,0,'',11,15786,2,0,0,0,0,1,0,0,0,0,0,0,0,'Totem'),
(16053,0,6,0,6,0,100,512,0,0,0,0,0,'',63,1,1,0,0,0,0,20,181058,90,0,0,0,0,0,'On death - Add +1 to the gob counter'),
(16053,0,4,0,0,0,100,0,7000,7000,12000,12000,0,'',11,27624,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lesser Healing Wave'),
(16053,0,5,0,63,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,60,0,0,0,0,0,0,'Just summoned - Attack'),
(16053,0,2,0,0,0,100,0,5000,5000,9000,9000,0,'',11,21401,0,0,0,0,0,2,0,0,0,0,0,0,0,'Frost shhock'),
(16053,0,3,0,0,0,100,0,10000,10000,15000,15000,0,'',11,15503,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drink Healing Potion');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16054 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16054,0,3,0,0,0,100,0,5000,5000,7000,7000,0,'',11,19784,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dark Iron Bomb'),
(16054,0,2,0,0,0,100,0,10000,10000,20000,20000,0,'',11,8209,0,0,0,0,0,2,0,0,0,0,0,0,0,'Explosive Sheep'),
(16054,0,1,0,0,0,100,0,1000,1000,7500,7500,0,'',11,27603,0,0,0,0,0,2,0,0,0,0,0,0,0,'Goblin Dragon Gun'),
(16054,0,0,0,0,0,100,0,5000,5000,8000,8000,0,'',11,27677,0,0,0,0,0,1,0,0,0,0,0,0,0,'Recombobulate'),
(16054,0,4,0,63,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,60,0,0,0,0,0,0,'Just summoned - Attack'),
(16054,0,5,0,6,0,100,512,0,0,0,0,0,'',63,1,1,0,0,0,0,20,181058,90,0,0,0,0,0,'On death - Add +1 to the gob counter');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16055 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16055,0,5,0,6,0,100,512,0,0,0,0,0,'',63,1,1,0,0,0,0,20,181058,90,0,0,0,0,0,'On death - Add +1 to the gob counter'),
(16055,0,4,0,63,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,60,0,0,0,0,0,0,'Just summoned - Attack'),
(16055,0,3,0,0,0,100,0,5000,5000,7000,7000,0,'',11,30898,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shadow Word: Pain'),
(16055,0,2,0,0,0,100,0,10000,10000,15000,15000,0,'',11,23895,0,0,0,0,0,1,0,0,0,0,0,0,0,'Renew'),
(16055,0,0,0,0,0,100,0,5000,5000,8000,8000,0,'',11,27608,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flash Heal'),
(16055,0,1,0,0,0,100,0,3000,3000,12000,12000,0,'',11,20697,0,0,0,0,0,1,0,0,0,0,0,0,0,'Power Word: Shield');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16058 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16058,0,5,0,6,0,100,512,0,0,0,0,0,'',63,1,1,0,0,0,0,20,181058,90,0,0,0,0,0,'On death - Add +1 to the gob counter'),
(16058,0,4,0,63,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,60,0,0,0,0,0,0,'Just summoned - Attack'),
(16058,0,3,0,0,0,100,0,25000,25000,25000,25000,0,'',11,45438,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Block'),
(16058,0,2,0,0,0,100,0,7000,7000,5000,5000,0,'',11,36990,0,0,0,0,0,2,0,0,0,0,0,0,0,'Frostbolt'),
(16058,0,1,0,0,0,100,0,3000,3000,12000,12000,0,'',11,12557,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cone of Cold'),
(16058,0,0,0,0,0,100,0,5000,5000,8000,8000,0,'',11,27618,0,0,0,0,0,2,0,0,0,0,0,0,0,'Blizzard');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16147 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16147,0,0,0,1,0,100,0,16000,20000,290000,310000,0,'',80,1614700,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elisara Sunstriker - Out Of Combat - Call Actionlist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16196 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16196,0,0,1,20,0,100,512,9147,0,0,0,0,'',45,1,1,0,0,0,0,19,16183,0,0,0,0,0,0,'Apothecary Thedra - On Quest Reward (The Fallen Courier)  - Set Data 1 1 on Courier Dawnstrider'),
(16196,0,1,0,61,0,100,512,0,0,0,0,0,'',1,0,7000,0,0,0,0,19,16183,0,0,0,0,0,0,'Apothecary Thedra - Linked with Previous Event  - Say Line 1 on Courier Dawnstrider'),
(16196,0,2,3,52,0,100,512,0,16183,0,0,0,'',45,2,2,0,0,0,0,19,16183,0,0,0,0,0,0,'Apothecary Thedra - On Text Over  - Set Data 2 2 on Courier Dawnstrider'),
(16196,0,3,0,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apothecary Thedra - Linked with Previous Event  - Say Line 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16213 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16213,0,0,0,1,0,100,0,20000,40000,590000,620000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ranger Lethvalin - Out Of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16287 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16287,0,1,0,61,0,100,512,0,0,0,0,0,'',98,7178,10378,0,0,0,0,7,0,0,0,0,0,0,0,'Ambassador Sunsorrow - On Gossip Option 0 Selected - SEND_GOSSIP_MENU TEXT'),
(16287,0,2,0,64,0,100,512,0,0,0,0,0,'',98,7178,8458,0,0,0,0,7,0,0,0,0,0,0,0,'Ambassador Sunsorrow - On Gossip Hello - SEND_GOSSIP_MENU TEXT');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16445 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16445,0,3,0,61,0,100,512,0,0,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Terky - On Reset - Set Emote State'),
(16445,0,2,3,25,0,100,512,0,0,0,0,0,'',11,24983,2,0,0,0,0,1,0,0,0,0,0,0,0,'Terky - On Reset - Cast Baby Murloc Passive'),
(16445,0,1,0,8,0,100,512,24984,0,0,0,0,'',80,1518600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Terky - On Spellhit - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16464 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16464,0,0,0,1,0,100,0,20000,29000,290000,310000,0,'',80,1646400,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apothecary Venustus - Out Of Combat - Call Actionlist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16534 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16534,0,0,0,1,0,100,1,1000,1000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Inoculated Nestlewood Owlkin - Out of Combat - Say Line 0 (Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16708 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16708,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,16708,1,0,0,0,1,0,0,0,0,0,0,0,'Dekin - On Reset - Start Waypoint'),
(16708,0,1,0,40,0,100,0,6,16708,0,0,0,'',80,1670800,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dekin - On Waypoint 6 Reached - Run Script'),
(16708,0,2,0,40,0,100,0,12,16708,0,0,0,'',80,1670801,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dekin - On Waypoint 12 Reached - Run Script'),
(16708,0,3,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dekin - On Gossip Hello - Pause Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16727 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16727,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,16727,1,0,0,0,1,0,0,0,0,0,0,0,'Padaar - On Reset - Start Waypoint'),
(16727,0,1,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Padaar - On Gossip Hello - Pause Waypoint'),
(16727,0,2,0,40,0,100,0,1,16727,0,0,0,'',54,20000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Padaar - On Waypoint 1 Reached - Pause Waypoint'),
(16727,0,3,0,40,0,100,0,2,16727,0,0,0,'',80,1672700,2,0,0,0,0,1,0,0,0,0,0,0,0,'Padaar - On Waypoint 2 Reached - Run Script'),
(16727,0,4,0,40,0,100,0,3,16727,0,0,0,'',80,1672701,2,0,0,0,0,1,0,0,0,0,0,0,0,'Padaar - On Waypoint 3 Reached - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16742 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16742,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,16742,1,0,0,0,1,0,0,0,0,0,0,0,'Kudrii - On Reset - Start Waypoint'),
(16742,0,1,0,40,0,100,0,5,16742,0,0,0,'',80,1674200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Kudrii - On Waypoint 5 Reached - Run Script'),
(16742,0,2,0,40,0,100,0,10,16742,0,0,0,'',80,1674201,2,0,0,0,0,1,0,0,0,0,0,0,0,'Kudrii - On Waypoint 10 Reached - Run Script'),
(16742,0,3,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kudrii - On Gossip Hello - Pause Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=16757 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16757,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,16757,1,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Reset - Start Waypoint'),
(16757,0,1,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Gossip Hello - Pause Waypoint'),
(16757,0,2,0,40,0,100,0,1,16757,0,0,0,'',54,60000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Waypoint 1 Reached - Pause Waypoint'),
(16757,0,3,0,40,0,100,0,5,16757,0,0,0,'',80,1675700,2,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Waypoint 5 Reached - Run Script'),
(16757,0,4,0,40,0,100,0,9,16757,0,0,0,'',54,120000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Waypoint 9 Reached - Pause Waypoint'),
(16757,0,5,0,40,0,100,0,11,16757,0,0,0,'',80,1675701,2,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Waypoint 11 Reached - Run Script'),
(16757,0,6,0,40,0,100,0,12,16757,0,0,0,'',54,240000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Waypoint 12 Reached - Pause Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17015 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17015,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,17015,1,0,0,0,1,0,0,0,0,0,0,0,'Taleris Dawngazer - On Reset - Start Waypoint'),
(17015,0,1,0,40,0,100,0,7,17015,0,0,0,'',80,1701500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Taleris Dawngazer - On Waypoint 7 Reached - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17204 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17204,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,17204,1,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Reset - Start Waypoint'),
(17204,0,1,0,40,0,100,0,1,17204,0,0,0,'',54,30000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Waypoint 1 Reached - Pause Waypoint'),
(17204,0,2,0,40,0,100,0,2,17204,0,0,0,'',80,1720400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Waypoint 2 Reached - Run Script'),
(17204,0,3,0,40,0,100,0,9,17204,0,0,0,'',80,1720401,2,0,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Waypoint 9 Reached - Run Script'),
(17204,0,4,0,40,0,100,0,16,17204,0,0,0,'',54,60000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Waypoint 16 Reached - Pause Waypoint'),
(17204,0,5,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Gossip Hello - Pause Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17205 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=17235 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17235,0,1,0,0,0,100,0,6000,8000,25000,28000,0,'',11,8190,0,0,0,0,0,1,0,0,0,0,0,0,0,'Witch Doctor Mai\'jin - In Combat - Cast Magma Totem (No Repeat)'),
(17235,0,0,0,0,0,100,0,15000,25000,30000,45000,0,'',11,5605,0,0,0,0,0,1,0,0,0,0,0,0,0,'Witch Doctor Mai\'jin - In Combat - Cast Healing Ward (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17236 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17236,0,0,0,6,0,100,0,0,0,0,0,0,'',11,11018,0,0,0,0,0,7,0,0,0,0,0,0,0,'Tcha\'kaz - On Death - Summon Witherbark Bloodlings');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17519 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17519,0,0,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Gossip Hello - Pause Waypoint'),
(17519,0,1,0,25,0,100,0,0,0,0,0,0,'',53,0,17519,1,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Reset - Start Waypoint'),
(17519,0,2,0,40,0,100,0,5,17519,0,0,0,'',80,1751900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Waypoint 5 Reached - Run Script'),
(17519,0,3,0,40,0,100,0,10,17519,0,0,0,'',80,1751901,2,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Waypoint 10 Reached - Run Script'),
(17519,0,4,0,40,0,100,0,16,17519,0,0,0,'',80,1751902,2,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Waypoint 16 Reached - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17520 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17520,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,17520,1,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Reset - Start Waypoint'),
(17520,0,1,0,40,0,100,0,1,17520,0,0,0,'',80,1752000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Waypoint 1 Reached - Run Script'),
(17520,0,2,0,40,0,100,0,5,17520,0,0,0,'',80,1752001,2,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Waypoint 5 Reached - Run Script'),
(17520,0,3,0,40,0,100,0,6,17520,0,0,0,'',80,1752002,2,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Waypoint 6 Reached - Run Script'),
(17520,0,4,0,40,0,100,0,7,17520,0,0,0,'',80,1752003,2,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Waypoint 7 Reached - Run Script'),
(17520,0,5,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Gossip Hello - Pause Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17528 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17528,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,17528,0,0,0,2,1,0,0,0,0,0,0,0,'Tzerak - On Reset - Start Waypoint Aggressive'),
(17528,0,1,2,40,0,100,0,15,17528,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.01264,'Tzerak - On Waypoint 15 Reached - Set Orientation 3,01264'),
(17528,0,2,3,61,0,100,0,15,17528,0,0,0,'',41,120000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tzerak - On Waypoint 15 Reached - Despawn In 120000 ms'),
(17528,0,3,0,61,0,100,0,15,17528,0,0,0,'',54,120000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tzerak - On Waypoint 15 Reached - Pause Waypoint'),
(17528,0,4,5,40,0,100,0,1,17528,0,0,0,'',54,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tzerak - On Waypoint 1 Reached - Pause Waypoint'),
(17528,0,5,0,61,0,100,0,1,17528,0,0,0,'',1,0,10000,0,0,0,0,1,0,0,0,0,0,0,0,'Tzerak - On Waypoint 1 Reached - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17584 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=17663 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17663,0,0,0,1,0,100,0,60000,60000,60000,60000,0,'',1,0,10000,0,0,0,0,1,0,0,0,0,0,0,0,'Jessera of Mac\'Aree - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17822 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17822,0,0,0,64,0,100,513,0,0,0,0,0,'',80,1782200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Landen Stilwell - on gossip hello - Actionlist'),
(17822,0,1,0,0,0,100,1,0,0,0,0,0,'',11,31310,0,0,0,0,0,1,0,0,0,0,0,0,0,'Landen Stilwell - IC - cast Landen Stilwell Transform');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17870 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17870,0,0,0,1,0,100,513,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Angered Nether-wraith - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(17870,0,1,2,4,0,100,1,0,0,0,0,0,'',11,39337,0,0,0,0,0,2,0,0,0,0,0,0,0,'Angered Nether-wraith - On Aggro - Cast \'Arcane Bolt\' (No Repeat)'),
(17870,0,2,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Angered Nether-wraith - On Aggro - Increment Phase By 1 (No Repeat)'),
(17870,0,3,0,9,1,100,0,0,40,4000,5500,0,'',11,39337,0,0,0,0,0,2,0,0,0,0,0,0,0,'Angered Nether-wraith - Within 0-40 Range - Cast \'Arcane Bolt\' (No Repeat)'),
(17870,0,4,0,0,1,100,0,13000,16000,12000,17000,0,'',11,38205,1,0,0,0,0,2,0,0,0,0,0,0,0,'Angered Nether-wraith - In Combat - Cast \'Shadow Blast\' (No Repeat)'),
(17870,0,5,6,3,1,100,513,0,7,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Angered Nether-wraith - Between 0-7% Mana - Enable Combat Movement (Phase 1) (No Repeat)'),
(17870,0,6,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Angered Nether-wraith - Between 0-7% Mana - Increment Phase By 1 (Phase 1) (No Repeat)'),
(17870,0,7,0,9,1,100,513,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Angered Nether-wraith - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat)'),
(17870,0,8,0,9,1,100,513,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Angered Nether-wraith - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat)'),
(17870,0,9,0,9,1,100,513,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Angered Nether-wraith - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat)'),
(17870,0,10,0,3,2,100,512,15,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Angered Nether-wraith - Between 15-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18225 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18225,0,0,1,54,0,100,512,0,0,0,0,0,'',85,31961,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fire Bomb Target - On Just Summoned - InvokerCast \'Fire Bomb\''),
(18225,0,1,0,61,0,100,512,0,0,0,0,0,'',11,31963,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fire Bomb Target - On Just Summoned - Cast to Summon Fire Bomb');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18372 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18372,0,0,0,1,0,100,512,0,0,0,0,0,'',11,32253,0,0,0,0,0,23,0,0,0,0,0,0,0,'Rough Stone Statue - OOC - Cast \'Stone Healing\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18384 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18384,0,0,0,38,0,100,0,1,1,0,0,0,'',80,1838400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Data Set 1 1 - Run Script'),
(18384,0,1,0,38,0,100,0,2,2,0,0,0,'',80,1838401,2,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Data Set 2 2 - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18629 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18629,0,0,0,1,0,100,0,200,1000,12000,12000,0,'',80,1862900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Instructor Ciel - Out Of Combat - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18734 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18734,0,0,0,1,0,100,512,0,0,0,0,0,'',11,32787,0,0,0,0,0,23,0,0,0,0,0,0,0,'Coarse Stone Statue - OOC - Cast \'Stone Healing\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18735 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18735,0,0,0,1,0,100,512,0,0,0,0,0,'',11,32788,0,0,0,0,0,23,0,0,0,0,0,0,0,'Heavy Stone Statue - OOC - Cast \'Stone Healing\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18736 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18736,0,0,0,1,0,100,512,0,0,0,0,0,'',11,32790,0,0,0,0,0,23,0,0,0,0,0,0,0,'Solid Stone Statue - OOC - Cast \'Stone Healing\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18737 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18737,0,0,0,1,0,100,512,0,0,0,0,0,'',11,32791,0,0,0,0,0,23,0,0,0,0,0,0,0,'Dense Stone Statue - OOC - Cast \'Stone Healing\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18738 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18738,0,0,0,1,0,100,512,0,0,0,0,0,'',11,32792,0,0,0,0,0,23,0,0,0,0,0,0,0,'Primal Stone Statue - OOC - Cast \'Stone Healing\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18800 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18800,0,0,0,1,0,100,0,2000,2000,120000,120000,0,'',80,1880000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Worker - Out of Combat - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18897 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18897,0,0,0,10,0,100,0,1,5,60000,120000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'"King" Dond - OOC LoS - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18926 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18926,0,0,0,1,0,100,0,10000,30000,270000,330000,0,'',87,1892900,1892901,0,0,0,0,1,0,0,0,0,0,0,0,'Sleyin - Out Of Combat - Call Random Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19616 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19616,0,0,1,63,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Terokkar Wolf Spirit - On Just Created - Set Visibility Off'),
(19616,0,1,5,61,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,10,65325,18384,0,0,0,0,0,'Terokkar Wolf Spirit - On Just Created - Set Data 1 1'),
(19616,0,2,4,38,0,100,0,1,1,0,0,0,'',53,1,19616,0,0,0,0,1,0,0,0,0,0,0,0,'Terokkar Wolf Spirit - On Data Set 1 1 - Start Waypoint'),
(19616,0,3,0,40,0,100,0,2,19616,0,0,0,'',45,2,2,0,0,0,0,10,65325,18384,0,0,0,0,0,'Terokkar Wolf Spirit - On Waypoint 2 Reached - Set Data 2 2'),
(19616,0,4,0,61,0,100,0,1,1,0,0,0,'',47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Terokkar Wolf Spirit - On Data Set 1 1 - Set Visibility On'),
(19616,0,5,0,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Terokkar Wolf Spirit - On Just Created - Set Active On');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19666 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19666,0,0,0,4,0,100,7,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadow Lord Xiraxis - On Aggro - Say Line 0 (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21134 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21134,0,0,0,38,0,100,0,1,1,0,0,0,'',80,2113400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Eye of the Citadel - On Data Set 1 1 - Run Script'),
(21134,0,1,0,25,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eye of the Citadel - On Reset - Set Visibility Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21321 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21321,0,1,0,61,0,100,512,0,0,0,0,0,'',28,36573,0,0,0,0,0,7,0,0,0,0,0,0,0,'Triggger - LOS - remove aura'),
(21321,0,2,0,63,0,100,512,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Triggger - Just created - Set invisible');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21351 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21351,0,0,0,54,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,19,21352,0,0,0,0,0,0,'Ogre Building Bunny Large - On Just Summoned - Set Data 1 1 Ogre Building Bunny Summoner');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21498 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21498,0,0,0,54,0,100,512,0,0,0,0,0,'',11,34631,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ogre Building Cursed Spirit Bunny - On Just Summoned - Summon Bladespire Evil Spirit'),
(21498,0,1,0,54,0,100,512,0,0,0,0,0,'',11,36885,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ogre Building Cursed Spirit Bunny - On Just Summoned - Summon Bloodmaul Evil Spirit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22336 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22336,0,0,0,54,0,100,513,0,0,0,0,0,'',80,2233600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Portal - Just Summoned - action list');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22460 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22460,0,0,0,54,0,100,512,0,0,0,0,0,'',80,2246000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Spirit  - Just summoned - action list');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22870 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22870,0,0,1,54,0,100,512,0,0,0,0,0,'',11,36545,0,0,0,0,0,1,0,0,0,0,0,0,0,'Olums Spirit - On Just Summoned - Cast Floating Drowned'),
(22870,0,1,2,61,0,100,512,0,0,0,0,0,'',11,36550,0,0,0,0,0,1,0,0,0,0,0,0,0,'Olums Spirit - On Just Summoned - Cast Floating Drowned'),
(22870,0,2,0,61,0,100,512,0,0,0,0,0,'',53,0,22870,0,0,0,0,1,0,0,0,0,0,0,0,'Olums Spirit - On Just Summoned - Start WP'),
(22870,0,3,0,40,0,100,512,1,22870,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Olums Spirit - On Reached WP1 - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22989 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22989,0,0,0,63,0,100,512,0,0,0,0,0,'',53,1,22989,0,0,1,2,1,0,0,0,0,0,0,0,'Ashtongue - On Gossip use - Start Waypoint'),
(22989,0,1,0,40,0,100,512,1,0,0,0,0,'',80,2298900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Vagath - On waypoint1 - Start Script'),
(22989,0,2,0,0,0,100,0,1000,1000,3000,3000,0,'',11,39954,0,0,0,0,0,2,0,0,0,0,0,0,0,'Maiev - IC - Cast Spell');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22990 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22990,0,0,0,63,0,100,512,0,0,0,0,0,'',53,1,22990,0,0,1,2,1,0,0,0,0,0,0,0,'Akama - On Gossip use - Start Waypoint'),
(22990,0,1,0,40,0,100,512,2,0,0,0,0,'',80,2299000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Akama - On waypoint2 - Start Script'),
(22990,0,2,0,40,0,100,0,6,0,0,0,0,'',11,39932,0,0,0,0,0,1,0,0,0,0,0,0,0,'Akama - On waypoint3 - Cast Spell'),
(22990,0,3,0,0,0,100,512,1000,1000,4000,4000,0,'',11,39945,2,0,0,0,0,2,0,0,0,0,0,0,0,'Akama - IC - Cast Spell');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22992 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22992,0,0,1,11,0,100,513,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Hawk - On Respawn - Disable Combat Movement (No Repeat)'),
(22992,0,1,2,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Hawk - On Respawn - Stop Attacking (No Repeat)'),
(22992,0,2,3,61,0,100,512,0,0,0,0,0,'',18,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Hawk - On Respawn - Set Flag Not Attackable (No Repeat)'),
(22992,0,3,0,61,0,100,512,0,0,0,0,0,'',5,27,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Hawk - On Respawn - Play Emote 27 (No Repeat)'),
(22992,0,4,0,0,0,100,1,0,0,1000,1000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Hawk - In Combat - Say Line 0 (No Repeat)'),
(22992,0,5,0,0,0,100,1,0,0,7500,7500,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Hawk - In Combat - Say Line 1 (No Repeat)'),
(22992,0,6,0,0,0,100,513,0,0,12000,12000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Hawk - In Combat - Enable Combat Movement (No Repeat)'),
(22992,0,7,0,0,0,100,513,0,0,12000,12000,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Hawk - In Combat - Start Attacking (No Repeat)'),
(22992,0,8,0,0,0,100,513,0,0,12000,12000,0,'',19,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Hawk - In Combat - Remove Flag Not Attackable (No Repeat)'),
(22992,0,9,0,0,0,100,1,0,0,12000,12000,0,'',5,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Hawk - In Combat - Play Emote 0 (No Repeat)'),
(22992,0,10,0,0,0,100,0,20000,20000,120000,120000,0,'',11,40412,0,0,0,0,0,2,0,0,0,0,0,0,0,'Guardian of the Hawk - In Combat - Cast \'Curse of Blood\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22993 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22993,0,0,1,11,0,100,513,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Eagle - On Respawn - Disable Combat Movement (No Repeat)'),
(22993,0,1,2,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Eagle - On Respawn - Stop Attacking (No Repeat)'),
(22993,0,2,3,61,0,100,512,0,0,0,0,0,'',18,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Eagle - On Respawn - Set Flag Not Attackable (No Repeat)'),
(22993,0,3,0,61,0,100,512,0,0,0,0,0,'',5,27,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Eagle - On Respawn - Play Emote 27 (No Repeat)'),
(22993,0,4,0,0,0,100,1,0,0,1000,1000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Eagle - In Combat - Say Line 0 (No Repeat)'),
(22993,0,5,0,0,0,100,1,0,0,7500,7500,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Eagle - In Combat - Say Line 1 (No Repeat)'),
(22993,0,6,0,0,0,100,513,0,0,12000,12000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Eagle - In Combat - Enable Combat Movement (No Repeat)'),
(22993,0,7,0,0,0,100,513,0,0,12000,12000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Eagle - In Combat - Enable Combat Movement (No Repeat)'),
(22993,0,8,0,0,0,100,513,0,0,12000,12000,0,'',19,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Eagle - In Combat - Remove Flag Not Attackable (No Repeat)'),
(22993,0,9,0,0,0,100,1,0,0,12000,12000,0,'',5,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Eagle - In Combat - Play Emote 0 (No Repeat)'),
(22993,0,10,0,0,0,100,0,15000,15000,7000,7000,0,'',11,9739,0,0,0,0,0,2,0,0,0,0,0,0,0,'Guardian of the Eagle - In Combat - Cast \'Wrath\' (No Repeat)'),
(22993,0,11,0,0,0,100,0,18000,18000,7000,7000,0,'',11,40339,0,0,0,0,0,2,0,0,0,0,0,0,0,'Guardian of the Eagle - In Combat - Cast \'Force Target to Summon Raven Add\' (No Repeat)'),
(22993,0,12,0,0,0,100,0,24000,24000,30000,30000,0,'',11,40344,0,0,0,0,0,2,0,0,0,0,0,0,0,'Guardian of the Eagle - In Combat - Cast \'Starfire\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22994 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22994,0,0,1,11,0,100,513,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Falcon - On Respawn - Disable Combat Movement (No Repeat)'),
(22994,0,1,2,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Falcon - On Respawn - Stop Attacking (No Repeat)'),
(22994,0,2,3,61,0,100,512,0,0,0,0,0,'',18,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Falcon - On Respawn - Set Flag Not Attackable (No Repeat)'),
(22994,0,3,0,61,0,100,512,0,0,0,0,0,'',5,27,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Falcon - On Respawn - Play Emote 27 (No Repeat)'),
(22994,0,4,0,0,0,100,1,0,0,1000,1000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Falcon - In Combat - Say Line 0 (No Repeat)'),
(22994,0,5,0,0,0,100,1,0,0,7500,7500,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Falcon - In Combat - Say Line 1 (No Repeat)'),
(22994,0,6,0,0,0,100,513,0,0,12000,12000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Falcon - In Combat - Enable Combat Movement (No Repeat)'),
(22994,0,7,0,0,0,100,513,0,0,12000,12000,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Falcon - In Combat - Start Attacking (No Repeat)'),
(22994,0,8,0,0,0,100,513,0,0,12000,12000,0,'',19,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Falcon - In Combat - Remove Flag Not Attackable (No Repeat)'),
(22994,0,9,0,0,0,100,1,0,0,12000,12000,0,'',5,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Guardian of the Falcon - In Combat - Play Emote 0 (No Repeat)'),
(22994,0,10,0,0,0,100,0,25000,25000,30000,30000,0,'',11,40367,0,0,0,0,0,2,0,0,0,0,0,0,0,'Guardian of the Falcon - In Combat - Cast \'Twisting Blast\' (No Repeat)'),
(22994,0,11,0,0,0,100,0,29000,29000,30000,30000,0,'',11,9613,0,0,0,0,0,2,0,0,0,0,0,0,0,'Guardian of the Falcon - In Combat - Cast \'Shadow Bolt\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23054 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23054,0,0,0,54,0,100,512,0,0,0,0,0,'',11,39966,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kael\'thas Sunstrider - On On Just Summoned - Cast Kael thas Defeated');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23152 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23152,0,0,0,4,0,100,0,0,0,0,0,0,'',1,1,14000,0,0,0,0,1,0,0,0,0,0,0,0,'Vagath - On aggro - Talk2'),
(23152,0,1,0,6,0,100,0,0,0,0,0,0,'',1,2,14000,0,0,0,0,19,22990,20,0,0,0,0,0,'Akama - On Vagath death - Talk3');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23274 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23274,0,1,8,75,0,100,512,0,7383,20,90000,0,'',64,1,0,0,0,0,0,19,7383,0,0,0,0,0,0,'Stinker - On Black Tabby Cat within 20yrds - Store Targetlist'),
(23274,0,2,8,75,0,100,512,0,7385,20,90000,0,'',64,1,0,0,0,0,0,19,7385,0,0,0,0,0,0,'Stinker - On Bombay Cat within 20yrds - Store Targetlist'),
(23274,0,3,8,75,0,100,512,0,22816,20,90000,0,'',64,1,0,0,0,0,0,19,22816,0,0,0,0,0,0,'Stinker - On Black Cat within 20yrds - Store Targetlist'),
(23274,0,4,8,75,0,100,512,0,7384,20,90000,0,'',64,1,0,0,0,0,0,19,7384,0,0,0,0,0,0,'Stinker - On Cornish Rex Cat within 20yrds - Store Targetlist'),
(23274,0,5,8,75,0,100,512,0,7382,20,90000,0,'',64,1,0,0,0,0,0,19,7382,0,0,0,0,0,0,'Stinker - On Orange Tabby within 20yrds - Store Targetlist'),
(23274,0,6,8,75,0,100,512,0,7380,20,90000,0,'',64,1,0,0,0,0,0,19,7380,0,0,0,0,0,0,'Stinker - On Siamese Cat within 20yrds - Store Targetlist'),
(23274,0,7,8,75,0,100,512,0,7381,20,90000,0,'',64,1,0,0,0,0,0,19,7381,0,0,0,0,0,0,'Stinker - On Silver Tabby Cat within 20yrds - Store Targetlist'),
(23274,0,8,9,61,0,100,512,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - Linked with Previous Event - Cast Stinker In Love - Set Phase 1'),
(23274,0,9,10,61,0,100,512,0,0,0,0,0,'',11,62002,2,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - Linked with Previous Event - Cast Stinker In Love'),
(23274,0,10,0,61,0,100,512,0,0,0,0,0,'',11,62001,2,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - Linked with Previous Event - Cast Stinker Passive'),
(23274,0,11,12,1,1,100,512,0,0,2000,5000,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - OOC (Phase 1) - Set Run'),
(23274,0,12,13,61,1,100,512,0,0,0,0,0,'',11,62002,2,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - Linked with Previous Event (Phase 1) - Cast Stinker In Love'),
(23274,0,13,0,61,1,100,512,0,0,0,0,0,'',29,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Stinker - Linked with Previous Event (Phase 1) - Follow Stored Target'),
(23274,0,14,0,1,1,100,512,30000,45000,30000,45000,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - OOC (Phase 1) - Set Phase 2'),
(23274,0,15,16,23,1,100,512,62002,0,0,0,0,'',11,62004,2,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - On Has No Aura (Stinker in love) (Phase 1) - Cast Stinker Heartbroken'),
(23274,0,16,17,61,1,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - Linked with Previous Event (Phase 1) - Set Phase 0'),
(23274,0,17,21,61,0,100,512,0,0,0,0,0,'',28,62001,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - Linked with Previous Event  - Remove aura stinker passive'),
(23274,0,18,19,23,2,100,512,62002,0,0,0,0,'',11,62004,2,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - On Has No Aura (Stinker in love) (Phase 2) - Cast Stinker Heartbroken'),
(23274,0,19,20,61,2,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - Linked with Previous Event (Phase 2) - Set Phase 0'),
(23274,0,20,21,61,0,100,512,0,0,0,0,0,'',28,62001,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stinker - Linked with Previous Event  - Remove aura stinker passive'),
(23274,0,21,22,61,0,100,512,0,0,0,0,0,'',29,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Stinker - Linked with Previous Event  - Follow'),
(23274,0,22,0,61,0,100,512,0,0,0,0,0,'',29,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Stinker - Linked with Previous Event  - Follow');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23364 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23364,0,6,0,61,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Black Dragon Whelpling - Reached WP2 - Despawn'),
(23364,0,5,6,40,0,100,512,2,23364,0,0,0,'',45,1,1,0,0,0,0,19,23282,0,0,0,0,0,0,'Black Dragon Whelpling - On Reached WP2 - Set Data on Obsidia'),
(23364,0,4,0,61,0,100,512,0,0,0,0,0,'',53,0,23364,0,0,0,0,1,0,0,0,0,0,0,0,'Black Dragon Whelpling - On Spawn - Start WP'),
(23364,0,3,4,61,0,100,512,0,0,0,0,0,'',70,300,0,0,0,0,0,14,69941,185932,0,0,0,0,0,'Black Dragon Whelpling - On Spawn - Despawn Obsidia\'s Egg'),
(23364,0,2,3,61,0,100,512,0,0,0,0,0,'',18,33536,0,0,0,0,0,1,0,0,0,0,0,0,0,'Black Dragon Whelpling - On Spawn - Set Unit Flags'),
(23364,0,1,2,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Black Dragon Whelpling - On Spawn - Say'),
(23364,0,0,1,11,0,100,512,0,0,0,0,0,'',11,15750,2,0,0,0,0,1,0,0,0,0,0,0,0,'Black Dragon Whelpling - On Spawn - Cast Rookery Whelp Spawn-in Spell');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23391 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23391,0,0,0,0,0,90,0,30000,30000,30000,30000,0,'',11,36908,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bash\'ir - In Combat - Cast \'Warp\' (No Repeat)'),
(23391,0,1,0,0,0,75,0,33000,33000,18000,18000,0,'',11,41264,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bash\'ir - In Combat - Cast \'Energy Surge\' (No Repeat)'),
(23391,0,2,0,0,0,60,0,7000,7000,12000,12000,0,'',11,41266,0,0,0,0,0,5,0,0,0,0,0,0,0,'Bash\'ir - In Combat - Cast \'Energy Flare\' (No Repeat)'),
(23391,0,3,0,0,0,75,0,9000,9000,13000,13000,0,'',11,43433,0,0,0,0,0,6,0,0,0,0,0,0,0,'Bash\'ir - In Combat - Cast \'Blind\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23468 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23468,0,0,0,27,0,100,512,0,0,0,0,0,'',11,50630,0,0,0,0,0,1,0,0,0,0,0,0,0,'Yarzill Dragon - passenger boarded - Eject all passengers'),
(23468,0,1,0,28,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Yarzill Dragon- passenger removed - despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23622 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23622,0,0,0,25,0,100,512,0,0,0,0,0,'',80,2362200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Kyle the Friendly - On Reset - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25205 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25205,0,2,0,61,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,25211,0,0,0,0,0,0,'Mrmrglmr - On Quest \'Grmmurggll Mrllggrl Glrggl!!!\' Accepted - Set Data 1 1 (Cleaver Bmurglbrm)'),
(25205,0,1,2,61,0,100,0,0,0,0,0,0,'',100,1,0,0,0,0,0,19,25211,0,0,0,0,0,0,'Mrmrglmr - On Quest \'Grmmurggll Mrllggrl Glrggl!!!\' Accepted - Send Stored Target (Cleaver Bmurglbrm)'),
(25205,0,0,1,19,0,100,0,11563,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mrmrglmr - On Quest \'Grmmurggll Mrllggrl Glrggl!!!\' Accepted - Store Target (Invoker)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25211 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25211,0,1,0,38,0,100,0,1,1,0,0,0,'',1,0,0,1,0,0,0,12,1,0,0,0,0,0,0,'Cleaver Bmurglbrm - On Data 1 1 Set - Say Line 0 (Target Stored Target)'),
(25211,0,0,0,1,0,100,0,0,0,3000,3000,0,'',11,45264,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cleaver Bmurglbrm - Out Of Combat - Cast Spell \'Cleaver Bmrglbrm\'s Whale Dissection\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25258 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25258,0,0,0,34,0,100,1,2,5,0,0,0,'',80,2525800,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Reached Point 5 - Run Script (No Repeat)'),
(25258,0,1,0,34,0,100,0,2,9,0,0,0,'',80,2525801,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Reached Point 9 - Run Script'),
(25258,0,2,0,34,0,100,0,2,10,0,0,0,'',80,2525802,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Reached Point 10 - Run Script'),
(25258,0,3,0,34,0,100,1,2,15,0,0,0,'',12,25260,3,180000,0,0,0,8,0,0,0,2255.77,5186.26,11.4391,1.47479,'Footman Rob - On Reached Point 15 - Summon Creature \'Footman Mitch\' (No Repeat)'),
(25258,0,4,0,34,0,100,0,2,17,0,0,0,'',80,2525803,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Reached Point 17 - Run Script'),
(25258,0,5,0,17,0,100,0,25260,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Footman Rob - On Summoned Unit - Store Targetlist'),
(25258,0,6,0,1,0,100,1,100,100,0,0,0,'',71,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - Out of Combat - Change Equipment (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25259 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25259,0,0,0,38,0,100,0,1,1,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.28258,'Footman George - On Data Set 1 1 - Set Orientation 4,282578');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25260 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25260,0,0,1,63,0,100,0,0,0,0,0,0,'',1,0,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Mitch - On Just Created - Say Line 0'),
(25260,0,1,2,61,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Mitch - On Just Created - Set Run Off'),
(25260,0,2,0,61,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,2264.94,5221.99,11.2882,4.3713,'Footman Mitch - On Just Created - Move To Position');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25261 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25261,0,0,0,38,0,100,0,1,1,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.28258,'Footman Chuck - On Data Set 1 1 - Set Orientation 4.28258');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25274 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25274,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,25274,1,0,0,0,1,0,0,0,0,0,0,0,'Armorer Orkuruk - On Reset - Start Waypoint'),
(25274,0,1,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Armorer Orkuruk - On Gossip Hello - Pause Waypoint'),
(25274,0,2,3,40,0,100,0,17,25274,0,0,0,'',80,2527400,0,0,0,0,0,1,0,0,0,0,0,0,0,'Armorer Orkuruk - On Waypoint 17 Reached - Run Script'),
(25274,0,3,0,61,0,100,0,17,25274,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.38169,'Armorer Orkuruk - On Waypoint 17 Reached - Set Orientation 3,38169'),
(25274,0,4,5,40,0,100,0,71,25274,0,0,0,'',80,2527400,0,0,0,0,0,1,0,0,0,0,0,0,0,'Armorer Orkuruk - On Waypoint 71 Reached - Run Script'),
(25274,0,5,0,61,0,100,0,71,25274,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,2.88465,'Armorer Orkuruk - On Waypoint 71 Reached - Set Orientation 2,88465');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25286 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25286,0,0,0,25,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warsong Wind Rider - On Reset - Set Fly Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25289 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25289,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,25289,1,0,0,1,1,0,0,0,0,0,0,0,'Wind Master To\'bor - On Reset - Start Waypoint'),
(25289,0,1,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Master To\'bor - On Gossip Hello - Pause Waypoint'),
(25289,0,2,0,40,0,100,0,9,25289,0,0,0,'',80,2528900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Master To\'bor - On Waypoint 9 Reached - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25401 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25401,0,0,1,11,0,100,512,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Seaforium Depth Charge - On Just Summoned - Store Targetlist'),
(25401,0,1,0,61,0,100,512,0,0,0,0,0,'',80,2540100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seaforium Depth Charge - On Just Summoned - Run Script'),
(25401,0,2,0,1,2,100,513,100,100,0,0,0,'',11,45506,0,0,0,0,0,23,0,0,0,0,0,0,0,'Seaforium Depth Charge - OOC (Phase 2/No repeat) - Cast Nerub ar Sinkhole Credit (SW) '),
(25401,0,3,0,1,2,100,513,100,100,0,0,0,'',11,45508,0,0,0,0,0,23,0,0,0,0,0,0,0,'Seaforium Depth Charge - OOC (Phase 2/No repeat) - Cast Nerub ar Sinkhole Credit (SE)'),
(25401,0,4,0,1,2,100,513,100,100,0,0,0,'',11,45510,2,0,0,0,0,23,0,0,0,0,0,0,0,'Seaforium Depth Charge - OOC (Phase 2/No repeat) - Cast Nerub ar Sinkhole Credit (NW)'),
(25401,0,5,0,1,2,100,513,100,100,0,0,0,'',11,45512,0,0,0,0,0,23,0,0,0,0,0,0,0,'Seaforium Depth Charge - OOC (Phase 2/No repeat) - Cast Nerub ar Sinkhole Credit (NE)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25444 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25444,0,0,0,54,0,100,512,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Magmoth Fire Totem - On Just Summoned - Enable Combat Movement'),
(25444,0,1,0,0,0,100,0,3000,4000,4000,4000,0,'',11,45580,0,0,0,0,0,2,0,0,0,0,0,0,0,'Magmoth Fire Totem - In Combat - Cast \'Fireball\''),
(25444,0,2,0,1,0,100,0,100,100,20000,20000,0,'',11,45576,0,0,0,0,0,19,24021,30,0,0,0,0,0,'Magmoth Fire Totem - Out of Combat - Cast \'Cosmetic - New Fire Beam Channel (Mouth)\''),
(25444,0,3,0,7,0,100,512,0,0,0,0,0,'',41,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Magmoth Fire Totem - On Evade - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25456 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25456,0,0,2,54,0,100,512,0,0,0,0,0,'',53,0,25456,0,0,0,0,1,0,0,0,0,0,0,0,'Vision of Kaganishu - On Just Summoned - Start WP'),
(25456,0,1,0,40,0,100,512,2,25456,0,0,0,'',80,2545600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Vision of Kaganishu - On Reached WP2 - Run Script'),
(25456,0,2,0,61,0,100,512,0,0,0,0,0,'',50,187679,14,0,0,0,0,8,0,0,0,4528.17,5678.6,82.2334,0.628317,'Vision of Kaganishu - On Just Summoned - Spawn Blue aura, short column, scale 6');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25457 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25457,0,0,0,38,0,100,0,1,1,0,0,0,'',11,45581,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vision of Magmoth Shaman - On Data Set - Cast Spirit Shackle');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25475 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25475,0,0,0,1,0,100,0,10000,30000,270000,330000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mobu - Out Of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25629 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25629,0,0,1,54,0,100,512,0,0,0,0,0,'',53,1,25629,0,0,0,2,1,0,0,0,0,0,0,0,'Lord Kryxix - On Just Summoned - Start Waypoint'),
(25629,0,1,0,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Kryxix - On Just Summoned - Say Line 0'),
(25629,0,2,0,40,0,100,0,4,25629,0,0,0,'',49,0,0,0,0,0,0,21,80,0,0,0,0,0,0,'Lord Kryxix - On Waypoint 4 Reached - Start Attacking');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25730 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25730,0,4,5,61,0,100,512,0,0,0,0,0,'',12,25751,1,300000,0,0,0,1,0,0,0,0,0,0,0,'En\'kilah Necrolord - On data 0 1 set - Change entry to High Overlord Saurfang'),
(25730,0,3,4,38,0,100,512,5,1,0,0,0,'',66,0,0,0,0,0,0,19,25618,10,0,0,0,0,0,'En\'kilah Necrolord - On data 0 1 set - Turn to'),
(25730,0,2,0,61,0,100,512,0,0,0,0,0,'',45,0,4,0,0,0,0,19,25618,10,0,0,0,0,0,'En\'kilah Necrolord - On reached WP1 - Set data 0 4 Varidus the Flenser'),
(25730,0,1,2,40,0,100,512,2,25730,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'En\'kilah Necrolord - On reached WP1 - Set home position'),
(25730,0,0,0,11,0,100,512,0,0,0,0,0,'',53,0,25730,0,0,0,0,1,0,0,0,0,0,0,0,'En\'kilah Necrolord - On spawn - Start WP movement'),
(25730,0,5,6,61,0,100,512,0,0,0,0,0,'',100,1,0,0,0,0,0,19,25751,0,0,0,0,0,0,'En\'kilah Necrolord - On data 0 1 set - Change entry to High Overlord Saurfang'),
(25730,0,6,0,61,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'En\'kilah Necrolord - On data 0 1 set - Change entry to High Overlord Saurfang');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25769 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25769,0,0,0,54,0,100,512,0,0,0,0,0,'',11,45979,2,0,0,0,0,1,0,0,0,0,0,0,0,'Small Elemental - On Just Summoned - Cast Elemental Beam'),
(25769,0,1,2,1,0,100,513,8000,8000,0,0,0,'',28,45979,2,0,0,0,0,1,0,0,0,0,0,0,0,'Small Elemental - OOC (8 Sec) - Remove Aura'),
(25769,0,2,0,61,0,100,513,0,0,0,0,0,'',90,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Small Elemental - OOC (8 Sec) - Set Bytes 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25849 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25849,0,0,0,25,0,100,512,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist - On Reset Set Phase 1'),
(25849,0,1,2,20,1,100,0,11894,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fezzix Geartwist -  - On Quest Reward (Patching Up) - Say Line 1'),
(25849,0,2,0,61,1,100,512,0,0,0,0,0,'',80,2584900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist -  - On Quest Reward (Patching Up) - Run Script'),
(25849,0,3,0,40,2,100,512,11,25849,0,0,0,'',80,2584901,2,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist -  - On Reached WP11 - Run Script (Phase 2)'),
(25849,0,4,5,40,2,100,512,12,25849,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist -  - On Reached WP12 - Set Phase 1'),
(25849,0,5,0,61,0,100,512,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.06662,'Fezzix Geartwist -  - On Reached WP12 - Set Orientation');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25945 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25945,0,0,0,25,0,100,0,0,0,0,0,0,'',11,47123,0,0,0,0,0,1,0,0,0,0,0,0,0,'FK - On spawn - Cast summon scorchling');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25983 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25983,0,0,0,25,0,100,512,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dorain Frosthoof - On Reset Set Phase 1'),
(25983,0,1,2,20,1,100,0,11893,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dorain Frosthoof -  - On Quest Reward (The Power of the Elements) - Say Line 1'),
(25983,0,2,0,61,1,100,512,0,0,0,0,0,'',80,2598300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dorain Frosthoof -  - On Quest Reward (The Power of the Elements) - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=26097 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26097,0,0,0,1,0,100,1,1000,1000,0,0,0,'',11,35426,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fizzcrank Gnome Ghost - OOC (No Repeat) - Cast Arcane Explosion Visual'),
(26097,0,1,0,54,0,100,512,0,0,0,0,0,'',11,32423,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fizzcrank Gnome Ghost - On Just Summoned - Cast Blue Radiation');
DELETE FROM `smart_scripts` WHERE `entryorguid`=26445 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26445,0,0,0,38,0,100,0,1,1,0,0,0,'',84,0,0,0,0,0,0,21,10,0,0,0,0,0,0,'Rune Plate - On Data Set - Simple Talk Group 0'),
(26445,0,1,0,38,0,100,0,2,2,0,0,0,'',84,1,0,0,0,0,0,21,10,0,0,0,0,0,0,'Rune Plate - On Data Set - Simple Talk Group 1'),
(26445,0,2,0,38,0,100,0,3,3,0,0,0,'',84,2,0,0,0,0,0,21,10,0,0,0,0,0,0,'Rune Plate - On Data Set - Simple Talk Group 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27017 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27017,0,0,0,38,0,100,512,0,1,4000,4000,0,'',80,2701700,2,0,0,0,0,1,0,0,0,0,0,0,0,'Depleted War Golem - On Data Set 0 1 - Actionlist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27141 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27141,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,27141,1,0,0,1,1,0,0,0,0,0,0,0,'Librarian Hamilton - On Reset - Start Waypoint'),
(27141,0,1,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Librarian Hamilton - On Gossip Hello - Pause Waypoint'),
(27141,0,2,0,40,0,100,0,1,27141,0,0,0,'',54,60000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Librarian Hamilton - On Waypoint 1 Reached - Pause Waypoint'),
(27141,0,3,0,40,0,100,0,2,27141,0,0,0,'',80,2714100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Librarian Hamilton - On Waypoint 2 Reached - Run Script'),
(27141,0,4,0,40,0,100,0,3,27141,0,0,0,'',54,60000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Librarian Hamilton - On Waypoint 3 Reached - Pause Waypoint'),
(27141,0,5,6,40,0,100,0,4,27141,0,0,0,'',80,2714100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Librarian Hamilton - On Waypoint 4 Reached - Run Script'),
(27141,0,6,0,61,0,100,0,4,27141,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.15815,'Librarian Hamilton - On Waypoint 4 Reached - Set Orientation 3,15815');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27166 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27166,0,0,0,22,0,100,0,101,0,0,0,0,'',11,48249,1,0,0,0,0,7,0,0,0,0,0,0,0,'The Brewmaiden - Received Emote 101 - Cast \'Brewfest Brew Toss\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27299 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27299,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,27299,1,0,0,1,1,0,0,0,0,0,0,0,'Initiate Greer - On Reset - Start Waypoint'),
(27299,0,1,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Gossip Hello - Pause Waypoint'),
(27299,0,2,3,40,0,100,0,5,27299,0,0,0,'',80,2729900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Waypoint 5 Reached - Run Script'),
(27299,0,3,0,61,0,100,0,5,27299,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,2.76692,'Initiate Greer - On Waypoint 5 Reached - Set Orientation 2,76692'),
(27299,0,4,5,40,0,100,0,11,27299,0,0,0,'',80,2729901,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Waypoint 11 Reached - Run Script'),
(27299,0,5,0,61,0,100,0,11,27299,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.84897,'Initiate Greer - On Waypoint 11 Reached - Set Orientation 5,84897');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27300 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27300,0,0,1,38,0,100,0,1,1,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Vernon - On Data Set 1 1 - Set Rooted On'),
(27300,0,1,0,61,0,100,0,1,1,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Vernon - On Data Set 1 1 - Set Emote State 0'),
(27300,0,2,0,38,0,100,0,2,2,0,0,0,'',66,0,0,0,0,0,0,10,95581,27299,0,0,0,0,0,'Initiate Vernon - On Data Set 2 2 - Set Orientation Closest Creature \'Initiate Greer\''),
(27300,0,3,0,38,0,100,0,3,3,0,0,0,'',11,48254,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Vernon - On Data Set 3 3 - Cast \'Prototype Neural Needle Impact\''),
(27300,0,4,0,38,0,100,0,4,4,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Vernon - On Data Set 4 4 - Set Rooted Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27301 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27301,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,27301,1,0,0,1,1,0,0,0,0,0,0,0,'Apprentice Trotter - On Reset - Start Waypoint'),
(27301,0,1,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apprentice Trotter - On Gossip Hello - Pause Waypoint'),
(27301,0,2,3,40,0,100,0,3,27301,0,0,0,'',80,2730100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apprentice Trotter - On Waypoint 3 Reached - Run Script'),
(27301,0,3,0,61,0,100,0,3,27301,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.20907,'Apprentice Trotter - On Waypoint 3 Reached - Set Orientation 5,20907'),
(27301,0,4,5,40,0,100,0,5,27301,0,0,0,'',80,2730100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apprentice Trotter - On Waypoint 5 Reached - Run Script'),
(27301,0,5,0,61,0,100,0,5,27301,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,6.1162,'Apprentice Trotter - On Waypoint 5 Reached - Set Orientation 6,1162'),
(27301,0,6,7,40,0,100,0,8,27301,0,0,0,'',80,2730100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apprentice Trotter - On Waypoint 8 Reached - Run Script'),
(27301,0,7,0,61,0,100,0,8,27301,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,6.10835,'Apprentice Trotter - On Waypoint 8 Reached - Set Orientation 6,10835');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27302 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27302,0,1,0,34,0,100,0,2,3,0,0,0,'',80,2730200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Park - On Reached Point 3 - Run Script'),
(27302,0,0,0,34,0,100,0,2,1,0,0,0,'',80,2730200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Park - On Reached Point 1 - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27364 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27364,0,2,0,34,0,100,0,2,23,0,0,0,'',1,4,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Jimmy the Stable Boy - On Reached Point 23 - Say Line 4'),
(27364,0,1,0,34,0,100,0,2,9,0,0,0,'',80,2736401,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jimmy the Stable Boy - On Reached Point 9 - Run Script'),
(27364,0,0,0,34,0,100,0,2,1,0,0,0,'',80,2736400,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jimmy the Stable Boy - On Reached Point 1 - Run Script'),
(27364,0,3,0,34,0,100,0,2,27,0,0,0,'',28,48478,0,0,0,0,0,10,98139,27365,0,0,0,0,0,'Jimmy the Stable Boy - On Reached Point 27 - Remove Aura \'Transform - Stabled Pet Appearance\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27663 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27663,0,0,0,54,0,100,512,0,0,0,0,0,'',11,49290,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warhead Explosion Bunny - Just Summoned - Cast \'Torpedo Explosion\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27726 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27726,0,0,0,1,0,100,1,6000,6000,1,1,0,'',1,0,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Gorgonna - Out of Combat - Say Line 0 (Phase 1)'),
(27726,0,1,0,52,0,100,0,0,27726,0,0,0,'',1,1,18000,0,0,0,0,1,0,0,0,0,0,0,0,'Gorgonna - On Text 0 Over - Say Line 1 (Phase 1)'),
(27726,0,2,0,52,0,100,0,1,27726,0,0,0,'',1,2,15000,0,0,0,0,1,0,0,0,0,0,0,0,'Gorgonna - On Text 1 Over - Say Line 2 (Phase 1)'),
(27726,0,3,0,52,0,100,0,2,27726,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gorgonna - On Text 2 Over - Say Line 3 (Phase 1)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28115 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28115,0,0,1,54,0,100,512,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Soo-holu <Will of the Titans> - On Just Summoned - Set Passive'),
(28115,0,1,0,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Soo-holu <Will of the Titans> - On Just Summoned - Say');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28116 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28116,0,0,1,54,0,100,512,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kartak the Abominable - On Just Summoned - Set Passive'),
(28116,0,1,0,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kartak the Abominable - On Just Summoned - Say');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28121 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28121,0,18,0,4,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Aggro - Set Event Phase 0 (Phase 2) (No Repeat)'),
(28121,0,17,0,1,0,100,512,10000,10000,10000,10000,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - Out of Combat - Set Event Phase 2 (Phase 2) (No Repeat)'),
(28121,0,16,0,8,2,100,512,51642,0,40000,70000,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Spellhit \'Spearborn Encampment Aura\' - Say Line 4 (Phase 2) (No Repeat)'),
(28121,0,15,0,8,0,100,512,53163,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Spellhit \'Dessawn Retainer\' - Despawn Instant (Phase 2) (No Repeat)'),
(28121,0,14,0,1,0,100,512,3000,3000,3000,3000,0,'',11,52119,2,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Respawn - Cast \'Jaloot\'s Intensity\' (Phase 2) (No Repeat)'),
(28121,0,13,0,8,0,100,512,51639,0,45000,70000,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Spellhit \'Rainspeaker Canopy Aura\' - Say Line 3 (Phase 2) (No Repeat)'),
(28121,0,12,0,1,0,100,512,10000,40000,45000,90000,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - Out of Combat - Say Line 2 (Phase 2) (No Repeat)'),
(28121,0,11,0,5,0,100,512,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Killed Unit - Say Line 1 (Phase 2) (No Repeat)'),
(28121,0,10,0,11,0,100,512,0,0,0,0,0,'',8,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Respawn - Set Reactstate Defensive (Phase 2) (No Repeat)'),
(28121,0,9,0,2,0,100,512,0,30,30000,45000,0,'',11,52969,2,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - Between 0-30% Health - Cast \'Energy Siphon\' (Phase 2) (No Repeat)'),
(28121,0,8,0,0,0,100,512,7000,15000,20000,25000,0,'',11,52964,2,0,0,0,0,5,0,0,0,0,0,0,0,'Jaloot - In Combat - Cast \'Spark Frenzy\' (Phase 2) (No Repeat)'),
(28121,0,7,0,0,0,100,512,5000,8000,15000,18000,0,'',11,52944,2,0,0,0,0,5,0,0,0,0,0,0,0,'Jaloot - In Combat - Cast \'Lightning Strike\' (Phase 2) (No Repeat)'),
(28121,0,6,0,0,0,100,512,9000,15000,20000,25000,0,'',11,52943,2,0,0,0,0,5,0,0,0,0,0,0,0,'Jaloot - In Combat - Cast \'Lightning Whirl\' (Phase 2) (No Repeat)'),
(28121,0,4,0,38,0,100,512,1,1,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Data Set 1 1 - Say Line 5 (Phase 2) (No Repeat)'),
(28121,0,3,0,1,0,100,512,3000,3000,3000,3000,0,'',11,51623,2,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Respawn - Cast \'Sholazar Guardian Heartbeat\' (Phase 2) (No Repeat)'),
(28121,0,2,0,1,0,100,512,3000,3000,3000,3000,0,'',11,51793,2,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Respawn - Cast \'Gorloc Location Periodic\' (Phase 2) (No Repeat)'),
(28121,0,1,0,61,0,100,512,0,0,0,0,0,'',80,2812000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Spellhit \'Digging for Treasure Ping\' - Run Script (Phase 2) (No Repeat)'),
(28121,0,0,1,8,2,100,512,51420,0,15000,15000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jaloot - On Spellhit \'Digging for Treasure Ping\' - Say Line 0 (Phase 2) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28122 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28122,0,4,0,0,0,100,512,0,5000,20000,30000,0,'',11,52974,2,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - In Combat - Cast \'Vicious Roar\' (Phase 2) (No Repeat)'),
(28122,0,3,0,1,0,100,512,3000,3000,3000,3000,0,'',11,51623,2,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Respawn - Cast \'Sholazar Guardian Heartbeat\' (Phase 2) (No Repeat)'),
(28122,0,2,0,1,0,100,512,3000,3000,3000,3000,0,'',11,51793,2,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Respawn - Cast \'Gorloc Location Periodic\' (Phase 2) (No Repeat)'),
(28122,0,1,0,61,0,100,512,0,0,0,0,0,'',80,2812000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Spellhit \'Digging for Treasure Ping\' - Run Script (Phase 2) (No Repeat)'),
(28122,0,0,1,8,2,100,512,51420,0,15000,15000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Spellhit \'Digging for Treasure Ping\' - Say Line 0 (Phase 2) (No Repeat)'),
(28122,0,5,0,20,0,100,512,12580,0,0,0,0,'',1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Quest \'The Mosswalker Savior\' Finished - Say Line 6 (Phase 2) (No Repeat)'),
(28122,0,6,0,0,0,100,512,0,5000,20000,24000,0,'',11,52973,0,0,0,0,0,2,0,0,0,0,0,0,0,'Moodle - In Combat - Cast \'Frost Breath\' (Phase 2) (No Repeat)'),
(28122,0,7,0,0,0,100,512,9000,15000,20000,25000,0,'',11,52979,0,0,0,0,0,5,0,0,0,0,0,0,0,'Moodle - In Combat - Cast \'Frigid Absorbtion\' (Phase 2) (No Repeat)'),
(28122,0,8,0,0,0,100,512,2000,10000,40000,50000,0,'',11,52972,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - In Combat - Cast \'Dispersal\' (Phase 2) (No Repeat)'),
(28122,0,9,0,2,0,100,512,0,50,60000,60000,0,'',11,52979,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - Between 0-50% Health - Cast \'Frigid Absorbtion\' (Phase 2) (No Repeat)'),
(28122,0,10,0,11,0,100,512,0,0,0,0,0,'',8,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Respawn - Set Reactstate Defensive (Phase 2) (No Repeat)'),
(28122,0,11,0,5,0,100,512,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Killed Unit - Say Line 1 (Phase 2) (No Repeat)'),
(28122,0,12,0,1,0,100,512,10000,40000,45000,90000,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - Out of Combat - Say Line 2 (Phase 2) (No Repeat)'),
(28122,0,13,0,8,0,100,512,51639,0,45000,70000,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Spellhit \'Rainspeaker Canopy Aura\' - Say Line 3 (Phase 2) (No Repeat)'),
(28122,0,14,0,8,0,100,512,53163,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Spellhit \'Dessawn Retainer\' - Despawn Instant (Phase 2) (No Repeat)'),
(28122,0,15,16,8,2,100,512,51644,0,40000,70000,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Spellhit \'Mosswalker Village Aura\' - Say Line 4 (Phase 2) (No Repeat)'),
(28122,0,16,0,61,0,100,512,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Spellhit \'Digging for Treasure Ping\' - Set Reactstate Passive (Phase 2) (No Repeat)'),
(28122,0,17,0,19,0,100,512,12581,0,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Quest \'A Hero\'s Burden\' Taken - Say Line 5 (Phase 2) (No Repeat)'),
(28122,0,18,0,1,0,100,512,10000,10000,10000,10000,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - Out of Combat - Set Event Phase 2 (Phase 2) (No Repeat)'),
(28122,0,19,0,4,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Moodle - On Aggro - Set Event Phase 0 (Phase 2) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28182 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28182,0,0,0,54,0,100,512,0,0,0,0,0,'',53,1,28182,0,0,0,0,1,0,0,0,0,0,0,0,'Dusk - On Just Summoned - Start Waypoint'),
(28182,0,1,0,40,0,100,512,21,28182,0,0,0,'',41,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dusk - On Waypoint 21 Reached - Despawn Instant'),
(28182,0,2,0,54,0,100,512,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dusk - On Just Summoned - Set Reactstate Passive'),
(28182,0,3,0,28,0,100,512,0,0,0,0,0,'',41,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dusk - On Passenger Removed - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28192 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28192,0,0,0,54,0,100,512,0,0,0,0,0,'',80,2819200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Machine - On summon - Action List'),
(28192,0,1,0,40,0,100,512,1,0,0,0,0,'',80,2819201,2,0,0,0,0,1,0,0,0,0,0,0,0,'Machine - on wp end - ActionList'),
(28192,0,2,0,40,0,100,512,2,0,0,0,0,'',80,2798700,2,0,0,0,0,10,121090,27987,0,0,0,0,0,'@Machine - On WP2 - Actionlist'),
(28192,0,3,0,40,0,100,512,3,0,0,0,0,'',80,2819202,2,0,0,0,0,1,0,0,0,0,0,0,0,'@Machine - On spellHit - Actionlist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28215 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28215,0,20,0,8,2,100,512,51843,0,6000,10000,0,'',11,51959,0,0,0,0,0,19,28161,5,0,0,0,0,0,'Dajik the Wasp Hunter - On Spellhit \'Chicken Location Ping\' - Cast \'Chicken Net\''),
(28215,0,19,0,8,2,100,512,51649,0,40000,70000,0,'',1,9,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Spellhit \'Lifeblood Pillar Aura\' - Say Line 9'),
(28215,0,18,0,1,0,100,512,10000,40000,45000,90000,0,'',1,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - Out of Combat - Say Line 8'),
(28215,0,17,0,8,2,100,512,51645,0,40000,70000,0,'',1,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Spellhit \'Skyreach Pillar Aura\' - Say Line 7'),
(28215,0,15,0,4,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Aggro - Set Event Phase 0'),
(28215,0,16,0,52,0,100,512,4,28215,0,0,0,'',1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Text 4 Over - Say Line 6'),
(28215,0,14,0,1,0,100,512,10000,10000,10000,10000,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - Out of Combat - Set Event Phase 2'),
(28215,0,13,0,38,0,100,512,1,2,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Data Set 1 2 - Say Line 5'),
(28215,0,12,0,38,0,100,512,1,1,0,0,0,'',1,4,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Data Set 1 1 - Say Line 4'),
(28215,0,11,0,1,0,100,512,3000,3000,3000,3000,0,'',11,51623,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Respawn - Cast \'Sholazar Guardian Heartbeat\''),
(28215,0,5,0,2,0,100,512,0,30,60000,60000,0,'',11,54206,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - Between 0-30% Health - Cast \'Mend\''),
(28215,0,6,0,5,0,100,512,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Killed Unit - Say Line 1'),
(28215,0,8,0,1,0,100,512,10000,40000,45000,90000,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - Out of Combat - Say Line 2'),
(28215,0,9,0,8,2,100,512,51651,0,40000,70000,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Spellhit \'Sapphire Hive Aura\' - Say Line 3'),
(28215,0,10,0,1,0,100,512,3000,3000,3000,3000,0,'',11,51792,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Respawn - Cast \'Wolvar Location Periodic\''),
(28215,0,2,0,8,0,100,512,53163,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Spellhit \'Dessawn Retainer\' - Despawn Instant'),
(28215,0,3,0,0,0,100,512,3000,6000,8000,12000,0,'',11,54195,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - In Combat - Cast \'Earth\'s Wrath\''),
(28215,0,4,0,0,0,100,512,5000,8000,15000,20000,0,'',11,54193,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - In Combat - Cast \'Earth\'s Fury\''),
(28215,0,0,0,11,0,100,512,0,0,0,0,0,'',8,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Respawn - Set Reactstate Defensive'),
(28215,0,1,0,8,0,100,512,51234,0,45000,70000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dajik the Wasp Hunter - On Spellhit \'Frenzyheart Hill Aura\' - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28256 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28256,0,0,0,11,0,100,512,0,0,0,0,0,'',80,2825600,0,0,0,0,0,1,0,0,0,0,0,0,0,'Voice of Nozronn - On Respawn - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28273 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28273,0,0,1,38,0,100,512,1,1,0,0,0,'',45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Arranged Crystal Formation Bunny - On Data Set 1 1 - Set Data 1 0'),
(28273,0,1,2,61,0,100,512,0,0,0,0,0,'',11,51150,2,0,0,0,0,1,0,0,0,0,0,0,0,'Arranged Crystal Formation Bunny - On Data Set 1 1 - Cast \'Crystal Shatter Visual\''),
(28273,0,2,3,61,0,100,512,0,0,0,0,0,'',11,51172,2,0,0,0,0,1,0,0,0,0,0,0,0,'Arranged Crystal Formation Bunny - On Data Set 1 1 - Cast \'Lightning to Cloud\''),
(28273,0,3,0,61,0,100,512,0,0,0,0,0,'',70,1,0,0,0,0,0,14,73047,190502,0,0,0,0,0,'Arranged Crystal Formation Bunny - On Data Set 1 1 - Respawn Closest Gameobject \'Arranged Crystal Formation\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28391 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28391,0,0,0,38,0,100,0,1,1,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.16204,'Death Knight Initiate - On Data Set 1 1 - Set Orientation 4.16204'),
(28391,0,1,6,38,0,100,0,2,2,0,0,0,'',53,1,28391,0,0,0,0,1,0,0,0,0,0,0,0,'Death Knight Initiate - On Data Set 2 2 - Start Waypoint'),
(28391,0,2,3,40,0,100,0,7,28391,0,0,0,'',54,11000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death Knight Initiate - On Waypoint 7 Reached - Pause Waypoint'),
(28391,0,3,0,61,0,100,0,7,28391,0,0,0,'',80,2839100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death Knight Initiate - On Waypoint 7 Reached - Run Script'),
(28391,0,4,0,40,0,100,0,9,28391,0,0,0,'',41,2000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death Knight Initiate - On Waypoint 9 Reached - Despawn In 2000 ms'),
(28391,0,5,0,25,0,100,0,0,0,0,0,0,'',18,295170,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death Knight Initiate - On Reset - Set Flags Not Attackable & Immune To Players & Stunned'),
(28391,0,6,0,61,0,100,0,2,2,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death Knight Initiate - On Data Set 2 2 - Set Active On');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28394 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28394,0,0,0,38,0,100,0,1,1,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.07005,'Death Knight Initiate - On Data Set 1 1 - Set Orientation 3.07005'),
(28394,0,1,0,25,0,100,0,0,0,0,0,0,'',18,295170,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death Knight Initiate - On Reset - Set Flags Not Attackable & Immune To Players & Stunned');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28514 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28514,0,0,0,54,0,100,512,0,0,0,0,0,'',11,35426,2,0,0,0,0,1,0,0,0,0,0,0,0,'Nalorakk - On Just Summoned - Cast Arcane Explosion Visual');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28515 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28515,0,0,0,54,0,100,512,0,0,0,0,0,'',11,35426,2,0,0,0,0,1,0,0,0,0,0,0,0,'Jan\'alai - On Just Summoned - Cast Arcane Explosion Visual');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28516 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28516,0,0,0,54,0,100,512,0,0,0,0,0,'',11,35426,2,0,0,0,0,1,0,0,0,0,0,0,0,'Akil\'zon - On Just Summoned - Cast Arcane Explosion Visual');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28517 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28517,0,0,0,54,0,100,512,0,0,0,0,0,'',11,35426,2,0,0,0,0,1,0,0,0,0,0,0,0,'Halazzi - On Just Summoned - Cast Arcane Explosion Visual');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28669 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28669,0,0,1,54,0,100,512,0,0,0,0,0,'',11,52191,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flying Fiend - On Just Summoned - Cast \'Scourge Disguise\''),
(28669,0,1,0,61,0,100,512,0,0,0,0,0,'',80,2866900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Flying Fiend - On Just Summoned - Run Script'),
(28669,0,2,0,40,0,100,512,62,28669,0,0,0,'',11,52220,0,0,0,0,0,23,0,0,0,0,0,0,0,'Flying Fiend - On Waypoint 62 Reached - Cast \'Kill Credit\''),
(28669,0,3,0,40,0,100,512,63,28669,0,0,0,'',11,50630,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flying Fiend - On Waypoint 63 Reached - Cast \'Eject All Passengers\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28805 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28805,0,0,0,16,0,100,513,52390,1,2000,2000,0,'',36,28802,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hand of Drakuru - On Friendly Unit Missing Buff \'Charm Drakuru Servant\' - Update Template To \'Servant of Drakuru\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28898 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28898,0,0,0,8,0,100,0,52683,0,0,0,0,'',41,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scarlet Captain - On Spellhit \'Scarlet Ghoul\' - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29021 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29021,0,0,0,54,0,100,512,0,0,0,0,0,'',11,35426,0,0,0,0,0,1,0,0,0,0,0,0,0,'Akil\'zon - On Just Summoned - Cast \'Arcane Explosion Visual\''),
(29021,0,1,0,38,0,100,0,0,1,0,0,0,'',1,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Akil\'zon - On Data Set 0 1 - Say Line 0'),
(29021,0,2,0,38,0,100,512,0,2,0,0,0,'',41,800,0,0,0,0,0,1,0,0,0,0,0,0,0,'Akil\'zon - On Data Set 0 2 - Despawn In 800 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29022 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29022,0,0,1,54,0,100,512,0,0,0,0,0,'',11,35426,0,0,0,0,0,1,0,0,0,0,0,0,0,'Halazzi - On Just Summoned - Cast \'Arcane Explosion Visual\''),
(29022,0,1,0,61,0,100,512,0,0,0,0,0,'',80,2902200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Halazzi - On Just Summoned - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29023 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29023,0,0,0,54,0,100,512,0,0,0,0,0,'',11,35426,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jan\'alai - On Just Summoned - Cast \'Arcane Explosion Visual\''),
(29023,0,1,0,38,0,100,0,0,1,0,0,0,'',1,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Jan\'alai - On Data Set 0 1 - Say Line 0'),
(29023,0,2,0,38,0,100,512,0,2,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jan\'alai - On Data Set 0 2 - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29024 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29024,0,0,0,54,0,100,512,0,0,0,0,0,'',11,35426,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nalorakk - On Just Summoned - Cast \'Arcane Explosion Visual\''),
(29024,0,1,0,38,0,100,0,0,1,0,0,0,'',1,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Nalorakk - On Data Set 0 1 - Say Line 0'),
(29024,0,2,0,38,0,100,512,0,2,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nalorakk - On Data Set 0 2 - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29429 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29429,0,0,0,25,0,100,0,0,0,0,0,0,'',90,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Janks - On Reset - Set Flag Standstate Sit Down'),
(29429,0,1,0,10,0,100,0,1,10,55000,55000,0,'',80,2942900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Janks - Within 0-10 Range Out of Combat LoS - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29475 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29475,0,0,0,25,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Improved Land Mine - On Reset - Start Random Movement'),
(29475,0,1,2,60,0,100,0,0,0,1000,1000,0,'',11,54537,0,0,0,0,0,1,0,0,0,0,0,0,0,'Improved Land Mine - On Update - Cast \'Detonation\''),
(29475,0,2,0,61,0,100,0,0,0,1000,1000,0,'',41,500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Improved Land Mine - On Update - Despawn In 500 ms'),
(29475,0,3,0,5,0,100,0,0,0,0,29618,0,'',11,54693,1,0,0,0,0,21,50,0,0,0,0,0,0,'Improved Land Mine - On Killed Unit - Update Quest Kill Credit for \'A Delicate Touch\' or \'Overstock\''),
(29475,0,4,0,5,0,100,0,0,0,0,29619,0,'',11,54693,1,0,0,0,0,21,50,0,0,0,0,0,0,'Improved Land Mine - On Killed Unit - Update Quest Kill Credit for \'A Delicate Touch\' or \'Overstock\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29679 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29679,0,0,0,27,0,100,512,0,0,0,0,0,'',53,1,29679,0,0,1,0,1,0,0,0,0,0,0,0,'Hyldsmeet Proto-Drake -  ON PASSENGER_BOARDED - Start waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29724 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29724,0,0,0,1,0,100,0,2000,45000,60000,60000,0,'',80,2972400,0,0,0,0,0,1,0,0,0,0,0,0,0,'Library Guardian - Out of Combat - Run Script'),
(29724,0,1,0,4,0,100,0,0,0,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Library Guardian - On Aggro - Set Rooted Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29805 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29805,0,0,0,1,0,100,1,0,0,0,0,0,'',11,55244,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captive Proto Drake Beam Bunny - OCC - Cast \'Proto Drake Chain Channel\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29809 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29809,0,0,0,1,0,100,0,3000,30000,30000,30000,0,'',11,55524,0,0,0,0,0,1,0,0,0,0,0,0,0,'Son of Hodir - Out of Combat - Cast \'Hurl Ice Club2\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29863 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29863,0,0,0,54,0,100,512,0,0,0,0,0,'',80,2986300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Persistence - On Just Summoned - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30093 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30093,0,0,0,11,0,100,512,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Yggdras Worm - On Respawn - Set Faction 14');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30108 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30108,0,0,0,27,0,100,512,0,0,0,0,0,'',53,1,30108,0,0,0,0,1,0,0,0,0,0,0,0,'Stormcrest Eagle - On Passenger Boarded - Start Waypoint'),
(30108,0,1,0,40,0,100,512,1,30108,0,0,0,'',1,0,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 1 Reached - Say Line 0'),
(30108,0,2,0,40,0,100,512,2,30108,0,0,0,'',1,1,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 2 Reached - Say Line 1'),
(30108,0,3,0,40,0,100,512,4,30108,0,0,0,'',1,2,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 4 Reached - Say Line 2'),
(30108,0,4,0,40,0,100,512,6,30108,0,0,0,'',1,3,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 6 Reached - Say Line 3'),
(30108,0,5,0,40,0,100,512,8,30108,0,0,0,'',1,4,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 8 Reached - Say Line 4'),
(30108,0,6,0,40,0,100,512,10,30108,0,0,0,'',1,5,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 10 Reached - Say Line 5'),
(30108,0,7,0,40,0,100,512,12,30108,0,0,0,'',1,6,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 12 Reached - Say Line 6'),
(30108,0,8,0,40,0,100,512,14,30108,0,0,0,'',1,7,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 14 Reached - Say Line 7'),
(30108,0,9,0,40,0,100,512,16,30108,0,0,0,'',1,8,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 16 Reached - Say Line 8'),
(30108,0,10,0,40,0,100,512,18,30108,0,0,0,'',1,9,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 18 Reached - Say Line 9'),
(30108,0,12,0,40,0,100,512,22,30108,0,0,0,'',1,10,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 22 Reached - Say Line 10'),
(30108,0,13,0,40,0,100,512,24,30108,0,0,0,'',1,11,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 24 Reached - Say Line 11'),
(30108,0,14,0,40,0,100,512,25,30108,0,0,0,'',1,12,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 25 Reached - Say Line 12'),
(30108,0,15,0,40,0,100,512,26,30108,0,0,0,'',1,13,0,0,0,0,0,19,30401,10,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 26 Reached - Say Line 13'),
(30108,0,16,0,40,0,100,512,28,30108,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormcrest Eagle - On Waypoint 28 Reached - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30124 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30124,0,0,0,54,0,100,513,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Snorri - On Just Summoned - Say Line 0 (Phase 1) (No Repeat) (Dungeon)'),
(30124,0,1,0,60,0,100,512,30000,60000,30000,60000,0,'',11,32951,0,0,0,0,0,1,0,0,0,0,0,0,0,'Snorri - On Update - Cast \'Sleeping Sleep\' (Phase 1) (No Repeat) (Dungeon)'),
(30124,0,2,0,8,0,100,512,56755,0,0,0,0,'',11,56754,0,0,0,0,0,23,0,0,0,0,0,0,0,'Snorri - On Spellhit \'KC toTarget Master\' - Cast \'Kill Credit, Seething Revenant\' (Phase 1) (No Repeat) (Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30208 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30208,0,0,0,54,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,21,30,0,0,0,0,0,0,'Stormforged Ambusher - Just summoned - Start attack');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30219 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30219,0,0,1,54,0,100,512,0,0,0,0,0,'',87,3021900,3021901,3021902,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Just Summoned - Run Random Script'),
(30219,0,1,2,61,0,100,512,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Just Summoned - Set Run On'),
(30219,0,2,0,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Just Summoned - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30393 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30393,0,0,1,54,0,100,512,0,0,0,0,0,'',53,1,3039300,0,0,1,0,1,0,0,0,0,0,0,0,'Veranus - JustSummoned - Start WP'),
(30393,0,1,0,61,0,100,512,0,0,0,0,0,'',18,33554432,0,0,0,1,0,1,0,0,0,0,0,0,0,'Veranus - JustSummoned - Set unit_flag not selectable'),
(30393,0,2,0,40,0,100,512,2,0,0,0,0,'',11,50630,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veranus - On waypoint 2 - Eject passenger');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30420 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30420,0,0,0,38,0,100,0,1,1,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,8609.17,-636.666,967.317,2.12401,'Veranus - On Data Set 1 1 - move to pos'),
(30420,0,1,2,38,0,100,0,2,2,0,0,0,'',11,34427,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veranus - On Data Set 2 2 - Cast Ethereal Teleport'),
(30420,0,2,0,61,0,100,512,0,0,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veranus - On Data Set 2 2 - Despawn After 1 Seconds'),
(30420,0,3,0,1,0,100,512,160000,160000,160000,160000,0,'',70,0,0,0,0,0,0,10,15813,30399,0,0,0,0,0,'Veranus - Ooc - respawn target');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30423 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30423,0,0,0,2,0,100,513,0,30,0,0,0,'',11,56732,2,0,0,0,0,1,0,0,0,0,0,0,0,'Disembodied Jormungar - On 30% HP - Summon Arngrim'),
(30423,0,1,2,38,0,100,512,1,1,0,0,0,'',11,56731,2,0,0,0,0,27,0,0,0,0,0,0,0,'Disembodied Jormungar - On Spellhit - Cast Kill Credit'),
(30423,0,2,0,61,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disembodied Jormungar - Linked with Previous Event - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30429 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30429,0,0,1,38,0,100,0,2,2,0,0,0,'',11,34427,0,0,0,0,0,1,0,0,0,0,0,0,0,'Runeforged Servant <Servant of Loken> - On Data Set 2 2 - Cast Ethereal Teleport'),
(30429,0,1,2,61,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,10,15813,30399,0,0,0,0,0,'Runeforged Servant <Servant of Loken> - On Data Set 2 2 - Despawn After 1 Seconds'),
(30429,0,2,3,61,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,19,30396,30,0,0,0,0,0,'Runeforged Servant <Servant of Loken> - On Data Set 2 2 - Despawn After 1 Seconds'),
(30429,0,3,0,61,0,100,512,0,0,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Runeforged Servant <Servant of Loken> - On Data Set 2 2 - Despawn After 1 Seconds');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30477 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30477,0,0,0,54,0,100,512,0,0,0,0,0,'',80,3047700,2,0,0,0,0,1,0,0,0,0,0,0,0,'D16 Propelled Delivery Device - Just summoned - Run script'),
(30477,0,1,2,40,0,100,512,18,30477,0,0,0,'',11,50630,0,0,0,0,0,1,0,0,0,0,0,0,0,'D16 Propelled Delivery Device - On WP 18 reached - Spellcast Eject All Passengers'),
(30477,0,2,0,61,0,100,512,0,0,0,0,0,'',11,42895,0,0,0,0,0,23,0,0,0,0,0,0,0,'D16 Propelled Delivery Device - On WP 18 reached - Spellcast Cosmetic - Combat Knockdown Foe'),
(30477,0,3,0,40,0,100,512,24,30477,0,0,0,'',41,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'D16 Propelled Delivery Device - On WP 24 reached - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30479 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30479,0,0,0,54,0,100,512,0,0,0,0,0,'',80,3047900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Stormhoof\'s Spirit - Just summoned - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30487 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30487,0,0,0,54,0,100,512,0,0,0,0,0,'',80,3048700,2,0,0,0,0,1,0,0,0,0,0,0,0,'D16 Propelled Delivery Device - Just summoned - Run script'),
(30487,0,1,2,40,0,100,512,13,30487,0,0,0,'',11,50630,0,0,0,0,0,1,0,0,0,0,0,0,0,'D16 Propelled Delivery Device - On WP 13 reached - Spellcast Eject All Passengers'),
(30487,0,2,0,61,0,100,512,0,0,0,0,0,'',11,42895,0,0,0,0,0,23,0,0,0,0,0,0,0,'D16 Propelled Delivery Device - On WP 13 reached - Spellcast Cosmetic - Combat Knockdown Foe'),
(30487,0,3,0,40,0,100,512,17,30487,0,0,0,'',41,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'D16 Propelled Delivery Device - On WP 17 reached - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30665 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30665,0,8,0,2,0,100,7,0,15,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Mage Hunter - Between 0-15% Health - Flee For Assist (No Repeat) (Dungeon)'),
(30665,0,7,0,9,4,100,4,0,0,2400,3800,0,'',11,20829,64,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Mage Hunter - Combat CMC - Cast \'Arcane Bolt\' (Phase 3) (Heroic Dungeon)'),
(30665,0,6,0,9,4,100,2,0,0,2400,3800,0,'',11,13748,64,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Mage Hunter - Combat CMC - Cast \'Arcane Bolt\' (Phase 3) (Normal Dungeon)'),
(30665,0,5,0,9,2,100,4,0,0,2400,3800,0,'',11,20823,64,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Mage Hunter - Combat CMC - Cast \'Fireball\' (Phase 2) (Heroic Dungeon)'),
(30665,0,4,0,9,2,100,2,0,0,2400,3800,0,'',11,12466,64,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Mage Hunter - Combat CMC - Cast \'Fireball\' (Phase 2) (Normal Dungeon)'),
(30665,0,3,0,0,1,100,4,0,0,2400,3800,0,'',11,20822,64,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Mage Hunter - Combat CMC - Cast \'Frostbolt\' (Phase 1) (Heroic Dungeon)'),
(30665,0,2,0,0,1,100,2,0,0,2400,3800,0,'',11,15043,64,0,0,0,0,2,0,0,0,0,0,0,0,'Veteran Mage Hunter - Combat CMC - Cast \'Frostbolt\' (Phase 1) (Normal Dungeon)'),
(30665,0,1,0,4,0,100,518,0,0,0,0,0,'',30,1,2,3,0,0,0,1,0,0,0,0,0,0,0,'Veteran Mage Hunter - Aggro - Set Random Phase(1, 2, 3) (Dungeon)'),
(30665,0,0,0,1,0,100,7,1000,1000,0,0,0,'',11,58040,0,0,0,0,0,1,0,0,0,0,0,0,0,'Veteran Mage Hunter - Out of Combat - Cast \'Destroy Door Seal\' (Dungeon)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30736 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30736,0,0,1,54,0,100,512,0,0,0,0,0,'',75,57806,0,0,0,0,0,1,0,0,0,0,0,0,0,'Released Soul - Just summoned - Add aura'),
(30736,0,1,2,61,0,100,512,0,0,0,0,0,'',4,37,0,0,0,0,0,1,0,0,0,0,0,0,0,'Released Soul - Just summoned - Play sound'),
(30736,0,2,3,61,0,100,512,0,0,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Released Soul - Just summoned - Set run off'),
(30736,0,3,0,61,0,100,512,0,0,0,0,0,'',114,0,0,0,0,0,0,1,0,0,0,0,0,40,0,'Released Soul - Just summoned - Rise up'),
(30736,0,4,0,54,0,100,512,0,0,0,0,0,'',41,10000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Released Soul - Just summoned - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30835 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30835,0,0,0,54,0,100,512,0,0,0,0,0,'',69,1,0,0,0,0,0,8,0,0,0,6828.99,3814.68,621.07,0,'Image of a Shadow Cultist - On Just Summoned - Move To Position (Phase 1)'),
(30835,0,1,2,34,0,100,512,0,1,0,0,0,'',66,0,0,0,0,0,0,19,30836,10,0,0,0,0,0,'Image of a Shadow Cultist - On Reached Point 1 - Set Orientation Closest Creature \'Image of Vardmadra\''),
(30835,0,2,0,61,0,100,512,0,0,0,0,0,'',80,3083500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Image of a Shadow Cultist - On Reached Point 1 - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30836 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30836,0,0,0,54,0,100,512,0,0,0,0,0,'',66,0,0,0,0,0,0,19,30835,30,0,0,0,0,0,'Image of Vardmadra - On Just Summoned - Set Orientation Closest Creature \'Image of a Shadow Cultist\''),
(30836,0,1,0,38,0,100,0,0,1,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of Vardmadra - On Data Set 0 1 - Say Line 0'),
(30836,0,2,0,38,0,100,0,0,2,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of Vardmadra - On Data Set 0 2 - Say Line 1'),
(30836,0,3,0,38,0,100,0,0,3,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of Vardmadra - On Data Set 0 3 - Say Line 2'),
(30836,0,4,0,38,0,100,0,0,4,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of Vardmadra - On Data Set 0 4 - Say Line 3'),
(30836,0,5,0,38,0,100,0,0,5,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of Vardmadra - On Data Set 0 5 - Say Line 4'),
(30836,0,6,7,38,0,100,0,0,6,0,0,0,'',11,57884,0,0,0,0,0,23,0,0,0,0,0,0,0,'Image of Vardmadra - On Data Set 0 6 - Cast \'Through the Eye: Kill Credit to Master\''),
(30836,0,7,0,61,0,100,512,0,0,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of Vardmadra - On Data Set 0 6 - Despawn In 1000 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30887 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30887,0,0,0,54,0,100,512,0,0,0,0,0,'',29,3,40,0,0,0,0,7,0,0,0,0,0,0,0,'Scourge Package - On Just Summoned - Start Follow Invoker'),
(30887,0,1,0,54,0,100,512,0,0,0,0,0,'',87,3088700,3088701,3088702,3088703,0,0,1,0,0,0,0,0,0,0,'Scourge Package - On Just Summoned - Run Random Script'),
(30887,0,2,0,38,0,100,512,1,1,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scourge Package - On Data Set 1 1 - Despawn In 1000 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30895 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30895,0,1,0,28,0,100,513,0,0,0,0,0,'',28,58117,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lithe Stalker - On Passenger Removed - Remove Aura Force Reaction: Scourge'),
(30895,0,0,0,27,0,100,513,0,0,0,0,0,'',11,58117,2,0,0,0,0,7,0,0,0,0,0,0,0,'Lithe Stalker - On Passenger Boarded - Cast Force Reaction: Scourge');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30959 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30959,0,0,0,54,0,100,512,0,0,0,0,0,'',80,3095900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Lady Nightswood\'s Moveto Target Bunny - On Just Summoned - Run Script (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=31147 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(31147,0,0,0,54,0,100,0,0,0,0,0,0,'',114,0,0,0,0,0,0,1,0,0,0,0,100,0,0,'Vicious Geist - Is Summoned - Move offset');
DELETE FROM `smart_scripts` WHERE `entryorguid`=31268 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(31268,0,0,0,8,0,100,512,58988,0,0,0,0,'',11,58987,0,0,0,0,0,23,0,0,0,0,0,0,0,'The Prodigal Leader - On Spellhit \'Skeletal Footsoldier Kill Credit Base\' - Cast \'Skeletal Footsoldier Kill Credit\' (No Repeat)'),
(31268,0,1,0,27,0,100,513,0,0,0,0,0,'',45,1,1,0,0,0,0,11,32414,50,0,0,0,0,0,'The Prodigal Leader - On Passenger Boarded - Set Data 1 1 (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=31276 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(31276,0,0,0,54,0,100,513,0,0,0,0,0,'',11,58988,0,0,0,0,0,23,0,0,0,0,0,0,0,'Ghoulish Minion - On Just Summoned - Cast \'Skeletal Footsoldier Kill Credit Base\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=31290 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(31290,0,0,1,54,0,100,512,0,0,0,0,0,'',80,3129000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Darion Morgraine - On Just Summoned - Run Script'),
(31290,0,1,0,61,0,100,512,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darion Morgraine - On Just Summoned - Set Agressive'),
(31290,0,2,0,38,0,100,512,1,1,0,0,0,'',80,3129001,2,0,0,0,0,1,0,0,0,0,0,0,0,'Darion Morgraine - On Data Set - Run Script 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=31301 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(31301,0,0,0,11,0,100,512,0,0,0,0,0,'',80,3130100,2,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Just Summoned - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=31630 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(31630,0,0,0,8,0,100,512,59375,0,0,0,0,'',80,3163000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Skytalon Explosion Bunny - On Spellhit \'Ping Explosion Bunny\' - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=31839 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(31839,0,0,0,62,0,100,0,10120,0,0,0,0,'',11,59779,0,0,0,0,0,7,0,0,0,0,0,0,0,'Rizzy Ratchwiggle - Gossip select - Cast Waiting for Bomber');
DELETE FROM `smart_scripts` WHERE `entryorguid`=31892 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(31892,0,1,0,20,0,100,0,13308,0,0,0,0,'',80,3189200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkspeaker R\'khem - On Quest \'Mind Tricks\' Rewarded - Run Script'),
(31892,0,0,0,11,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,9,24110,0,50,0,0,0,0,'Darkspeaker R\'khem - On Respawn - Set Data 1 1 (ELM General Purpose Bunny Large)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=32184 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(32184,0,0,3,54,0,100,512,0,0,0,0,0,'',53,0,32184,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Just Summoned - Start WP'),
(32184,0,1,2,40,0,100,512,6,32184,0,0,0,'',80,3218400,2,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Reached WP8 - Run Script'),
(32184,0,2,0,61,0,100,512,0,0,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Reached WP8 - Set Home Position'),
(32184,0,3,0,61,0,100,512,0,0,0,0,0,'',102,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Reached WP8 - Switch HP Regen off'),
(32184,0,4,0,38,0,100,512,1,1,0,0,0,'',41,60000,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Data Set - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=32227 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(32227,0,0,0,27,0,100,512,0,0,0,0,0,'',45,1,0,0,0,0,0,19,32225,10,0,0,0,0,0,'Skybreaker Suppression Turret - On Passenger Boarded - Set Data 1 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=32312 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(32312,0,0,0,54,0,100,512,0,0,0,0,0,'',53,0,32312,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - On Just Summoned - Start WP'),
(32312,0,1,0,40,0,100,1,8,32312,0,0,0,'',107,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - On Reached WP1 - Summon Group'),
(32312,0,2,3,40,0,100,513,14,32312,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - On Reached WP9 - Set Home Position'),
(32312,0,3,4,61,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,9,32309,0,200,0,0,0,0,'Highlord Darion Mograine - On Reached WP9 - Set Data 1 1 Ebon Knight'),
(32312,0,4,5,61,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,19,32310,0,0,0,0,0,0,'Highlord Darion Mograine - On Reached WP9 - Set Data 1 1 Thassarian'),
(32312,0,5,6,61,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,19,32311,0,0,0,0,0,0,'Highlord Darion Mograine - On Reached WP9 - Set Data 1 1 Koltira'),
(32312,0,6,7,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,19,32311,0,0,0,0,0,0,'Highlord Darion Mograine - On Reached WP9 - Set Data 1 1 Koltira'),
(32312,0,7,8,61,0,100,512,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - On Reached WP9 - Set Hostile'),
(32312,0,8,10,61,0,100,512,0,0,0,0,0,'',45,3,3,0,0,0,0,9,32175,0,200,0,0,0,0,'Highlord Darion Mograine - On Reached WP9 - Set Data 3 3 Chosen Zealot'),
(32312,0,9,0,7,2,100,512,0,0,0,0,0,'',80,3231200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - On Evade (Phase 2) - Run Script'),
(32312,0,10,0,61,0,100,512,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - On Just Summoned - Set Phase 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=32443 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(32443,0,0,0,54,0,100,512,0,0,0,0,0,'',53,0,32443,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Just Summoned - Start Waypoint'),
(32443,0,1,2,58,0,100,0,1,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Waypoint Finished - Say Line 0'),
(32443,0,2,3,61,0,100,512,0,0,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Waypoint Finished - Set Flag Standstate Kneel'),
(32443,0,3,4,61,0,100,512,0,0,0,0,0,'',12,32446,8,0,0,0,0,8,0,0,0,7837.52,1054.99,421.766,5,'The Lich King - On Waypoint Finished - Summon Creature \'Sindragosa\''),
(32443,0,4,0,61,0,100,512,0,0,0,0,0,'',80,3244300,2,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Waypoint Finished - Run Script'),
(32443,0,5,0,38,0,100,512,1,1,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Data Set 1 1 - Remove Flag Standstate Kneel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=32445 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(32445,0,0,1,54,0,100,512,0,0,0,0,0,'',87,3244500,3244501,3244502,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Just Summoned - Run Random Script'),
(32445,0,1,2,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Just Summoned - Say Line 0'),
(32445,0,2,0,61,0,100,512,0,0,0,0,0,'',11,60059,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Just Summoned - Cast \'Huge Green Splash\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=32446 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(32446,0,0,0,54,0,100,512,0,0,0,0,0,'',53,1,32446,0,0,0,0,1,0,0,0,0,0,0,0,'Sindragosa - On Just Summoned - Start Waypoint'),
(32446,0,1,2,58,0,100,512,1,0,0,0,0,'',45,1,1,0,0,0,0,1,0,0,0,0,0,0,0,'Sindragosa - On Waypoint Finished - Set Data 1 1'),
(32446,0,2,3,61,0,100,512,1,1,0,0,0,'',114,0,0,0,0,0,0,1,0,0,0,0,200,0,0,'Sindragosa - On Waypoint Finished - Move Forward 200 Yards'),
(32446,0,3,0,61,0,100,512,0,0,0,0,0,'',41,15000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sindragosa - On Waypoint Finished - Despawn In 15000 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=32742 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(32742,0,0,1,54,0,100,513,0,0,0,0,0,'',85,60352,0,0,0,0,0,1,0,0,0,0,0,0,0,'Your Corpse - On Just Summoned - Invoker Cast \'Mirror Image\' (No Repeat)'),
(32742,0,1,2,61,0,100,513,0,0,0,0,0,'',44,371,1,0,0,0,0,1,0,0,0,0,0,0,0,'Your Corpse - On Just Summoned - Set Phase 3 (No Repeat)'),
(32742,0,2,0,61,0,100,513,0,0,0,0,0,'',11,29266,0,0,0,0,0,1,0,0,0,0,0,0,0,'Your Corpse - On Just Summoned - Cast \'Permanent Feign Death\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=33761 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(33761,0,0,0,38,0,100,0,1,1,0,0,0,'',11,64201,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elder Brightleaf Image - On Data Set - Cast Sunbeam'),
(33761,0,1,0,38,0,100,0,2,2,0,0,0,'',11,64269,0,0,0,0,0,19,33876,0,0,0,0,0,0,'Elder Brightleaf Image - On Data Set - Cast Hologram Freya Channel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=33861 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(33861,0,0,0,38,0,100,0,1,1,0,0,0,'',11,64229,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elder Ironbranch Image - On Data Set - Cast Iron Roots'),
(33861,0,1,0,38,0,100,0,2,2,0,0,0,'',11,64269,0,0,0,0,0,19,33876,0,0,0,0,0,0,'Elder Ironbranch Image - On Data Set - Cast Hologram Freya Channel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=33862 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(33862,0,0,0,38,0,100,0,1,1,0,0,0,'',11,64228,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elder Stonebark Image - On Data Set - Cast Ground Tremor'),
(33862,0,1,0,38,0,100,0,2,2,0,0,0,'',11,64269,0,0,0,0,0,19,33876,0,0,0,0,0,0,'Elder Stonebark Image - On Data Set - Cast Hologram Freya Channel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=33877 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(33877,0,0,0,38,0,100,0,1,1,0,0,0,'',11,64324,0,0,0,0,0,19,33878,0,0,0,0,0,0,'Sif Image - On Data Set - Cast Hologram Sif Channel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=34320 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(34320,0,0,0,8,0,100,0,65258,0,2000,2000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Venomhide Hatchling - On Spellhit (Feed Venomhide Hatchling) - Say'),
(34320,0,1,0,8,0,100,0,65265,0,2000,2000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Venomhide Hatchling - On Spellhit (Feed Venomhide Hatchling) - Say'),
(34320,0,2,0,8,0,100,0,65200,0,2000,2000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Venomhide Hatchling - On Spellhit (Feed Venomhide Hatchling) - Say');
DELETE FROM `smart_scripts` WHERE `entryorguid`=34505 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(34505,0,0,0,4,0,100,1,0,0,0,0,0,'',39,50,0,0,0,0,0,1,0,0,0,0,0,0,0,'Copperpot Goon - On Aggro - Call For Help'),
(34505,0,1,0,9,0,100,1,0,20,12000,15000,0,'',11,12024,1,0,0,0,0,2,0,0,0,0,0,0,0,'Copperpot Goon - Within 0-20 Range - Cast \'Net\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=34760 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(34760,0,0,0,54,0,100,512,0,0,0,0,0,'',80,3476000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Nightsaber - Just summoned - Action list'),
(34760,0,1,2,40,0,100,512,19,0,0,0,0,'',11,50630,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Nightsaber - on way point reached - Cast eject passengers'),
(34760,0,2,0,61,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Nightsaber - on way point reached - despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=36021 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(36021,0,0,0,22,0,100,0,101,0,0,0,0,'',11,48249,1,0,0,0,0,7,0,0,0,0,0,0,0,'The Brewmaiden - Received Emote 101 - Cast \'Brewfest Brew Toss\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=36812 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(36812,0,0,0,1,0,100,513,5000,5000,0,0,0,'',53,0,36812,0,0,0,0,1,0,0,0,0,0,0,0,'Stormwind Love Boat - OOC - Start WP'),
(36812,0,1,2,40,0,100,512,21,36812,0,0,0,'',11,50630,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormwind Love Boat - On Reached WP21 - Cast Eject All Passengers'),
(36812,0,2,0,61,0,100,512,0,0,0,0,0,'',41,2000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormwind Love Boat - On Reached 19 - Despawn'),
(36812,0,3,4,54,0,100,512,0,0,0,0,0,'',11,70143,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormwind Love Boat - On Just Summoned - Cast Vehicle Test'),
(36812,0,4,0,61,0,100,512,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormwind - Love Boat - On Just Summoned - Set Active'),
(36812,0,5,0,1,0,100,512,0,0,3000,3000,0,'',75,69341,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormwind Love Boat - OOC - Cast Love Boat'),
(36812,0,6,0,23,0,100,512,69342,2,1000,1000,0,'',75,62011,0,0,0,0,0,17,0,20,0,0,0,0,0,'Stormwind Love Boat - On Has Aura (2) - Add Aura'),
(36812,0,7,0,28,0,100,512,0,0,0,0,0,'',28,62011,0,0,0,0,0,17,0,20,0,0,0,0,0,'Stormwind Love Boat - On Pasenger Removed - Remove Aura');
DELETE FROM `smart_scripts` WHERE `entryorguid`=36817 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(36817,0,0,0,1,0,100,0,0,0,20000,20000,0,'',11,69371,0,0,0,0,0,1,0,0,0,0,0,0,0,'[DND] Love Boat Summoner - OOC - Cast Love Boat Summon'),
(36817,0,1,0,11,0,100,512,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'[DND] Love Boat Summoner - On Spawn - Set Active');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37801 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37801,0,0,0,11,0,100,512,0,0,0,0,0,'',80,3780100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Shadows Edge Bunny - On Spawn - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37814 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37814,0,0,0,11,0,100,0,0,0,0,0,0,'',11,46598,0,0,0,0,0,19,37801,0,0,0,0,0,0,'Shadows Edge Axe Bunny - On Spawn - Cast Ride Vehicle Hardcoded');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37826 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37826,0,1,0,61,0,100,0,0,0,0,0,0,'',11,46598,0,0,0,0,0,19,37952,0,0,0,0,0,0,'Light\'s Vengeance - On Spawn - Cast Ride Vehicle Hardcoded'),
(37826,0,0,1,11,0,100,0,0,0,0,0,0,'',11,70606,8,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance - On Spawn - Spawn Light\'s Vengeance Vehicle Bunny 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37827 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37827,0,0,1,38,0,100,512,1,1,0,0,0,'',11,50630,2,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny - On Data Set - Cast Eject All Passengers'),
(37827,0,1,2,61,0,100,512,0,0,0,0,0,'',11,70595,0,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny - On Data Set - Cast Light\'s Vengeance Throw'),
(37827,0,2,0,61,0,100,512,0,0,0,0,0,'',70,300,0,0,0,0,0,20,201937,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny - On Data Set - Despawn Light\'s Vengence');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37832 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37832,0,0,1,38,0,100,512,1,1,300000,300000,0,'',45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lich King Stun Bunny - On Data Set - Set Data'),
(37832,0,1,2,61,0,100,512,0,0,0,0,0,'',11,70583,0,0,0,0,0,12,1,0,0,0,0,0,0,'Lich King Stun Bunny - On Data Set - Cast Lich King Stun'),
(37832,0,2,0,61,0,100,512,0,0,0,0,0,'',12,37857,1,300000,0,0,0,8,0,0,0,4835.08,-586.769,162.005,2.805,'Lich King Stun Bunny - On Data Set - Summon The Lich Kin'),
(37832,0,3,4,38,0,100,0,2,2,0,0,0,'',11,70571,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lich King Stunn Bunny - On Data Set - Cast Holy Zone Visual'),
(37832,0,4,0,61,0,100,0,0,0,0,0,0,'',11,70603,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lich King Stunn Bunny - On Data Set - Cast Summon Light\'s Vengeance'),
(37832,0,5,0,38,0,100,512,3,3,0,0,0,'',28,70571,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lich King Stunn Bunny - On Data Set - Remove Aura Holy Zone Visual');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37857 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37857,0,0,0,54,0,100,512,0,0,0,0,0,'',53,0,37857,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Just Summoned - Start WP'),
(37857,0,1,0,40,0,100,512,11,37857,0,0,0,'',80,3785700,2,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Reached WP11 - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37878 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37878,0,0,0,8,0,100,0,70614,0,10000,15000,0,'',11,70617,0,0,0,0,0,1,0,0,0,0,0,0,0,'AOD Impact Bunny - On Spell Hit(AoD Special)- Cast Summon Ghoul'),
(37878,0,1,0,8,0,100,0,70743,0,10000,15000,0,'',11,70617,0,0,0,0,0,1,0,0,0,0,0,0,0,'AOD Impact Bunny - On Spell Hit(AoD Special - Vegard)- Cast Summon Ghoul');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37893 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37893,0,0,0,54,0,100,512,0,0,0,0,0,'',80,3789300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - On Just Summoned - Run Script'),
(37893,0,1,2,8,0,100,512,70792,0,0,0,0,'',37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - On Spell Hit(Kill Vegard) - Die'),
(37893,0,2,0,61,0,100,512,0,0,0,0,0,'',41,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - On Spell Hit(Kill Vegard) - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37894 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37894,0,0,0,8,0,100,0,70643,0,0,0,0,'',11,70644,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard Bunny - On Spellhit(Zap Vegard Bunny) - Cast Summon Vegard');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37952 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37952,0,0,0,38,0,100,513,1,1,0,0,0,'',80,3795200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny 2 - On Data Set - Run Script'),
(37952,0,1,0,40,0,100,512,8,37952,0,0,0,'',80,3795201,2,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny 2 - On Reached WP8 - Run Script 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37976 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37976,0,0,1,54,0,100,512,0,0,0,0,0,'',11,7398,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - On Just Summoned - Cast Rebirth'),
(37976,0,1,0,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - On Just Summoned - Say Line 0'),
(37976,0,2,3,6,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - On Death - Say Line 1'),
(37976,0,3,4,61,0,100,512,0,0,0,0,0,'',45,2,2,0,0,0,0,19,38001,0,0,0,0,0,0,'Vegard the Unforgiven - On Death - Say Line Set Data 2 2 on Light\'s Vengeance Bunny 2'),
(37976,0,4,0,61,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,20,201937,0,0,0,0,0,0,'Vegard the Unforgiven - On Death - Say Line Set Data 1 1 on Light\'s Vengeance'),
(37976,0,5,0,9,0,100,0,0,10,20000,35000,0,'',11,70866,0,0,0,0,0,7,0,0,0,0,0,0,0,'Vegard the Unforgiven - On Range - Cast Shadow Blast'),
(37976,0,6,0,2,0,100,0,0,30,15000,25000,0,'',11,70886,0,0,0,0,0,2,0,0,0,0,0,0,0,'Vegard the Unforgiven - On Less than 30% HP - Cast Vegard\'s Thirst'),
(37976,0,7,0,0,0,100,0,3000,7000,25000,35000,0,'',11,71003,0,0,0,0,0,2,0,0,0,0,0,0,0,'Vegard the Unforgiven - IC - Cast Vegard\'s Vegard\'s Touch'),
(37976,0,8,9,7,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - On Evade - Say Line 2'),
(37976,0,9,0,61,0,100,512,0,0,0,0,0,'',41,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - On Evade - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=37988 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(37988,0,1,2,25,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.229851,'Zuni Lvl 1 - On Reset - Turn to'),
(37988,0,2,0,61,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zuni Lvl 1 - On Reset - Set Event Phase 1'),
(37988,0,3,4,8,1,100,0,71037,0,0,0,0,'',80,3798800,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zuni Lvl 1 - On Spellhit - Play script'),
(37988,0,4,0,61,0,100,0,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zuni Lvl 1 - On Reset - Set Event Phase 0'),
(37988,0,5,6,40,0,100,0,5,37988,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'S.A.F.E. Operative - On Reached WP5 - Turn to invoker'),
(37988,0,6,7,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'S.A.F.E. Operative - On Reached 5 - Say 1'),
(37988,0,7,8,61,0,100,0,0,0,0,0,0,'',41,20000,0,0,0,0,0,1,0,0,0,0,0,0,0,'S.A.F.E. Operative - On Reached 5 - Despawn in 20 seconds'),
(37988,0,8,0,61,0,100,0,0,0,0,0,0,'',80,3798801,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zuni Lvl 1 - On Reached 5 - Play script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=38001 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(38001,0,0,0,38,0,100,512,4,4,0,0,0,'',11,70862,2,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Bunny 2 - On Data Set - Cast Summon Vegard Skeleton'),
(38001,0,1,2,38,0,100,512,1,1,0,0,0,'',11,70967,2,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Bunny 2 - On Data Set- Cast Summon Light\'s Vengeance III'),
(38001,0,2,0,61,0,100,512,0,0,0,0,0,'',11,70970,0,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Bunny 2 - On Data Set- Cast Hammer Shield'),
(38001,0,3,0,38,0,100,512,2,2,0,0,0,'',28,70970,0,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Bunny 2 - On Data Set- Remove Aura Hammer Shield'),
(38001,0,4,0,38,0,100,512,3,3,0,0,0,'',11,70894,2,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Bunny 2 - On Data Set- Cast Summon Light\'s Vengeance II');
DELETE FROM `smart_scripts` WHERE `entryorguid`=38191 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(38191,0,0,0,11,0,100,512,0,0,0,0,0,'',53,0,37801,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - On Data Set - Set NPC Flags');
DELETE FROM `smart_scripts` WHERE `entryorguid`=38610 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(38610,0,0,0,1,0,100,513,0,0,0,0,0,'',11,72469,2,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Alexandros Mograine - Out of Combat - Cast \'Alexandros Spawn\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=39038 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(39038,0,4,0,75,0,100,513,0,39097,20,0,0,'',80,3903801,2,0,0,0,0,1,0,0,0,0,0,0,0,'Lilian - On creature distance - action list'),
(39038,0,3,0,0,0,100,512,0,0,5000,5000,0,'',11,73305,2,0,0,0,0,1,0,0,0,0,0,0,0,'Shadow - IC - CastSpell'),
(39038,0,2,0,0,0,100,512,0,0,5000,5000,0,'',11,73309,2,0,0,0,0,2,0,0,0,0,0,0,0,'Shadow - IC - CastSpell'),
(39038,0,1,0,0,0,100,512,0,0,4000,4000,0,'',11,32711,2,0,0,0,0,2,0,0,0,0,0,0,0,'Shadow - IC - CastSpell'),
(39038,0,0,0,54,0,100,512,0,0,0,0,0,'',80,3903800,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lilian - On Spawn - action list');
DELETE FROM `smart_scripts` WHERE `entryorguid`=40080 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(40080,0,0,0,54,0,100,0,0,0,0,0,0,'',116,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Unbound Flame Spirit - Just summoned - Set corpse delay'),
(40080,0,1,0,54,0,100,0,0,0,0,0,0,'',3,40065,0,0,0,0,0,1,0,0,0,0,0,0,0,'Unbound Flame Spirit - Just summoned - Morph to entry 40065'),
(40080,0,2,0,54,0,100,0,0,0,0,0,0,'',19,33554688,0,0,0,0,0,1,0,0,0,0,0,0,0,'Unbound Flame Spirit - Just summoned - Remove UNIT_FLAGS - UNIT_FLAG_IMMUNE_TO_PC, UNIT_FLAG_NOT_SELECTABLE'),
(40080,0,3,0,54,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Unbound Flame Spirit - Just summoned - Attack Summoner'),
(40080,0,4,0,6,0,100,0,0,0,0,0,0,'',33,40065,0,0,0,0,0,7,0,0,0,0,0,0,0,'Unbound Flame Spirit - On death - Killcredit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=40503 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(40503,0,0,0,54,0,100,512,0,0,0,0,0,'',11,75548,0,0,0,0,0,1,0,0,0,0,0,0,0,'Quicksand - On summoned (spawned) - Cast spell');
DELETE FROM `smart_scripts` WHERE `entryorguid`=44782 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(44782,0,0,0,1,0,100,512,1000,1000,21000,21000,0,'',80,44782000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Rento - Out of Combat - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=45550 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(45550,0,0,0,1,0,100,512,1000,1000,21000,21000,0,'',80,4555000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Zarbo Porkpatty - Out of Combat - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=45714 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(45714,0,0,0,1,0,100,0,3000,5000,3000,5000,0,'',5,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Mixli - Out of Combat - Play Emote 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=47323 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(47323,0,0,0,1,0,100,1,1000,1000,1000,1000,0,'',66,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Turn to Summoner \'No Repeat\''),
(47323,0,1,0,1,0,100,1,3000,3000,3000,3000,0,'',1,0,0,1,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Say 0 \'No Repeat\''),
(47323,0,2,0,1,0,100,1,5000,5000,5000,5000,0,'',53,0,47323,0,0,0,0,1,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Load path \'No Repeat\''),
(47323,0,3,4,40,0,100,0,5,47323,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.59538,'S.A.F.E. Guide - On Reached WP5 - Turn to'),
(47323,0,4,5,61,0,100,0,0,0,0,0,0,'',1,1,0,1,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - On Reached WP5 - Say 1'),
(47323,0,5,0,61,0,100,0,0,0,0,0,0,'',41,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'S.A.F.E. Guide - On Reached WP5 - Despawn in 6 sec');
DELETE FROM `smart_scripts` WHERE `entryorguid`=47349 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(47349,0,0,0,1,0,100,1,1000,1000,1000,1000,0,'',66,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Turn to Summoner \'No Repeat\''),
(47349,0,1,0,1,0,100,1,3000,3000,3000,3000,0,'',1,0,0,1,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Say 0 \'No Repeat\''),
(47349,0,2,0,1,0,100,1,5000,5000,5000,5000,0,'',53,0,47349,0,0,0,0,1,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Load path \'No Repeat\''),
(47349,0,3,4,40,0,100,0,3,47349,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.13127,'S.A.F.E. Guide - On Reached WP3 - Turn to'),
(47349,0,4,5,61,0,100,0,0,0,0,0,0,'',1,1,0,1,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - On Reached WP3 - Say 1'),
(47349,0,5,0,61,0,100,0,0,0,0,0,0,'',41,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'S.A.F.E. Guide - On Reached WP3 - Despawn in 6 sec');
DELETE FROM `smart_scripts` WHERE `entryorguid`=47350 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(47350,0,0,0,1,0,100,1,1000,1000,1000,1000,0,'',66,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Turn to Summoner \'No Repeat\''),
(47350,0,1,0,1,0,100,1,3000,3000,3000,3000,0,'',1,0,0,1,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Say 0 \'No Repeat\''),
(47350,0,2,0,1,0,100,1,5000,5000,5000,5000,0,'',53,0,47350,0,0,0,0,1,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Load path \'No Repeat\''),
(47350,0,3,4,40,0,100,0,7,47350,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.767945,'S.A.F.E. Guide - On Reached WP7 - Turn to'),
(47350,0,4,5,61,0,100,0,0,0,0,0,0,'',1,1,0,1,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - On Reached WP7 - Say 1'),
(47350,0,5,0,61,0,100,0,0,0,0,0,0,'',41,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'S.A.F.E. Guide - On Reached WP7 - Despawn in 6 sec');
DELETE FROM `smart_scripts` WHERE `entryorguid`=47351 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(47351,0,0,0,1,0,100,1,1000,1000,1000,1000,0,'',66,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Turn to Summoner \'No Repeat\''),
(47351,0,1,0,1,0,100,1,3000,3000,3000,3000,0,'',1,0,0,1,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Say 0 \'No Repeat\''),
(47351,0,2,0,1,0,100,1,5000,5000,5000,5000,0,'',53,0,47351,0,0,0,0,1,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Load path \'No Repeat\''),
(47351,0,3,4,40,0,100,0,9,47351,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.53269,'S.A.F.E. Guide - On Reached WP9 - Turn to'),
(47351,0,4,5,61,0,100,0,0,0,0,0,0,'',1,1,0,1,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - On Reached WP9 - Say 1'),
(47351,0,5,0,61,0,100,0,0,0,0,0,0,'',41,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'S.A.F.E. Guide - On Reached WP9 - Despawn in 6 sec');
DELETE FROM `smart_scripts` WHERE `entryorguid`=47359 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(47359,0,0,0,1,0,100,1,1000,1000,1000,1000,0,'',66,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Turn to Summoner \'No Repeat\''),
(47359,0,1,0,1,0,100,1,3000,3000,3000,3000,0,'',1,0,0,1,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Say 0 \'No Repeat\''),
(47359,0,2,0,1,0,100,1,5000,5000,5000,5000,0,'',53,0,47359,0,0,0,0,1,0,0,0,0,0,0,0,'S.A.F.E. Guide - OOC - Load path \'No Repeat\''),
(47359,0,3,4,40,0,100,0,8,47359,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.59538,'S.A.F.E. Guide - On Reached WP8 - Turn to'),
(47359,0,4,5,61,0,100,0,0,0,0,0,0,'',1,1,0,1,0,0,0,23,0,0,0,0,0,0,0,'S.A.F.E. Guide - On Reached WP8 - Say 1'),
(47359,0,5,0,61,0,100,0,0,0,0,0,0,'',41,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'S.A.F.E. Guide - On Reached WP8 - Despawn in 6 sec');
DELETE FROM `smart_scripts` WHERE `entryorguid`=47625 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(47625,0,0,0,60,0,100,0,5000,5000,55000,55000,0,'',17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 5000 and 5000 ms) - Self: Set emote state (UNIT_NPC_EMOTESTATE) to 69 // '),
(47625,0,1,0,60,0,100,0,12500,12500,55000,55000,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 12500 and 12500 ms) - Self: Set emote state (UNIT_NPC_EMOTESTATE) to 0 // '),
(47625,0,2,0,60,0,100,0,13000,13000,55000,55000,0,'',66,0,0,0,0,0,0,10,210302646,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 13000 and 13000 ms) - Self: Look at Creature Blacksmith Abasi 48617 (263934) // '),
(47625,0,3,0,60,0,100,0,15000,15000,55000,55000,0,'',5,397,0,0,0,0,0,10,210302646,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 15000 and 15000 ms) - Creature Blacksmith Abasi 48617 (263934): Play emote 397 // '),
(47625,0,4,0,60,0,100,0,15600,15600,55000,55000,0,'',5,274,0,0,0,0,0,1,0,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 15600 and 15600 ms) - Self: Play emote 274 // '),
(47625,0,5,0,60,0,100,0,19400,19400,55000,55000,0,'',5,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 19400 and 19400 ms) - Self: Play emote 6 // '),
(47625,0,6,0,60,0,100,0,19700,19700,55000,55000,0,'',5,396,0,0,0,0,0,10,210302646,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 19700 and 19700 ms) - Creature Blacksmith Abasi 48617 (263934): Play emote 396 // '),
(47625,0,7,0,60,0,100,0,22900,22900,55000,55000,0,'',5,273,0,0,0,0,0,1,0,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 22900 and 22900 ms) - Self: Play emote 273 // '),
(47625,0,8,0,60,0,100,0,24500,24500,55000,55000,0,'',5,396,0,0,0,0,0,10,210302646,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 24500 and 24500 ms) - Creature Blacksmith Abasi 48617 (263934): Play emote 396 // '),
(47625,0,9,0,60,0,100,0,26500,26500,55000,55000,0,'',66,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 26500 and 26500 ms) - Self: Look at home position // '),
(47625,0,10,0,60,0,100,0,27700,27700,55000,55000,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 27700 and 27700 ms) - Self: Set emote state (UNIT_NPC_EMOTESTATE) to 0 // '),
(47625,0,11,0,60,0,100,0,31500,31500,55000,55000,0,'',17,233,0,0,0,0,0,1,0,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 31500 and 31500 ms) - Self: Set emote state (UNIT_NPC_EMOTESTATE) to 233 // '),
(47625,0,12,0,60,0,100,0,49800,49800,55000,55000,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Every 55000 and 55000 ms (for the first time, timer between 49800 and 49800 ms) - Self: Set emote state (UNIT_NPC_EMOTESTATE) to 0 // ');
DELETE FROM `smart_scripts` WHERE `entryorguid`=48212 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(48212,0,0,0,1,0,100,1,0,0,0,0,0,'',11,88509,0,0,0,0,0,1,0,0,0,0,0,0,0,'Arcanist Delaris - On quest reward - remove aura Enchanted Imp Sack');
DELETE FROM `smart_scripts` WHERE `entryorguid`=52027 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(52027,0,0,0,25,0,100,1,0,0,0,0,0,'',11,46905,0,0,0,0,0,1,0,0,0,0,0,0,0,'On reset (e.g. after reaching home) - Self: Cast spell 46905 on Self // ');
DELETE FROM `smart_scripts` WHERE `entryorguid`=54066 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(54066,0,0,1,54,0,100,512,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,1943.51,-4343.42,142.481,5.887,'Balloon Bunny - On Just Summoned - Move To Position'),
(54066,0,1,0,61,0,100,512,0,0,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Balloon Bunny - On Just Summoned - Set Run Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=54067 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(54067,0,0,0,54,0,100,512,0,0,0,0,0,'',11,46598,0,0,0,0,0,19,54066,20,0,0,0,0,0,'Jaga - On Just Summoned - Cast \'Ride Vehicle Hardcoded\''),
(54067,0,1,0,1,0,100,0,1000,1000,5000,5000,0,'',1,0,0,0,0,0,0,21,100,0,0,0,0,0,0,'Jaga - Out of Combat - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=54337 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(54337,0,0,0,22,0,100,0,101,0,0,0,0,'',11,48249,1,0,0,0,0,7,0,0,0,0,0,0,0,'The Brewmaiden - Received Emote 101 - Cast \'Brewfest Brew Toss\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=54441 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(54441,0,0,0,25,0,100,1,0,0,0,0,0,'',11,46905,0,0,0,0,0,1,0,0,0,0,0,0,0,'On reset (e.g. after reaching home) - Self: Cast spell 46905 on Self // ');
DELETE FROM `smart_scripts` WHERE `entryorguid`=64913 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(64913,0,0,0,11,0,100,0,0,0,0,0,0,'',11,126909,0,0,0,0,0,1,0,0,0,0,0,0,0,'Molten Fists - On Respawn - Cast \'<Spell not found!>\''),
(64913,0,1,0,11,0,100,0,0,0,0,0,0,'',18,34079620,0,0,0,0,0,1,0,0,0,0,0,0,0,'Molten Fists - On Respawn - Set Flags Disable Movement & Not Attackable & Immune To Players & Immune To NPC\'s & In Combat & Not Selectable');
DELETE FROM `smart_scripts` WHERE `entryorguid`=61 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2688 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=3643 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=19027 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19027,1,0,0,70,0,100,0,2,0,0,0,0,'',12,3946,2,40000,0,0,0,8,0,0,0,3169.15,-1211.71,216.95,4.59,'Tome of Mel\'Thandris - On Gameobject State Changed - Summon Creature \'Velinde Starsong\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=51708 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=61927 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(61927,1,0,0,38,0,100,0,0,1,0,0,0,'',80,6192700,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bonfire - On Data Set 0 1 - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=111148 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(111148,1,1,0,1,0,100,0,0,0,1000,1000,0,'',45,1,1,0,0,0,0,19,2164,5,0,0,0,0,0,'Night Elven Bear Trap - OOC - Set Data closest Rabid Thistle Bear ');
DELETE FROM `smart_scripts` WHERE `entryorguid`=113531 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(113531,1,0,0,64,0,100,0,0,0,0,0,0,'',51,0,0,0,0,0,0,11,2775,50,0,0,0,0,0,'Shakes O\'Breen - On gossip hello - kill');
DELETE FROM `smart_scripts` WHERE `entryorguid`=113791 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=142343 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=142487 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(142487,1,0,0,20,0,100,0,0,0,0,0,0,'',93,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Sparklematic 5200 - On Quest Finished - Send Custom Animation 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=157818 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(157818,1,2,0,61,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,8696,0,0,0,0,0,0,'Holding Pen - On State Changed - Set data 1 1 on Henry Stern'),
(157818,1,1,2,61,0,100,0,0,0,0,0,0,'',100,1,0,0,0,0,0,19,8696,0,0,0,0,0,0,'Holding Pen - On State Changed - Send targetlist to Henry Stern'),
(157818,1,0,1,70,0,100,0,2,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Holding Pen - On State Changed - Store target');
DELETE FROM `smart_scripts` WHERE `entryorguid`=164819 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(164819,1,0,0,64,0,100,0,0,0,0,0,0,'',106,16,0,0,0,0,0,20,164825,5,0,0,0,0,0,'Cover - On gossip hello - Remove flags');
DELETE FROM `smart_scripts` WHERE `entryorguid`=164871 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(164871,1,0,0,71,0,100,0,15318,0,0,0,0,'',1,0,0,0,0,0,0,19,9564,100,0,0,0,0,0,'The Thundercaller - On Event 15318 Inform - Say Line 0 (Frezza)'),
(164871,1,1,0,71,0,100,0,15320,0,0,0,0,'',1,0,0,0,0,0,0,19,9566,100,0,0,0,0,0,'The Thundercaller - On Event 15320 Inform - Say Line 0 (Zapetta)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=164885 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=164886 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=164887 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=164888 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=165578 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(165578,1,0,0,70,0,100,0,1,0,0,0,0,'',45,1,4,0,0,0,0,19,9545,5,0,0,0,0,0,'Dark Iron Ale Mug - On State Changed - Set Data'),
(165578,1,1,0,70,0,100,0,1,0,0,0,0,'',45,1,4,0,0,0,0,19,9547,5,0,0,0,0,0,'Dark Iron Ale Mug - On State Changed - Set Data'),
(165578,1,2,0,70,0,100,0,1,0,0,0,0,'',45,1,4,0,0,0,0,19,9554,5,0,0,0,0,0,'Dark Iron Ale Mug - On State Changed - Set Data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=165738 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(165738,1,0,0,70,0,100,0,1,0,0,0,0,'',45,1,1,0,0,0,0,19,9499,35,0,0,0,0,0,'Dark Iron Ale Mug - On State Changed - Set Data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=165739 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(165739,1,0,0,70,0,100,0,1,0,0,0,0,'',45,1,1,0,0,0,0,19,9499,35,0,0,0,0,0,'Grim Guzzler Boar - On State Changed - Set Data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=171939 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=173324 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=173327 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174553 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(174553,1,0,0,70,0,100,0,2,0,0,0,0,'',106,16,0,0,0,0,0,20,161495,10,0,0,0,0,0,'Secret - On State 2  - Remove flags');
DELETE FROM `smart_scripts` WHERE `entryorguid`=174594 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174595 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174596 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174597 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174598 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174599 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174600 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174601 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174602 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174603 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174604 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174605 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174606 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174607 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174608 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174684 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174686 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174708 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174709 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174712 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=174713 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=175080 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(175080,1,0,0,71,0,100,0,15322,0,0,0,0,'',80,17508000,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Iron Eagle - On Event 15322 Inform - Run Script'),
(175080,1,1,0,71,0,100,0,15324,0,0,0,0,'',1,0,0,0,0,0,0,19,3149,100,0,0,0,0,0,'The Iron Eagle - On Event 15324 Inform - Say Line 0 (Nez\'raz)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=175084 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(175084,1,0,0,20,0,100,0,0,0,0,0,0,'',93,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Sparklematic 5200 - On Quest Finished - Send Custom Animation 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=175085 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(175085,1,0,0,20,0,100,0,0,0,0,0,0,'',93,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Sparklematic 5200 - On Quest Finished - Send Custom Animation 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=175330 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(175330,1,0,0,70,0,100,1,2,0,0,0,0,'',12,2168,3,180000,0,0,0,8,0,0,0,6870.6,-527.736,40.364,1.04751,'Blackwood Fruit Stores - On Gameobject State Changed - Summon Creature \'Blackwood Warrior\''),
(175330,1,1,0,70,0,100,1,2,0,0,0,0,'',1,0,0,0,0,0,0,19,2168,0,0,0,0,0,0,'Blackwood Fruit Stores - On Gameobject State Changed - Say Line 0 (Blackwood Warrior)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=175331 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(175331,1,0,0,70,0,100,1,2,0,0,0,0,'',12,2168,3,180000,0,0,0,8,0,0,0,6805.47,-367.96,40.3136,4.99806,'Blackwood Grain Stores - On Gameobject State Changed - Summon Creature \'Blackwood Warrior\''),
(175331,1,1,0,70,0,100,1,2,0,0,0,0,'',1,1,0,0,0,0,0,19,2168,0,0,0,0,0,0,'Blackwood Grain Stores - On Gameobject State Changed - Say Line 1 (Blackwood Warrior)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=175622 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(175622,1,0,0,63,0,100,0,0,0,0,0,0,'',99,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rookery Egg Spawner - Jsut created - SET_LOOT_STATE 3');
DELETE FROM `smart_scripts` WHERE `entryorguid`=175925 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=175926 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=176495 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(176495,1,1,0,71,0,100,0,15312,0,0,0,0,'',80,17649500,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Purple Princess - On Event 15312 Inform - Run Script'),
(176495,1,0,0,71,0,100,0,15314,0,0,0,0,'',1,0,0,0,0,0,0,19,12137,100,0,0,0,0,0,'The Purple Princess - On Event 15314 Inform - Say Line 0 (Hin Denburg)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=177243 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(177243,1,0,0,70,0,100,0,2,0,0,0,0,'',80,17724300,2,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - on state change - Call Timed ActionList');
DELETE FROM `smart_scripts` WHERE `entryorguid`=177365 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(177365,1,0,0,70,0,100,0,2,0,0,0,0,'',80,17736500,2,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - on state change - Call Timed ActionList');
DELETE FROM `smart_scripts` WHERE `entryorguid`=177366 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(177366,1,0,0,70,0,100,0,2,0,0,0,0,'',80,17736600,2,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - on state change - Call Timed ActionList');
DELETE FROM `smart_scripts` WHERE `entryorguid`=177367 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(177367,1,0,0,70,0,100,0,2,0,0,0,0,'',80,17736700,2,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - on state change - Call Timed ActionList');
DELETE FROM `smart_scripts` WHERE `entryorguid`=177368 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(177368,1,0,0,70,0,100,0,2,0,0,0,0,'',80,17736800,2,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - on state change - Call Timed ActionList');
DELETE FROM `smart_scripts` WHERE `entryorguid`=177369 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(177369,1,0,0,70,0,100,0,2,0,0,0,0,'',80,17736900,2,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - on state change - Call Timed ActionList');
DELETE FROM `smart_scripts` WHERE `entryorguid`=177397 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(177397,1,0,0,70,0,100,0,2,0,0,0,0,'',80,17739700,2,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - on state change - Call Timed ActionList');
DELETE FROM `smart_scripts` WHERE `entryorguid`=177398 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(177398,1,0,0,70,0,100,0,2,0,0,0,0,'',80,17739800,2,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - on state change - Call Timed ActionList');
DELETE FROM `smart_scripts` WHERE `entryorguid`=177400 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(177400,1,0,0,70,0,100,0,2,0,0,0,0,'',80,17740000,2,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - on state change - Call Timed ActionList');
DELETE FROM `smart_scripts` WHERE `entryorguid`=177964 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(177964,1,0,0,70,0,100,0,1,0,0,0,0,'',12,12876,6,300000,1,0,0,8,0,0,0,-780.44,-79.3731,-44.0216,0.680678,'Fathom Stone - On Gameobject State Changed - Summon Creature \'Baron Aquanis\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=178205 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(178205,1,0,0,1,0,100,1,5000,5000,0,0,0,'',80,17820500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Karang\'s Banner - Out of Combat - Run Script (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=178304 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(178304,1,0,0,1,0,100,0,500,1000,1000,1400,0,'',93,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Box o\' Squirrels - OOC - Send Custom Animation 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=178905 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(178905,1,0,0,64,0,100,0,0,0,0,0,0,'',12,13696,2,60000,0,0,0,1,0,0,0,0,0,0,0,'Vylestem Vine - On Gossip Hello - Summon Creature \'Noxxious Scion\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=179499 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(179499,1,0,0,70,0,100,1,2,0,0,0,0,'',12,14351,1,900000,0,1,0,8,0,0,0,588.44,606.87,-4.75,5.62,'Ogre Tannin Basket - On State Changed - Spawn Gordok Bushwacker');
DELETE FROM `smart_scripts` WHERE `entryorguid`=179507 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=179508 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=179510 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=179513 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid`=179552 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(179552,1,0,0,62,0,100,0,5749,0,0,0,0,'',85,22864,0,0,0,0,0,7,0,0,0,0,0,0,0,'179552 - On Gossip Select - InvokerCast'),
(179552,1,1,0,62,0,100,0,5749,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'179552 - On Gossip Select - CloseGossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=181045 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(181045,1,0,0,11,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,10,322434,16044,0,0,0,0,0,'Brazier of Beckoning - On Spawn - Set Data Mor Grayhoof Trigger'),
(181045,1,1,0,11,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,10,319652,16047,0,0,0,0,0,'Brazier of Beckoning - On Spawn - Set Data Kormok Trigger'),
(181045,1,2,0,11,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,10,323215,16045,0,0,0,0,0,'Brazier of Beckoning - On Spawn - Set Data Isalien Trigger'),
(181045,1,4,0,11,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,10,322757,16048,0,0,0,0,0,'Brazier of Beckoning - On Spawn - Set Data Lord Valthalak Trigger');
DELETE FROM `smart_scripts` WHERE `entryorguid`=181051 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(181051,1,0,0,11,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,10,322434,16044,0,0,0,0,0,'Brazier of Invocation - On Spawn - Set Data Mor Grayhoof Trigger'),
(181051,1,1,0,11,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,10,319652,16047,0,0,0,0,0,'Brazier of Invocation - On Spawn - Set Data Kormok Trigger'),
(181051,1,2,0,11,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,10,323215,16045,0,0,0,0,0,'Brazier of Invocation - On Spawn - Set Data Isalien Trigger'),
(181051,1,4,0,11,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,10,322757,16048,0,0,0,0,0,'Brazier of Invocation - On Spawn - Set Data Lord Valthalak Trigger');
DELETE FROM `smart_scripts` WHERE `entryorguid`=181058 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(181058,1,0,0,63,0,100,0,0,0,0,0,0,'',88,18105800,18105801,0,0,0,0,1,0,0,0,0,0,0,0,'Banner of Provocation - Action list - Random Action list'),
(181058,1,1,2,77,0,100,1,1,4,0,0,0,'',12,16059,6,120000,0,0,0,8,0,0,0,606.113,-199.239,-53.4413,0,'Banner of Provocation - On counter set - Summon unit'),
(181058,1,2,0,61,0,100,0,0,0,0,0,0,'',44,170,1,0,0,0,0,20,181059,90,0,0,0,0,0,'Banner of Provocation - On counter set - Set to phase 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=181433 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(181433,1,0,0,70,0,100,0,2,0,0,0,0,'',1,0,0,0,0,0,0,19,20239,0,0,0,0,0,0,'Irradiated Power Crystal - On State Changed - Say Line 1 (Neutralizing Emote Placeholder)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=181689 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(181689,1,0,0,71,0,100,0,19126,0,0,0,0,'',1,0,0,0,0,0,0,19,26540,100,0,0,0,0,0,'Cloudkisser - On Event 19126 Inform - Say Line 0 (Drenk Spannerspark)'),
(181689,1,1,0,71,0,100,0,19127,0,0,0,0,'',1,0,0,0,0,0,0,19,26539,100,0,0,0,0,0,'Cloudkisser - On Event 19127 Inform - Say Line 0 (Meefi Farthrottle)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=183936 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(183936,1,0,0,70,0,100,0,2,0,0,0,0,'',45,0,1,0,0,0,0,19,19763,0,0,0,0,0,0,'Mannis Cage - On Gameobject State Changed - Set Data 0 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=183940 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(183940,1,0,0,70,0,100,0,2,0,0,0,0,'',45,0,1,0,0,0,0,19,19764,0,0,0,0,0,0,'Mohs Cage - On Gameobject State Changed - Set Data 0 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=183941 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(183941,1,0,0,70,0,100,0,2,0,0,0,0,'',45,0,1,0,0,0,0,19,19766,0,0,0,0,0,0,'Jakks Cage - On Gameobject State Changed - Set Data 0 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=184289 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184289,1,0,0,70,0,100,0,2,0,0,0,0,'',11,34386,0,0,0,0,0,19,19652,10,0,0,0,0,0,'Portal Kruul - On Gameobject State Changed - Cast spell \'Hellfire Fire\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=184290 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184290,1,0,0,70,0,100,0,2,0,0,0,0,'',11,34386,0,0,0,0,0,19,19717,10,0,0,0,0,0,'Portal Xilus - On Gameobject State Changed - Cast spell \'Hellfire Fire\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=184414 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184414,1,0,0,70,0,100,0,2,0,0,0,0,'',11,34386,0,0,0,0,0,19,19652,10,0,0,0,0,0,'Portal Grimh - On Gameobject State Changed - Cast spell \'Hellfire Fire\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=184415 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184415,1,0,0,70,0,100,0,2,0,0,0,0,'',11,34386,0,0,0,0,0,19,19717,10,0,0,0,0,0,'Portal Kaalez - On Gameobject State Changed - Cast spell \'Hellfire Fire\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=186238 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(186238,1,0,0,71,0,100,0,19137,0,0,0,0,'',1,0,0,0,0,0,0,19,26537,100,0,0,0,0,0,'The Mighty Wind - On Event 19137 Inform - Say Line 0 (Greeb Ramrocket)'),
(186238,1,1,0,71,0,100,0,19139,0,0,0,0,'',1,0,0,0,0,0,0,19,26538,100,0,0,0,0,0,'The Mighty Wind - On Event 19139 Inform - Say Line 0 (Nargo Screwbore)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=186944 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(186944,1,0,1,70,0,100,0,2,0,0,0,0,'',105,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dirt Mound - On State Changed - Add Go Flag '),
(186944,1,1,2,61,0,100,0,0,0,0,0,0,'',12,24790,1,120000,1,0,0,8,0,0,0,688.912,-3377.74,67.8758,1.29154,'Dirt Mound - On State Changed - Summon Black Conrads Ghost'),
(186944,1,2,3,61,0,100,0,0,0,0,0,0,'',12,24796,1,120000,1,0,0,8,0,0,0,691.571,-3375.86,68.0995,1.309,'Dirt Mound - On State Changed - Summon Spectral Sailor'),
(186944,1,3,0,61,0,100,0,0,0,0,0,0,'',12,24796,1,120000,1,0,0,8,0,0,0,687.27,-3374.88,67.9214,1.0472,'Dirt Mound - On State Changed - Summon Spectral Sailor');
DELETE FROM `smart_scripts` WHERE `entryorguid`=187022 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(187022,1,0,0,70,0,100,0,1,0,0,0,0,'',45,0,1,0,0,0,0,19,24874,30,0,0,0,0,0,'Relic - On State 1 - Set data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=187023 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(187023,1,0,0,70,0,100,0,1,0,0,0,0,'',45,0,1,0,0,0,0,19,24876,30,0,0,0,0,0,'Relic - On State 1 - Set data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=187026 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(187026,1,0,0,70,0,100,0,1,0,0,0,0,'',45,0,1,0,0,0,0,19,24877,30,0,0,0,0,0,'Relic - On State 1 - Set data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=187027 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(187027,1,0,0,70,0,100,0,1,0,0,0,0,'',45,0,1,0,0,0,0,19,24875,30,0,0,0,0,0,'Relic - On State 1 - Set data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=187073 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(187073,1,0,0,38,0,100,0,1,1,0,0,0,'',80,18707300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Razorthorn Dirt Mound - On Data Set 1 1 - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188049 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188049,1,0,0,62,0,100,0,9213,0,0,0,0,'',80,18804900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Stone - On gossip option select - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188134 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188134,1,0,0,62,0,100,0,9258,0,0,0,0,'',80,18813400,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Stone - On gossip option select - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188135 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188135,1,0,0,62,0,100,0,9259,0,0,0,0,'',80,18813500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Stone - On gossip option select - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188139 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188139,1,0,0,62,0,100,0,9260,0,0,0,0,'',80,18813900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Stone - On gossip option select - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188144 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188144,1,0,0,62,0,100,0,9265,0,0,0,0,'',80,18814400,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Stone - On gossip option select - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188146 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188146,1,0,0,62,0,100,0,9267,0,0,0,0,'',80,18814600,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Stone - On gossip option select - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188147 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188147,1,0,0,62,0,100,0,9268,0,0,0,0,'',80,18814700,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Stone - On gossip option select - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188149 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188149,1,0,0,62,0,100,0,9271,0,0,0,0,'',80,18814900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Stone - On gossip option select - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188150 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188150,1,0,0,62,0,100,0,9272,0,0,0,0,'',80,18815000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Stone - On gossip option select - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188153 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188153,1,0,0,62,0,100,0,9275,0,0,0,0,'',80,18815300,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Stone - On gossip option select - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188154 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188154,1,0,0,62,0,100,0,9276,0,0,0,0,'',80,18815400,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ice Stone - On gossip option select - Run script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188264 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188264,1,0,1,70,0,100,0,2,0,0,0,0,'',12,26445,1,1000,0,0,0,7,0,0,0,0,0,0,0,'First Rune Plate - On Gossip Hello - Summon Rune Plate'),
(188264,1,1,0,61,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,26445,0,0,0,0,0,0,'First Rune Plate - On Gossip Hello - Set Data on Rune Plate');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188288 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188288,1,0,1,70,0,100,0,2,0,0,0,0,'',12,26445,1,1000,0,0,0,7,0,0,0,0,0,0,0,'Second Rune Plate - On Gossip Hello - Summon Rune Plate'),
(188288,1,1,0,61,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,26445,0,0,0,0,0,0,'Second Rune Plate - On Gossip Hello - Set Data on Rune Plate');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188289 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188289,1,0,1,70,0,100,0,2,0,0,0,0,'',12,26445,1,1000,0,0,0,7,0,0,0,0,0,0,0,'Third Rune Plate - On Gossip Hello - Summon Rune Plate'),
(188289,1,1,0,61,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,19,26445,0,0,0,0,0,0,'Third Rune Plate - On Gossip Hello - Set Data on Rune Plate');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188463 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188463,1,0,1,70,0,100,0,2,0,0,0,0,'',45,1,1,0,0,0,0,19,26654,0,0,0,0,0,0,'Anub ar Mechanism - On State Changed - Set Data on Roanauk Icemist'),
(188463,1,1,0,61,0,100,0,2,0,0,0,0,'',70,600,0,0,0,0,0,1,0,0,0,0,0,0,0,'Anub ar Mechanism - On State Changed - Despawn GO');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188464 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188464,1,0,0,38,0,100,0,0,1,0,0,0,'',99,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Troll Mummy - On Data Set 0 1 - Set Lootstate Deactivated'),
(188464,1,1,0,70,0,100,0,2,0,0,0,0,'',70,120,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Troll Mummy - On Gameobject State Changed - Respawn Self');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188554 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188554,1,0,0,70,0,100,0,2,0,0,0,0,'',80,18855400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dun Argol Cage - On State Changed  - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=188713 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(188713,1,0,1,70,0,100,0,2,0,0,0,0,'',45,1,1,0,0,0,0,10,112644,27245,0,0,0,0,0,'Abbey Bell Rope - On Activate - Set Data High Abbot Landgren'),
(188713,1,1,0,61,0,100,0,0,0,0,0,0,'',85,48753,0,0,0,0,0,7,0,0,0,0,0,0,0,'Abbey Bell Rope - Linked with Previous Event - Invoker Cast A Fall from Grace: Bell Rung Dummy Aura');
DELETE FROM `smart_scripts` WHERE `entryorguid`=190555 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(190555,1,0,0,38,0,100,0,1,1,0,0,0,'',80,19055500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Nerubian Crater - On Data Set 1 1 - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=190590 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(190590,1,0,0,70,0,100,0,2,0,0,0,0,'',70,60,0,0,0,0,0,1,0,0,0,0,0,0,0,'Unstable Explosives - On State Changed - Despawn for 60 sec');
DELETE FROM `smart_scripts` WHERE `entryorguid`=190594 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(190594,1,0,1,38,0,100,0,0,1,0,0,0,'',44,170,1,0,0,0,0,1,0,0,0,0,0,0,0,'Zul\'Drak Skull Pile 02 - On Data Set 0 1 - Set Phase 2'),
(190594,1,1,0,61,0,100,0,0,0,0,0,0,'',80,19136500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Zul\'Drak Skull Pile 02 - On Data Set 0 1 - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=190618 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(190618,1,0,0,70,0,100,0,2,0,0,0,0,'',45,0,1,0,0,0,0,19,23837,5,0,0,0,0,0,'Blue Cauldron - On Gameobject State Changed - Set Data 0 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=190619 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(190619,1,0,0,70,0,100,0,2,0,0,0,0,'',45,0,1,0,0,0,0,19,23837,5,0,0,0,0,0,'Purple Cauldron - On Gameobject State Changed - Set Data 0 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=190620 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(190620,1,0,0,70,0,100,0,2,0,0,0,0,'',45,0,1,0,0,0,0,19,23837,5,0,0,0,0,0,'Red Cauldron - On Gameobject State Changed - Set Data 0 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=190630 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(190630,1,0,0,70,0,100,0,2,0,0,0,0,'',45,0,1,0,0,0,0,19,23837,5,0,0,0,0,0,'Green Cauldron - On Gameobject State Changed - Set Data 0 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=190695 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(190695,1,0,1,70,0,100,0,2,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Heb\'Jin\'s Drum - On state changed - Store targetlist'),
(190695,1,1,0,61,0,100,0,0,0,0,0,0,'',80,19069500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Heb\'Jin\'s Drum - Linked with Previous Event - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=191123 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(191123,1,0,1,38,0,100,0,0,1,0,0,0,'',9,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Convocation Summoning Circle - On Data Set 0 1 - Activate Gameobject'),
(191123,1,1,0,61,0,100,0,0,0,0,0,0,'',80,19112300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Convocation Summoning Circle - On Data Set 0 1 - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=191124 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(191124,1,0,1,38,0,100,0,0,1,0,0,0,'',44,170,1,0,0,0,0,1,0,0,0,0,0,0,0,'TEMP Convocation Summoning Circle - On Data Set 0 1 - Set Phase 2'),
(191124,1,1,0,61,0,100,0,0,0,0,0,0,'',80,19136500,2,0,0,0,0,1,0,0,0,0,0,0,0,'TEMP Convocation Summoning Circle - On Data Set 0 1 - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=191365 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(191365,1,0,1,38,0,100,0,0,1,0,0,0,'',44,170,1,0,0,0,0,1,0,0,0,0,0,0,0,'Shadow Council Torch (x2.00) - On Data Set 0 1 - Set Phase 2'),
(191365,1,1,0,61,0,100,0,0,0,0,0,0,'',80,19136500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Shadow Council Torch (x2.00) - On Data Set 0 1 - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=191840 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(191840,1,0,0,70,0,100,1,2,0,0,0,0,'',41,500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Plagued Proto-Drake Egg - In GO_STATE_CHANGED - despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=192861 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(192861,1,0,1,62,0,100,0,10005,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Eye of the Lich King - On Gossip Option 0 Selected - Close Gossip'),
(192861,1,1,2,61,0,100,0,0,0,0,0,0,'',85,57888,0,0,0,0,0,7,0,0,0,0,0,0,0,'Eye of the Lich King - On Gossip Option 0 Selected - Invoker Cast \'Through the Eye: Eye of the Lich King Gossip Force Cast\''),
(192861,1,2,0,61,0,100,0,0,0,0,0,0,'',45,0,1,0,0,0,0,19,23837,10,0,0,0,0,0,'Eye of the Lich King - On Gossip Option 0 Selected - Set Data 0 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=193028 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(193028,1,0,0,38,0,100,0,1,1,0,0,0,'',32,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'War Horn of Jotunheim - On Data Set - Reset Go');
DELETE FROM `smart_scripts` WHERE `entryorguid`=193400 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(193400,1,0,0,19,0,100,0,13389,0,0,0,0,'',45,1,1,0,0,0,0,10,87969,31644,0,0,0,0,0,'Saronite Bomb Stack - On Quest \'A Short Fuse\' Taken - Set Data 1 1'),
(193400,1,1,0,19,0,100,0,13263,0,0,0,0,'',45,1,1,0,0,0,0,10,87969,31644,0,0,0,0,0,'Saronite Bomb Stack - On Quest \'A Short Fuse\' Taken - Set Data 1 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=194115 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(194115,1,0,0,64,0,100,0,0,0,0,0,0,'',80,19411500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shoeshine Seat - On Gossip hello - Action list');
DELETE FROM `smart_scripts` WHERE `entryorguid`=194123 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(194123,1,0,0,70,0,100,0,2,0,0,0,0,'',45,0,2,0,0,0,0,19,30474,30,0,0,0,0,0,'Horn of Elemental Fury - On state changed - Data set 0 2 on The Winf of North');
DELETE FROM `smart_scripts` WHERE `entryorguid`=194555 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(194555,1,10,0,64,0,100,0,0,0,0,0,0,'',78,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - On Gossip Hello - Reset All Scripts'),
(194555,1,8,0,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Archivum Console - On Gossip Select - Close Gossip '),
(194555,1,6,8,62,0,100,0,10368,2,0,0,0,'',80,19455503,2,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - On Gossip Select - Run Script '),
(194555,1,5,8,62,0,100,0,10368,1,0,0,0,'',80,19455502,2,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - On Gossip Select - Run Script '),
(194555,1,4,8,62,0,100,0,10368,0,0,0,0,'',80,19455501,2,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - On Gossip Select - Run Script '),
(194555,1,3,0,38,0,100,0,2,2,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - On Data Set 2 2 - Set Go Flags'),
(194555,1,2,0,38,0,100,0,1,1,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - On Data Set 1 1 - Set Go Flags'),
(194555,1,0,0,20,0,100,3,13604,0,0,0,0,'',80,19455500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - On Quest Reward - Run Script (Non repeatable - 10m only)'),
(194555,1,9,0,20,0,100,1,13622,0,0,0,0,'',80,19455505,2,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - On Quest Reward - Run Script (Non repeatable)'),
(194555,1,7,8,62,0,100,0,10368,3,0,0,0,'',80,19455504,2,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - On Gossip Select - Run Script '),
(194555,1,1,0,20,0,100,5,13817,0,0,0,0,'',80,19455500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - On Quest Reward - Run Script (Non repeatable - 25m only)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=201742 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(201742,1,0,0,20,0,100,0,24545,0,0,0,0,'',45,1,1,0,0,0,0,19,37120,0,0,0,0,0,0,'RuneForge - On Quest Reward (the Sacred and the Corrupt) - Set Data 1 1 on Highlord Darion Mograine');
DELETE FROM `smart_scripts` WHERE `entryorguid`=201844 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(201844,1,0,1,70,0,100,1,2,0,0,0,0,'',45,1,1,0,0,0,0,19,37952,0,0,0,0,0,0,'Lights Vengeance - On State Changed - Set Data on Lights Vengeance Vehicle Bunny 2'),
(201844,1,1,0,61,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,19,37832,0,0,0,0,0,0,'Lights Vengeance - On State Changed Set Data 3 3 on Lich King Stun Bunny');
DELETE FROM `smart_scripts` WHERE `entryorguid`=201922 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(201922,1,0,1,70,0,100,1,2,0,0,0,0,'',45,4,4,0,0,0,0,19,38001,0,0,0,0,0,0,'Lights Vengeance - On State Changed - Set Data 4 4 on Lights Vengeance Bunny 2'),
(201922,1,1,0,61,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,38001,0,0,0,0,0,0,'Lights Vengeance - On State Changed Set Data 1 1 on Light\'s Vengence Bunny 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=201937 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(201937,1,1,0,11,0,100,0,0,0,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lights Vengeance - On Spawn - Set Non Selectable'),
(201937,1,2,0,38,0,100,0,1,1,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lights Vengeance - On Data Set - Set Selectable');
DELETE FROM `smart_scripts` WHERE `entryorguid`=202357 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(202357,1,0,0,62,0,100,0,11091,0,0,0,0,'',85,57553,0,0,0,0,0,7,0,0,0,0,0,0,0,'Drakurus Last Wish - On Gossip Select - Invoker Cast Escape Voltarus');
DELETE FROM `smart_scripts` WHERE `entryorguid`=202580 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(202580,1,0,0,70,0,100,0,2,0,0,0,0,'',45,1,1,0,0,0,0,19,39215,1,0,0,0,0,0,'Den Cage - On Gameobject State Changed - Set Data 1 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=206831 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(206831,1,0,0,62,0,100,0,12412,0,0,0,0,'',62,1,0,0,0,0,0,7,0,0,0,4733.73,-874.022,343.667,0.574912,'Portal to Wildheart Point - On gossip option select - teleport player');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25100,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.39307,'On Script - Set Orientation 5,39307'),
(25100,9,1,0,0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Say Line 0'),
(25100,9,2,0,0,0,100,0,2000,2000,0,0,0,'',5,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Play Emote 7'),
(25100,9,3,0,0,0,100,0,4000,4000,0,0,0,'',41,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=137300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(137300,9,0,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jarven Thunderbrew - On Script - Say Line 0'),
(137300,9,1,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5601.64,-541.38,392.42,0.5,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,2,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5597.94,-542.04,392.42,5.5,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,4,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5597.95,-548.43,395.48,4.7,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,5,0,0,0,100,0,4000,4000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5605.31,-549.33,399.09,3.1,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,6,0,0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5607.55,-546.63,399.09,1.5,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,7,0,0,0,100,0,4000,4000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5597.52,-538.75,399.09,1.5,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,8,0,0,0,100,0,4000,4000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5597.62,-530.24,399.65,3,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,9,0,0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5603.67,-529.91,399.65,4.2,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,10,0,0,0,100,0,4000,4000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jarven Thunderbrew - On Script - Say Line 1'),
(137300,9,11,0,0,0,100,0,11000,11000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5603.67,-529.91,399.65,4.2,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,12,0,0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5597.62,-530.24,399.65,3,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,13,0,0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5597.52,-538.75,399.09,1.5,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,14,0,0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5607.55,-546.63,399.09,1.5,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,15,0,0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5605.31,-549.33,399.09,3.1,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,16,0,0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5597.95,-548.43,395.48,4.7,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,17,0,0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-5597.94,-542.04,392.42,5.5,'Jarven Thunderbrew - On Script - Move To Position'),
(137300,9,18,0,0,0,100,0,1000,1000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jarven Thunderbrew - On Script - Say Line 2'),
(137300,9,19,0,0,0,100,0,3000,3000,0,0,0,'',69,5,0,0,0,0,0,1,0,0,0,-5601.64,-541.38,392.42,0.5,'Jarven Thunderbrew - On Script - Cast \'Death Touch\''),
(137300,9,20,0,0,0,100,0,2000,2000,0,0,0,'',69,5,0,0,0,0,0,1,0,0,0,-5605.96,-544.45,392.43,0.9,'Jarven Thunderbrew - On Script - Cast \'Death Touch\''),
(137300,9,21,0,0,0,100,0,2000,2000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jarven Thunderbrew - On Script - Say Line 3');
DELETE FROM `smart_scripts` WHERE `entryorguid`=137700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(137700,9,0,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,19,1378,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 0 (Pilot Bellowfiz)'),
(137700,9,1,0,0,0,100,0,5000,5000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 0'),
(137700,9,2,0,0,0,100,0,7000,7000,0,0,0,'',1,1,0,0,0,0,0,19,1378,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 1 (Pilot Bellowfiz)'),
(137700,9,3,0,0,0,100,0,6000,6000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 1'),
(137700,9,4,0,0,0,100,0,5000,5000,0,0,0,'',1,2,0,0,0,0,0,19,1378,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 2 (Pilot Bellowfiz)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=137701 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(137701,9,0,0,0,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 2'),
(137701,9,1,0,0,0,100,0,7000,7000,0,0,0,'',1,3,0,0,0,0,0,19,1378,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 3 (Pilot Bellowfiz)'),
(137701,9,2,0,0,0,100,0,4500,4500,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 3'),
(137701,9,3,0,0,0,100,0,7000,7000,0,0,0,'',1,4,0,0,0,0,0,19,1378,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 4 (Pilot Bellowfiz)'),
(137701,9,4,0,0,0,100,0,6000,6000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 4');
DELETE FROM `smart_scripts` WHERE `entryorguid`=137702 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(137702,9,0,0,0,0,100,0,0,0,0,0,0,'',1,5,0,0,0,0,0,19,1378,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 5 (Pilot Bellowfiz)'),
(137702,9,1,0,0,0,100,0,5000,5000,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 5'),
(137702,9,2,0,0,0,100,0,4000,4000,0,0,0,'',1,6,0,0,0,0,0,19,1378,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 6 (Pilot Bellowfiz)'),
(137702,9,3,0,0,0,100,0,6500,6500,0,0,0,'',1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 6'),
(137702,9,4,0,0,0,100,0,4000,4000,0,0,0,'',1,7,0,0,0,0,0,19,1378,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 7 (Pilot Bellowfiz)'),
(137702,9,5,0,0,0,100,0,6500,6500,0,0,0,'',1,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 7');
DELETE FROM `smart_scripts` WHERE `entryorguid`=137703 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(137703,9,0,0,0,0,100,0,0,0,0,0,0,'',1,8,0,0,0,0,0,19,1378,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 8 (Pilot Bellowfiz)'),
(137703,9,1,0,0,0,100,0,5500,5500,0,0,0,'',1,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 8'),
(137703,9,2,0,0,0,100,0,5500,5500,0,0,0,'',1,9,0,0,0,0,0,19,1378,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 9 (Pilot Bellowfiz)'),
(137703,9,3,0,0,0,100,0,5000,5000,0,0,0,'',1,9,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pilot Stonegear - On Script - Say Line 9');
DELETE FROM `smart_scripts` WHERE `entryorguid`=270000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(270000,9,0,0,0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Nials - On Script - Remove Npc Flag Questgiver+Gossip'),
(270000,9,1,0,0,0,100,0,1000,1000,0,0,0,'',17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Nials - On Script - Set Emote State 69'),
(270000,9,2,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Nials - On Script - Say Line 0'),
(270000,9,3,0,0,0,100,0,2000,2000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Nials - On Script - Say Line 1'),
(270000,9,4,0,0,0,100,0,4500,4500,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Nials - On Script - Say Line 2'),
(270000,9,5,0,0,0,100,0,3000,3000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Nials - On Script - Set Emote State 0'),
(270000,9,6,0,0,0,100,0,0,0,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Nials - On Script - Say Line 3'),
(270000,9,7,0,0,0,100,0,1000,1000,0,0,0,'',1,4,0,0,0,0,0,7,0,0,0,0,0,0,0,'Captain Nials - On Script - Say Line 4'),
(270000,9,8,0,0,0,100,0,5000,5000,0,0,0,'',1,5,0,0,0,0,0,7,0,0,0,0,0,0,0,'Captain Nials - On Script - Say Line 5'),
(270000,9,9,0,0,0,100,0,3000,3000,0,0,0,'',82,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captain Nials - On Script - Add Npc Flag Questgiver+Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=328900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(328900,9,0,0,0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,21,20,0,0,0,0,0,0,'Spirit of Minshina - On Script - Set Orientation Closest Player'),
(328900,9,1,0,0,0,100,0,2000,2000,0,0,0,'',5,2,0,0,0,0,0,1,2000,2000,0,0,0,0,0,'Spirit of Minshina - On Script - Play Emote 2'),
(328900,9,2,0,0,0,100,0,11000,11000,0,0,0,'',41,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spirit of Minshina - On Script - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=339000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(339000,9,3,0,0,0,100,0,4000,4000,0,0,0,'',66,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Apothecary Helbrim - On Script - Set Orientation Store Target'),
(339000,9,2,0,0,0,100,0,2000,2000,0,0,0,'',1,0,4000,0,0,0,0,1,0,0,0,0,0,0,0,'Apothecary Helbrim - On Script - Say Line 0'),
(339000,9,1,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.72937,'Apothecary Helbrim - On Script - Set Orientation 4.72937'),
(339000,9,0,0,0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apothecary Helbrim - On Script - Remove Npc Flag Questgiver'),
(339000,9,4,0,0,0,100,0,0,0,0,0,0,'',1,1,6000,0,0,0,0,12,1,0,0,0,0,0,0,'Apothecary Helbrim - On Script - Say Line 1'),
(339000,9,5,0,0,0,100,0,0,0,0,0,0,'',82,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apothecary Helbrim - On Script - Add Npc Flag Questgiver'),
(339000,9,6,0,0,0,100,0,3000,3000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,6.23082,'Apothecary Helbrim - On Script - Set Orientation 6.23082');
DELETE FROM `smart_scripts` WHERE `entryorguid`=361600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(361600,9,1,0,0,0,100,0,3000,3000,0,0,0,'',1,1,4000,0,0,0,0,1,0,0,0,0,0,0,0,'Onu - On Script - Say Line 1'),
(361600,9,0,0,0,0,100,0,1000,1000,0,0,0,'',1,0,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Onu - On Script - Say Line 0'),
(361600,9,2,0,0,0,100,0,4000,4000,0,0,0,'',1,2,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Onu - On Script - Say Line 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=362600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(362600,9,0,0,0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 2'),
(362600,9,1,0,0,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted On'),
(362600,9,2,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Orientation'),
(362600,9,3,0,0,0,100,0,1000,1000,0,0,0,'',5,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Play Emote Bow'),
(362600,9,4,0,0,0,100,0,3000,3000,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 1'),
(362600,9,5,0,0,0,100,0,0,0,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=362601 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(362601,9,0,0,0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 2'),
(362601,9,1,0,0,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted On'),
(362601,9,2,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Orientation'),
(362601,9,3,0,0,0,100,0,1000,1000,0,0,0,'',17,10,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Emote State Dance'),
(362601,9,4,0,0,0,100,0,10000,10000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Emote State None'),
(362601,9,5,0,0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 1'),
(362601,9,6,0,0,0,100,0,0,0,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=362602 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(362602,9,0,0,0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 2'),
(362602,9,1,0,0,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted On'),
(362602,9,2,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Orientation'),
(362602,9,3,0,0,0,100,0,1000,1000,0,0,0,'',5,11,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Play Emote Laugh'),
(362602,9,4,0,0,0,100,0,3000,3000,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 1'),
(362602,9,5,0,0,0,100,0,0,0,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=362603 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(362603,9,0,0,0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 2'),
(362603,9,1,0,0,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted On'),
(362603,9,2,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Orientation'),
(362603,9,3,0,0,0,100,0,1000,1000,0,0,0,'',5,24,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Play Emote Shy'),
(362603,9,4,0,0,0,100,0,3000,3000,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 1'),
(362603,9,5,0,0,0,100,0,0,0,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=362604 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(362604,9,0,0,0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 2'),
(362604,9,1,0,0,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted On'),
(362604,9,2,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Orientation'),
(362604,9,3,0,0,0,100,0,1000,1000,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Jenn Langston - On Script - Say Line 0'),
(362604,9,4,0,0,0,100,0,3000,3000,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 1'),
(362604,9,5,0,0,0,100,0,0,0,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=362605 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(362605,9,0,0,0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 2'),
(362605,9,1,0,0,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted On'),
(362605,9,2,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Orientation'),
(362605,9,3,0,0,0,100,0,1000,1000,0,0,0,'',5,17,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Play Emote Kiss'),
(362605,9,4,0,0,0,100,0,3000,3000,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 1'),
(362605,9,5,0,0,0,100,0,0,0,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=362606 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(362606,9,0,0,0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 2'),
(362606,9,1,0,0,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted On'),
(362606,9,2,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Orientation'),
(362606,9,3,0,0,0,100,0,1000,1000,0,0,0,'',1,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Jenn Langston - On Script - Say Line 1'),
(362606,9,4,0,0,0,100,0,6000,6000,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Event Phase 1'),
(362606,9,5,0,0,0,100,0,0,0,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Jenn Langston - On Script - Set Rooted Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=364400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(364400,9,7,0,0,0,100,0,12000,12000,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Script - Set Flag Standstate Kneel'),
(364400,9,6,0,0,0,100,0,4000,4000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Script - Say Line 2'),
(364400,9,3,0,0,0,100,0,3000,3000,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Script - Set Flag Standstate Stand Up'),
(364400,9,2,0,0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Script - Set Phase 2'),
(364400,9,1,0,0,0,100,0,0,0,0,0,0,'',12,3843,7,0,0,0,0,8,0,0,0,6426.57,602.381,9.4598,4.0008,'Cerellean Whiteclaw - On Script - Summon Creature \'Anaya\''),
(364400,9,0,0,0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Script - Remove Quest Giver NPC Flag'),
(364400,9,5,0,0,0,100,0,8000,8000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Script - Say Line 1'),
(364400,9,4,0,0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Script - Say Line 0'),
(364400,9,8,0,0,0,100,0,3000,3000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Script - Say Line 3'),
(364400,9,9,0,0,0,100,0,11000,11000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Script - Say Line 4'),
(364400,9,10,0,0,0,100,0,2000,2000,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Script - Set Phase 1'),
(364400,9,11,0,0,0,100,0,0,0,0,0,0,'',81,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cerellean Whiteclaw - On Script - Add Quest Giver NPC Flag');
DELETE FROM `smart_scripts` WHERE `entryorguid`=427600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(427600,9,0,0,0,0,100,0,0,0,0,0,0,'',19,512,0,0,0,0,0,1,0,0,0,0,0,0,0,'Piznik - On Script - Remove UNIT_FLAG_IMMUNE_TO_NPC'),
(427600,9,1,0,0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Piznik - On Script - Remove Questgiver flag'),
(427600,9,2,0,0,0,100,0,0,0,0,0,0,'',2,42,0,0,0,0,0,1,0,0,0,0,0,0,0,'Piznik - On Script - Change faction to 42 (guessed)'),
(427600,9,3,0,0,0,100,0,10000,10000,0,0,0,'',12,3998,4,20000,0,0,0,8,0,0,0,938.3,-257.35,-2.22,0,'Piznik - On Script - Summon Windshear Vermin'),
(427600,9,4,0,0,0,100,0,0,0,0,0,0,'',12,3998,4,20000,0,0,0,8,0,0,0,942.28,-254.49,-2.38,0,'Piznik - On Script - Summon Windshear Vermin'),
(427600,9,5,0,0,0,100,0,0,0,0,0,0,'',12,4001,4,20000,0,0,0,8,0,0,0,938.52,-253.2,-2.08,0,'Piznik - On Script - Summon Windshear Tunnel Rat'),
(427600,9,6,0,0,0,100,0,60000,60000,0,0,0,'',12,4002,4,20000,0,0,0,8,0,0,0,938.3,-257.35,-2.22,0,'Piznik - On Script - Summon Windshear Stonecutter'),
(427600,9,7,0,0,0,100,0,0,0,0,0,0,'',12,4002,4,20000,0,0,0,8,0,0,0,942.28,-254.49,-2.38,0,'Piznik - On Script - Summon Windshear Stonecutter'),
(427600,9,8,0,0,0,100,0,0,0,0,0,0,'',12,4003,4,20000,0,0,0,8,0,0,0,938.52,-253.2,-2.08,0,'Piznik - On Script - Summon Windshear Geomancer'),
(427600,9,9,0,0,0,100,0,0,0,0,0,0,'',12,4003,4,20000,0,0,0,8,0,0,0,939.51,-253.11,-2.02,0,'Piznik - On Script - Summon Windshear Geomancer'),
(427600,9,10,0,0,0,100,0,0,0,0,0,0,'',12,4004,4,20000,0,0,0,8,0,0,0,938.3,-257.35,-2.22,0,'Piznik - On Script - Summon Windshear Overlord'),
(427600,9,11,0,0,0,100,0,60000,60000,0,0,0,'',12,4001,4,20000,0,0,0,8,0,0,0,938.3,-257.35,-2.22,0,'Piznik - On Script - Summon Windshear Tunnel Rat'),
(427600,9,12,0,0,0,100,0,0,0,0,0,0,'',12,4001,4,20000,0,0,0,8,0,0,0,942.28,-254.49,-2.38,0,'Piznik - On Script - Summon Windshear Tunnel Rat'),
(427600,9,13,0,0,0,100,0,0,0,0,0,0,'',12,4001,4,20000,0,0,0,8,0,0,0,938.52,-253.2,-2.08,0,'Piznik - On Script - Summon Windshear Tunnel Rat'),
(427600,9,14,0,0,0,100,0,0,0,0,0,0,'',12,4004,4,20000,0,0,0,8,0,0,0,939.51,-253.11,-2.02,0,'Piznik - On Script - Summon Windshear Overlord'),
(427600,9,15,0,0,0,100,0,30000,30000,0,0,0,'',18,512,0,0,0,0,0,1,0,0,0,0,0,0,0,'Piznik - On Script - Set UNIT_FLAG_IMMUNE_TO_NPC'),
(427600,9,16,0,0,0,100,0,0,0,0,0,0,'',82,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Piznik - On Script - Add Questgiver flag'),
(427600,9,17,0,0,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Piznik - On Script - Change faction to 35');
DELETE FROM `smart_scripts` WHERE `entryorguid`=448900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(448900,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Braug Dimspirit - on Script - Close Gossip'),
(448900,9,1,0,0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Braug Dimspirit - on Script - Remove npcflag Gossip & Questgiver'),
(448900,9,2,0,0,0,100,0,0,0,0,0,0,'',1,4,0,0,0,0,0,7,0,0,0,0,0,0,0,'Braug Dimspirit - on Script - Say Line 4'),
(448900,9,3,0,0,0,100,0,0,0,0,0,0,'',11,6766,64,0,0,0,0,7,0,0,0,0,0,0,0,'Braug Dimspirit - on Script - Cast \'Test of Lore\' (Prevent combat movement on cast, allow on fail range, mana, LOS)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=470900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(470900,9,0,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-6273.41,-3841.7,-58.75,1.9,'Zamek - On Script - Move To Position'),
(470900,9,2,0,0,0,100,0,5000,5000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-6224,-3945,-58.75,0.75,'Zamek - On Script - Move To Position');
DELETE FROM `smart_scripts` WHERE `entryorguid`=472100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(472100,9,3,0,0,0,100,0,1000,1000,0,0,0,'',28,21392,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zangen Stonehoof - Script - Remove Aura Fire Channeling'),
(472100,9,0,0,0,0,100,0,7000,7000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zangen Stonehoof - Script - Say'),
(472100,9,1,0,0,0,100,0,3000,3000,0,0,0,'',11,21392,2,0,0,0,0,1,0,0,0,0,0,0,0,'Zangen Stonehoof - Script - Cast Fire Channeling');
DELETE FROM `smart_scripts` WHERE `entryorguid`=488000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(488000,9,0,0,0,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - Script - Set NPC Flags'),
(488000,9,1,0,0,0,100,0,0,0,0,0,0,'',2,250,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - Script - Set Faction'),
(488000,9,2,0,0,0,100,0,0,0,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - Script - Set Bytes 1'),
(488000,9,3,0,0,0,100,0,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - Script - Set aggresive'),
(488000,9,4,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - Script - Say Line 0'),
(488000,9,5,0,0,0,100,0,0,0,0,0,0,'',53,0,4880,0,0,0,0,1,0,0,0,0,0,0,0,'"Stinky" Ignatz - Script - Start WP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=492600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(492600,9,4,0,0,0,100,0,4000,4000,0,0,0,'',85,6245,2,0,0,0,0,19,4972,20,0,0,0,0,0,'Krog - On Script - Invoker Cast \'Force Target - Salute\''),
(492600,9,3,0,0,0,100,0,1000,1000,0,0,0,'',1,0,0,0,0,0,0,19,4972,20,0,0,0,0,0,'Krog - On Script - Say Line 0'),
(492600,9,1,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Krog - On Script - Say Line 0'),
(492600,9,2,0,0,0,100,0,6000,6000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Krog - On Script - Say Line 1'),
(492600,9,0,0,0,0,100,0,0,0,0,0,0,'',12,4972,5,0,0,0,0,8,0,0,0,-3136.9,-2894.57,34.5287,2.5493,'Krog - On Script - Summon Creature \'Kagoro\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=700700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(700700,9,1,0,0,0,100,0,15000,15000,0,0,0,'',12,5895,3,180000,0,0,0,8,0,0,0,417.05,1822.39,13.007,0.035,'Tiev Mordune - On Script - Summon Creature \'Minor Manifestation of Water\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=756400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(756400,9,3,0,0,0,100,0,5000,5000,0,0,0,'',82,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Marin Noggenfogger - On Script - Add Npc Flag Questgiver'),
(756400,9,1,0,0,0,100,0,500,500,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Marin Noggenfogger - On Script - Say Line 0'),
(756400,9,2,0,0,0,100,0,0,0,0,0,0,'',5,432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Marin Noggenfogger - On Script - Play Emote 432'),
(756400,9,0,0,0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Marin Noggenfogger - On Script - Remove Npc Flag Questgiver');
DELETE FROM `smart_scripts` WHERE `entryorguid`=758300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(758300,9,0,0,0,0,100,0,1000,1000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sprinkle - On Script - Say Line 0'),
(758300,9,1,0,0,0,100,0,1000,1000,0,0,0,'',53,1,7583,0,0,0,2,1,0,0,0,0,0,0,0,'Sprinkle - On Script - Start Waypoint'),
(758300,9,2,0,0,0,100,0,0,0,0,0,0,'',45,0,2,0,0,0,0,19,10980,20,0,0,0,0,0,'Sprinkle - On Script - Say Line 1'),
(758300,9,3,0,0,0,100,0,1000,1000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sprinkle - On Script - Say Line 1'),
(758300,9,4,0,0,0,100,0,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Sprinkle - On Script  - Store target');
DELETE FROM `smart_scripts` WHERE `entryorguid`=758301 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(758301,9,0,0,0,0,100,0,2000,2000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sprinkle - On Script - Say Line 2'),
(758301,9,1,0,0,0,100,0,2000,2000,0,0,0,'',33,7583,0,0,0,0,0,12,1,0,0,0,0,0,0,'Sprinkle - On Script - Credit quest');
DELETE FROM `smart_scripts` WHERE `entryorguid`=785300 AND `source_type`=9;
DELETE FROM `smart_scripts` WHERE `entryorguid`=787900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(787900,9,0,0,0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Say Line 0'),
(787900,9,1,0,0,0,100,0,1000,1000,0,0,0,'',11,15050,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Cast \'Psychometry\''),
(787900,9,2,0,0,0,100,0,7000,7000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Say Line 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=911600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(911600,9,0,0,0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eridan Bluewind - On Script - Remove Npc Flag Questgiver'),
(911600,9,1,0,0,0,100,0,1000,1000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eridan Bluewind - On Script - Say Line 0'),
(911600,9,2,0,0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,2.59669,'Eridan Bluewind - On Script - Set Orientation 2,59669'),
(911600,9,3,0,0,0,100,0,1000,1000,0,0,0,'',11,28892,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eridan Bluewind - On Script - Cast \'Nature Channeling\''),
(911600,9,4,0,0,0,100,0,5000,5000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,2.72271,'Eridan Bluewind - On Script - Set Orientation 2,72271'),
(911600,9,5,0,0,0,100,0,1000,1000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eridan Bluewind - On Script - Say Line 1'),
(911600,9,6,0,0,0,100,0,0,0,0,0,0,'',82,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eridan Bluewind - On Script - Add Npc Flag Questgiver');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1128200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1128200,9,0,0,0,0,100,0,0,0,0,0,0,'',54,30000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Melia - On Script - Pause Waypoint'),
(1128200,9,1,0,0,0,100,0,6000,6000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.495,'Melia - On Script - Set Orientation 3.495'),
(1128200,9,2,0,0,0,100,0,3000,3000,0,0,0,'',1,0,2000,0,0,0,0,1,0,0,0,0,0,0,0,'Melia - On Script - Say Line 0'),
(1128200,9,3,0,0,0,100,0,5000,5000,0,0,0,'',1,0,2000,0,0,0,0,19,11283,100,0,0,0,0,0,'Melia - On Script - Say Line 0'),
(1128200,9,4,0,0,0,100,0,2000,2000,0,0,0,'',1,1,2000,0,0,0,0,1,0,0,0,0,0,0,0,'Melia - On Script - Say Line 1'),
(1128200,9,5,0,0,0,100,0,14000,14000,0,0,0,'',1,2,2000,0,0,0,0,1,0,0,0,0,0,0,0,'Melia - On Script - Say Line 2'),
(1128200,9,6,0,0,0,100,0,1000,1000,0,0,0,'',1,1,2000,0,0,0,0,19,11283,100,0,0,0,0,0,'Melia - On Script - Say Line 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1446900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1446900,9,0,0,0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Niby the Almighty - On Script - Set Run Off'),
(1446900,9,1,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,5407.19,-753,350.82,0,'Niby the Almighty - On Script - Move To Position'),
(1446900,9,2,0,0,0,100,0,6200,6200,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,1.2,'Niby the Almighty - On Script - Set Orientation 1,2'),
(1446900,9,3,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Niby the Almighty - On Script - Say Line 0'),
(1446900,9,4,0,0,0,100,0,2000,2000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Niby the Almighty - On Script - Say Line 1'),
(1446900,9,5,0,0,0,100,0,0,0,0,0,0,'',11,23056,0,0,0,0,0,1,0,0,0,0,0,0,0,'Niby the Almighty - On Script - Cast \'Call Infernal Destroyer\''),
(1446900,9,6,0,0,0,100,0,2500,2500,0,0,0,'',1,0,0,0,0,0,0,19,14470,100,0,0,0,0,0,'Niby the Almighty - On Script - Say Line 0'),
(1446900,9,7,0,0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,19,14470,100,0,0,0,0,0,'Niby the Almighty - On Script - Say Line 1'),
(1446900,9,8,0,0,0,100,0,2500,2500,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Niby the Almighty - On Script - Say Line 2'),
(1446900,9,9,0,0,0,100,0,40000,40000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,5412.48,-738.44,344.639,1.79643,'Niby the Almighty - On Script - Move To Position'),
(1446900,9,10,0,0,0,100,0,5000,5000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,1.653,'Niby the Almighty - On Script - Set Orientation 1,653');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1490800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1490800,9,0,0,0,0,100,0,0,0,0,0,0,'',54,8000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Pause Waypoint'),
(1490800,9,1,0,0,0,100,0,1000,1000,0,0,0,'',89,5,0,0,0,0,0,19,14909,50,0,0,0,0,0,'Mogg - On Script - Start Random Movement'),
(1490800,9,2,0,0,0,100,0,3000,3000,0,0,0,'',1,0,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Say Line 0'),
(1490800,9,3,0,0,0,100,0,3000,3000,0,0,0,'',1,1,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Say Line 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1490801 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1490801,9,0,0,0,0,100,0,0,0,0,0,0,'',54,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Pause Waypoint'),
(1490801,9,1,0,0,0,100,0,4000,4000,0,0,0,'',1,2,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Say Line 2'),
(1490801,9,2,0,0,0,100,0,1000,1000,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Set Run On');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1490802 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1490802,9,0,0,0,0,100,0,0,0,0,0,0,'',54,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Pause Waypoint'),
(1490802,9,1,0,0,0,100,0,4000,4000,0,0,0,'',1,3,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Say Line 3');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1490803 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1490803,9,0,0,0,0,100,0,0,0,0,0,0,'',54,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Pause Waypoint'),
(1490803,9,1,0,0,0,100,0,5000,5000,0,0,0,'',1,5,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Say Line 5');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1490804 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1490804,9,2,0,0,0,100,0,2000,2000,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Set Run Off'),
(1490804,9,3,0,0,0,100,0,4000,4000,0,0,0,'',1,6,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Say Line 6');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1490805 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1490805,9,0,0,0,0,100,0,0,0,0,0,0,'',54,10000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Pause Waypoint'),
(1490805,9,1,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,14909,50,0,0,0,0,0,'Mogg - On Script - Set Data 1 1'),
(1490805,9,2,0,0,0,100,0,8000,8000,0,0,0,'',1,7,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Mogg - On Script - Say Line 7');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1490806 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1490806,9,0,0,0,0,100,0,0,0,0,0,0,'',54,80000,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Pause Waypoint'),
(1490806,9,1,0,0,0,100,0,0,0,0,0,0,'',1,8,5000,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Say Line 8'),
(1490806,9,2,0,0,0,100,0,2000,2000,0,0,0,'',45,2,2,0,0,0,0,19,14909,50,0,0,0,0,0,'On Script - Set Data 2 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1490900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1490900,9,0,0,0,0,100,0,0,0,0,0,0,'',89,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pooka - On Script - Start Random Movement'),
(1490900,9,1,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,1021.28,-2233.42,93.33,5.05,'Pooka - On Script - Move To Position'),
(1490900,9,2,0,0,0,100,0,4000,4000,0,0,0,'',1,0,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Pooka - On Script - Say Line 0'),
(1490900,9,3,0,0,0,100,0,4000,4000,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pooka - On Script - Set Run Off'),
(1490900,9,4,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,1013.24,-2221.47,92.9837,2.5,'Pooka - On Script - Move To Position'),
(1490900,9,5,0,0,0,100,0,5000,5000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,1017.95,-2224.33,93.08,4.7,'Pooka - On Script - Move To Position'),
(1490900,9,6,0,0,0,100,0,3000,3000,0,0,0,'',89,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Pooka - On Script - Start Random Movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1490901 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1490901,9,0,0,0,0,100,0,0,0,0,0,0,'',54,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Pause Waypoint'),
(1490901,9,1,0,0,0,100,0,1000,1000,0,0,0,'',5,18,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Play Emote 18'),
(1490901,9,2,0,0,0,100,0,2000,2000,0,0,0,'',5,18,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Play Emote 18');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1518600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1518600,9,0,0,0,0,100,0,0,0,0,0,0,'',17,10,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baby Murloc - Script - Set Emote State'),
(1518600,9,1,0,0,0,100,0,15000,15000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baby Murloc - Script - Set Emote State');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1614700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1614700,9,0,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Elisara Sunstriker - On Script - Say Line 0'),
(1614700,9,1,0,0,0,100,0,7000,7000,0,0,0,'',1,0,0,0,0,0,0,19,16144,0,0,0,0,0,0,'Elisara Sunstriker - On Script - Say Line 0 (Lord Saltheril)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1646400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1646400,9,0,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apothecary Venustus - On Script - Say Line 0'),
(1646400,9,1,0,0,0,100,0,7000,7000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apothecary Venustus - On Script - Say Line 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1670800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1670800,9,0,0,0,0,100,0,0,0,0,0,0,'',54,25000,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Pause Waypoint'),
(1670800,9,1,0,0,0,100,0,3000,3000,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Flag Standstate Kneel'),
(1670800,9,2,0,0,0,100,0,19000,19000,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Remove Flag Standstate Kneel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1670801 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1670801,9,0,0,0,0,100,0,0,0,0,0,0,'',54,245000,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Pause Waypoint'),
(1670801,9,1,0,0,0,100,0,3000,3000,0,0,0,'',17,379,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Play Emote 379'),
(1670801,9,2,0,0,0,100,0,235000,235000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Play Emote 0'),
(1670801,9,3,0,0,0,100,0,2000,2000,0,0,0,'',5,18,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Play Emote 18');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1672700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1672700,9,1,0,0,0,100,0,3000,3000,0,0,0,'',17,233,0,0,0,0,0,1,0,0,0,0,0,0,0,'Padaar - On Script - Set Emote State 233'),
(1672700,9,0,0,0,0,100,0,0,0,0,0,0,'',54,120000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Padaar - On Script - Pause Waypoint'),
(1672700,9,2,0,0,0,100,0,85000,85000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Padaar - On Script - Set Emote State 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1672701 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1672701,9,0,0,0,0,100,0,0,0,0,0,0,'',54,120000,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Pause Waypoint'),
(1672701,9,1,0,0,0,100,0,3000,3000,0,0,0,'',17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 69'),
(1672701,9,2,0,0,0,100,0,85000,85000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1674200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1674200,9,0,0,0,0,100,0,0,0,0,0,0,'',54,55000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kudrii - On Script - Pause Waypoint'),
(1674200,9,2,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.05848,'Kudrii - On Script - Set Orientation 5,05848'),
(1674200,9,1,0,0,0,100,0,24000,24000,0,0,0,'',11,32990,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kudrii - On Script - Cast \'Enchanting Cast Visual\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1674201 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1674201,9,0,0,0,0,100,0,0,0,0,0,0,'',54,15000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kudrii - On Script - Pause Waypoint'),
(1674201,9,1,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.87756,'Kudrii - On Script - Set Orientation 4,87756'),
(1674201,9,2,0,0,0,100,0,6000,6000,0,0,0,'',5,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kudrii - On Script - Play Emote 1'),
(1674201,9,3,0,0,0,100,0,3000,3000,0,0,0,'',5,273,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kudrii - On Script - Play Emote 273');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1675700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1675700,9,0,0,0,0,100,0,0,0,0,0,0,'',54,120000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Script - Pause Waypoint'),
(1675700,9,1,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,6.06725,'Bildine - On Script - Set Orientation 6,06725'),
(1675700,9,2,0,0,0,100,0,3000,3000,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Script - Set Flag Standstate Kneel'),
(1675700,9,3,0,0,0,100,0,114000,114000,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Script - Remove Flag Standstate Kneel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1675701 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1675701,9,0,0,0,0,100,0,0,0,0,0,0,'',54,60000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Script - Pause Waypoint'),
(1675701,9,1,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.58345,'Bildine - On Script - Set Orientation 5,58345'),
(1675701,9,2,0,0,0,100,0,2000,2000,0,0,0,'',17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Script - Set Emote State 69'),
(1675701,9,3,0,0,0,100,0,56000,56000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bildine - On Script - Set Emote State 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1701500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1701500,9,0,0,0,0,100,0,0,0,0,0,0,'',54,30000,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Pause Waypoint'),
(1701500,9,1,0,0,0,100,0,1000,1000,0,0,0,'',5,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'On Script - Play Emote 2'),
(1701500,9,2,0,0,0,100,0,3000,3000,0,0,0,'',10,11,7,6,0,0,0,1,0,0,0,0,0,0,0,'On Script - Play Random Emote (11, 7, 6)'),
(1701500,9,3,0,0,0,100,0,4000,4000,0,0,0,'',10,7,0,11,6,0,0,19,17046,20,0,0,0,0,0,'On Script - Play Random Emote (7, 0, 11, 6)'),
(1701500,9,4,0,0,0,100,0,4000,4000,0,0,0,'',10,11,6,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Play Random Emote (11, 6)'),
(1701500,9,5,0,0,0,100,0,6000,6000,0,0,0,'',10,7,11,6,0,0,0,19,17046,20,0,0,0,0,0,'On Script - Play Random Emote (7, 11, 6)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1720400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1720400,9,0,0,0,0,100,0,0,0,0,0,0,'',54,30000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Script - Pause Waypoint'),
(1720400,9,1,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,1.82184,'Farseer Nobundo - On Script - Set Orientation 1,82184'),
(1720400,9,2,0,0,0,100,0,3000,3000,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Script - Set Flag Standstate Kneel'),
(1720400,9,3,0,0,0,100,0,2000,2000,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Script - Remove Flag Standstate Kneel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1720401 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1720401,9,0,0,0,0,100,0,0,0,0,0,0,'',54,30000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Script - Pause Waypoint'),
(1720401,9,1,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.73819,'Farseer Nobundo - On Script - Set Orientation 5,73819'),
(1720401,9,2,0,0,0,100,0,19000,19000,0,0,0,'',11,32991,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Script - Cast \'Nature Cast Visual\''),
(1720401,9,3,0,0,0,100,0,6000,6000,0,0,0,'',75,33010,0,0,0,0,0,10,66776,18814,0,0,0,0,0,'Farseer Nobundo - On Script - Add Aura \'Windfury Impact Visual\''),
(1720401,9,4,0,0,0,100,0,0,0,0,0,0,'',75,33010,0,0,0,0,0,10,74499,18814,0,0,0,0,0,'Farseer Nobundo - On Script - Add Aura \'Windfury Impact Visual\''),
(1720401,9,5,0,0,0,100,0,0,0,0,0,0,'',5,273,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farseer Nobundo - On Script - Play Emote 273');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1720500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1720500,9,0,0,0,0,100,0,1000,1000,0,0,0,'',11,30218,0,0,0,0,0,19,17274,50,0,0,0,0,0,'Temper - On Script - Cast \'Fireball\''),
(1720500,9,1,0,0,0,100,0,2000,2000,0,0,0,'',12,17220,2,13000,0,0,0,8,0,0,0,-3266.49,-12929.1,11.4484,2.23998,'Temper - On Script - Summon Creature \'Hauteur Reborn\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1751900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1751900,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.95367,'Hobahken - On Script - Set Orientation 4,95367'),
(1751900,9,1,0,0,0,100,0,0,0,0,0,0,'',54,12000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Script - Pause Waypoint'),
(1751900,9,2,0,0,0,100,0,2000,2000,0,0,0,'',5,25,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Script - Play Emote 25'),
(1751900,9,3,0,0,0,100,0,2000,2000,0,0,0,'',11,32993,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Script - Cast \'Fire Cast Visual\''),
(1751900,9,4,0,0,0,100,0,5000,5000,0,0,0,'',45,1,1,0,0,0,0,10,66778,18814,0,0,0,0,0,'Hobahken - On Script - Set Data 1 1'),
(1751900,9,5,0,0,0,100,0,1000,1000,0,0,0,'',5,15,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Script - Play Emote 15');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1751901 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1751901,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,1.0094,'Hobahken - On Script - Set Orientation 1,0094'),
(1751901,9,1,0,0,0,100,0,0,0,0,0,0,'',54,12000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Script - Pause Waypoint'),
(1751901,9,2,0,0,0,100,0,2000,2000,0,0,0,'',5,25,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Script - Play Emote 25'),
(1751901,9,3,0,0,0,100,0,2000,2000,0,0,0,'',11,32993,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Script - Cast \'Fire Cast Visual\''),
(1751901,9,4,0,0,0,100,0,5000,5000,0,0,0,'',45,1,1,0,0,0,0,10,66777,18814,0,0,0,0,0,'Hobahken - On Script - Set Data 1 1'),
(1751901,9,5,0,0,0,100,0,1000,1000,0,0,0,'',5,15,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Script - Play Emote 15');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1751902 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1751902,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.16139,'Hobahken - On Script - Set Orientation 3,16139'),
(1751902,9,1,0,0,0,100,0,0,0,0,0,0,'',54,240000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Script - Pause Waypoint'),
(1751902,9,2,0,0,0,100,0,3000,3000,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Script - Set Flag Standstate Kneel'),
(1751902,9,3,0,0,0,100,0,235000,235000,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hobahken - On Script - Remove Flag Standstate Kneel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1752000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1752000,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,1.74215,'Gurrag - On Script - Set Orientation 1.74215'),
(1752000,9,1,0,0,0,100,0,0,0,0,0,0,'',54,60000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Script - Pause Waypoint'),
(1752000,9,2,0,0,0,100,0,3000,3000,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Script - Set Flag Standstate Kneel'),
(1752000,9,3,0,0,0,100,0,57000,57000,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Script - Remove Flag Standstate Kneel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1752001 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1752001,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.38812,'Gurrag - On Script - Set Orientation 0.38812'),
(1752001,9,1,0,0,0,100,0,0,0,0,0,0,'',54,9000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Script - Pause Waypoint'),
(1752001,9,2,0,0,0,100,0,2000,2000,0,0,0,'',11,32991,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Script - Cast \'Nature Cast Visual\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1752002 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1752002,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.21458,'Gurrag - On Script - Set Orientation 4.21458'),
(1752002,9,1,0,0,0,100,0,0,0,0,0,0,'',54,60000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Script - Pause Waypoint'),
(1752002,9,2,0,0,0,100,0,3000,3000,0,0,0,'',90,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Gurrag - On Script - Set Flag Standstate Sit Down'),
(1752002,9,3,0,0,0,100,0,57000,57000,0,0,0,'',91,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Script - Remove Flag Standstate Sit Down');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1752003 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1752003,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.31923,'Gurrag - On Script - Set Orientation 3.31923'),
(1752003,9,1,0,0,0,100,0,0,0,0,0,0,'',54,9000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Script - Pause Waypoint'),
(1752003,9,2,0,0,0,100,0,2000,2000,0,0,0,'',11,32991,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gurrag - On Script - Cast \'Nature Cast Visual\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1782200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1782200,9,0,0,0,0,100,0,20000,20000,0,0,0,'',11,31310,0,0,0,0,0,1,0,0,0,0,0,0,0,'Landen Stilwell - Action list  - cast Landen Stilwell Transform'),
(1782200,9,1,0,0,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Landen Stilwell - Action list - set faction'),
(1782200,9,2,0,0,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,50,0,0,0,0,0,0,'Landen Stilwell - Action list - start attack');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1838400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1838400,9,0,0,0,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Set Active On'),
(1838400,9,1,0,0,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Set Npc Flag 0'),
(1838400,9,2,0,0,0,100,0,1000,1000,0,0,0,'',11,34317,2,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Cast \'Transform Malukaz\''),
(1838400,9,3,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Say Line 0'),
(1838400,9,4,0,0,0,100,0,1000,1000,0,0,0,'',11,28892,0,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Cast \'Nature Channeling\''),
(1838400,9,5,0,0,0,100,0,4000,4000,0,0,0,'',1,1,8000,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Say Line 1'),
(1838400,9,6,0,0,0,100,0,4000,4000,0,0,0,'',1,2,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Say Line 2'),
(1838400,9,7,0,0,0,100,0,6000,6000,0,0,0,'',1,3,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Say Line 3'),
(1838400,9,8,0,0,0,100,0,500,500,0,0,0,'',28,28892,0,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Remove Aura \'Nature Channeling\''),
(1838400,9,9,0,0,0,100,0,1000,1000,0,0,0,'',11,34312,0,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Cast \'Summon Terokkar Wolf Spirit\''),
(1838400,9,10,0,0,0,100,0,2000,2000,0,0,0,'',45,1,1,0,0,0,0,19,19616,100,0,0,0,0,0,'Malukaz - On Script - Set Data 1 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1838401 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1838401,9,0,0,0,0,100,0,3000,3000,0,0,0,'',5,393,0,0,0,0,0,19,19616,20,0,0,0,0,0,'Malukaz - On Script - Play Emote 393'),
(1838401,9,1,0,0,0,100,0,3000,3000,0,0,0,'',1,0,0,0,0,0,0,19,19616,20,0,0,0,0,0,'Malukaz - On Script - Say Line 0'),
(1838401,9,2,0,0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,19,19616,20,0,0,0,0,0,'Malukaz - On Script - Say Line 1'),
(1838401,9,3,0,0,0,100,0,4000,4000,0,0,0,'',5,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Play Emote 2'),
(1838401,9,4,0,0,0,100,0,3000,3000,0,0,0,'',1,4,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Say Line 4'),
(1838401,9,5,0,0,0,100,0,5000,5000,0,0,0,'',41,1,0,0,0,0,0,19,19616,20,0,0,0,0,0,'Malukaz - On Script - Despawn Instant'),
(1838401,9,6,0,0,0,100,0,2000,2000,0,0,0,'',1,5,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Say Line 5'),
(1838401,9,7,0,0,0,100,0,0,0,0,0,0,'',11,34319,0,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Cast \'Transform Malukaz Back\''),
(1838401,9,8,0,0,0,100,0,0,0,0,0,0,'',81,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Set Npc Flag 3'),
(1838401,9,9,0,0,0,100,0,0,0,0,0,0,'',48,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Malukaz - On Script - Set Active Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1862900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1862900,9,0,0,0,0,100,0,0,0,0,0,0,'',5,11,0,0,0,0,0,1,0,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'Laugh\''),
(1862900,9,1,0,0,0,100,0,1000,1000,0,0,0,'',5,54,0,0,0,0,0,19,18626,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'SpecialAttack1H\' (Trainee Alcor)'),
(1862900,9,2,0,0,0,100,0,1000,1000,0,0,0,'',5,54,0,0,0,0,0,19,18627,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'SpecialAttack1H\' (Trainee Firea)'),
(1862900,9,3,0,0,0,100,0,1000,1000,0,0,0,'',5,25,0,0,0,0,0,1,0,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'Point\''),
(1862900,9,4,0,0,0,100,0,1000,1000,0,0,0,'',5,35,0,0,0,0,0,19,18626,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'AttackUnarmed\' (Trainee Alcor)'),
(1862900,9,5,0,0,0,100,0,1000,1000,0,0,0,'',5,35,0,0,0,0,0,19,18627,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'AttackUnarmed\' (Trainee Firea)'),
(1862900,9,6,0,0,0,100,0,1000,1000,0,0,0,'',5,274,0,0,0,0,0,1,0,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'No\''),
(1862900,9,7,0,0,0,100,0,1000,1000,0,0,0,'',5,60,0,0,0,0,0,19,18626,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'Kick\' (Trainee Alcor)'),
(1862900,9,8,0,0,0,100,0,1000,1000,0,0,0,'',5,60,0,0,0,0,0,19,18627,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'Kick\' (Trainee Firea)'),
(1862900,9,9,0,0,0,100,0,1000,1000,0,0,0,'',5,25,0,0,0,0,0,1,0,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'Point\''),
(1862900,9,10,0,0,0,100,0,1000,1000,0,0,0,'',5,36,0,0,0,0,0,19,18626,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'Attack1H\' (Trainee Alcor)'),
(1862900,9,11,0,0,0,100,0,1000,1000,0,0,0,'',5,36,0,0,0,0,0,19,18627,0,0,0,0,0,0,'Instructor Ciel - On Script - Emote \'Attack1H\' (Trainee Firea)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1880000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1880000,9,0,0,0,0,100,0,1000,1000,0,0,0,'',17,233,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 233'),
(1880000,9,1,0,0,0,100,0,59000,59000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 0'),
(1880000,9,2,0,0,0,100,0,1000,1000,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Flag Standstate Kneel'),
(1880000,9,3,0,0,0,100,0,50000,50000,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Remove Flag Standstate Kneel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1892900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1892900,9,0,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kyrenna - On Script - Say Line 0'),
(1892900,9,1,0,0,0,100,0,6000,6000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kyrenna - On Script - Say Line 3');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1892901 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1892901,9,0,0,0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kyrenna - On Script - Say Line 1'),
(1892901,9,1,0,0,0,100,0,6000,6000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kyrenna - On Script - Say Line 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2113400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2113400,9,0,0,0,0,100,0,3000,3000,0,0,0,'',1,0,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Eye of the Citadel - On Script - Say Line 0'),
(2113400,9,1,0,0,0,100,0,0,0,0,0,0,'',47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eye of the Citadel - On Script - Set Visibility On'),
(2113400,9,2,0,0,0,100,0,3000,3000,0,0,0,'',1,1,4000,0,0,0,0,12,1,0,0,0,0,0,0,'Eye of the Citadel - On Script - Say Line 1'),
(2113400,9,3,0,0,0,100,0,4000,4000,0,0,0,'',1,2,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Eye of the Citadel - On Script - Say Line 2'),
(2113400,9,4,0,0,0,100,0,3000,3000,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Eye of the Citadel - On Script - Set Visibility Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2233600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2233600,9,0,0,0,0,100,0,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Portal - ActionList - SET_ROOT'),
(2233600,9,1,0,0,0,100,0,15000,15000,0,0,0,'',11,38877,0,0,0,0,0,1,0,0,0,0,0,0,0,'Portal - ActionList - Cast SummonArcubus');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2246000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2246000,9,0,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,3672.28,5286.44,20.5852,5.40622,'Spirit  - action list - move to pos'),
(2246000,9,1,0,0,0,100,0,6000,6000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,3672.28,5286.44,20.5852,5.40622,'Spirit  - action list - Set Orientation'),
(2246000,9,2,0,0,0,100,0,2000,2000,0,0,0,'',9,0,0,0,0,0,0,20,185296,20,0,0,0,0,0,'Spirit  - action list - Activate object'),
(2246000,9,3,0,0,0,100,0,2000,2000,0,0,0,'',45,0,1,0,0,0,0,19,22268,20,0,0,0,0,0,'Spirit  - action list - Set data'),
(2246000,9,4,0,0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spirit  - action list - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2298900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2298900,9,0,0,0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,19,23152,80,0,0,0,0,0,'Vagath - On Script - Talk1'),
(2298900,9,1,0,0,0,100,0,5000,5000,0,0,0,'',1,0,0,0,0,0,0,19,22990,20,0,0,0,0,0,'Akama - On Script - Talk1'),
(2298900,9,2,0,0,0,100,0,4000,4000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Maiev - On Script - Talk1'),
(2298900,9,3,0,0,0,100,0,2500,2500,0,0,0,'',1,1,0,0,0,0,0,19,22990,20,0,0,0,0,0,'Akama - On Script - Talk2'),
(2298900,9,4,0,0,0,100,0,3000,3000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Maiev - On Script - Talk2'),
(2298900,9,5,0,0,0,100,0,15000,15000,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Maiev - On Script - Set React Passive'),
(2298900,9,6,0,0,0,100,0,0,0,0,0,0,'',18,512,0,0,0,0,0,1,0,0,0,0,0,0,0,'Maiev - On Script - Set Immune To NPC'),
(2298900,9,7,0,0,0,100,0,0,0,0,0,0,'',24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Maiev - On Script - evade'),
(2298900,9,8,0,0,0,100,0,2000,2000,0,0,0,'',11,34189,1,0,0,0,0,1,0,0,0,0,0,0,0,'Maiev - On Script - Stealth');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2299000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2299000,9,1,0,0,0,100,0,0,0,0,0,0,'',54,12000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Akama - On Script - pause Waypoint'),
(2299000,9,2,0,0,0,100,0,4000,4000,0,0,0,'',1,3,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Akama - On Script - Talk4'),
(2299000,9,3,0,0,0,100,0,6000,6000,0,0,0,'',1,4,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Akama - On Script - Talk5'),
(2299000,9,4,0,0,0,100,0,8000,8000,0,0,0,'',1,5,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Akama - On Script - Talk6');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2362200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2362200,9,0,0,0,0,100,0,5000,5000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kyle the Friendly - On Script - Say Line 2'),
(2362200,9,1,0,0,0,100,0,0,0,0,0,0,'',17,400,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kyle the Friendly - On Script - Set Emote State 400'),
(2362200,9,2,0,0,0,100,0,0,0,0,0,0,'',33,23616,0,0,0,0,0,21,10,0,0,0,0,0,0,'Kyle the Friendly - On Script - Quest Credit \'Kyle\'s Gone Missing!\''),
(2362200,9,4,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kyle the Friendly -On Script - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2525800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2525800,9,0,0,0,0,100,0,3000,3000,0,0,0,'',1,0,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2525801 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2525801,9,0,0,0,0,100,0,4000,4000,0,0,0,'',1,1,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Say Line 1'),
(2525801,9,1,0,0,0,100,0,6000,6000,0,0,0,'',1,0,6000,0,0,0,0,10,95029,25245,0,0,0,0,0,'Footman Rob - On Script - Say Line 0'),
(2525801,9,2,0,0,0,100,0,6000,6000,0,0,0,'',1,2,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Say Line 2'),
(2525801,9,3,0,0,0,100,0,6000,6000,0,0,0,'',1,1,6000,0,0,0,0,10,95029,25245,0,0,0,0,0,'Footman Rob - On Script - Say Line 1'),
(2525801,9,4,0,0,0,100,0,3000,3000,0,0,0,'',5,397,0,0,0,0,0,10,95029,25245,0,0,0,0,0,'Footman Rob - On Script - Play Emote 397'),
(2525801,9,5,0,0,0,100,0,7000,7000,0,0,0,'',17,423,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Set Emote State 423'),
(2525801,9,6,0,0,0,100,0,0,0,0,0,0,'',71,1,0,2703,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Change Equipment'),
(2525801,9,11,0,0,0,100,0,22000,22000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Set Emote State 0'),
(2525801,9,14,0,0,0,100,0,0,0,0,0,0,'',71,1,0,2703,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Change Equipment'),
(2525801,9,17,0,0,0,100,0,0,0,0,0,0,'',71,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Change Equipment');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2525802 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2525802,9,0,0,0,0,100,0,1000,1000,0,0,0,'',1,3,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Say Line 3'),
(2525802,9,4,0,0,0,100,0,6000,6000,0,0,0,'',5,11,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Play Emote 11'),
(2525802,9,7,0,0,0,100,0,1000,1000,0,0,0,'',5,274,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Play Emote 274');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2525803 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2525803,9,2,0,0,0,100,0,0,0,0,0,0,'',41,1,0,0,0,0,0,12,1,0,0,0,0,0,0,'Footman Rob - On Script - Despawn Instant'),
(2525803,9,3,0,0,0,100,0,100,100,0,0,0,'',41,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Footman Rob - On Script - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2527400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2527400,9,0,0,0,0,100,0,0,0,0,0,0,'',54,15000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Armorer Orkuruk - On Script - Pause Waypoint'),
(2527400,9,1,0,0,0,100,0,2000,2000,0,0,0,'',5,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Armorer Orkuruk - On Script - Play Emote 5'),
(2527400,9,2,0,0,0,100,0,3000,3000,0,0,0,'',1,0,10000,0,0,0,0,1,0,0,0,0,0,0,0,'Armorer Orkuruk - On Script - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2528900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2528900,9,0,0,0,0,100,0,0,0,0,0,0,'',54,12000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Master To\'bor - On Script - Pause Waypoint'),
(2528900,9,1,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.14906,'Wind Master To\'bor - On Script - Set Orientation 5,14906'),
(2528900,9,2,0,0,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Master To\'bor - On Script - Set Active On'),
(2528900,9,3,0,0,0,100,0,3000,3000,0,0,0,'',1,0,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Master To\'bor - On Script - Say Line 0'),
(2528900,9,4,0,0,0,100,0,3000,3000,0,0,0,'',45,1,1,0,0,0,0,10,95480,25286,0,0,0,0,0,'Wind Master To\'bor - On Script - Set Data 1 1'),
(2528900,9,5,0,0,0,100,0,0,0,0,0,0,'',48,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Master To\'bor - On Script - Set Active Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2540100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2540100,9,0,0,0,0,100,512,0,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seaforium Depth Charge - Script - Say Line 0'),
(2540100,9,1,0,0,0,100,512,1000,1000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seaforium Depth Charge - Script - Say Line 1'),
(2540100,9,2,0,0,0,100,512,1000,1000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seaforium Depth Charge - Script - Say Line 2'),
(2540100,9,3,0,0,0,100,512,1000,1000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seaforium Depth Charge - Script - Say Line 2'),
(2540100,9,4,0,0,0,100,512,1000,1000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seaforium Depth Charge - Script - Say Line 2'),
(2540100,9,5,0,0,0,100,512,1000,1000,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seaforium Depth Charge - Script - Say Line 2'),
(2540100,9,6,0,0,0,100,512,900,900,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seaforium Depth Charge - Script - Set Phase 2'),
(2540100,9,7,0,0,0,100,512,100,100,0,0,0,'',11,45502,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seaforium Depth Charge - Script - Cast Seaforium Depth Charge Explosion'),
(2540100,9,8,0,0,0,100,512,500,500,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seaforium Depth Charge - Script - Cast Seaforium Depth Charge Explosion');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2545600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2545600,9,0,0,0,0,100,0,1000,1000,0,0,0,'',11,45595,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vision of Kaganishu - Script - Cast Fireball'),
(2545600,9,1,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vision of Kaganishu - Script - Say');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2584900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2584900,9,0,0,0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist - Script - Set Phase 2'),
(2584900,9,1,0,0,0,100,0,5000,5000,0,0,0,'',12,26040,1,13000,0,0,0,8,0,0,0,3481.33,4099.85,17.839,3.35103,'Fezzix Geartwist - Script - Spawn Fezzixs Flying Machine'),
(2584900,9,2,0,0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,14,47247,188087,0,0,0,0,0,'Fezzix Geartwist - Script - Despawn Wreckage A'),
(2584900,9,3,0,0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,14,47248,188088,0,0,0,0,0,'Fezzix Geartwist - Script - Despawn Wreckage B'),
(2584900,9,4,0,0,0,100,0,0,0,0,0,0,'',70,60,0,0,0,0,0,14,47249,188089,0,0,0,0,0,'Fezzix Geartwist - Script - Despawn Wreckage C'),
(2584900,9,5,0,0,0,100,0,4000,4000,0,0,0,'',1,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fezzix Geartwist - Script - Say Line 2'),
(2584900,9,6,0,0,0,100,0,9000,9000,0,0,0,'',43,0,22719,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist - Script - Mount Display ID 22719'),
(2584900,9,7,0,0,0,100,0,4000,4000,0,0,0,'',1,2,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fezzix Geartwist - Script - Say Line 3'),
(2584900,9,8,0,0,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist - Script - Set Fly On'),
(2584900,9,9,0,0,0,100,0,0,0,0,0,0,'',53,0,25849,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist - Script - Start WP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2584901 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2584901,9,0,0,0,0,100,0,0,0,0,0,0,'',11,46419,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist - Script 2 - Cast Cosmetic - Explosion'),
(2584901,9,1,0,0,0,100,0,1000,1000,0,0,0,'',43,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist - Script 2 - Dismount'),
(2584901,9,2,0,0,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist - Script 2 - Turn Fly Off'),
(2584901,9,3,0,0,0,100,0,0,0,0,0,0,'',11,42963,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist - Script 2 - Cast Cosmetic - Combat Knockdown Self'),
(2584901,9,4,0,0,0,100,0,0,0,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist - Script 2 - Say Line 4'),
(2584901,9,5,0,0,0,100,0,5000,5000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fezzix Geartwist - Script 2 - Say Line 5');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2598300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2598300,9,0,0,0,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dorain Frosthoof - Script - Set Phase 2'),
(2598300,9,2,0,0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dorain Frosthoof - Script - Set Phase 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2701700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2701700,9,0,0,0,0,100,512,0,0,0,0,0,'',69,0,0,0,0,0,0,19,26407,25,1,0,0,0,0,'Depleted War Golem - Actionlist - Move to pos'),
(2701700,9,1,0,0,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Depleted War Golem - Actionlist - Say text 1'),
(2701700,9,2,0,0,0,100,512,3000,3000,0,0,0,'',11,47799,0,0,0,0,0,1,0,0,0,0,0,0,0,'Depleted War Golem - Actionlist - cast'),
(2701700,9,3,0,0,0,100,512,5000,5000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Depleted War Golem - Actionlist - Say text 2'),
(2701700,9,4,0,0,0,100,512,0,0,0,0,0,'',11,47797,0,0,0,0,0,23,0,0,0,0,0,0,0,'Depleted War Golem - Actionlist - Cast \'War Golem Charge Credit\''),
(2701700,9,5,0,0,0,100,512,0,0,0,0,0,'',24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Depleted War Golem - Actionlist - evade');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2714100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2714100,9,0,0,0,0,100,0,0,0,0,0,0,'',54,17000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Librarian Hamilton - On Script - Pause Waypoint'),
(2714100,9,1,0,0,0,100,0,3000,3000,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Librarian Hamilton - On Script - Set Flag Standstate Kneel'),
(2714100,9,2,0,0,0,100,0,11000,11000,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Librarian Hamilton - On Script - Remove Flag Standstate Kneel');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2729900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2729900,9,0,0,0,0,100,0,0,0,0,0,0,'',54,55000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Pause Waypoint'),
(2729900,9,1,0,0,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Set Active On'),
(2729900,9,2,0,0,0,100,0,3000,3000,0,0,0,'',17,133,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Set Emote State 133'),
(2729900,9,3,0,0,0,100,0,10000,10000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Set Emote State 0'),
(2729900,9,4,0,0,0,100,0,3000,3000,0,0,0,'',1,0,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Say Line 0'),
(2729900,9,5,0,0,0,100,0,5000,5000,0,0,0,'',45,3,3,0,0,0,0,10,95580,27300,0,0,0,0,0,'Initiate Greer - On Script - Set Data 3 3'),
(2729900,9,6,0,0,0,100,0,1000,1000,0,0,0,'',45,1,1,0,0,0,0,10,95580,27300,0,0,0,0,0,'Initiate Greer - On Script - Set Data 1 1'),
(2729900,9,7,0,0,0,100,0,6000,6000,0,0,0,'',1,1,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Say Line 1'),
(2729900,9,8,0,0,0,100,0,4000,4000,0,0,0,'',45,2,2,0,0,0,0,10,95580,27300,0,0,0,0,0,'Initiate Greer - On Script - Set Data 2 2'),
(2729900,9,9,0,0,0,100,0,2000,2000,0,0,0,'',1,0,6000,0,0,0,0,10,95580,27300,0,0,0,0,0,'Initiate Greer - On Script - Say Line 0'),
(2729900,9,10,0,0,0,100,0,14000,14000,0,0,0,'',1,2,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Say Line 2'),
(2729900,9,11,0,0,0,100,0,0,0,0,0,0,'',45,4,4,0,0,0,0,10,95580,27300,0,0,0,0,0,'Initiate Greer - On Script - Set Data 4 4'),
(2729900,9,12,0,0,0,100,0,2000,2000,0,0,0,'',48,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Set Active Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2729901 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2729901,9,0,0,0,0,100,0,0,0,0,0,0,'',54,70000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Pause Waypoint'),
(2729901,9,1,0,0,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Set Active On'),
(2729901,9,2,0,0,0,100,0,3000,3000,0,0,0,'',17,133,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Set Emote State 133'),
(2729901,9,3,0,0,0,100,0,64000,64000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Set Emote State 0'),
(2729901,9,4,0,0,0,100,0,0,0,0,0,0,'',48,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Initiate Greer - On Script - Set Active Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2730100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2730100,9,0,0,0,0,100,0,0,0,0,0,0,'',54,16000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apprentice Trotter - On Script - Pause Waypoint'),
(2730100,9,1,0,0,0,100,0,3000,3000,0,0,0,'',17,133,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apprentice Trotter - On Script - Set Emote State 133'),
(2730100,9,2,0,0,0,100,0,8000,8000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Apprentice Trotter - On Script - Set Emote State 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2730200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2730200,9,1,0,0,0,100,0,10000,10000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 0'),
(2730200,9,0,0,0,0,100,0,3000,3000,0,0,0,'',17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 69');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2736400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2736400,9,0,0,0,0,100,0,2000,2000,0,0,0,'',1,0,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Jimmy the Stable Boy - On Script - Say Line 0'),
(2736400,9,1,0,0,0,100,0,6000,6000,0,0,0,'',1,0,6000,0,0,0,0,10,95026,27010,0,0,0,0,0,'Jimmy the Stable Boy - On Script - Say Line 0'),
(2736400,9,2,0,0,0,100,0,0,0,0,0,0,'',75,48478,0,0,0,0,0,10,98139,27365,0,0,0,0,0,'Jimmy the Stable Boy - On Script - Add Aura \'Transform - Stabled Pet Appearance\''),
(2736400,9,3,0,0,0,100,0,6000,6000,0,0,0,'',1,1,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Jimmy the Stable Boy - On Script - Say Line 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2736401 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2736401,9,0,0,0,0,100,0,6000,6000,0,0,0,'',1,2,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Jimmy the Stable Boy - On Script - Say Line 2'),
(2736401,9,1,0,0,0,100,0,6000,6000,0,0,0,'',1,3,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Jimmy the Stable Boy - On Script - Say Line 3');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2798700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2798700,9,0,0,0,0,100,0,10000,10000,0,0,0,'',1,0,0,0,0,0,0,21,40,0,0,0,0,0,0,'27987 - Action List - talk');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2812000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2812000,9,0,0,61,0,100,512,0,0,0,0,0,'',69,0,0,0,0,0,0,11,28362,10,0,0,0,0,0,'Lafoo - On Script - Move To Closest Creature \'Glinting Dirt\''),
(2812000,9,1,0,61,0,100,512,2500,2500,0,0,0,'',11,51405,2,0,0,0,0,1,0,0,0,0,0,0,0,'Lafoo - On Script - Cast \'Digging for Treasure\''),
(2812000,9,2,0,61,0,100,512,5000,5000,0,0,0,'',45,1,1,0,0,0,0,9,28362,0,2,0,0,0,0,'Lafoo - On Script - Set Data 1 1'),
(2812000,9,3,0,61,0,100,512,1000,5000,0,0,0,'',24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lafoo - On Script - Evade');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2819200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2819200,9,0,0,0,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Machine - Action List - Set Fly ON'),
(2819200,9,1,0,0,0,100,0,0,0,0,0,0,'',85,46598,0,0,0,0,0,1,0,0,0,0,0,0,0,'Machine - Action List - CrossCast'),
(2819200,9,2,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,5832.7,436.761,669.141,0.612513,'Machine - Action List - InvokerCast'),
(2819200,9,3,0,0,0,100,0,6000,6000,0,0,0,'',11,50987,0,0,0,0,0,1,0,0,0,0,0,0,0,'Machine - Action List - cast teleportation'),
(2819200,9,4,0,0,0,100,0,3000,3000,0,0,0,'',53,1,28192,0,0,0,0,1,0,0,0,0,0,0,0,'Machine - Action List - Start wp');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2819201 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2819201,9,0,0,0,0,100,0,11000,11000,0,0,0,'',11,51036,0,0,0,0,0,1,0,0,0,0,0,0,0,'Machine - Action List - cast spell to invok AirPatrol');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2819202 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2819202,9,1,0,0,0,100,0,0,0,0,0,0,'',75,61360,0,0,0,0,0,21,10,0,0,0,0,0,0,'@Machine - Actionlist - Add parachute'),
(2819202,9,2,0,0,0,100,0,0,0,0,0,0,'',11,50630,0,0,0,0,0,1,0,0,0,0,0,0,0,'@Machine - Actionlist - Eject passenger');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2825600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2825600,9,0,0,0,0,100,0,5000,5000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Voice of Nozronn - On Script - Say Line 0'),
(2825600,9,1,0,0,0,100,0,5000,5000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Voice of Nozronn - On Script - Say Line 1'),
(2825600,9,2,0,0,0,100,0,5000,5000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Voice of Nozronn - On Script - Say Line 2'),
(2825600,9,3,0,0,0,100,0,5000,5000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Voice of Nozronn - On Script - Say Line 3'),
(2825600,9,4,0,0,0,100,0,5000,5000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Voice of Nozronn - On Script - Say Line 4'),
(2825600,9,5,0,0,0,100,0,5000,5000,0,0,0,'',33,28256,0,0,0,0,0,18,30,0,0,0,0,0,0,'Voice of Nozronn - On Script - Quest Credit \'The Bones of Nozronn\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2839100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2839100,9,0,0,0,0,100,0,1000,1000,0,0,0,'',5,66,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death Knight Initiate - On Script - Play Emote 66'),
(2839100,9,1,0,0,0,100,0,2000,2000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death Knight Initiate - On Script - Say Line 2'),
(2839100,9,2,0,0,0,100,0,6000,6000,0,0,0,'',5,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Death Knight Initiate - On Script - Play Emote 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2866900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2866900,9,0,0,0,0,100,512,1700,1700,0,0,0,'',53,1,28669,0,0,0,0,1,0,0,0,0,0,0,0,'Flying Fiend - On Script - Start Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2902200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2902200,9,0,0,0,0,100,0,3300,3300,0,0,0,'',1,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Halazzi - On Script - Say Line 0'),
(2902200,9,1,0,0,0,100,0,5200,5200,0,0,0,'',45,0,1,0,0,0,0,19,29024,20,0,0,0,0,0,'Halazzi - On Script - Set Data 0 1'),
(2902200,9,2,0,0,0,100,0,5600,5600,0,0,0,'',45,0,1,0,0,0,0,19,29023,20,0,0,0,0,0,'Halazzi - On Script - Set Data 0 1'),
(2902200,9,3,0,0,0,100,0,7700,7700,0,0,0,'',45,0,1,0,0,0,0,19,29021,20,0,0,0,0,0,'Halazzi - On Script - Set Data 0 1'),
(2902200,9,4,0,0,0,100,0,8300,8300,0,0,0,'',45,0,2,0,0,0,0,19,29023,20,0,0,0,0,0,'Halazzi - On Script - Set Data 0 2'),
(2902200,9,5,0,0,0,100,0,800,800,0,0,0,'',11,42466,0,0,0,0,0,1,0,0,0,0,0,0,0,'Halazzi - On Script - Cast \'Cosmetic - Zul\'Aman Spirit Effect\''),
(2902200,9,6,0,0,0,100,0,0,0,0,0,0,'',45,0,2,0,0,0,0,19,29021,20,0,0,0,0,0,'Halazzi - On Script - Set Data 0 2'),
(2902200,9,7,0,0,0,100,0,0,0,0,0,0,'',45,0,2,0,0,0,0,19,29024,20,0,0,0,0,0,'Halazzi - On Script - Set Data 0 2'),
(2902200,9,8,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Halazzi - On Script - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2942900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2942900,9,0,0,0,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Janks - On Script - Set Active On'),
(2942900,9,1,0,0,0,100,0,0,0,0,0,0,'',91,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Janks - On Script - Remove Flag Standstate Sit Down'),
(2942900,9,2,0,0,0,100,0,0,0,0,0,0,'',1,0,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Janks - On Script - Say Line 0'),
(2942900,9,3,0,0,0,100,0,5000,5000,0,0,0,'',1,1,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Janks - On Script - Say Line 1'),
(2942900,9,4,0,0,0,100,0,5000,5000,0,0,0,'',1,2,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Janks - On Script - Say Line 2'),
(2942900,9,5,0,0,0,100,0,5000,5000,0,0,0,'',1,3,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Janks - On Script - Say Line 3'),
(2942900,9,6,0,0,0,100,0,3000,3000,0,0,0,'',90,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Janks - On Script - Set Flag Standstate Sit Down'),
(2942900,9,7,0,0,0,100,0,0,0,0,0,0,'',48,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Janks - On Script - Set Active Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2972400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2972400,9,0,0,0,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Library Guardian - On Script - Set Active On'),
(2972400,9,1,0,0,0,100,0,0,0,0,0,0,'',66,1,0,0,0,0,0,19,29746,25,0,0,0,0,0,'Library Guardian - On Script - Set Orientation Closest Creature \'Databank\''),
(2972400,9,2,0,0,0,100,0,100,100,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Library Guardian - On Script - Set Rooted On'),
(2972400,9,3,0,0,0,100,0,0,0,0,0,0,'',1,0,6000,0,0,0,0,1,0,0,0,0,0,0,0,'Library Guardian - On Script - Say Line 0'),
(2972400,9,4,0,0,0,100,0,1300,1300,0,0,0,'',11,55134,0,0,0,0,0,19,29746,25,0,0,0,0,0,'Library Guardian - On Script - Cast \'Data Stream\''),
(2972400,9,5,0,0,0,100,0,12000,12000,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Library Guardian - On Script - Set Rooted Off'),
(2972400,9,6,0,0,0,100,0,0,0,0,0,0,'',48,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Library Guardian - On Script - Set Active Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2986300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2986300,9,0,0,0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Persistence - On Script - Move To Invoker');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3021900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3021900,9,1,0,0,0,100,512,5000,5000,5000,5000,0,'',69,0,0,0,0,0,0,8,0,0,0,7149.65,-2189.75,759.32,0,'Ethereal Frostworg - On Script - Move To Position'),
(3021900,9,2,0,0,0,100,512,1000,1000,1000,1000,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Say Line 1'),
(3021900,9,3,0,0,0,100,512,7000,7000,7000,7000,0,'',89,20,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Start Random Movement'),
(3021900,9,4,0,0,0,100,512,1000,1000,1000,1000,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Say Line 2'),
(3021900,9,5,0,0,0,100,512,1000,1000,1000,1000,0,'',11,56325,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Cast \'Summon Infiltrator\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3021901 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3021901,9,1,0,0,0,100,512,5000,5000,5000,5000,0,'',69,0,0,0,0,0,0,8,0,0,0,7220.37,-2228.26,758.873,0,'Ethereal Frostworg - On Script - Move To Position'),
(3021901,9,2,0,0,0,100,512,1000,1000,1000,1000,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Say Line 1'),
(3021901,9,3,0,0,0,100,512,7000,7000,7000,7000,0,'',89,20,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Start Random Movement'),
(3021901,9,4,0,0,0,100,512,1000,1000,1000,1000,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Say Line 2'),
(3021901,9,5,0,0,0,100,512,1000,1000,1000,1000,0,'',11,56325,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Cast \'Summon Infiltrator\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3021902 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3021902,9,1,0,0,0,100,512,5000,5000,5000,5000,0,'',69,0,0,0,0,0,0,8,0,0,0,7181.58,-2264.69,758.043,0,'Ethereal Frostworg - On Script - Move To Position'),
(3021902,9,2,0,0,0,100,512,1000,1000,1000,1000,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Say Line 1'),
(3021902,9,3,0,0,0,100,512,7000,7000,7000,7000,0,'',89,20,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Start Random Movement'),
(3021902,9,4,0,0,0,100,512,1000,1000,1000,1000,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Say Line 2'),
(3021902,9,5,0,0,0,100,512,1000,1000,1000,1000,0,'',11,56325,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ethereal Frostworg - On Script - Cast \'Summon Infiltrator\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3047700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3047700,9,0,0,0,0,100,0,3000,3000,0,0,0,'',53,1,30477,0,0,0,0,1,0,0,0,0,0,0,0,'D16 Propelled Delivery Device script - Start WP movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3047900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3047900,9,0,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,7762.6,-2834.03,1216.85,0,'Stormhoof\'s Spirit script - Move to position'),
(3047900,9,1,0,0,0,100,0,2500,2500,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormhoof\'s Spirit script - Say line 0'),
(3047900,9,2,0,0,0,100,0,6000,6000,0,0,0,'',45,0,1,0,0,0,0,19,30381,20,0,0,0,0,0,'Stormhoof\'s Spirit script - Set data 0 1 Xarantaur'),
(3047900,9,3,0,0,0,100,0,6000,6000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormhoof\'s Spirit script - Say line 1'),
(3047900,9,4,0,0,0,100,0,4500,4500,0,0,0,'',1,1,0,0,0,0,0,19,30381,20,0,0,0,0,0,'Stormhoof\'s Spirit script - Xarantaur say line 1'),
(3047900,9,5,0,0,0,100,0,7000,7000,0,0,0,'',1,2,0,0,0,0,0,19,30381,20,0,0,0,0,0,'Stormhoof\'s Spirit script - Xarantaur say line 2'),
(3047900,9,6,0,0,0,100,0,7000,7000,0,0,0,'',1,3,0,0,0,0,0,19,30381,20,0,0,0,0,0,'Stormhoof\'s Spirit script - Xarantaur say line 3'),
(3047900,9,7,0,0,0,100,0,6000,6000,0,0,0,'',45,0,2,0,0,0,0,19,30381,20,0,0,0,0,0,'Stormhoof\'s Spirit script - Set data 0 2 Xarantaur'),
(3047900,9,8,0,0,0,100,0,6000,6000,0,0,0,'',45,0,3,0,0,0,0,19,30381,20,0,0,0,0,0,'Stormhoof\'s Spirit script - Set data 0 3 Xarantaur'),
(3047900,9,9,0,0,0,100,0,6000,6000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormhoof\'s Spirit script - Say line 2'),
(3047900,9,10,0,0,0,100,0,6000,6000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormhoof\'s Spirit script - Say line 3'),
(3047900,9,11,0,0,0,100,0,6000,6000,0,0,0,'',1,6,0,0,0,0,0,19,30381,20,0,0,0,0,0,'Stormhoof\'s Spirit script - Xarantaur say line 6'),
(3047900,9,12,0,0,0,100,0,3000,3000,0,0,0,'',5,66,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormhoof\'s Spirit script - Play emote'),
(3047900,9,13,0,0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,7765.11,-2832.31,1216.81,0,'Stormhoof\'s Spirit script - Move to position'),
(3047900,9,14,0,0,0,100,0,2500,2500,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stormhoof\'s Spirit script - Set orientation');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3048700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3048700,9,0,0,0,0,100,0,3000,3000,0,0,0,'',53,1,30487,0,0,0,0,1,0,0,0,0,0,0,0,'D16 Propelled Delivery Device script - Start WP movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3083500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3083500,9,0,0,0,0,100,0,0,0,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Set Flag Standstate Kneel'),
(3083500,9,1,0,0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Say Line 0'),
(3083500,9,2,0,0,0,100,0,1500,1500,0,0,0,'',45,0,1,0,0,0,0,19,30836,10,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Set Data 0 1'),
(3083500,9,3,0,0,0,100,0,1500,1500,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Say Line 1'),
(3083500,9,4,0,0,0,100,0,6500,6500,0,0,0,'',45,0,2,0,0,0,0,19,30836,10,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Set Data 0 2'),
(3083500,9,5,0,0,0,100,0,500,500,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Say Line 2'),
(3083500,9,6,0,0,0,100,0,3500,3500,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Say Line 3'),
(3083500,9,7,0,0,0,100,0,6000,6000,0,0,0,'',45,0,3,0,0,0,0,19,30836,10,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Set Data 0 3'),
(3083500,9,8,0,0,0,100,0,4000,4000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Say Line 4'),
(3083500,9,9,0,0,0,100,0,4000,4000,0,0,0,'',45,0,4,0,0,0,0,19,30836,10,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Set Data 0 4'),
(3083500,9,10,0,0,0,100,0,8000,8000,0,0,0,'',45,0,5,0,0,0,0,19,30836,10,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Set Data 0 5'),
(3083500,9,11,0,0,0,100,0,4000,4000,0,0,0,'',91,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Remove Flag Standstate Kneel'),
(3083500,9,12,0,0,0,100,0,1000,1000,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Say Line 5'),
(3083500,9,13,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,6816.33,3801.11,621.153,0,'Image of a Shadow Cultist - On Script - Move To Position'),
(3083500,9,14,0,0,0,100,0,4000,4000,0,0,0,'',45,0,6,0,0,0,0,19,30836,30,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Set Data 0 6'),
(3083500,9,15,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Image of a Shadow Cultist - On Script - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3088700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3088700,9,0,0,0,0,100,0,0,0,0,0,0,'',11,58016,2,0,0,0,0,1,0,0,0,0,0,0,0,'Scourge Package - On Script - Cast \'Scourge Package Visual\''),
(3088700,9,1,0,0,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scourge Package - On Script - Set Faction 35');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3088701 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3088701,9,0,0,0,0,100,0,0,0,0,0,0,'',11,58022,2,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Cast \'Scourge Package Visual\''),
(3088701,9,1,0,0,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scourge Package - On Script - Set Faction 35');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3088702 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3088702,9,0,0,0,0,100,0,0,0,0,0,0,'',11,58020,2,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Cast \'Scourge Package Visual\''),
(3088702,9,1,0,0,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scourge Package - On Script - Set Faction 35');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3088703 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3088703,9,0,0,0,0,100,0,0,0,0,0,0,'',11,58023,2,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Cast \'Scourge Package Visual\''),
(3088703,9,1,0,0,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scourge Package - On Script - Set Faction 35');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3095900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3095900,9,0,0,0,0,100,0,7000,7000,7000,7000,0,'',69,0,0,0,0,0,0,8,0,0,0,7242.77,3631.67,814.064,2.227,'Lady Nightswood\'s Moveto Target Bunny - On Script - Move To Position'),
(3095900,9,1,0,0,0,100,0,8000,8000,8000,8000,0,'',11,25727,2,0,0,0,0,1,0,0,0,0,0,0,0,'Lady Nightswood\'s Moveto Target Bunny - On Script - Cast \'Not-So-Honorable Combat: Summon Lady Nightswood\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3129000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3129000,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,19,31283,0,0,0,0,0,0,'Darion Morgraine - Script - Face Orbaz Bloodbane'),
(3129000,9,1,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darion Morgraine - Script - Say Line 1'),
(3129000,9,2,0,0,0,100,0,7000,7000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darion Morgraine - Script - Say Line 2'),
(3129000,9,3,0,0,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,19,31283,0,0,0,0,0,0,'Darion Morgraine - Script - Attack Orbaz Bloodbane'),
(3129000,9,4,0,0,0,100,0,7000,7000,0,0,0,'',1,6,0,0,0,0,0,19,31283,0,0,0,0,0,0,'Darion Morgraine - Script - Say Line 7 (Orbaz Bloodbane)'),
(3129000,9,5,0,0,0,100,0,0,0,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darion Morgraine - Script - Set Home Position'),
(3129000,9,6,0,0,0,100,0,7000,7000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darion Morgraine - Script - Say Line 3');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3129001 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3129001,9,0,0,0,0,100,0,5000,5000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darion Morgraine - Script 2 - Say Line 4'),
(3129001,9,1,0,0,0,100,0,10000,10000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darion Morgraine - Script 2 - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3130100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3130100,9,0,0,0,0,100,0,100,100,0,0,0,'',11,34427,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Cast Ethereal Teleport'),
(3130100,9,1,0,0,0,100,0,5000,5000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 0'),
(3130100,9,2,0,0,0,100,0,1000,1000,0,0,0,'',11,53274,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Cast Icebound Visage'),
(3130100,9,3,0,0,0,100,0,4000,4000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 1'),
(3130100,9,4,0,0,0,100,0,5000,5000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 2'),
(3130100,9,5,0,0,0,100,0,5000,5000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 3'),
(3130100,9,6,0,0,0,100,0,5000,5000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 4'),
(3130100,9,7,0,0,0,100,0,3000,3000,0,0,0,'',1,0,0,0,0,0,0,19,31428,0,0,0,0,0,0,'The Lich King - Script - Say Line 0 (Crusader Olakin Sainrith)'),
(3130100,9,8,0,0,0,100,0,2000,2000,0,0,0,'',45,1,1,0,0,0,0,19,30698,0,0,0,0,0,0,'The Lich King - Script - Set Data 1 1 on Morbidus'),
(3130100,9,9,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3163000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3163000,9,0,0,0,0,100,0,6000,6000,0,0,0,'',11,59335,0,0,0,0,0,1,0,0,0,0,0,0,0,'Skytalon Explosion Bunny - On Script - Cast \'Explode Frost Wyrm\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3189200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3189200,9,2,0,0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkspeaker R\'khem - On Script - Despawn'),
(3189200,9,0,0,0,0,100,0,500,500,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkspeaker R\'khem - On Script - Say Line 0'),
(3189200,9,1,0,0,0,100,0,3000,3000,0,0,0,'',11,51347,0,0,0,0,0,1,0,0,0,0,0,0,0,'Darkspeaker R\'khem - On Script - Cast \'Teleport Visual Only\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3218400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3218400,9,0,0,0,0,100,0,2000,2000,0,0,0,'',45,1,1,0,0,0,0,19,32239,0,0,0,0,0,0,'The Lich King - Script - Set Data 1 1 (Highlord Tirion Fordring)'),
(3218400,9,1,0,0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,19,32239,0,0,0,0,0,0,'The Lich King - Script - Face Highlord Tirion Fordring'),
(3218400,9,2,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 0'),
(3218400,9,3,0,0,0,100,0,11000,11000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 1'),
(3218400,9,4,0,0,0,100,0,8000,8000,0,0,0,'',1,5,0,0,0,0,0,19,32239,0,0,0,0,0,0,'The Lich King - Script - Say Line 5 (Highlord Tirion Fordring)'),
(3218400,9,5,0,0,0,100,0,5500,5500,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 2'),
(3218400,9,6,0,0,0,100,0,5500,5500,0,0,0,'',1,6,0,0,0,0,0,19,32239,0,0,0,0,0,0,'The Lich King - Script - Say Line 6 (Highlord Tirion Fordring)'),
(3218400,9,7,0,0,0,100,0,5500,5500,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 3'),
(3218400,9,8,0,0,0,100,0,11000,11000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 4'),
(3218400,9,9,0,0,0,100,0,5500,5500,0,0,0,'',1,7,0,0,0,0,0,19,32239,0,0,0,0,0,0,'The Lich King - Script - Say Line 7 (Highlord Tirion Fordring)'),
(3218400,9,10,0,0,0,100,0,11000,11000,0,0,0,'',1,8,0,0,0,0,0,19,32239,0,0,0,0,0,0,'The Lich King - Script - Say Line 8 (Highlord Tirion Fordring)'),
(3218400,9,11,0,0,0,100,0,5000,5000,0,0,0,'',45,2,2,0,0,0,0,19,32239,0,0,0,0,0,0,'The Lich King - Script - Set Data 2 2 (Highlord Tirion Fordring)'),
(3218400,9,12,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,9,32241,0,200,0,0,0,0,'The Lich King - Script - Set Data 2 2 (Disguised Crusader)'),
(3218400,9,13,0,0,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,19,32239,0,0,0,0,0,0,'The Lich King - Script - Set Data 3 3 (Highlord Tirion Fordring)'),
(3218400,9,14,0,0,0,100,0,0,0,0,0,0,'',5,34,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Play emote OneShotWoundCritical'),
(3218400,9,15,0,0,0,100,0,0,0,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 5'),
(3218400,9,16,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,10,109757,24042,0,0,0,0,0,'The Lich King - Script - Set Data 1 1 (Generic Trigger LAB)'),
(3218400,9,17,0,0,0,100,0,500,500,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Set Bytes 1'),
(3218400,9,18,0,0,0,100,0,0,0,0,0,0,'',18,512,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Set Immune to NPc'),
(3218400,9,19,0,0,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,9,32241,0,200,0,0,0,0,'The Lich King - Script - Set Data 3 3 (Disguised Crusader)'),
(3218400,9,20,0,0,0,100,0,4000,4000,0,0,0,'',1,0,0,0,0,0,0,19,32241,0,0,0,0,0,0,'The Lich King - Script - Say Line 0 (Disguised Crusader)'),
(3218400,9,21,0,0,0,100,0,0,0,0,0,0,'',45,5,5,0,0,0,0,9,32241,0,200,0,0,0,0,'The Lich King - Script - Set Data 5 5 (Disguised Crusader)'),
(3218400,9,22,0,0,0,100,0,5000,5000,0,0,0,'',1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 5'),
(3218400,9,23,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,9,32175,0,200,0,0,0,0,'The Lich King - Script - Say Line 5'),
(3218400,9,24,0,0,0,100,0,10000,10000,0,0,0,'',12,32312,1,300000,0,0,0,8,0,0,0,6173.66,2673.54,574.206,1.9871,'The Lich King - Script - Set Data Chosen Zealot'),
(3218400,9,25,0,0,0,100,0,180000,180000,0,0,0,'',45,2,2,0,0,0,0,19,32311,0,0,0,0,0,0,'The Lich King - Script - Set Data 2 2 on Koltira Deathweaver');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3231200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3231200,9,0,0,0,0,100,0,0,0,0,0,0,'',11,61487,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Cast Tirions Gambit Event Credit'),
(3231200,9,1,0,0,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Say Line 0'),
(3231200,9,2,0,0,0,100,0,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Say Line 0'),
(3231200,9,3,0,0,0,100,0,0,0,0,0,0,'',24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Say Line 0'),
(3231200,9,4,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Say Line 0'),
(3231200,9,5,0,0,0,100,0,0,0,0,0,0,'',50,193941,120,0,0,0,0,8,0,0,0,6133.57,2757.82,573.914,0,'Highlord Darion Mograine - On Data Set 2 2 - Cast Tirions Gambit Event Credit'),
(3231200,9,6,0,0,0,100,0,9000,9000,0,0,0,'',1,1,0,0,0,0,0,19,32311,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Say Line 1 on Koltira Deathweaver'),
(3231200,9,7,0,0,0,100,0,9000,9000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Say Line 1 on Darion Mograine'),
(3231200,9,8,0,0,0,100,0,0,0,0,0,0,'',45,6,6,0,0,0,0,19,32239,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Set Data on Highlord Tirion Fordring'),
(3231200,9,9,0,0,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,19,32310,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Set Data on Highlord Tirion Fordring'),
(3231200,9,10,0,0,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,19,32311,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Set Data on Highlord Tirion Fordring'),
(3231200,9,11,0,0,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,9,32309,0,200,0,0,0,0,'Highlord Darion Mograine - Script - Set Data on Highlord Tirion Fordring'),
(3231200,9,12,0,0,0,100,0,0,0,0,0,0,'',45,4,4,0,0,0,0,9,32241,0,200,0,0,0,0,'Highlord Darion Mograine - Script - Set Data on Disguised Crusader'),
(3231200,9,13,0,0,0,100,0,5000,5000,0,0,0,'',45,6,6,0,0,0,0,9,32241,0,200,0,0,0,0,'Highlord Darion Mograine - Script - Set Data on Disguised Crusader'),
(3231200,9,14,0,0,0,100,0,0,0,0,0,0,'',41,60000,6,0,0,0,0,1,0,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Despawn'),
(3231200,9,15,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,32184,0,0,0,0,0,0,'Highlord Darion Mograine - Script - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3244300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3244300,9,0,0,0,0,100,0,2000,2000,2000,2000,0,'',45,1,1,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - On Script - Set Data 1 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3244500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3244500,9,1,0,0,0,100,512,2000,2000,2000,2000,0,'',11,60056,2,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Cast \'Summon Rampaging Ghoul\''),
(3244500,9,2,0,0,0,100,512,1000,1000,1000,1000,0,'',11,60058,2,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Cast \'Summon Living Plague\''),
(3244500,9,3,0,0,0,100,512,1000,1000,1000,1000,0,'',11,60058,2,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Cast \'Summon Living Plague\''),
(3244500,9,4,0,0,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,19,32442,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Set Data 1 1'),
(3244500,9,5,0,0,0,100,512,0,0,0,0,0,'',45,1,2,0,0,0,0,19,31773,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Set Data 1 2'),
(3244500,9,6,0,0,0,100,512,1000,1000,1000,1000,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Despawn In 1000 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3244501 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3244501,9,0,0,0,0,100,512,7000,7000,7000,7000,0,'',11,59876,0,0,0,0,0,21,50,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Cast \'Kill Credit\''),
(3244501,9,1,0,0,0,100,512,1500,1500,1500,1500,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Say Line 2'),
(3244501,9,2,0,0,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,19,32442,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Set Data 1 1'),
(3244501,9,3,0,0,0,100,512,0,0,0,0,0,'',45,1,2,0,0,0,0,19,31773,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Set Data 1 2'),
(3244501,9,4,0,0,0,100,512,1000,1000,1000,1000,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Despawn In 1000 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3244502 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3244502,9,1,0,0,0,100,512,1000,1000,1000,1000,0,'',11,60058,2,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Cast \'Summon Living Plague\''),
(3244502,9,2,0,0,0,100,512,1000,1000,1000,1000,0,'',11,60058,2,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Cast \'Summon Living Plague\''),
(3244502,9,3,0,0,0,100,512,1000,1000,1000,1000,0,'',11,60058,2,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Cast \'Summon Living Plague\''),
(3244502,9,4,0,0,0,100,512,1000,1000,1000,1000,0,'',11,60058,2,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Cast \'Summon Living Plague\''),
(3244502,9,5,0,0,0,100,513,10500,10500,10500,10500,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Say Line 1'),
(3244502,9,6,0,0,0,100,512,2000,2000,2000,2000,0,'',11,60056,2,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Cast \'Summon Rampaging Ghoul\''),
(3244502,9,7,0,0,0,100,512,1000,1000,1000,1000,0,'',11,60058,2,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Cast \'Summon Living Plague\''),
(3244502,9,8,0,0,0,100,512,1000,1000,1000,1000,0,'',11,60058,2,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Cast \'Summon Living Plague\''),
(3244502,9,9,0,0,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,19,32442,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Set Data 1 1'),
(3244502,9,10,0,0,0,100,512,0,0,0,0,0,'',45,1,2,0,0,0,0,19,31773,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Set Data 1 2'),
(3244502,9,11,0,0,0,100,512,1000,1000,1000,1000,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Plague Cauldron Bunny 02 - On Script - Despawn In 1000 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3476000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3476000,9,0,0,0,0,100,0,3000,3000,0,0,0,'',53,1,34760,0,0,0,0,1,0,0,0,0,0,0,0,'Sentinel Nightsaber - Action list - start waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3780100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3780100,9,0,0,0,0,100,0,7000,7000,0,0,0,'',11,70509,2,0,0,0,0,1,0,0,0,0,0,0,0,'Shadows Edge Bunny - Script - Cast Blue Explosion'),
(3780100,9,1,0,0,0,100,0,1000,1000,0,0,0,'',11,70509,2,0,0,0,0,1,0,0,0,0,0,0,0,'Shadows Edge Bunny - Script - Cast Blue Explosion'),
(3780100,9,2,0,0,0,100,0,1000,1000,0,0,0,'',11,70509,2,0,0,0,0,1,0,0,0,0,0,0,0,'Shadows Edge Bunny - Script - Cast Blue Explosion'),
(3780100,9,3,0,0,0,100,0,1000,1000,0,0,0,'',11,70509,2,0,0,0,0,1,0,0,0,0,0,0,0,'Shadows Edge Bunny - Script - Cast Blue Explosion'),
(3780100,9,4,0,0,0,100,0,1000,1000,0,0,0,'',11,70509,2,0,0,0,0,1,0,0,0,0,0,0,0,'Shadows Edge Bunny - Script - Cast Blue Explosion'),
(3780100,9,5,0,0,0,100,0,1000,1000,0,0,0,'',11,70509,2,0,0,0,0,1,0,0,0,0,0,0,0,'Shadows Edge Bunny - Script - Cast Blue Explosion'),
(3780100,9,6,0,0,0,100,0,1000,1000,0,0,0,'',11,70504,2,0,0,0,0,1,0,0,0,0,0,0,0,'Shadows Edge Bunny - Script - Cast Shadows Edge Aura'),
(3780100,9,7,0,0,0,100,0,0,0,0,0,0,'',12,38191,1,24000,0,0,0,1,0,0,0,0,0,0,0,'Shadows Edge Bunny - Script - Summon Shadows Edge'),
(3780100,9,8,0,0,0,100,0,3000,3000,0,0,0,'',53,0,37801,0,0,0,0,1,0,0,0,0,0,0,0,'Shadows Edge Bunny - Script - Start WP'),
(3780100,9,9,0,0,0,100,0,13000,13000,0,0,0,'',11,70529,0,0,0,0,0,19,38191,0,0,0,0,0,0,'Shadows Edge Bunny - Script - Cast Shadows Edge Axe'),
(3780100,9,10,0,0,0,100,0,8000,8000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadows Edge Bunny - Script - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3785700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3785700,9,0,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 0'),
(3785700,9,1,0,0,0,100,0,7000,7000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 1'),
(3785700,9,2,0,0,0,100,0,4000,4000,0,0,0,'',11,70590,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 1'),
(3785700,9,3,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,37827,0,0,0,0,0,0,'The Lich King - Script - Set Data on Light\'s Vengeance Vehicle Bunny'),
(3785700,9,4,0,0,0,100,0,3000,3000,0,0,0,'',45,2,2,0,0,0,0,19,37832,0,0,0,0,0,0,'The Lich King - Script - Set Data on Light\'s Vengeance Vehicle Bunny'),
(3785700,9,5,0,0,0,100,0,3000,3000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 2'),
(3785700,9,6,0,0,0,100,0,8000,8000,0,0,0,'',11,70612,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Cast Summon Ghouls'),
(3785700,9,7,0,0,0,100,0,4000,4000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 3'),
(3785700,9,8,0,0,0,100,0,7000,7000,0,0,0,'',11,70643,0,0,0,0,0,19,37894,0,0,0,0,0,0,'The Lich King - Script - Cast Zap Vegard Bunny'),
(3785700,9,9,0,0,0,100,0,7000,7000,0,0,0,'',5,397,0,0,0,0,0,21,100,0,0,0,0,0,0,'The Lich King - Script - Play Emote OneShotPointNoSheathe(397)'),
(3785700,9,10,0,0,0,100,0,1000,1000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Say Line 4'),
(3785700,9,11,0,0,0,100,0,1000,1000,0,0,0,'',11,70653,0,0,0,0,0,21,50,0,0,0,0,0,0,'The Lich King - Script - Cast Lich King Zap Player'),
(3785700,9,12,0,0,0,100,0,3000,3000,0,0,0,'',11,70673,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Cast Lich King Despawn'),
(3785700,9,13,0,0,0,100,0,0,0,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Lich King - Script - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3789300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3789300,9,0,0,0,0,100,0,0,0,0,0,0,'',18,256,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - Script - Set Unit Flags'),
(3789300,9,1,0,0,0,100,0,0,0,0,0,0,'',11,70692,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - Script - Cast Shield of the Lich King'),
(3789300,9,2,0,0,0,100,0,3000,3000,0,0,0,'',11,70737,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - Script - Cast Vegard Summon Ghouls'),
(3789300,9,3,0,0,0,100,0,13000,13000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - Script - Say Line 0'),
(3789300,9,4,0,0,0,100,0,8000,8000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vegard the Unforgiven - Script - Say Line 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3795200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3795200,9,0,0,0,0,100,0,0,0,0,0,0,'',11,70785,2,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny 2 - Script - Cast Holy Bomb Visual'),
(3795200,9,1,0,0,0,100,0,0,0,0,0,0,'',11,70789,2,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny 2 - Script - Cast Zap Ghouls Aura'),
(3795200,9,2,0,0,0,100,0,0,0,0,0,0,'',53,0,37952,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny 2 - Script - Start WP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3795201 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3795201,9,0,0,0,0,100,0,0,0,0,0,0,'',11,70792,0,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny 2 - Script 2 - Cast Kill Vegard'),
(3795201,9,1,0,0,0,100,0,0,0,0,0,0,'',11,70786,0,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny 2 - Script 2 - Cast Holy Bomb Explosion'),
(3795201,9,2,0,0,0,100,0,0,0,0,0,0,'',12,38001,1,300000,0,0,0,8,0,0,0,4812.01,-586.233,162.57,2.75762,'Lights Vengeance Vehicle Bunny 2 - Script 2 - Summon Lights Vengeance Bunny 2'),
(3795201,9,3,0,0,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,19,38001,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny 2 - Script 2 - Set Data 3 3 on Light\'s Vengeance Bunny 2'),
(3795201,9,4,0,0,0,100,0,0,0,0,0,0,'',41,120000,0,0,0,0,0,19,37826,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny 2 - Script 2 - Despawn Light\'s Vengeance'),
(3795201,9,5,0,0,0,100,0,0,0,0,0,0,'',41,120000,0,0,0,0,0,19,37827,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny 2 - Script 2 - Despawn Light\'s Vengeance Vehicle Bunny'),
(3795201,9,6,0,0,0,100,0,0,0,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Light\'s Vengeance Vehicle Bunny 2 - Script 2 - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3798800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3798800,9,0,0,0,0,100,0,4000,4000,0,0,0,'',91,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zuni Lvl 1 - Script - REMOVE_UNIT_FIELD_BYTES_1'),
(3798800,9,1,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Zuni Lvl 1 - Script - Turn to invoker'),
(3798800,9,2,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Zuni Lvl 1 - Script - Say 0'),
(3798800,9,3,0,0,0,100,0,4000,4000,0,0,0,'',53,1,37988,0,0,0,0,1,0,0,0,0,0,0,0,'Zuni Lvl 1 - Script - Move path');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3798801 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3798801,9,0,0,0,0,100,0,7000,7000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.49066,'S.A.F.E. Operative - Script - Turn to');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3903800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3903800,9,1,0,0,0,100,0,0,0,0,0,0,'',8,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Benedictus - actionList - react defensif'),
(3903800,9,0,0,0,0,100,0,0,0,0,0,0,'',11,73305,2,0,0,0,0,1,0,0,0,0,0,0,0,'Sanders - Actionlist - CastSpell');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3903801 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3903801,9,22,0,0,0,100,0,2000,2000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lilian - action list - Despawn'),
(3903801,9,21,0,0,0,100,0,7000,7000,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lilian - action list - talk6'),
(3903801,9,20,0,0,0,100,0,0,0,0,0,0,'',33,39098,0,0,0,0,0,16,0,0,0,0,0,0,0,'Lilian - Actionlist - Credit quest'),
(3903801,9,19,0,0,0,100,0,500,500,0,0,0,'',51,0,0,0,0,0,0,19,39097,20,0,0,0,0,0,'Lilian - action list - kill'),
(3903801,9,18,0,0,0,100,0,1000,1000,0,0,0,'',11,32711,2,0,0,0,0,19,39097,20,0,0,0,0,0,'Lilian - action list - CastSpell'),
(3903801,9,17,0,0,0,100,0,5000,5000,0,0,0,'',11,73308,2,0,0,0,0,19,39097,20,0,0,0,0,0,'Lilian - action list - CastSpell'),
(3903801,9,15,0,0,0,100,0,5000,5000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lilian - action list - Talk5'),
(3903801,9,16,0,0,0,100,0,5000,5000,0,0,0,'',1,2,0,0,0,0,0,19,39097,20,0,0,0,0,0,'Lilian - action list - Talk3'),
(3903801,9,14,0,0,0,100,0,3000,5000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lilian - action list - talk4'),
(3903801,9,13,0,0,0,100,0,5000,5000,0,0,0,'',1,1,0,0,0,0,0,19,39097,20,0,0,0,0,0,'Lilian - action list - Talk2'),
(3903801,9,12,0,0,0,100,0,5000,5000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lilian - action list - Talk 3'),
(3903801,9,11,0,0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,3071.61,-563.24,126.718,0.647956,'Lilian - action list - SetOrientation'),
(3903801,9,10,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,3071.61,-563.24,126.718,0.647956,'Lilian - action list - Go to position'),
(3903801,9,9,0,0,0,100,0,500,500,0,0,0,'',51,0,0,0,0,0,0,19,1665,20,0,0,0,0,0,'Lilian - action list - Kill'),
(3903801,9,8,0,0,0,100,0,1000,1000,0,0,0,'',11,32711,2,0,0,0,0,19,1665,20,0,0,0,0,0,'Lilian - action list - CastSpell'),
(3903801,9,7,0,0,0,100,0,2000,2000,0,0,0,'',11,73308,2,0,0,0,0,19,1665,20,0,0,0,0,0,'Lilian - action list - CastSpell'),
(3903801,9,6,0,0,0,100,0,500,500,0,0,0,'',51,0,0,0,0,0,0,19,1660,20,0,0,0,0,0,'Lilian - action list - Kill'),
(3903801,9,5,0,0,0,100,0,1000,1000,0,0,0,'',11,32711,2,0,0,0,0,19,1660,20,0,0,0,0,0,'Lilian - action list- CastSpell'),
(3903801,9,4,0,0,0,100,0,1000,1000,0,0,0,'',11,73308,2,0,0,0,0,19,1660,20,0,0,0,0,0,'Lilian - action list - CastSpell'),
(3903801,9,3,0,0,0,100,0,4000,4000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lilian - action list - Talk2'),
(3903801,9,2,0,0,0,100,0,8000,8000,0,0,0,'',1,0,0,0,0,0,0,19,39097,20,0,0,0,0,0,'Lilian - action list - Talk1'),
(3903801,9,1,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lilian - action list - Talk1'),
(3903801,9,0,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,3071.61,-563.24,126.718,0.647956,'Lilian - action list - Go to position');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4555000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4555000,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.72217,'On Script - Set Orientation 5,722174'),
(4555000,9,1,0,0,0,100,0,0,0,0,0,0,'',17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 69'),
(4555000,9,2,0,0,0,100,0,10000,10000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,1.13446,'On Script - Set Orientation 1,134460'),
(4555000,9,3,0,0,0,100,0,0,0,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=6192700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(6192700,9,1,0,0,0,100,0,60000,60000,0,0,0,'',12,2202,3,120000,0,0,0,8,0,0,0,4988.25,568.897,3.15542,5,'Bonfire - On Script - Summon Creature \'Greymist Coastrunner\''),
(6192700,9,2,0,0,0,100,0,0,0,0,0,0,'',12,2202,3,120000,0,0,0,8,0,0,0,4998.76,568.891,3.21375,5,'Bonfire - On Script - Summon Creature \'Greymist Coastrunner\''),
(6192700,9,3,0,0,0,100,0,0,0,0,0,0,'',12,2202,3,120000,0,0,0,8,0,0,0,4994.69,573.448,2.4842,5,'Bonfire - On Script - Summon Creature \'Greymist Coastrunner\''),
(6192700,9,4,0,0,0,100,0,60000,60000,0,0,0,'',12,2205,3,120000,0,0,0,8,0,0,0,4988.25,568.897,3.15542,5,'Bonfire - On Script - Summon Creature \'Greymist Warrior\''),
(6192700,9,5,0,0,0,100,0,0,0,0,0,0,'',12,2205,3,120000,0,0,0,8,0,0,0,4998.76,568.891,3.21375,5,'Bonfire - On Script - Summon Creature \'Greymist Warrior\''),
(6192700,9,6,0,0,0,100,0,60000,60000,0,0,0,'',12,2206,3,120000,0,0,0,8,0,0,0,4998.76,568.891,3.21375,5,'Bonfire - On Script - Summon Creature \'Greymist Hunter\''),
(6192700,9,7,0,0,0,100,0,0,0,0,0,0,'',12,10323,3,120000,0,0,0,8,0,0,0,4994.69,573.448,2.4842,5,'Bonfire - On Script - Summon Creature \'Murkdeep\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=11379100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(11379100,9,2,0,0,0,100,0,0,0,0,0,0,'',12,5895,3,180000,0,0,0,8,0,0,0,417.05,1822.39,13.007,0.035,'Brazier of Everfount - On Script - Summon Creature \'Minor Manifestation of Water\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=14234300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(14234300,9,0,0,0,0,100,0,2000,2000,0,0,0,'',12,7918,1,300000,0,0,0,8,0,0,0,-9619,-2815,11.21,0.43,'Uldum Pedestal - On Script - Summon Creature \'Stone Watcher of Norgannon\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17508000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17508000,9,0,0,0,0,100,0,21000,21000,0,0,0,'',1,0,0,0,0,0,0,19,12136,100,0,0,0,0,0,'The Iron Eagle - On Script - Say Line 0 (Snurk Bucksquick)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17592500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17592500,9,0,0,0,0,100,0,2000,2000,0,0,0,'',12,10836,1,300000,0,1,0,8,0,0,0,1943.38,-1654.68,59.69,6.19,'Outhouse - On Script - Summon Creature \'Farmer Dalson\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17592600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17592600,9,0,0,0,0,100,0,2000,2000,0,0,0,'',12,10816,1,300000,0,1,0,8,0,0,0,1926.55,-1627.94,60.42,2.24,'Mrs. Dalson\'s Diary - On Script - Summon Creature \'Wandering Skeleton\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17649500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17649500,9,0,0,0,0,100,0,27000,27000,0,0,0,'',1,0,0,0,0,0,0,19,3150,100,0,0,0,0,0,'The Purple Princess - On Script - Say Line 0 (Squibby Overspeck)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17724300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17724300,9,0,0,0,0,100,0,0,0,0,0,0,'',12,11937,3,60000,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - summon'),
(17724300,9,1,0,0,0,100,0,0,0,0,0,0,'',99,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17724300,9,2,0,0,0,100,0,30000,30000,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17724300,9,3,0,0,0,100,0,30000,30000,0,0,0,'',99,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - Reset');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17736500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17736500,9,0,0,0,0,100,0,0,0,0,0,0,'',12,11937,3,60000,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - summon'),
(17736500,9,1,0,0,0,100,0,0,0,0,0,0,'',99,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17736500,9,2,0,0,0,100,0,30000,30000,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17736500,9,3,0,0,0,100,0,30000,30000,0,0,0,'',99,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - Reset');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17736600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17736600,9,0,0,0,0,100,0,0,0,0,0,0,'',12,11937,3,60000,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - summon'),
(17736600,9,1,0,0,0,100,0,0,0,0,0,0,'',99,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17736600,9,2,0,0,0,100,0,30000,30000,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17736600,9,3,0,0,0,100,0,30000,30000,0,0,0,'',99,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - Reset');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17736700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17736700,9,0,0,0,0,100,0,0,0,0,0,0,'',12,11937,3,60000,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - summon'),
(17736700,9,1,0,0,0,100,0,0,0,0,0,0,'',99,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17736700,9,2,0,0,0,100,0,30000,30000,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17736700,9,3,0,0,0,100,0,30000,30000,0,0,0,'',99,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - Reset');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17736800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17736800,9,0,0,0,0,100,0,0,0,0,0,0,'',12,11937,3,60000,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - summon'),
(17736800,9,1,0,0,0,100,0,0,0,0,0,0,'',99,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17736800,9,2,0,0,0,100,0,30000,30000,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17736800,9,3,0,0,0,100,0,30000,30000,0,0,0,'',99,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - Reset');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17736900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17736900,9,0,0,0,0,100,0,0,0,0,0,0,'',12,11937,3,60000,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - summon'),
(17736900,9,1,0,0,0,100,0,0,0,0,0,0,'',99,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17736900,9,2,0,0,0,100,0,30000,30000,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17736900,9,3,0,0,0,100,0,30000,30000,0,0,0,'',99,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - Reset');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17739700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17739700,9,0,0,0,0,100,0,0,0,0,0,0,'',12,11937,3,60000,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - summon'),
(17739700,9,1,0,0,0,100,0,0,0,0,0,0,'',99,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17739700,9,2,0,0,0,100,0,30000,30000,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17739700,9,3,0,0,0,100,0,30000,30000,0,0,0,'',99,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - Reset');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17739800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17739800,9,0,0,0,0,100,0,0,0,0,0,0,'',12,11937,3,60000,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - summon'),
(17739800,9,1,0,0,0,100,0,0,0,0,0,0,'',99,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17739800,9,2,0,0,0,100,0,30000,30000,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17739800,9,3,0,0,0,100,0,30000,30000,0,0,0,'',99,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - Reset');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17740000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17740000,9,0,0,0,0,100,0,0,0,0,0,0,'',12,11937,3,60000,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - summon'),
(17740000,9,1,0,0,0,100,0,0,0,0,0,0,'',99,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17740000,9,2,0,0,0,100,0,30000,30000,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - despawn'),
(17740000,9,3,0,0,0,100,0,30000,30000,0,0,0,'',99,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'demon portal - ActionList - Reset');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17820500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17820500,9,0,0,0,0,100,0,0,0,0,0,0,'',12,3749,3,180000,0,0,0,8,0,0,0,2237.48,-1524.45,89.7827,0,'On Script - Summon Creature \'Foulweald Ursa\''),
(17820500,9,1,0,0,0,100,0,0,0,0,0,0,'',12,3743,3,180000,0,0,0,8,0,0,0,2202.16,-1544.48,87.796,0,'On Script - Summon Creature \'Foulweald Warrior\''),
(17820500,9,2,0,0,0,100,0,20000,20000,0,0,0,'',12,3750,3,180000,0,0,0,8,0,0,0,2208.93,-1567.59,87.2283,0,'On Script - Summon Creature \'Foulweald Totemic\''),
(17820500,9,3,0,0,0,100,0,0,0,0,0,0,'',12,3749,3,180000,0,0,0,8,0,0,0,2235.44,-1578.43,86.4944,0,'On Script - Summon Creature \'Foulweald Ursa\''),
(17820500,9,4,0,0,0,100,0,0,0,0,0,0,'',12,3743,3,180000,0,0,0,8,0,0,0,2260.9,-1547.91,89.1733,0,'On Script - Summon Creature \'Foulweald Warrior\''),
(17820500,9,5,0,0,0,100,0,30000,30000,0,0,0,'',12,3750,3,180000,0,0,0,8,0,0,0,2237.48,-1524.45,89.7827,0,'On Script - Summon Creature \'Foulweald Totemic\''),
(17820500,9,6,0,0,0,100,0,0,0,0,0,0,'',12,3749,3,180000,0,0,0,8,0,0,0,2202.16,-1544.48,87.796,0,'On Script - Summon Creature \'Foulweald Ursa\''),
(17820500,9,7,0,0,0,100,0,20000,20000,0,0,0,'',12,3743,3,180000,0,0,0,8,0,0,0,2208.93,-1567.59,87.2283,0,'On Script - Summon Creature \'Foulweald Warrior\''),
(17820500,9,8,0,0,0,100,0,0,0,0,0,0,'',12,3750,3,180000,0,0,0,8,0,0,0,2235.44,-1578.43,86.4944,0,'On Script - Summon Creature \'Foulweald Totemic\''),
(17820500,9,9,0,0,0,100,0,0,0,0,0,0,'',12,3749,3,180000,0,0,0,8,0,0,0,2260.9,-1547.91,89.1733,0,'On Script - Summon Creature \'Foulweald Ursa\''),
(17820500,9,10,0,0,0,100,0,30000,30000,0,0,0,'',12,3743,3,180000,0,0,0,8,0,0,0,2237.48,-1524.45,89.7827,0,'On Script - Summon Creature \'Foulweald Warrior\''),
(17820500,9,11,0,0,0,100,0,0,0,0,0,0,'',12,3750,3,180000,0,0,0,8,0,0,0,2202.16,-1544.48,87.796,0,'On Script - Summon Creature \'Foulweald Totemic\''),
(17820500,9,12,0,0,0,100,0,20000,20000,0,0,0,'',12,3749,3,180000,0,0,0,8,0,0,0,2208.93,-1567.59,87.2283,0,'On Script - Summon Creature \'Foulweald Ursa\''),
(17820500,9,13,0,0,0,100,0,0,0,0,0,0,'',12,3743,3,180000,0,0,0,8,0,0,0,2235.44,-1578.43,86.4944,0,'On Script - Summon Creature \'Foulweald Warrior\''),
(17820500,9,14,0,0,0,100,0,0,0,0,0,0,'',12,3750,3,180000,0,0,0,8,0,0,0,2260.9,-1547.91,89.1733,0,'On Script - Summon Creature \'Foulweald Totemic\''),
(17820500,9,15,0,0,0,100,0,30000,30000,0,0,0,'',12,3749,3,180000,0,0,0,8,0,0,0,2237.48,-1524.45,89.7827,0,'On Script - Summon Creature \'Foulweald Ursa\''),
(17820500,9,16,0,0,0,100,0,0,0,0,0,0,'',12,3743,3,180000,0,0,0,8,0,0,0,2202.16,-1544.48,87.796,0,'On Script - Summon Creature \'Foulweald Warrior\''),
(17820500,9,17,0,0,0,100,0,25000,25000,0,0,0,'',12,12918,3,180000,0,0,0,8,0,0,0,2208.93,-1567.59,87.2283,0,'On Script - Summon Creature \'Chief Murgut\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18105800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18105800,9,0,0,0,0,100,0,0,0,0,0,0,'',12,16053,6,240000,0,0,0,8,0,0,0,581.312,-198.222,-53.5695,0.534245,'Banner of Provocation - Action list - Summon unit'),
(18105800,9,1,0,0,0,100,0,0,0,0,0,0,'',12,16050,6,240000,0,0,0,8,0,0,0,595.331,-207.563,-53.4271,1.51207,'Banner of Provocation - Action list - Summon unit'),
(18105800,9,2,0,0,0,100,0,0,0,0,0,0,'',12,16052,6,240000,0,0,0,8,0,0,0,609.828,-206.809,-53.3796,2.17573,'Banner of Provocation - Action list - Summon unit'),
(18105800,9,3,0,0,0,100,0,0,0,0,0,0,'',12,16055,6,240000,0,0,0,8,0,0,0,618.483,-196.314,-53.2406,2.92657,'Banner of Provocation - Action list - Summon unit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18105801 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18105801,9,2,0,0,0,100,0,0,0,0,0,0,'',12,16054,6,240000,0,0,0,8,0,0,0,609.828,-206.809,-53.3796,2.17573,'Banner of Provocation - Action list - Summon unit'),
(18105801,9,1,0,0,0,100,0,0,0,0,0,0,'',12,16049,6,240000,0,0,0,8,0,0,0,595.331,-207.563,-53.4271,1.51207,'Banner of Provocation - Action list - Summon unit'),
(18105801,9,0,0,0,0,100,0,0,0,0,0,0,'',12,16051,6,240000,0,0,0,8,0,0,0,581.312,-198.222,-53.5695,0.534245,'Banner of Provocation - Action list - Summon unit'),
(18105801,9,3,0,0,0,100,0,0,0,0,0,0,'',12,16058,6,240000,0,0,0,8,0,0,0,618.483,-196.314,-53.2406,2.92657,'Banner of Provocation - Action list - Summon unit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18707300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18707300,9,0,0,0,0,100,0,10,10,0,0,0,'',44,170,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Phase 2'),
(18707300,9,1,0,0,0,100,0,120000,120000,0,0,0,'',44,169,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Phase 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18804900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18804900,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Actionlist - On action 0 - Close gossip'),
(18804900,9,1,0,0,0,100,0,1000,1000,0,0,0,'',12,26116,3,120000,0,0,0,8,0,0,0,4203.16,1147.51,8.54913,2.01831,'Actionlist - On action 1 - Summon Frostwave Lieutenant'),
(18804900,9,2,0,0,0,100,0,1000,1000,0,0,0,'',70,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Actionlist - Linked with event 0 - Respawn object /make it reappear after 100 secs/');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18813400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18813400,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Actionlist - On action 0 - Close gossip'),
(18813400,9,1,0,0,0,100,0,1000,1000,0,0,0,'',12,26178,3,120000,0,0,0,8,0,0,0,-458.957,2471.24,106.895,5.97983,'Actionlist - On action 1 - Summon Hailstone Lieutenant'),
(18813400,9,2,0,0,0,100,0,1000,1000,0,0,0,'',70,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Actionlist - Linked with event 0 - Respawn object /make it reappear after 100 secs/');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18813500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18813500,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Actionlist - On action 0 - Close gossip'),
(18813500,9,1,0,0,0,100,0,1000,1000,0,0,0,'',12,26178,3,120000,0,0,0,8,0,0,0,-441.233,2451.24,105.241,2.94271,'Actionlist - On action 1 - Summon Hailstone Lieutenant'),
(18813500,9,2,0,0,0,100,0,1000,1000,0,0,0,'',70,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Actionlist - Linked with event 0 - Respawn object /make it reappear after 100 secs/');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18813900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18813900,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Actionlist - On action 0 - Close gossip'),
(18813900,9,1,0,0,0,100,0,1000,1000,0,0,0,'',12,26178,3,120000,0,0,0,8,0,0,0,-463.071,2454.06,102.003,0.519758,'Actionlist - On action 1 - Summon Hailstone Lieutenant'),
(18813900,9,2,0,0,0,100,0,1000,1000,0,0,0,'',70,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Actionlist - Linked with event 0 - Respawn object /make it reappear after 100 secs/');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18814400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18814400,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Actionlist - On action 0 - Close gossip'),
(18814400,9,1,0,0,0,100,0,1000,1000,0,0,0,'',12,26204,3,120000,0,0,0,8,0,0,0,-12176.8,860.724,19.7635,-1.84976,'Actionlist - On action 1 - Summon Chillwind Lieutenant'),
(18814400,9,2,0,0,0,100,0,1000,1000,0,0,0,'',70,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Actionlist - Linked with event 0 - Respawn object /make it reappear after 100 secs/');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18814600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18814600,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Actionlist - On action 0 - Close gossip'),
(18814600,9,1,0,0,0,100,0,1000,1000,0,0,0,'',12,26214,3,120000,0,0,0,8,0,0,0,-6607.44,-648.12,235.142,3.40001,'Actionlist - On action 1 - Summon Frigid Lieutenant'),
(18814600,9,2,0,0,0,100,0,1000,1000,0,0,0,'',70,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Actionlist - Linked with event 0 - Respawn object /make it reappear after 100 secs/');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18814700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18814700,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Actionlist - On action 0 - Close gossip'),
(18814700,9,1,0,0,0,100,0,1000,1000,0,0,0,'',12,26214,3,120000,0,0,0,8,0,0,0,-6620.22,-631.247,234.566,4.944,'Actionlist - On action 1 - Summon Frigid Lieutenant'),
(18814700,9,2,0,0,0,100,0,1000,1000,0,0,0,'',70,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Actionlist - Linked with event 0 - Respawn object /make it reappear after 100 secs/');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18814900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18814900,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Actionlist - On action 0 - Close gossip'),
(18814900,9,1,0,0,0,100,0,1000,1000,0,0,0,'',12,26215,3,120000,0,0,0,8,0,0,0,-6424.71,190.183,7.24113,0.689485,'Actionlist - On action 1 - Summon Glacial Lieutenant'),
(18814900,9,2,0,0,0,100,0,1000,1000,0,0,0,'',70,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Actionlist - Linked with event 0 - Respawn object /make it reappear after 100 secs/');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18815000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18815000,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Actionlist - On action 0 - Close gossip'),
(18815000,9,1,0,0,0,100,0,1000,1000,0,0,0,'',12,26215,3,120000,0,0,0,8,0,0,0,-6395.99,204.005,4.29302,2.75155,'Actionlist - On action 1 - Summon Glacial Lieutenant'),
(18815000,9,2,0,0,0,100,0,1000,1000,0,0,0,'',70,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Actionlist - Linked with event 0 - Respawn object /make it reappear after 100 secs/');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18815300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18815300,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Actionlist - On action 0 - Close gossip'),
(18815300,9,1,0,0,0,100,0,1000,1000,0,0,0,'',12,26216,3,120000,0,0,0,8,0,0,0,-133.914,1199.37,41.5145,4.36586,'Actionlist - On action 1 - Summon Templar'),
(18815300,9,2,0,0,0,100,0,1000,1000,0,0,0,'',70,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Actionlist - Linked with event 0 - Respawn object /make it reappear after 100 secs/');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18815400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18815400,9,0,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Actionlist - On action 0 - Close gossip'),
(18815400,9,1,0,0,0,100,0,1000,1000,0,0,0,'',12,26216,3,120000,0,0,0,8,0,0,0,-355.553,1204.58,40.3496,1.81568,'Actionlist - On action 1 - Summon Templar'),
(18815400,9,2,0,0,0,100,0,1000,1000,0,0,0,'',70,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Actionlist - Linked with event 0 - Respawn object /make it reappear after 100 secs/');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18855400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18855400,9,0,0,0,0,100,0,15000,15000,0,0,0,'',32,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dun Argol Cage - Script - Reset GO');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19055500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19055500,9,0,0,0,0,100,0,0,0,0,0,0,'',44,170,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Phase 2'),
(19055500,9,1,0,0,0,100,0,180000,180000,0,0,0,'',44,169,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Phase 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19069500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19069500,9,1,0,0,0,100,0,1000,1000,0,0,0,'',100,1,0,0,0,0,0,19,28636,100,0,0,0,0,0,'Heb\'Jin\'s Drum - Script - Send Target list to heb jin');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19112300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19112300,9,0,0,0,0,100,0,1000,1000,0,0,0,'',44,170,1,0,0,0,0,1,0,0,0,0,0,0,0,'Convocation Summoning Circle - On Script - Set Phase 2'),
(19112300,9,1,0,0,0,100,0,299000,299000,0,0,0,'',44,169,1,0,0,0,0,1,0,0,0,0,0,0,0,'Convocation Summoning Circle - On Script - Set Phase 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19136500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19136500,9,0,0,0,0,100,0,300000,300000,0,0,0,'',44,169,1,0,0,0,0,1,0,0,0,0,0,0,0,'Zul\'Drak Skull Pile 02 - On Script - Set Phase 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19411500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19411500,9,0,0,0,0,100,0,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Shoeshine Seat - Action list - Store target'),
(19411500,9,1,0,0,0,100,0,0,0,0,0,0,'',100,1,0,0,0,0,0,19,29703,20,0,0,0,0,0,'Shoeshine Seat - Action list - Send Target'),
(19411500,9,2,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,29703,20,0,0,0,0,0,'Shoeshine Seat - Action list - Set Data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19455500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19455500,9,2,0,0,0,100,0,187000,187000,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 1 - Set Go Flags '),
(19455500,9,0,0,0,0,100,0,0,0,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 1 - Set Go Flags '),
(19455500,9,1,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,33235,0,0,0,0,0,0,'Archivum Console - Script 1 - Set Data 2 2 Brann Bronzebeard');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19455501 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19455501,9,17,0,0,0,100,0,9000,9000,0,0,0,'',1,9,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 2 - Say Text Line 9 on Archivum System'),
(19455501,9,16,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,33861,0,0,0,0,0,0,'Archivum Console - Script 2 - Set Data on Elder Ironbranch Image'),
(19455501,9,15,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,33862,0,0,0,0,0,0,'Archivum Console - Script 2 - Set Data on Elder Stonebark Image'),
(19455501,9,14,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,33761,0,0,0,0,0,0,'Archivum Console - Script 2 - Set Data on Elder Brightleaf Image'),
(19455501,9,13,0,0,0,100,0,9000,9000,0,0,0,'',1,8,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 2 - Say Text Line 8 on Archivum System'),
(19455501,9,12,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,33861,0,0,0,0,0,0,'Archivum Console - Script 2 - Set Data on Elder Ironbranch Image'),
(19455501,9,11,0,0,0,100,0,9000,9000,0,0,0,'',1,7,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 2 - Say Text Line 7 on Archivum System'),
(19455501,9,10,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,33862,0,0,0,0,0,0,'Archivum Console - Script 2 - Set Data on Elder Stonebark Image'),
(19455501,9,9,0,0,0,100,0,9000,9000,0,0,0,'',1,6,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 2 - Say Text Line 6 on Archivum System '),
(19455501,9,8,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,33761,0,0,0,0,0,0,'Archivum Console - Script 2 - Set Data on Elder Brightleaf Image'),
(19455501,9,7,0,0,0,100,0,9000,9000,0,0,0,'',1,5,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 2 - Say Text Line 5 on Archivum System '),
(19455501,9,6,0,0,0,100,0,0,0,0,0,0,'',12,33761,3,58000,0,0,0,8,0,0,0,1435.77,117.288,425.838,0,'Archivum Console - Script 2 - Spawn Elder Ironbark Image'),
(19455501,9,5,0,0,0,100,0,0,0,0,0,0,'',12,33862,3,58000,0,0,0,8,0,0,0,1435.71,120.41,425.823,0,'Archivum Console - Script 2 - Spawn Elder Stonebark Image'),
(19455501,9,4,0,0,0,100,0,0,0,0,0,0,'',12,33861,3,58000,0,0,0,8,0,0,0,1435.8,118.855,425.881,0,'Archivum Console - Script 2 - Spawn Elder Brightleaf Image'),
(19455501,9,3,0,0,0,100,0,6000,6000,0,0,0,'',1,4,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 2 - Say Text Line 4 on Archivum System '),
(19455501,9,2,0,0,0,100,0,0,0,0,0,0,'',12,33876,3,67000,0,0,0,8,0,0,0,1438.32,118.523,425.434,0,'Archivum Console - Script 2 - Spawn Freya Image '),
(19455501,9,1,0,0,0,100,0,3000,3000,0,0,0,'',1,3,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 2 - Say Text Line 3 on Archivum System '),
(19455501,9,0,0,0,0,100,0,0,0,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 2 - Set Go Flags '),
(19455501,9,18,0,0,0,100,0,13000,13000,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 2 - Set Go Flags ');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19455502 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19455502,9,0,0,0,0,100,0,0,0,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 3 - Set Go Flags '),
(19455502,9,1,0,0,0,100,0,3000,3000,0,0,0,'',1,10,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 3 - Say Text Line 10 on Archivum System '),
(19455502,9,2,0,0,0,100,0,0,0,0,0,0,'',12,33879,3,44000,0,0,0,8,0,0,0,1435.85,117.998,425.582,0,'Archivum Console - Script 3 - Spawn Hodir Image'),
(19455502,9,3,0,0,0,100,0,6000,6000,0,0,0,'',1,11,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 3 - Say Text Line 11 on Archivum System '),
(19455502,9,4,0,0,0,100,0,0,0,0,0,0,'',12,34032,3,35000,0,0,0,8,0,0,0,1436.11,119.336,425.667,0,'Archivum Console - Script 3 - Spawn Cache Image'),
(19455502,9,5,0,0,0,100,0,9000,9000,0,0,0,'',1,12,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 3 - Say Text Line 12 on Archivum System '),
(19455502,9,6,0,0,0,100,0,9000,9000,0,0,0,'',1,13,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 3 - Say Text Line 13 on Archivum System '),
(19455502,9,7,0,0,0,100,0,9000,9000,0,0,0,'',1,14,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 3 - Say Text Line 14 on Archivum System '),
(19455502,9,8,0,0,0,100,0,8000,8000,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 3 - Set Go Flags ');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19455503 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19455503,9,0,0,0,0,100,0,0,0,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 4 - Set Go Flags '),
(19455503,9,1,0,0,0,100,0,3000,3000,0,0,0,'',1,15,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 4 - Say Text Line 15 on Archivum System '),
(19455503,9,2,0,0,0,100,0,0,0,0,0,0,'',12,33878,3,40000,0,0,0,8,0,0,0,1436.22,118.364,425.789,0,'Archivum Console - Script 4 - Spawn Thorim Image'),
(19455503,9,3,0,0,0,100,0,6000,6000,0,0,0,'',1,16,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 4 - Say Text Line 16 on Archivum System '),
(19455503,9,4,0,0,0,100,0,0,0,0,0,0,'',12,33877,3,31000,0,0,0,8,0,0,0,1436.14,120.3,425.839,4.95674,'Archivum Console - Script 4 - Spawn Sif Image'),
(19455503,9,5,0,0,0,100,0,4000,4000,0,0,0,'',45,1,1,0,0,0,0,19,33877,0,0,0,0,0,0,'Archivum Console - Script 4 - Set Data on Sif Image'),
(19455503,9,6,0,0,0,100,0,5000,5000,0,0,0,'',1,17,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 4 - Say Text Line 17 on Archivum System '),
(19455503,9,7,0,0,0,100,0,9000,9000,0,0,0,'',1,18,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 4 - Say Text Line 18 on Archivum System '),
(19455503,9,8,0,0,0,100,0,13000,13000,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 4 - Set Go Flags ');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19455504 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19455504,9,0,0,0,0,100,0,0,0,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 5 - Set Go Flags '),
(19455504,9,1,0,0,0,100,0,3000,3000,0,0,0,'',1,19,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 5 - Say Text Line 19 on Archivum System '),
(19455504,9,2,0,0,0,100,0,0,0,0,0,0,'',12,33880,3,35000,0,0,0,8,0,0,0,1436.27,118.341,425.814,0,'Archivum Console - Script 5 - Spawn Mimiron Image'),
(19455504,9,3,0,0,0,100,0,6000,6000,0,0,0,'',1,20,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 5 - Say Text Line 20 on Archivum System '),
(19455504,9,4,0,0,0,100,0,0,0,0,0,0,'',12,34011,3,31000,0,0,0,8,0,0,0,1436.13,119.267,426.094,0,'Archivum Console - Script 5 - Spawn Button Image'),
(19455504,9,5,0,0,0,100,0,9000,9000,0,0,0,'',1,21,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 5 - Say Text Line 21 on Archivum System '),
(19455504,9,6,0,0,0,100,0,9000,9000,0,0,0,'',1,22,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 5 - Say Text Line 22 on Archivum System '),
(19455504,9,7,0,0,0,100,0,8000,8000,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 5 - Set Go Flags ');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19455505 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19455505,9,0,0,0,0,100,0,0,0,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 6 - Set Go Flags'),
(19455505,9,1,0,0,0,100,0,3000,3000,0,0,0,'',1,36,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 6 - Say Text Line 36 on Archivum System '),
(19455505,9,2,0,0,0,100,0,0,0,0,0,0,'',12,34070,3,35000,0,0,0,8,0,0,0,1435.8,118.855,425.881,0,'Archivum Console - Script 6 - Spawn Uwel Stoneheart'),
(19455505,9,3,0,0,0,100,0,5000,5000,0,0,0,'',1,37,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 6 - Say Text Line 37 on Archivum System '),
(19455505,9,4,0,0,0,100,0,5000,5000,0,0,0,'',1,38,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 6 - Say Text Line 38 on Archivum System '),
(19455505,9,5,0,0,0,100,0,12000,12000,0,0,0,'',1,39,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 6 - Say Text Line 39 on Archivum System '),
(19455505,9,6,0,0,0,100,0,10000,10000,0,0,0,'',1,40,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 6 - Say Text Line 40 on Archivum System '),
(19455505,9,7,0,0,0,100,0,13000,13000,0,0,0,'',1,41,0,0,0,0,0,19,33874,0,0,0,0,0,0,'Archivum Console - Script 6 - Say Text Line 41 on Archivum System '),
(19455505,9,8,0,0,0,100,0,8000,8000,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Archivum Console - Script 6 - Set Go Flags');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1043 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1044 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1051 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1052 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1053 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1054 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1222 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1263 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1373 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1418 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1507 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1679 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1725 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1763 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1836 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1846 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2170 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2171 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2176 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2187 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2189 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2190 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2204 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2208 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2234 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2691 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3664 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4015 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4126 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4142 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4276 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4468 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4469 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4494 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4509 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4633 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4652 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4676 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4680 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4682 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4721 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4880 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5232 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5237 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5238 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5239 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5267 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5332 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5334 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5336 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5422 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5469 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5601 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5617 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5715 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5727 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5729 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5730 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5931 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=6523 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7007 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7048 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7098 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7101 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7411 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7435 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7436 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7445 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7447 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7449 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7457 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7461 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7463 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7750 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7767 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7847 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7856 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7879 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7918 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7995 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7996 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8198 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8208 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8218 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8506 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8518 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8580 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8606 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8612 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8636 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8776 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8879 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8957 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8961 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9021 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9028 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9031 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9082 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9116 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9165 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9464 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9518 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9878 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10040 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10157 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10158 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10160 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10216 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10373 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10580 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10608 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10664 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10801 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10816 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10836 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10979 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11076 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11077 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11136 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11216 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11256 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11282 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11283 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11439 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11600 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11611 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11613 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11657 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11675 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11677 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11680 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11787 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11840 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12046 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12138 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12249 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12251 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12252 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12254 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12255 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12320 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12369 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12497 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12579 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12801 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12862 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13099 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13219 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13236 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13256 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13358 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13359 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13540 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13541 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13542 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13547 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13548 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13696 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=14469 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=14498 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=14908 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=14909 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=15162 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=15441 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=15491 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16033 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16046 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16742 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17663 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18372 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18629 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18926 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16196 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18384 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18800 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17015 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16727 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16147 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=15358 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=15361 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=15710 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16027 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16049 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16050 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16051 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16052 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16053 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16054 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16055 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16058 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16213 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16287 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16445 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16464 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16534 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16708 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16757 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17204 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17235 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17236 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17519 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17520 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17528 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17822 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17870 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18225 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18734 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18735 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18736 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18737 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18738 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18897 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19616 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19666 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21134 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21351 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21498 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22336 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22460 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22992 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22993 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22994 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22870 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22989 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22990 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23054 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23152 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23274 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23364 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23391 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23468 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23622 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25945 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=27166 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25286 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25289 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25274 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25401 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25475 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=27141 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=27302 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=27301 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=27300 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=27299 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25444 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28391 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28394 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=27364 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25258 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25259 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25261 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25260 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28192 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25983 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25849 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25769 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=26097 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25629 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28182 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25211 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25205 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25457 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25456 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28898 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25730 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28669 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=29863 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30093 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28805 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28516 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28515 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28517 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28514 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28121 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28273 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=27017 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=27663 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28115 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28116 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28215 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28256 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=29021 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=29022 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=29023 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=29024 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=29429 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=29475 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=29679 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=29724 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=29805 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30108 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30124 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30208 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30219 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30393 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30420 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30423 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30429 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30477 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30479 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30487 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30665 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30736 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30835 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30836 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30887 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30895 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=30959 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=31147 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=31268 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=31276 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=31290 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=31301 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=31630 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=31839 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=31892 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=32184 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=32227 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=32312 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=32443 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=32445 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=32446 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=32742 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=26445 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=27726 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=33761 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=33861 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=33862 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=33877 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=34505 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=34320 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=36021 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37857 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37893 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37952 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37976 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=38001 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=36817 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=38191 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=38610 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=34760 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=39038 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=40080 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=40503 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=44782 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=45550 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=45714 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=47323 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=47349 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=47350 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=47351 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=47359 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=48212 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=52027 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=54066 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=54067 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=54337 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=54441 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=64913 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=47625 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=251 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=264 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=265 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=273 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=276 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=348 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=450 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=639 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=683 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=698 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=736 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=813 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=873 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=875 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1364 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1377 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1506 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1508 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1667 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1696 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1716 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1785 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1789 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1826 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1832 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1838 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1842 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1845 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1884 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2001 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2102 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2103 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2157 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2167 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2168 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2177 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2178 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2179 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2180 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2181 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2182 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2183 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2185 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2201 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2202 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2203 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2205 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2212 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2235 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2236 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2261 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2324 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2337 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2338 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2339 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2534 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2616 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2634 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2649 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2650 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2651 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2652 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2653 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2654 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2686 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2692 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2693 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2694 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2700 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2744 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2853 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2953 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2983 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2986 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3120 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3263 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3289 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3344 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3390 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3436 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3456 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3473 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3585 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3616 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3644 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3660 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3662 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3740 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3808 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3811 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3914 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3927 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3939 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3940 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3988 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3989 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=3991 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4001 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4002 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4003 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4004 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4009 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4011 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4013 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4027 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4028 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4030 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4031 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4032 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4036 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4037 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4038 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4093 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4094 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4095 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4097 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4099 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4100 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4101 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4104 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4109 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4110 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4111 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4112 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4113 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4114 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4116 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4119 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4131 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4133 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4143 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4144 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4147 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4150 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4151 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4263 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4274 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4417 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4418 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4484 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4489 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4634 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4635 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4636 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4637 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4644 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4647 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4649 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4685 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4709 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4798 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=4926 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5241 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5259 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5262 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5295 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5297 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5305 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5317 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5319 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5320 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5331 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5333 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5335 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5337 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5682 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5726 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5728 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5781 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=5888 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=6047 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7047 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7107 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7108 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7111 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7132 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7167 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7226 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7437 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7564 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7583 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=7853 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8196 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=8197 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=9027 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10201 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10659 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10660 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10661 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10662 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10663 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10802 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10943 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11075 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11604 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11614 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11838 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11875 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=11876 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12244 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12253 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12256 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12800 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12865 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12899 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=12997 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=14522 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17205 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17584 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=13083 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=2169 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21321 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=28122 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=29809 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37826 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37827 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37832 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37878 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37894 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37814 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=36812 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37801 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=37988 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=1328 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=19027 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=51708 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=111148 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=113531 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=113791 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=142343 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=142487 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=164885 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=164886 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=164887 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=164888 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=165578 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=165738 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=165739 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=171939 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=173324 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=173327 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174553 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174594 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174595 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174596 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174597 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174598 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174599 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174600 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174601 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174602 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174603 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174604 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174605 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174606 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174607 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174608 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174684 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174686 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174708 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174709 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174712 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=174713 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=175925 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=175926 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=177243 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=177964 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=178205 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=178304 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=179499 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=179552 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=61927 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=157818 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=181433 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=183941 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=183936 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=183940 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184289 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184290 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184414 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184415 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=179507 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=179508 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=179510 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=175084 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=164819 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=175085 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=179513 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=175330 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=175331 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=177365 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=177366 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=177367 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=177368 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=177369 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=177397 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=177398 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=177400 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=178905 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=181045 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=181051 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=181058 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=187073 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188150 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188149 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188049 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=186238 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=190590 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188463 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=164871 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=186944 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=175080 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188554 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=190555 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=190620 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=190618 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=190619 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188289 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188264 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188288 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=187022 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=187026 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=187027 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188713 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=187023 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=190630 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=190695 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=191123 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=191840 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=192861 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=193028 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=193400 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188464 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=190594 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=191365 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=194115 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=194123 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=194555 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188144 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188139 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188135 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188154 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188153 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188134 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188146 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=188147 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=202357 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=201742 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=201844 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=201922 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=201937 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=202580 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=181689 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=206831 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=176495 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=191124 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=175622 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=61 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=2688 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=3643 AND `ScriptName`='';
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=21498 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,21498,0,0,23,1,3773,0,0,0,0,0,'','Only Run AI in Bladespire Hold'),
(22,2,21498,0,0,23,1,3776,0,0,0,0,0,'','Only Run AI in  Bloodmaul Outpost');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=25401 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,3,25401,0,0,29,1,25402,20,0,0,0,0,'','Seaforium Depth Charge - Only run SAI if Nerub ar Sinkhole (South) within 20 yards'),
(22,4,25401,0,0,29,1,25403,20,0,0,0,0,'','Seaforium Depth Charge - Only run SAI if Nerub ar Sinkhole (East) within 20 yards'),
(22,5,25401,0,0,29,1,25404,20,0,0,0,0,'','Seaforium Depth Charge - Only run SAI if Nerub ar Sinkhole (West) within 20 yards'),
(22,6,25401,0,0,29,1,25405,20,0,0,0,0,'','Seaforium Depth Charge - Only run SAI if Nerub ar Sinkhole (North) within 20 yards');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=28121 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,28121,0,0,29,0,28362,10,0,0,0,0,'','Execute SAI only if there is glinting dirt within 5 yards'),
(22,1,28121,0,0,9,0,12704,0,0,0,0,0,'','Jaloot SAI only activates if player is on and has not completed the Appeasing the Great rainstone'),
(22,13,28121,0,0,23,1,4291,0,0,1,0,0,'','Jaloot dont execute sai in rainspeaker canopy'),
(22,13,28121,0,1,23,1,4308,0,0,1,0,0,'','Jaloot dont execute sai in spearborn encampment');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=28215 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,21,28215,0,1,9,0,12532,0,0,0,0,0,'','Dajik SAI only activates if player is on and has not completed Flown the Coop!'),
(22,21,28215,0,0,29,0,28161,5,0,0,0,0,'','Execute SAI only if there is chicken escapee within 5 yards'),
(22,21,28215,0,1,29,0,28161,5,0,0,0,0,'','Execute SAI only if there is chicken escapee within 5 yards'),
(22,21,28215,0,0,9,0,12702,0,0,0,0,0,'','Dajik SAI only activates if player is on and has not completed the Chicken Party!'),
(22,9,28215,0,0,23,1,4304,0,0,1,0,0,'','Dajik Dont execute SAI in Sapphire Hive'),
(22,9,28215,0,0,23,1,4303,0,0,1,0,0,'','Dajik execute SAI in Hardknuckle Clearing'),
(22,9,28215,0,0,23,1,4388,0,0,1,0,0,'','Dajik execute SAI in Wintergrasp River'),
(22,9,28215,0,0,23,1,4295,0,0,1,0,0,'','Dajik execute SAI in The Sundered Shard'),
(22,19,28215,0,0,23,1,4303,0,0,0,0,0,'','Dajik execute SAI only in Hardknuckle Clearing'),
(22,9,28215,0,0,23,1,4292,0,0,1,0,0,'','Dajik dont execute sai in frenzyheart hill');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=29724 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,29724,0,0,29,1,29746,25,0,0,0,0,'','Library Guardian - Run SAI near Creature \'Databank\'');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=30108 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,30108,0,0,9,0,12874,0,0,0,0,0,'','SAI triggers only if player on quest 12874');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=21321 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,21321,0,0,1,0,36573,1,0,0,0,0,'','event require Aura 36573');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=28122 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,13,28122,0,0,23,1,4297,0,0,1,0,0,'','Moodle dont execute SAI in Mosswalker Village'),
(22,1,28122,0,0,29,0,28362,10,0,0,0,0,'','Execute SAI only if there is glinting dirt within 5 yards'),
(22,1,28122,0,0,9,0,12704,0,0,0,0,0,'','Moodle SAI only activates if player is on and has not completed the Appeasing the Great rainstone'),
(22,13,28122,0,0,23,1,4291,0,0,1,0,0,'','Moodle dont execute sai in rainspeaker canopy');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=37832 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,37832,0,0,29,1,37857,100,0,1,0,0,'','Lich King Stun Bunny only Trigger if there is no spawn of the Lich King within 100 Yards'),
(22,1,37832,0,0,29,1,37893,100,0,1,0,0,'','Lich King Stun Bunny only Trigger if there is no spawn of Vegard within 100 Yards'),
(22,1,37832,0,0,29,1,37976,100,0,1,0,0,'','Lich King Stun Bunny only Trigger if there is no spawn of Vegard within 100 Yards'),
(22,1,37832,0,0,30,1,201922,100,0,1,0,0,'','Lich King Stun Bunny only Trigger if there is no spawn of Lights Vengence within 100 Yards'),
(22,1,37832,0,0,30,1,201844,100,0,1,0,0,'','Lich King Stun Bunny only Trigger if there is no spawn of Lights Vengence within 100 Yards');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=37878 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,37878,0,0,29,1,37881,2,0,1,0,0,'','AOD Impact Bunny only Trigger if there is no spawn of Wrethed Ghoul within 2 yards'),
(22,2,37878,0,0,29,1,37881,2,0,1,0,0,'','AOD Impact Bunny only Trigger if there is no spawn of Wrethed Ghoul within 2 yards');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=181045 AND `SourceId`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,181045,1,0,23,1,1583,0,0,0,0,0,'','Brazier of Beckoning only run SAI in Blackrock Spire'),
(22,2,181045,1,0,23,1,2057,0,0,0,0,0,'','Brazier of Beckoning only run SAI in Scholomance'),
(22,3,181045,1,0,23,1,2557,0,0,0,0,0,'','Brazier of Beckoning only run SAI in Dire Maul'),
(22,4,181045,1,0,23,1,2017,0,0,0,0,0,'','Brazier of Beckoning only run SAI in Stratholme'),
(22,5,181045,1,0,23,1,1583,0,0,0,0,0,'','Brazier of Beckoning only run SAI in Blackrock Spire');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=181051 AND `SourceId`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,181051,1,0,23,1,1583,0,0,0,0,0,'','Brazier of Invocation only run SAI in Blackrock Spire'),
(22,2,181051,1,0,23,1,2057,0,0,0,0,0,'','Brazier of Invocation only run SAI in Scholomance'),
(22,3,181051,1,0,23,1,2557,0,0,0,0,0,'','Brazier of Invocation only run SAI in Dire Maul'),
(22,4,181051,1,0,23,1,2017,0,0,0,0,0,'','Brazier of Invocation only run SAI in Stratholme'),
(22,5,181051,1,0,23,1,1583,0,0,0,0,0,'','Brazier of Invocation only run SAI in Blackrock Spire');
SELECT 'empty_smartai_imported' AS `check`, COUNT(DISTINCT `entryorguid`) AS n FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (873,15358,25258,29724,4880);
