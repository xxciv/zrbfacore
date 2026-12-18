-- Blade's Edge Mountains event-wiring check (Four's directive, 2026-12-18): follow each quest item, quest object and
-- scripted quest NPC through every link. TDB 8.3.7 SmartAI imported (tk/imp.py) where ours had none or a dead one.
--
-- 1) Whispers of the Raven God 10607 could not be done: killing Grishna arakkoa never gave Understanding Ravenspeech
--    (ours had no on-death cast), and the four prophecy totems 184950/184967/184968/184969 had no script, so nothing
--    spoke and no credit came. TDB: Falconwing 19988, Harbinger 19989, Scorncrow 19990 cast 37466 on the killer at
--    death (TDB 35%, raised to 50% as a quest helper per Four's drop rule); each totem (needs the aura, TDB conditions)
--    summons the Vision of the Raven God 21861, which speaks its prophecy and gives credit. The TDB credit spells
--    39426/39428/39430/39431 are not in the 8.3.7 client: replaced by kill credit 22798-22801 (the quest's objectives).
-- 2) Showdown 10742/10806 (Rexxar / Baron Sablemane vs Goc): ours called action lists that did not exist, so Rexxar
--    and Sablemane stood still and Goc 20555 ignored them. TDB SAI for 22448, 22473, 20555 + lists 2244800/01,
--    2247300/01 (Rexxar Speed Increase 39333 is not in the client: that row is left out).
-- 3) Gorgrom the Dragon-Eater 21514 (Sablemane's trap): had no script, stood forever, so no corpse focus for the
--    Grisly Totem. TDB: walks to the bait, explodes, leaves the [DND]Gorgrom Corpse Focus 185295, despawns.
-- 4) Into the Soulgrinder 11000: The Soulgrinder 23019 had no script, so the ritual never ran (no Sundered Spirits,
--    no Skulloc). TDB SAI for 23019, Sundered Spirit 22912, Soulgrinder Ritual Bunny 23037, Skulloc Soulgrinder 22910.
-- 5) The Thunderspike 10526: the summoned Gor Grimgut 21319 only talked; TDB has it attack the player. Our dump also
--    had a static Gor Grimgut (guid 373797) standing on the spike, which TDB lacks (he is summoned): removed, the
--    summon keeps the role.
-- 6) Gearmaster Mechazod 25834 (The Gearmaster's Manual): had no script. TDB SAI; its line spoken by a TDB bunny guid
--    (29979, no match of ours within 400 yd) is left out.
DELETE FROM `smart_scripts` WHERE `entryorguid`=20555 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20555,0,0,0,38,0,100,0,1,0,0,0,0,'',66,0,0,0,0,0,0,19,22448,100,0,0,0,0,0,'Goc - On Data Set - Set Orientation'),
(20555,0,1,0,38,0,100,0,1,1,0,0,0,'',1,2,0,0,0,0,0,21,100,0,0,0,0,0,0,'Goc - On Data Set - Say Line 2'),
(20555,0,2,9,38,0,100,0,1,2,0,0,0,'',49,0,0,0,0,0,0,21,100,0,0,0,0,0,0,'Goc - On Data Set - Attack Start'),
(20555,0,3,0,6,0,100,0,0,0,0,0,0,'',11,45106,2,0,0,0,0,1,0,0,0,0,0,0,0,'Goc - On Death - Cast Showdown: Goc Kill Credit'),
(20555,0,4,0,7,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Goc - On Evade - Despawn'),
(20555,0,5,0,0,0,100,0,9000,12000,11000,15000,0,'',11,38784,0,0,0,0,0,1,0,0,0,0,0,0,0,'Goc - In Combat - Cast Ground Smash'),
(20555,0,6,0,0,0,100,0,3000,6000,11000,15000,0,'',11,38783,0,0,0,0,0,2,0,0,0,0,0,0,0,'Goc - In Combat - Cast Boulder Volley'),
(20555,0,7,8,25,0,100,0,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Goc - On Reset - Set Unit Flags'),
(20555,0,8,0,61,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Goc - On Reset - Set React Passive'),
(20555,0,9,10,61,0,100,0,0,0,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Goc - Dataset - Remove Unit Flags'),
(20555,0,10,0,61,0,100,0,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Goc - Dataset - Set React Aggressive'),
(20555,0,11,0,38,0,100,0,1,3,0,0,0,'',66,0,0,0,0,0,0,19,22473,100,0,0,0,0,0,'Goc - On Data Set - Set Orientation'),
(20555,0,12,0,2,0,100,1,0,50,0,0,0,'',45,0,1,0,0,0,0,19,22473,60,0,0,0,0,0,'Goc - On health ptc - Set data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21319 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21319,0,0,1,63,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,21,20,0,0,0,0,0,0,'Gor Grimgut- Just Summoned - Talk'),
(21319,0,1,0,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,20,0,0,0,0,0,0,'Gor Grimgut- Just Summoned - Attack'),
(21319,0,2,0,0,0,100,512,3000,5000,7000,10000,0,'',75,35492,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gor Grimgut - In Combat - Cast Exhaustion'),
(21319,0,3,0,0,0,100,0,10000,12000,12000,15000,0,'',11,35491,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gor Grimgut - In Combat - Cast Furious Rage');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21514 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21514,0,0,0,54,0,100,512,0,0,0,0,0,'',80,2151400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Gorgrom the Dragon-Eater - On Just summoned - Action list');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22448 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22448,0,0,1,37,0,100,257,0,0,0,0,0,'',43,0,20964,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On AI Init - mount'),
(22448,0,1,0,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On AI Init - Set Flying'),
(22448,0,2,0,60,0,100,257,0,0,0,0,0,'',80,2244800,2,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Start Script'),
(22448,0,3,0,7,0,100,257,0,0,0,0,0,'',80,2244801,2,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Evade - Start Script'),
(22448,0,4,0,0,0,100,1,4000,4000,0,0,0,'',11,39269,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - In Combat - Cast Summon Misha'),
(22448,0,5,0,0,0,100,1,16000,16000,0,0,0,'',11,39251,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - In Combat - Cast Summon Huffer'),
(22448,0,6,0,0,0,100,1,30000,30000,0,0,0,'',11,39253,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - In Combat - Cast Summon Spirit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22473 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22473,0,0,0,37,0,100,257,0,0,0,0,0,'',80,2247300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Update - Start Script'),
(22473,0,1,0,7,0,100,257,0,0,0,0,0,'',80,2247301,2,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Evade - Start Script'),
(22473,0,2,0,0,1,100,0,0,1000,3000,3000,0,'',11,17290,64,0,0,0,0,2,0,0,0,0,0,0,0,'Baron Sablemane - In Combat - Cast Fireball'),
(22473,0,3,0,0,1,100,0,4000,7000,11000,20000,0,'',11,39268,0,0,0,0,0,2,0,0,0,0,0,0,0,'Baron Sablemane - In Combat - Cast Chains of Ice'),
(22473,0,6,5,38,0,100,0,0,1,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - In data set - Set event phase 2'),
(22473,0,5,0,61,0,100,0,0,0,0,0,0,'',11,39255,1,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - In Data set - Cast Black Dragon Form'),
(22473,0,6,7,8,0,100,1,39255,0,0,0,0,'',3,0,21079,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - In spell hit - morph'),
(22473,0,7,0,61,0,100,0,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - In spell hit - Allow movements'),
(22473,0,8,0,0,2,100,0,7000,9000,9000,12000,0,'',11,39263,0,0,0,0,0,2,0,0,0,0,0,0,0,'Baron Sablemane - In Combat - Flame Breath'),
(22473,0,9,0,0,2,100,1,5000,5000,0,0,0,'',3,0,21079,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - IC Phase2 no repeat - morph in case the spell hit fails');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22910 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22910,0,0,1,54,0,100,512,0,0,0,0,0,'',18,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Skulloc Soulgrinder - On Just Summoned - Set Flag Not Selectable'),
(22910,0,1,0,61,0,100,512,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Skulloc Soulgrinder - On Just Summoned - Set Reactstate Passive'),
(22910,0,2,0,8,0,100,512,39920,0,0,0,0,'',80,2291000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Skulloc Soulgrinder - On Spellhit \'Soulgrinder Ritual Visual ( beam)\' - Run Script'),
(22910,0,3,4,6,0,100,512,0,0,0,0,0,'',18,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Skulloc Soulgrinder - On Just Died - Set Flag Not Selectable'),
(22910,0,4,0,61,0,100,512,0,0,0,0,0,'',11,39909,2,0,0,0,0,1,0,0,0,0,0,0,0,'Skulloc Soulgrinder - On Just Died - Cast \'Skulloc: Summon Skulloc\'s Soul Chest\''),
(22910,0,5,0,0,0,100,0,30000,30000,50000,50000,0,'',11,39622,0,0,0,0,0,2,0,0,0,0,0,0,0,'Skulloc Soulgrinder - In Combat - Cast \'Banish\''),
(22910,0,6,0,0,0,100,0,12000,12000,24000,30000,0,'',11,39621,0,0,0,0,0,2,0,0,0,0,0,0,0,'Skulloc Soulgrinder - In Combat - Cast \'Corruption\''),
(22910,0,7,0,0,0,100,0,20000,20000,20000,20000,0,'',11,39620,0,0,0,0,0,2,0,0,0,0,0,0,0,'Skulloc Soulgrinder - In Combat - Cast \'Summon Ogre Ghost\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22912 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22912,0,0,1,25,0,100,0,0,0,0,0,0,'',11,39916,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sundered Spirit - On Reset - Cast \'Soulgrinder Ghost Transform\''),
(22912,0,1,2,61,0,100,0,0,0,0,0,0,'',11,17321,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sundered Spirit - On Reset - Cast \'Spirit Spawn-in\''),
(22912,0,2,0,61,0,100,512,0,0,0,0,0,'',80,2291200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Sundered Spirit - On Reset - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23019 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23019,0,0,2,54,0,100,512,0,0,0,0,0,'',80,2301900,2,0,0,0,0,1,0,0,0,0,0,0,0,'The Soulgrinder - On Just Summoned - Run Script'),
(23019,0,1,0,6,0,100,512,0,0,0,0,0,'',6,11000,0,0,0,0,0,17,0,50,0,0,0,0,0,'The Soulgrinder - On Just Died - Fail Quest \'Into the Soulgrinder\''),
(23019,0,2,3,61,0,100,512,0,0,0,0,0,'',102,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Soulgrinder - On Just Summoned - Set Health Regeneration Off'),
(23019,0,3,0,61,0,100,512,0,0,0,0,0,'',3,0,17612,0,0,0,0,1,0,0,0,0,0,0,0,'The Soulgrinder - On Just Summoned - Morph To Model 17612');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23037 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23037,0,0,0,1,0,100,0,2000,2000,0,0,0,'',11,39920,0,0,0,0,0,19,23019,100,0,0,0,0,0,'Soulgrinder Ritual Bunny - Out of Combat - Cast \'Soulgrinder Ritual Visual ( beam)\''),
(23037,0,1,0,38,0,100,512,1,1,0,0,0,'',41,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Soulgrinder Ritual Bunny - On Data Set 1 1 - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25834 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25834,0,0,1,54,0,100,512,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Gearmaster Mechazod - On Just Summoned - Store Targetlist'),
(25834,0,1,0,61,0,100,512,0,0,0,0,0,'',80,2583400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Gearmaster Mechazod - On Just Summoned - Run Script'),
(25834,0,2,0,7,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gearmaster Mechazod - On Evade Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2151400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2151400,9,0,0,0,0,100,0,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gorgrom the Dragon-Eater - Action list - Set unit flag'),
(2151400,9,1,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gorgrom the Dragon-Eater - Action list  - Say text'),
(2151400,9,2,0,0,0,100,0,5000,5000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gorgrom the Dragon-Eater - Action list - Say text'),
(2151400,9,3,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,3608.14,7183.37,139.582,2.32103,'Gorgrom the Dragon-Eater - Action list - Move to pos'),
(2151400,9,4,0,0,0,100,0,2500,2500,0,0,0,'',11,35470,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gorgrom the Dragon-Eater - Action list - Cast explosion'),
(2151400,9,5,0,0,0,100,0,0,0,0,0,0,'',50,185295,60,0,0,0,0,8,0,0,0,3608.14,7183.37,139.582,2.32103,'Gorgrom the Dragon-Eater - Action list - Summon Gorgrom corpse spell focus object'),
(2151400,9,6,0,0,0,100,0,400,400,0,0,0,'',11,58951,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gorgrom the Dragon-Eater - Action list - cast Permanent Feign Death'),
(2151400,9,7,0,0,0,100,0,40000,40000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gorgrom the Dragon-Eater - Action list - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2244800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2244800,9,0,0,0,0,100,0,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Set Unit Flags'),
(2244800,9,1,0,0,0,100,0,0,0,0,0,0,'',17,27,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Set Emote State'),
(2244800,9,2,0,0,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,8,0,0,0,3718.36,5361.27,-6.5,0,'Rexxar - On Update - Move to Point'),
(2244800,9,3,0,0,0,100,0,2500,2500,0,0,0,'',1,0,0,0,0,0,0,19,20555,100,0,0,0,0,0,'Rexxar - On Update - Say Line 0 Target'),
(2244800,9,4,0,0,0,100,0,3000,3000,0,0,0,'',43,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Dismount'),
(2244800,9,5,0,0,0,100,0,0,0,0,0,0,'',91,2,3,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Remove hover'),
(2244800,9,6,0,0,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Set Fly off'),
(2244800,9,7,0,0,0,100,0,500,500,0,0,0,'',66,0,0,0,0,0,0,19,20555,100,0,0,0,0,0,'Rexxar - On Update - Set Orientation'),
(2244800,9,8,0,0,0,100,0,4000,4000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Say Line 0'),
(2244800,9,9,0,0,0,100,0,0,0,0,0,0,'',45,1,0,0,0,0,0,19,20555,100,0,0,0,0,0,'Rexxar - On Update - Set Data'),
(2244800,9,10,0,0,0,100,0,6000,6000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Say Line 1'),
(2244800,9,11,0,0,0,100,0,8000,8000,0,0,0,'',45,1,1,0,0,0,0,19,20555,100,0,0,0,0,0,'Rexxar - On Update - Set Data'),
(2244800,9,12,0,0,0,100,0,4000,4000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Say Line 2'),
(2244800,9,13,0,0,0,100,0,0,0,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Set Home Position'),
(2244800,9,14,0,0,0,100,0,500,500,0,0,0,'',45,1,2,0,0,0,0,19,20555,100,0,0,0,0,0,'Rexxar - On Update - Set Data'),
(2244800,9,15,0,0,0,100,0,1000,1000,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Remove Unit Flags'),
(2244800,9,16,0,0,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,19,20555,100,0,0,0,0,0,'Rexxar - On Update - Attack Start');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2244801 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2244801,9,0,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,19,22492,100,0,0,0,0,0,'Rexxar - On Update - Despawn Target'),
(2244801,9,1,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,19,22498,100,0,0,0,0,0,'Rexxar - On Update - Despawn Target'),
(2244801,9,2,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,19,22490,100,0,0,0,0,0,'Rexxar - On Update - Despawn Target'),
(2244801,9,3,0,0,0,100,0,3000,3000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Say Line 3'),
(2244801,9,4,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,21,50,0,0,0,0,0,0,'Rexxar - On Update - Set Orientation'),
(2244801,9,5,0,0,0,100,0,3000,3000,0,0,0,'',43,0,20964,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Mount'),
(2244801,9,6,0,0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Set run'),
(2244801,9,7,0,0,0,100,0,0,0,0,0,0,'',11,34873,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Cast fly'),
(2244801,9,9,0,0,0,100,0,0,0,0,0,0,'',69,2,0,0,0,0,0,8,0,0,0,3625,5468,104,0,'Rexxar - On Update - Move To Position'),
(2244801,9,10,0,0,0,100,0,7000,7000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2247300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2247300,9,0,0,0,0,100,0,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Update - Set Unit Flags'),
(2247300,9,1,0,0,0,100,0,0,0,0,0,0,'',11,41232,2,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Update - Cast Teleport Visual Only'),
(2247300,9,2,0,0,0,100,0,500,500,0,0,0,'',1,1,0,0,0,0,0,19,20555,100,0,0,0,0,0,'Baron Sablemane - On Update - Say Line 1 Target'),
(2247300,9,3,0,0,0,100,0,3000,3000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Update - Say Line 0'),
(2247300,9,4,0,0,0,100,0,0,0,0,0,0,'',45,1,3,0,0,0,0,19,20555,100,0,0,0,0,0,'Baron Sablemane - On Update - Set Data'),
(2247300,9,5,0,0,0,100,0,6000,6000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Update - Say Line 1'),
(2247300,9,6,0,0,0,100,0,6000,6000,0,0,0,'',45,1,1,0,0,0,0,19,20555,100,0,0,0,0,0,'Baron Sablemane - On Update - Set Data'),
(2247300,9,7,0,0,0,100,0,5000,5000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Update - Say Line 1'),
(2247300,9,8,0,0,0,100,0,500,500,0,0,0,'',45,1,2,0,0,0,0,19,20555,100,0,0,0,0,0,'Baron Sablemane - On Update - Set Data'),
(2247300,9,9,0,0,0,100,0,1000,1000,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Update - Remove unitflag'),
(2247300,9,10,0,0,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Update - Start attack'),
(2247300,9,11,0,0,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - In spell hit - Set event phase 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2247301 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2247301,9,0,0,0,0,100,0,0,0,0,0,0,'',3,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rexxar - On Update - demorph'),
(2247301,9,1,0,0,0,100,0,3000,3000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Update - Say Line 3'),
(2247301,9,2,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,21,50,0,0,0,0,0,0,'Rexxar - On Update - Set Orientation'),
(2247301,9,3,0,0,0,100,0,4000,4000,0,0,0,'',11,41232,2,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Update - Cast Teleport Visual Only'),
(2247301,9,4,0,0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baron Sablemane - On Update - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2291000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2291000,9,0,0,0,0,100,0,6000,6000,0,0,0,'',19,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Skulloc Soulgrinder - On Script - Remove Flag Not Selectable'),
(2291000,9,1,0,0,0,100,0,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Skulloc Soulgrinder - On Script - Set Reactstate Aggressive'),
(2291000,9,2,0,0,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,150,0,0,0,0,0,0,'Skulloc Soulgrinder - On Script - Start Attacking'),
(2291000,9,3,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Skulloc Soulgrinder - On Script - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2291200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2291200,9,0,0,0,0,100,0,2000,2000,0,0,0,'',49,0,0,0,0,0,0,19,23019,100,0,0,0,0,0,'On Script - Start Attacking');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2301900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2301900,9,0,0,0,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Soulgrinder - On Script - Set Reactstate Passive'),
(2301900,9,1,0,0,0,100,0,0,0,0,0,0,'',11,39918,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Soulgrinder - On Script - Cast \'Soulgrinder Ritual Visual ( in progress)\''),
(2301900,9,2,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3525.13,5573.12,-1.62298,6.12611,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,3,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3558.61,5543.98,-2.24089,0.994838,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,4,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3535.11,5590.63,0.385938,0.785398,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,5,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3557.25,5591.2,-2.99395,3.01942,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,6,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3557.08,5612.43,-4.56236,1.51844,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,7,0,0,0,100,0,7000,7000,0,0,0,'',12,23037,3,500000,0,0,0,8,0,0,0,3491.22,5529.02,17.1434,6.19592,'The Soulgrinder - On Script - Summon Creature \'Soulgrinder Ritual Bunny\''),
(2301900,9,8,0,0,0,100,0,6000,6000,0,0,0,'',12,22910,3,500000,0,0,0,8,0,0,0,3478.56,5550.74,7.8388,0.366519,'The Soulgrinder - On Script - Summon Creature \'Skulloc Soulgrinder\''),
(2301900,9,9,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3491.22,5529.02,17.1434,6.19592,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,10,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.2,5608.06,-3.37805,0.15708,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,11,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.22,5573.4,-2.64414,4.27606,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,12,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.2,5608.06,-3.37805,0.15708,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,13,0,0,0,100,0,7000,7000,0,0,0,'',12,23037,3,500000,0,0,0,8,0,0,0,3466.88,5566.28,20.1,0.369,'The Soulgrinder - On Script - Summon Creature \'Soulgrinder Ritual Bunny\''),
(2301900,9,14,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.2,5608.06,-3.37805,0.15708,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,15,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.22,5573.4,-2.64414,4.27606,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,16,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.2,5608.06,-3.37805,0.15708,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,17,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.22,5573.4,-2.64414,4.27606,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,18,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.2,5608.06,-3.37805,0.15708,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,19,0,0,0,100,0,7000,7000,0,0,0,'',12,23037,3,500000,0,0,0,8,0,0,0,3515.02,5524.39,16.8927,3.56047,'The Soulgrinder - On Script - Summon Creature \'Soulgrinder Ritual Bunny\''),
(2301900,9,20,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.2,5608.06,-3.37805,0.15708,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,21,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.22,5573.4,-2.64414,4.27606,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,22,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.2,5608.06,-3.37805,0.15708,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,23,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.22,5573.4,-2.64414,4.27606,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,24,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.22,5573.4,-2.64414,4.27606,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,25,0,0,0,100,0,7000,7000,0,0,0,'',12,23037,3,500000,0,0,0,8,0,0,0,3468.82,5581.41,17.5205,0.0174533,'The Soulgrinder - On Script - Summon Creature \'Soulgrinder Ritual Bunny\''),
(2301900,9,26,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.22,5573.4,-2.64414,4.27606,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,27,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.2,5608.06,-3.37805,0.15708,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,28,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.22,5573.4,-2.64414,4.27606,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,29,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.2,5608.06,-3.37805,0.15708,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,30,0,0,0,100,0,6000,6000,0,0,0,'',12,22912,3,120000,0,0,0,8,0,0,0,3542.22,5573.4,-2.64414,4.27606,'The Soulgrinder - On Script - Summon Creature \'Sundered Spirit\''),
(2301900,9,31,0,0,0,100,0,5000,5000,0,0,0,'',45,1,1,0,0,0,0,9,23037,0,100,0,0,0,0,'The Soulgrinder - On Script - Set Data 1 1'),
(2301900,9,32,0,0,0,100,0,0,0,0,0,0,'',11,39920,0,0,0,0,0,19,22910,100,0,0,0,0,0,'The Soulgrinder - On Script - Cast \'Soulgrinder Ritual Visual ( beam)\''),
(2301900,9,33,0,0,0,100,0,6000,6000,0,0,0,'',92,0,39920,1,0,0,0,1,0,0,0,0,0,0,0,'The Soulgrinder - On Script - Interrupt Spell \'Soulgrinder Ritual Visual ( beam)\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2583400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2583400,9,0,0,0,0,100,0,500,500,0,0,0,'',11,34427,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gearmaster Mechazod - Script - Cast Ethereal Teleport'),
(2583400,9,2,0,0,0,100,0,1000,1000,0,0,0,'',1,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Gearmaster Mechazod - Script - Say Line 1'),
(2583400,9,3,0,0,0,100,0,9000,9000,0,0,0,'',66,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Gearmaster Mechazod - Script - Set Orientation'),
(2583400,9,4,0,0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,12,1,0,0,0,0,0,0,'Gearmaster Mechazod - Script - Say Line 2'),
(2583400,9,5,0,0,0,100,0,7000,7000,0,0,0,'',1,2,0,0,0,0,0,12,1,0,0,0,0,0,0,'Gearmaster Mechazod - Script - Say Line 3'),
(2583400,9,6,0,0,0,100,0,7000,7000,0,0,0,'',1,3,0,0,0,0,0,12,1,0,0,0,0,0,0,'Gearmaster Mechazod - Script - Say Line 4'),
(2583400,9,7,0,0,0,100,0,0,0,0,0,0,'',19,256,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gearmaster Mechazod - Script - Remove Unit Flag (Immune to PC)'),
(2583400,9,8,0,0,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gearmaster Mechazod - Script - Start Attack');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22448 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22473 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20555 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21514 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23019 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22912 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23037 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22910 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25834 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21319 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=21861 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21861,0,6,7,38,0,100,0,1,4,0,0,0,'',33,22801,0,0,0,0,0,21,20,0,0,0,0,0,0,'Vision of Raven God - On Data Set 4 - Cast credit (spell 39431 not in client: action 33 22801)'),
(21861,0,5,0,61,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,21,20,0,0,0,0,0,0,'Vision of Raven God - Link - Say 2'),
(21861,0,4,5,38,0,100,0,1,3,0,0,0,'',33,22800,0,0,0,0,0,21,20,0,0,0,0,0,0,'Vision of Raven God - On Data Set 4 - Cast credit (spell 39430 not in client: action 33 22800)'),
(21861,0,3,0,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,21,20,0,0,0,0,0,0,'Vision of Raven God - Link - Say 1'),
(21861,0,2,3,38,0,100,0,1,2,0,0,0,'',33,22799,0,0,0,0,0,21,20,0,0,0,0,0,0,'Vision of Raven God - On Data Set 4 - Cast credit (spell 39428 not in client: action 33 22799)'),
(21861,0,1,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,21,20,0,0,0,0,0,0,'Vision of Raven God - Link - Say 0'),
(21861,0,0,1,38,0,100,0,1,1,0,0,0,'',33,22798,0,0,0,0,0,21,20,0,0,0,0,0,0,'Vision of Raven God - On Data Set 4 - Cast credit (spell 39426 not in client: action 33 22798)'),
(21861,0,7,0,61,0,100,0,0,0,0,0,0,'',1,3,0,0,0,0,0,21,20,0,0,0,0,0,0,'Vision of Raven God - Link - Say 3');
DELETE FROM `smart_scripts` WHERE `entryorguid`=184950 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184950,1,0,1,64,0,100,0,0,0,0,0,0,'',12,21861,3,6000,0,0,0,8,0,0,0,3779.99,6729.6,180.498,5.7149,'First Prophecy - On Gossip Hello - Summon Whisper Raven God'),
(184950,1,1,0,61,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,11,21861,20,0,0,0,0,0,'First Prophecy - Link - Set Data 1 to Raven God');
DELETE FROM `smart_scripts` WHERE `entryorguid`=184967 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184967,1,0,1,64,0,100,0,0,0,0,0,0,'',12,21861,3,6000,0,0,0,8,0,0,0,3629.29,6542.14,155.005,2.56267,'Second Prophecy - On Gossip Hello - Summon Whisper Raven God'),
(184967,1,1,0,61,0,100,0,0,0,0,0,0,'',45,1,2,0,0,0,0,11,21861,20,0,0,0,0,0,'Second Prophecy - Link - Set Data 2 to Raven God');
DELETE FROM `smart_scripts` WHERE `entryorguid`=184968 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184968,1,0,1,64,0,100,0,0,0,0,0,0,'',12,21861,3,6000,0,0,0,8,0,0,0,3736.95,6640.75,133.675,3.33629,'Third Prophecy - On Gossip Hello - Summon Whisper Raven God'),
(184968,1,1,0,61,0,100,0,0,0,0,0,0,'',45,1,3,0,0,0,0,11,21861,20,0,0,0,0,0,'Third Prophecy - Link - Set Data 3 to Raven God');
DELETE FROM `smart_scripts` WHERE `entryorguid`=184969 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184969,1,0,1,64,0,100,0,0,0,0,0,0,'',12,21861,3,6000,0,0,0,8,0,0,0,3572.57,6669.2,128.455,5.6229,'Four Prophecy - On Gossip Hello - Summon Whisper Raven God'),
(184969,1,1,0,61,0,100,0,0,0,0,0,0,'',45,1,4,0,0,0,0,11,21861,20,0,0,0,0,0,'Fourth Prophecy - Link - Set Data 4 to Raven God');
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184950 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184967 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184968 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184969 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21861 AND `ScriptName`='';
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=184950 AND `SourceId`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,184950,1,0,1,0,37642,0,0,0,0,0,'','GOb First Prophecy - SAI 1, only if player has aura Understanding Ravenspeech'),
(22,1,184950,1,0,29,0,21861,20,0,1,0,0,'','GOb First Prophecy - SAI 1, only if Raven God is not near');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=184967 AND `SourceId`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,184967,1,0,1,0,37642,0,0,0,0,0,'','GOb Second Prophecy - SAI 1, only if player has aura Understanding Ravenspeech'),
(22,1,184967,1,0,29,0,21861,20,0,1,0,0,'','GOb Second Prophecy - SAI 1, only if Raven God is not near');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=184968 AND `SourceId`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,184968,1,0,1,0,37642,0,0,0,0,0,'','GOb Third Prophecy - SAI 1, only if player has aura Understanding Ravenspeech'),
(22,1,184968,1,0,29,0,21861,20,0,1,0,0,'','GOb Third Prophecy - SAI 1, only if Raven God is not near');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=184969 AND `SourceId`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,184969,1,0,1,0,37642,0,0,0,0,0,'','GOb Fourth Prophecy - SAI 1, only if player has aura Understanding Ravenspeech'),
(22,1,184969,1,0,29,0,21861,20,0,1,0,0,'','GOb Fourth Prophecy - SAI 1, only if Raven God is not near');
-- Grishna arakkoa: Understanding Ravenspeech on death (TDB rows, 50%).
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (19988,19989,19990) AND `source_type`=0 AND `event_type`=6 AND `action_param1`=37466;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19988,0,3,0,6,0,50,0,0,0,0,0,0,'',85,37466,2,0,0,0,0,7,0,0,0,0,0,0,0,'Grishna Falconwing - On Death - Cast Understanding Ravenspeech'),
(19989,0,3,0,6,0,50,0,0,0,0,0,0,'',85,37466,2,0,0,0,0,7,0,0,0,0,0,0,0,'Grishna Harbinger - On Death - Cast Understanding Ravenspeech'),
(19990,0,2,0,6,0,50,0,0,0,0,0,0,'',85,37466,2,0,0,0,0,7,0,0,0,0,0,0,0,'Grishna Scorncrow - On Death - Cast Understanding Ravenspeech');
-- Static Gor Grimgut (TDB summons him from The Thunderspike).
DELETE FROM `creature_addon` WHERE `guid`=373797;
DELETE FROM `creature` WHERE `guid`=373797 AND `id`=21319;
