-- Herald 2026-12-31: Borean Tundra quest pass, part 2 (event wiring). Safe to run twice.
--
-- Quest NPCs whose script was a cut-down or broken copy of TDB 8.3.7's get TDB's script (with its action
-- lists, texts and conditions; TDB guid targets moved to our matching spawns):
--   We Strike! 11592: Longrunner Proudhoof 25335 walked to 0,0,0 between points and Steeljaw's death
--     completed the quest with an action our core does not have (223). Now TDB's escort: caravan guards
--     25338 follow him, Steeljaw 25359 attacks him and his death tells Proudhoof to finish the quest.
--     His ambush group was stored twice (10 ambushers instead of TDB's 5).
--   Foolish Endeavors 11705: Shadowstalker Getry 25729 only told Varidus to show himself. Now TDB's
--     escort with Varidus 25618 and the summoned En'kilah Necrolord 25730 (Saurfang already had TDB's script;
--     his template was friendly faction 35 so he could not fight the Necrolord).
--   Boiling Point 11627: Churn 25418 now stops at 5%, gives the credit spell and leaves, as in TDB.
--   Vision of Air 11631: the totem event only cast the credit. Now TDB's vision scene (event 16716 = TDB = AC,
--     Vision of Kaganishu 25456 and the Magmoth shamans 25457); the spirit still gives the credit.
--   The Collapse 11706 / Deploy the Shake-n-Quake! 11723: Lord Kryxix 25629 and his scarabs 25652 stood idle
--     where the event summoned them. Now they walk in and attack.
--   The Emissary 11626: Leviroth 26452 can be attacked only after the Impale (TDB template + script).
--   The Lost Spirits 11607 (Kaskala Craftsman/Shaman 25321/25322), Fueling the Project 11715 (Oil Pool 25781),
--     Take No Chances 11913 (grain credit 26161 now also burns the grain pile and goes away),
--     Vermin Extermination 11714 (Bloodspore Harvester/Firestarter 25467/25470), Bloodspore Poison targets
--     (Magnataur Huntress 24469, Gammothra 25789), It Was The Orcs (Magmothregar 25430 credit spell),
--     Revenge Upon Magmoth (Mate of Magmothregar 25432), Kaw/Karen/Harold Lane 25802/25803/25804,
--     Oil-stained Wolf 25791 (wolf bait), Harvest Collector 25623, Ascended Mage Hunter 25724,
--     Ore Cart 25986, Small Elemental 25769, Animal Blood on Tundra Wolf/Carrion Condor 25675/26174,
--     King Mrgl-Mrgl 25197.
-- Keristrasza 26206 had no spawn at all, so Keristrasza 11946 and its chain to Springing the Trap 11969
-- (Nothing Boring About Borean, both factions) could not start. Spawned at TDB's spot with TDB's script;
-- Raelorasz gets TDB's two rows that send her off after Mustering the Reds.
-- Kara Thricestar 26602: the "fly me out to find Bixie" option did nothing (TDB script row + condition).
-- From AzerothCore (TDB has the options but no script): Librarian Garren 25291 water breathing,
-- Fizzcrank Paratrooper 26619 "clear me for the teleporter".
-- Left as ours: Weakness to Lightning bots and Storm Tempest (ours credits on any kill; TDB needs a
-- Power of the Storm hit that nothing here casts), High Priests Talet-Kha/Naferset, Saragosa, Raelorasz's
-- other rows, Fizzcrank Fullthrottle. Flavor NPCs with empty scripts are in the empty-scripts sweep.

DELETE FROM `smart_scripts` WHERE `entryorguid`=24469 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(24469,0,0,0,0,0,100,0,5000,8000,7000,9000,0,'',11,50410,0,0,0,0,0,2,0,0,0,0,0,0,0,'Magnataur Huntress - In Combat - Cast \'Tusk Strike\''),
(24469,0,1,0,0,0,100,0,9000,12000,1500,19000,0,'',11,11876,1,0,0,0,0,1,0,0,0,0,0,0,0,'Magnataur Huntress - In Combat - Cast \'War Stomp\''),
(24469,0,2,0,8,0,100,512,46012,0,0,0,0,'',36,25788,0,0,0,0,0,1,0,0,0,0,0,0,0,'Magnataur Huntress - On Spellhit \'Bloodspore Poison\' - Update Template To \'Weakened Magnataur Huntress\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25197 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25197,0,0,0,20,0,100,0,11571,0,0,0,0,'',80,2519700,0,0,0,0,0,1,0,0,0,0,0,0,0,'King Mrgl-Mrgl - On Quest Reward (Learning to Communicate) - Run Script'),
(25197,0,1,0,19,0,100,0,11571,0,0,0,0,'',11,45328,0,0,0,0,0,7,0,0,0,0,0,0,0,'King Mrgl-Mrgl - On Quest \'Learning to Communicate\' Taken - Cast \'Water Breathing\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25321 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25321,0,0,0,25,0,100,512,0,0,0,0,0,'',22,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kaskala Craftsman - On Reset - Set Event Phase 1'),
(25321,0,1,0,8,1,100,512,45504,0,0,0,0,'',80,2532100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kaskala Craftsman - On Spellhit \'Free Kaskala Spirit\' - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25322 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25322,0,0,0,25,0,100,512,0,0,0,0,0,'',22,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kaskala Shaman - On Reset - Set Event Phase 1'),
(25322,0,1,0,8,1,100,512,45504,0,0,0,0,'',80,2532200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kaskala Shaman - On Spellhit \'Free Kaskala Spirit\' - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25335 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25335,0,0,1,19,0,100,512,11592,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Longrunner Proudhoof - On Quest Accept (We Strike!) - Store Targetlist'),
(25335,0,1,0,61,0,100,512,0,0,0,0,0,'',80,2533500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - On Quest Accept (We Strike!) - Run Script'),
(25335,0,2,3,6,0,100,512,0,0,0,0,0,'',6,11592,0,0,0,0,0,12,1,0,0,0,0,0,0,'Longrunner Proudhoof - On Death - Fail Quest (We Strike)'),
(25335,0,3,4,61,0,100,512,0,0,0,0,0,'',45,3,3,0,0,0,0,19,25336,0,0,0,0,0,0,'Longrunner Proudhoof - On Death - Set Data to Grunt Ragefist'),
(25335,0,4,0,61,0,100,512,0,0,0,0,0,'',45,3,3,0,0,0,0,9,25338,0,200,0,0,0,0,'Longrunner Proudhoof - On Death - Set Data to Warsong Caravan Guard'),
(25335,0,5,6,40,0,100,512,0,0,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - On Reached WP - Set Home Position'),
(25335,0,6,7,61,0,100,512,0,0,0,0,0,'',45,4,4,0,0,0,0,19,25336,0,0,0,0,0,0,'Longrunner Proudhoof - On Reached WP - Set Data to Grunt Ragefist'),
(25335,0,7,0,61,0,100,512,0,0,0,0,0,'',45,4,4,0,0,0,0,9,25338,0,200,0,0,0,0,'Longrunner Proudhoof - On Reached WP - Set Data to Warsong Caravan Guard'),
(25335,0,8,9,40,0,100,513,9,0,0,0,0,'',54,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - On Reached WP9 - Pause WP for 5 Seconds'),
(25335,0,9,10,61,0,100,512,0,0,0,0,0,'',1,2,0,0,0,0,0,12,1,0,0,0,0,0,0,'Longrunner Proudhoof - On Reached WP9 - Say Line 2'),
(25335,0,10,0,61,0,100,512,9,0,0,0,0,'',107,1,1,0,0,0,0,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - On Reached WP9 - Summon Group 1'),
(25335,0,11,0,40,0,100,1,10,0,0,0,0,'',1,3,0,0,0,0,0,12,1,0,0,0,0,0,0,'Longrunner Proudhoof - On Reached WP10 - Say Line 3'),
(25335,0,12,13,40,0,100,1,13,0,0,0,0,'',1,4,0,0,0,0,0,12,1,0,0,0,0,0,0,'Longrunner Proudhoof - On Reached WP13 - Say Line 4'),
(25335,0,13,14,61,0,100,512,0,0,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - On Reached WP13 - Set Home Position'),
(25335,0,14,0,61,0,100,512,0,0,0,0,0,'',12,25359,1,100000,0,0,0,8,0,0,0,3879.79,5719.11,66.5031,1.04814,'Longrunner Proudhoof - On Reached WP13 - Summon '),
(25335,0,15,0,38,0,100,512,5,5,0,0,0,'',80,2533501,2,0,0,0,0,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - On Data Set 5 5 - Run Script 2'),
(25335,0,16,0,11,0,100,512,0,0,0,0,0,'',78,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - On Respawn - Reset Scripts ');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25338 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25338,0,0,1,38,0,100,512,1,1,0,0,0,'',2,232,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warsong Caravan Guard - On Data Set 1 1 - Set Faction'),
(25338,0,1,2,61,0,100,512,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warsong Caravan Guard - On Data Set 1 1 - Set Hostile'),
(25338,0,2,0,61,0,100,512,0,0,0,0,0,'',102,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warsong Caravan Guard - On Data Set 1 1 - Switch HP Regen off'),
(25338,0,3,4,38,0,100,512,2,2,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warsong Caravan Guard - On Data Set 2 2 - Set Run on'),
(25338,0,4,0,61,0,100,512,0,0,0,0,0,'',29,1,2,0,0,0,0,19,25335,0,0,0,0,0,0,'Warsong Caravan Guard - On Data Set 2 2 - Follow Longrunner Proudhoof'),
(25338,0,5,0,38,0,100,512,3,3,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warsong Caravan Guard - On Data Set 3 3 - Despawn'),
(25338,0,6,0,38,0,100,512,4,4,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warsong Caravan Guard - On Data Set 4 4 - Set Home Position'),
(25338,0,7,0,1,0,100,512,0,0,2000,2000,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warsong Caravan Guard - OOC - Set Home Position');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25359 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25359,0,0,0,54,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,19,25335,0,0,0,0,0,0,'Force-Commander Steeljaw - On Just Summoned - Attack Longrunner Proudhoof'),
(25359,0,1,0,6,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Force-Commander Steeljaw - On Death Say Line 0'),
(25359,0,2,0,6,0,100,512,0,0,0,0,0,'',45,5,5,0,0,0,0,19,25335,0,0,0,0,0,0,'Force-Commander Steeljaw - On Death - Set Data to Longrunner Proudhoof'),
(25359,0,3,0,9,0,100,0,0,5,8000,13000,0,'',11,15284,0,0,0,0,0,1,0,0,0,0,0,0,0,'Force-Commander Steeljaw - On Range - Cast Cleave'),
(25359,0,4,0,0,0,100,0,6000,9000,11000,18000,0,'',11,38256,0,0,0,0,0,1,0,0,0,0,0,0,0,'Force-Commander Steeljaw - IC - Cast Piercing Howl'),
(25359,0,5,0,2,0,100,1,0,50,0,0,0,'',11,50204,0,0,0,0,0,1,0,0,0,0,0,0,0,'Force-Commander Steeljaw - On 20% HP - Cast Steeljaw'),
(25359,0,6,0,0,0,100,0,9000,15000,18000,24000,0,'',11,41056,0,0,0,0,0,1,0,0,0,0,0,0,0,'Force-Commander Steeljaw - IC - Cast Whirlwind');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25418 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25418,0,0,0,0,0,100,0,5300,5300,9900,9900,0,'',11,50206,0,0,0,0,0,2,0,0,0,0,0,0,0,'Churn - In Combat - Cast \'Scalding Steam\' (No Repeat)'),
(25418,0,1,0,4,0,100,512,0,0,0,0,0,'',42,0,5,0,0,0,0,1,0,0,0,0,0,0,0,'Churn - On Aggro - Set Invincibility Hp 5% (No Repeat)'),
(25418,0,2,0,0,0,100,1,5000,5000,5000,5000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Churn - In Combat - Say Line 0 (No Repeat)'),
(25418,0,3,0,0,0,100,1,10000,10000,10000,10000,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Churn - In Combat - Say Line 1 (No Repeat)'),
(25418,0,4,5,2,0,100,1,0,5,0,0,0,'',85,45598,0,0,0,0,0,7,0,0,0,0,0,0,0,'Churn - Between 0-5% Health - Invoker Cast \'Boiling Point: Churn Kill Credit\' (No Repeat)'),
(25418,0,5,6,61,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Churn - Between 0-5% Health - Say Line 2 (No Repeat)'),
(25418,0,6,7,61,0,100,512,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Churn - Between 0-5% Health - Set Faction 35 (No Repeat)'),
(25418,0,7,0,61,0,100,512,0,0,0,0,0,'',24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Churn - Between 0-5% Health - Evade (No Repeat)'),
(25418,0,8,0,1,0,100,512,120000,120000,120000,120000,0,'',2,1984,0,0,0,0,0,1,0,0,0,0,0,0,0,'Churn - Out of Combat - Set Faction 1984 (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25430 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25430,0,0,0,4,0,100,0,0,0,0,0,0,'',11,50413,0,0,0,0,0,1,0,0,0,0,0,0,0,'Magmothregar - On Aggro - Cast \'Magnataur Charge\' (No Repeat)'),
(25430,0,1,0,0,0,100,0,3500,12800,10100,14000,0,'',11,50822,0,0,0,0,0,1,0,0,0,0,0,0,0,'Magmothregar - In Combat - Cast \'Fervor\' (No Repeat)'),
(25430,0,2,0,8,0,100,0,45742,0,0,0,0,'',11,45744,0,0,0,0,0,7,0,0,0,0,0,0,0,'Magmothregar - On Spellhit \'Plant Warsong Banner\' - Cast \'It Was The Orcs, Honest!: Plant Banner Kill Credit\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25432 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25432,0,0,0,2,0,100,1,0,30,0,0,0,'',11,50420,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mate of Magmothregar - Between 0-30% Health - Cast \'Enrage\' (No Repeat)'),
(25432,0,1,0,2,0,100,1,0,30,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mate of Magmothregar - Between 0-30% Health - Say Line 0 (No Repeat)'),
(25432,0,2,0,6,0,100,513,0,0,0,0,0,'',11,45691,7,0,0,0,0,1,0,0,0,0,0,0,0,'Mate of Magmothregar - On Just Died - Cast \'Hah... : Magnataur On Death 1\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25456 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25456,0,0,2,54,0,100,512,0,0,0,0,0,'',53,0,25456,0,0,0,0,1,0,0,0,0,0,0,0,'Vision of Kaganishu - On Just Summoned - Start WP'),
(25456,0,1,0,40,0,100,512,2,25456,0,0,0,'',80,2545600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Vision of Kaganishu - On Reached WP2 - Run Script'),
(25456,0,2,0,61,0,100,512,0,0,0,0,0,'',50,187679,14,0,0,0,0,8,0,0,0,4528.17,5678.6,82.2334,0.628317,'Vision of Kaganishu - On Just Summoned - Spawn Blue aura, short column, scale 6');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25457 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25457,0,0,0,38,0,100,0,1,1,0,0,0,'',11,45581,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vision of Magmoth Shaman - On Data Set - Cast Spirit Shackle');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25467 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25467,0,1,2,4,1,30,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Bloodspore Harvester - On Aggro - Say Line 0 (Phase 1)'),
(25467,0,0,0,25,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodspore Harvester - On Reset - Set Event Phase 1'),
(25467,0,2,0,61,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodspore Harvester - On Aggro - Set Event Phase 2'),
(25467,0,3,0,0,0,100,0,10000,20000,10000,20000,0,'',11,50380,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodspore Harvester - In Combat - Cast Spell \'Bloodspore Haze\''),
(25467,0,4,5,38,1,100,0,1,1,0,0,0,'',80,2546700,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodspore Harvester - On Data 1 1 Set - Run Script (Phase 1)'),
(25467,0,5,0,61,1,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodspore Harvester - On Data 1 1 Set - Set Event Phase 2 (Phase 1)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25470 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25470,0,0,0,1,0,100,0,1000,1000,600000,600000,0,'',11,45985,1,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodspore Firestarter - Out of Combat - Cast \'Flaming Touch\''),
(25470,0,1,0,0,0,100,0,0,0,3800,6200,0,'',11,20793,64,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodspore Firestarter - In Combat CMC - Cast \'Fireball\''),
(25470,0,2,0,25,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodspore Firestarter - On Reset - Set Event Phase 1'),
(25470,0,3,4,4,1,30,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Bloodspore Firestarter - On Aggro - Say Line 0 (Phase 1)'),
(25470,0,4,0,61,0,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodspore Firestarter - On Aggro - Set Event Phase 2'),
(25470,0,5,6,38,1,100,0,1,1,0,0,0,'',80,2546700,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodspore Firestarter - On Data 1 1 Set - Run Script'),
(25470,0,6,0,61,1,100,0,0,0,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodspore Firestarter - On Data 1 1 Set - Set Event Phase 2 (Phase 1)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25618 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25618,0,20,0,61,0,100,512,0,0,0,0,0,'',24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On data 2 2 set - Evade'),
(25618,0,19,20,61,0,100,512,0,0,0,0,0,'',78,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On data 2 2 set - Reset all scripts'),
(25618,0,18,19,38,0,100,512,2,2,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On data 2 2 set - Set unit flags'),
(25618,0,17,0,61,0,100,512,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On spawn - Set Unit Flags'),
(25618,0,16,17,11,0,100,0,0,0,0,0,0,'',89,10,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On spawn - Random movement'),
(25618,0,15,0,61,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On death - Despawn'),
(25618,0,14,15,6,0,100,512,0,0,0,0,0,'',45,1,3,0,0,0,0,19,25729,100,0,0,0,0,0,'Varidus the Flenser - On death - Set data 1 3 Shadowstalker Getry'),
(25618,0,13,0,0,0,100,0,10000,12000,10000,15000,0,'',11,50329,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On update IC - Spellcast Shied of Suffering'),
(25618,0,12,0,9,0,100,0,0,10,5000,8000,0,'',11,32711,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On target within 10y - Spellcast Shadow Nova'),
(25618,0,11,0,61,0,100,512,0,0,0,0,0,'',28,45908,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On text 10 over - Remove aura Shield of Suffering'),
(25618,0,10,11,52,0,100,512,10,25618,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On text 10 over - Remove unit_flags IMMUNE_TO_PC, IMMUNE_TO_NPC'),
(25618,0,9,0,38,0,100,512,0,4,0,0,0,'',80,2561800,2,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On data 0 4 set - Run script'),
(25618,0,8,0,61,0,100,512,0,0,0,0,0,'',100,1,0,0,0,0,0,19,25730,50,0,0,0,0,0,'Varidus the Flenser - On data 0 3 set - Send targetlist'),
(25618,0,7,8,61,0,100,0,0,0,0,0,0,'',12,25730,1,300000,0,0,0,8,0,0,0,3137.51,6532.55,80.4014,2.28042,'Varidus the Flenser - On data 0 3 set - Summon En\'kilah Necrolord'),
(25618,0,6,7,38,0,100,0,0,3,0,0,0,'',1,1,0,0,0,0,0,12,1,0,0,0,0,0,0,'Varidus the Flenser - On data 0 3 set - Say line'),
(25618,0,5,0,52,0,100,512,0,25618,0,0,0,'',66,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Varidus the Flenser - On text 0 over - Turn to'),
(25618,0,4,0,38,0,100,0,0,2,0,0,0,'',1,0,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On data 0 2 set - Say line'),
(25618,0,3,0,61,0,100,512,0,0,0,0,0,'',89,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On movement inform - Stop Random movement'),
(25618,0,2,3,61,0,100,512,0,0,0,0,0,'',1,11,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On movement inform - Say line'),
(25618,0,1,2,34,0,100,512,0,1,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.03171,'Varidus the Flenser - On movement inform - Set orientation'),
(25618,0,0,0,38,0,100,0,0,1,0,0,0,'',69,1,0,0,0,0,0,8,0,0,0,3119.97,6539.04,80.1591,0,'Varidus the Flenser - On data 0 1 set - Move to position');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25623 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25623,0,0,0,0,0,100,0,3000,5000,4000,6000,0,'',11,54185,0,0,0,0,0,2,0,0,0,0,0,0,0,'Harvest Collector - IC - Cast Claw Slash'),
(25623,0,1,0,8,0,100,512,47166,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Harvest Collector - On spell hit - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25629 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25629,0,0,1,54,0,100,512,0,0,0,0,0,'',53,1,25629,0,0,0,2,1,0,0,0,0,0,0,0,'Lord Kryxix - On Just Summoned - Start Waypoint'),
(25629,0,1,0,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lord Kryxix - On Just Summoned - Say Line 0'),
(25629,0,2,0,40,0,100,0,4,25629,0,0,0,'',49,0,0,0,0,0,0,21,80,0,0,0,0,0,0,'Lord Kryxix - On Waypoint 4 Reached - Start Attacking');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25652 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25652,0,0,0,38,0,100,512,1,1,0,0,0,'',53,0,25652,0,0,0,0,1,0,0,0,0,0,0,0,'Nerub\'ar Scarab - On Data Set 1 1 - Start Waypoint'),
(25652,0,1,0,40,0,100,512,6,25652,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nerub\'ar Scarab - On Waypoint 6 Reached - Despawn In 1000 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25675 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25675,0,0,0,6,0,100,512,0,0,0,0,0,'',11,46221,2,0,0,0,0,7,0,0,0,0,0,0,0,'Tundra Wolf - On Just Died - Cast \'Animal Blood\''),
(25675,0,1,0,0,0,100,0,3000,9000,9000,18000,0,'',11,7367,0,0,0,0,0,2,0,0,0,0,0,0,0,'Tundra Wolf - In Combat - Cast \'Infected Bite\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25724 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25724,0,0,0,11,0,100,512,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ascended Mage Hunter - On Respawn - Set Reactstate Passive'),
(25724,0,1,0,1,0,100,1,1000,1000,1000,1000,0,'',11,45940,0,0,0,0,0,9,25594,0,10,0,0,0,0,'Ascended Mage Hunter - Out of Combat - Cast \'Evanor\'s Prison Chains\' (No Repeat)'),
(25724,0,2,3,23,0,100,1,42726,1,0,0,0,'',89,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ascended Mage Hunter - On Has Aura \'Cosmetic - Immolation (Whole Body)\' - Start Random Movement (No Repeat)'),
(25724,0,3,0,61,0,100,513,42726,1,0,0,0,'',80,2572400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ascended Mage Hunter - On Has Aura \'Cosmetic - Immolation (Whole Body)\' - Run Script (No Repeat)'),
(25724,0,4,0,6,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,10,103640,24771,0,0,0,0,0,'Ascended Mage Hunter - On Just Died - Set Data 1 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25729 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25729,0,0,1,19,0,100,512,11705,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Shadowstalker Getry - On quest accept - Store targetlist'),
(25729,0,1,2,61,0,100,512,0,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On quest accept - Remove npcflag questgiver'),
(25729,0,2,3,61,0,100,512,0,0,0,0,0,'',1,0,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On quest accept - Say line'),
(25729,0,3,4,61,0,100,512,0,0,0,0,0,'',11,45924,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On quest accept - Spellcast On Getry\'s Quest'),
(25729,0,4,5,61,0,100,512,0,0,0,0,0,'',11,45924,0,0,0,0,0,7,0,0,0,0,0,0,0,'Shadowstalker Getry - On quest accept - Spellcast On Getry\'s Quest'),
(25729,0,5,0,61,0,100,512,0,0,0,0,0,'',45,0,1,0,0,0,0,19,25618,50,0,0,0,0,0,'Shadowstalker Getry - On quest accept - Set data 0 1 Varidus the Flenser'),
(25729,0,6,7,52,0,100,0,0,25729,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On text 0 over - Say line'),
(25729,0,7,0,61,0,100,512,0,0,0,0,0,'',53,0,25729,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On text 0 over - Start WP'),
(25729,0,8,0,11,0,100,512,0,0,0,0,0,'',81,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On spawn - Set npcflag questgiver'),
(25729,0,9,0,40,0,100,0,8,25729,0,0,0,'',11,34189,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On WP8 reached - Spellcast Stealth'),
(25729,0,10,11,40,0,100,512,9,25729,0,0,0,'',45,0,2,0,0,0,0,19,25618,30,0,0,0,0,0,'Shadowstalker Getry - On WP 9 reached - Set data 0 2 Varidus the Flenser'),
(25729,0,11,0,61,0,100,512,0,0,0,0,0,'',100,1,0,0,0,0,0,19,25618,30,0,0,0,0,0,'Shadowstalker Getry - On WP10 reached - Send targetlist to Varidus the Flenser'),
(25729,0,12,13,40,0,100,512,10,25729,0,0,0,'',66,0,0,0,0,0,0,19,25618,20,0,0,0,0,0,'Shadowstalker Getry - On WP10 reached - Turn to'),
(25729,0,13,14,61,0,100,512,0,0,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On WP10 reached - Set home position'),
(25729,0,14,15,61,0,100,512,0,0,0,0,0,'',28,34189,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On WP10 reached - Remove aura Stealth'),
(25729,0,15,16,61,0,100,512,0,0,0,0,0,'',11,45922,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On WP10 reached - Spellcast Shadow Prison'),
(25729,0,16,17,61,0,100,512,0,0,0,0,0,'',86,45922,0,12,1,0,0,12,1,0,0,0,0,0,0,'Shadowstalker Getry - On WP10 reached - Crosscast Shadow Prison'),
(25729,0,17,0,61,0,100,512,0,0,0,0,0,'',45,0,3,0,0,0,0,19,25618,20,0,0,0,0,0,'Shadowstalker Getry - On WP10 reached - Set Data 0 3 Varidus the Flenser'),
(25729,0,18,19,38,0,100,512,1,1,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On data 1 1 set - Remove unit_flags IMMUNE_TO_PC, IMMUNE_TO_NPC'),
(25729,0,19,0,61,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,19,25618,20,0,0,0,0,0,'Shadowstalker Getry - On data 1 1 set - Start attack'),
(25729,0,20,21,38,0,100,512,1,3,0,0,0,'',15,11705,0,0,0,0,0,12,1,0,0,0,0,0,0,'Shadowstalker Getry - On data 1 3 set - Quest credit'),
(25729,0,21,0,61,0,100,512,0,0,0,0,0,'',1,2,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On data 1 3 set - Say line'),
(25729,0,22,0,52,0,100,0,2,25729,0,0,0,'',1,3,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On text 2 over - Say line'),
(25729,0,23,0,52,0,100,512,3,25729,0,0,0,'',45,1,2,0,0,0,0,19,25751,20,0,0,0,0,0,'Shadowstalker Getry - On text 3 over - Set data 1 2 High Overlord Saurfang'),
(25729,0,24,0,38,0,100,512,1,4,0,0,0,'',53,0,2572900,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On data 1 4 set - Start WP movement'),
(25729,0,26,27,40,0,100,512,10,2572900,0,0,0,'',81,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On WP10 reached (Return) - Set npcflag questgiver'),
(25729,0,27,28,61,0,100,512,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On WP10 reached (Return) - Set unit_flags IMMUNE_TO_PC, IMMUNE_TO_NPC'),
(25729,0,28,0,61,0,100,512,0,0,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On WP10 reached (Return) - Set homeposition'),
(25729,0,29,30,8,0,100,512,45950,0,0,0,0,'',28,45922,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowstalker Getry - On spellhit Saurfangs Rage - Remove aura Shadow Prison'),
(25729,0,30,0,61,0,100,512,0,0,0,0,0,'',28,45922,0,0,0,0,0,12,1,0,0,0,0,0,0,'Shadowstalker Getry - On spellhit Saurfangs Rage - Remove aura Shadow Prison'),
(25729,0,31,32,6,0,100,512,0,0,0,0,0,'',6,11705,0,0,0,0,0,12,1,0,0,0,0,0,0,'Shadowstalker Getry - On Death - Fail Quest'),
(25729,0,32,33,61,0,100,512,0,0,0,0,0,'',45,2,2,0,0,0,0,19,25618,0,0,0,0,0,0,'Shadowstalker Getry - On Death - Set Data 2 2 Varidus'),
(25729,0,33,34,61,0,100,512,0,0,0,0,0,'',45,2,2,0,0,0,0,19,25730,0,0,0,0,0,0,'Shadowstalker Getry - On Death - Set Data 2 2 Varidus'),
(25729,0,34,0,61,0,100,512,0,0,0,0,0,'',45,2,2,0,0,0,0,19,25751,0,0,0,0,0,0,'Shadowstalker Getry - On Death - Set Data 2 2 Varidus');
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
DELETE FROM `smart_scripts` WHERE `entryorguid`=25781 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25781,0,1,0,61,0,100,0,0,0,0,0,0,'',11,46011,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oil Pool - On Waypoint 5 Reached - Cast \'Oil Coat (small)\''),
(25781,0,0,1,25,0,100,0,0,0,0,0,0,'',11,35357,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oil Pool - On Reset - Cast \'Spawn Feign Death\''),
(25781,0,2,3,8,0,100,0,45990,0,0,0,0,'',11,45991,0,0,0,0,0,7,0,0,0,0,0,0,0,'Oil Pool - On Spellhit \'Collect Oil\' - Cast \'Summon Oil Collector\''),
(25781,0,3,4,61,0,100,512,0,0,0,0,0,'',33,25781,0,0,0,0,0,7,0,0,0,0,0,0,0,'Oil Pool - On Spellhit \'Collect Oil\' - Quest Credit \'Fueling the Project\''),
(25781,0,4,0,61,0,100,512,0,0,0,0,0,'',41,10000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oil Pool - On Spellhit \'Collect Oil\' - Despawn In 10000 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25789 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25789,0,0,0,8,0,100,512,46012,0,0,0,0,'',36,25790,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gammothra the Tormentor - On Spellhit \'Bloodspore Poison\' - Update Template To \'Weakened Gammothra\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25791 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25791,0,0,0,11,0,100,512,0,0,0,0,0,'',11,45948,2,0,0,0,0,1,0,0,0,0,0,0,0,'Oil-stained Wolf - On Respawn - Cast \'Oil Coat\''),
(25791,0,1,0,8,0,100,513,53326,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oil-stained Wolf - On Spellhit \'Throw Wolf Bait\' - Increment Phase By 1'),
(25791,0,2,3,1,1,100,513,1000,1000,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oil-stained Wolf - Out of Combat - Set Faction 7 (Phase 1) (No Repeat)'),
(25791,0,3,4,61,1,100,513,0,0,0,0,0,'',11,46075,2,0,0,0,0,1,0,0,0,0,0,0,0,'Oil-stained Wolf - Out of Combat - Cast \'Summon Wolf Droppings\' (Phase 1) (No Repeat)'),
(25791,0,4,5,61,1,100,513,0,0,0,0,0,'',89,10,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oil-stained Wolf - Out of Combat - Start Random Movement (Phase 1) (No Repeat)'),
(25791,0,5,0,61,1,100,513,0,0,0,0,0,'',41,15000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oil-stained Wolf - Out of Combat - Despawn In 15000 ms (Phase 1) (No Repeat)'),
(25791,0,6,7,0,1,100,513,1000,1000,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oil-stained Wolf - In Combat - Set Faction 7 (Phase 1) (No Repeat)'),
(25791,0,7,8,61,1,100,513,0,0,0,0,0,'',11,46075,2,0,0,0,0,1,0,0,0,0,0,0,0,'Oil-stained Wolf - In Combat - Cast \'Summon Wolf Droppings\' (Phase 1) (No Repeat)'),
(25791,0,8,9,61,1,100,513,0,0,0,0,0,'',89,10,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oil-stained Wolf - In Combat - Start Random Movement (Phase 1) (No Repeat)'),
(25791,0,9,10,61,1,100,513,0,0,0,0,0,'',41,15000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oil-stained Wolf - In Combat - Despawn In 15000 ms (Phase 1) (No Repeat)'),
(25791,0,10,0,61,1,100,513,0,0,0,0,0,'',24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Oil-stained Wolf - In Combat - Evade (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25802 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25802,0,1,0,38,0,100,512,1,1,0,0,0,'',80,2580200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Kaw - On Data Set 1 1 - Run Script'),
(25802,0,0,0,1,0,100,513,0,0,0,0,0,'',18,33024,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kaw - OOC - Make self unattackable'),
(25802,0,2,0,6,0,100,512,0,0,0,0,0,'',11,46310,2,0,0,0,0,1,0,0,0,0,0,0,0,'Kaw - On Death - Cast Drop War Halberd');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25803 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25803,0,2,0,9,0,100,0,8,25,10000,10000,0,'',11,27577,0,0,0,0,0,2,0,0,0,0,0,0,0,'Karen I Don\'t Caribou the Culler - Within 8-25 Range - Cast \'Intercept\''),
(25803,0,1,0,0,0,100,0,4000,4000,15000,21000,0,'',11,48280,0,0,0,0,0,1,0,0,0,0,0,0,0,'Karen I Don\'t Caribou the Culler - In Combat - Cast \'Whirlwind\''),
(25803,0,0,0,0,0,100,0,8000,10000,10000,15000,0,'',11,42724,0,0,0,0,0,2,0,0,0,0,0,0,0,'Karen I Don\'t Caribou the Culler - In Combat - Cast \'Cleave\''),
(25803,0,3,0,25,0,100,0,0,0,0,0,0,'',53,0,25803,1,0,0,2,1,0,0,0,0,0,0,0,'Karen I Don\'t Caribou the Culler - On Reset - Start Waypoint'),
(25803,0,4,5,40,0,100,0,15,25803,0,0,0,'',54,26000,0,0,0,0,0,0,0,0,0,0,0,0,0,'Karen I Don\'t Caribou the Culler - On Waypoint 15 Reached - Pause Waypoint'),
(25803,0,5,6,61,0,100,0,15,25803,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.698295,'Karen I Don\'t Caribou the Culler - On Waypoint 15 Reached - Set Orientation 0.698295'),
(25803,0,6,0,61,0,100,0,15,25803,0,0,0,'',11,46147,0,0,0,0,0,1,0,0,0,0,0,0,0,'Karen I Don\'t Caribou the Culler - On Waypoint 15 Reached - Cast \'Karen Eats\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25804 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25804,0,0,0,8,0,100,1,46368,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Harold Lane - On Spellhit \'Blow Cenarion Horn\' - Say Line 0 (Phase 1) (No Repeat)'),
(25804,0,1,0,0,0,100,0,1100,10100,16400,28300,0,'',11,53432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Harold Lane - In Combat - Cast \'Bear Trap\' (Phase 1) (No Repeat)'),
(25804,0,2,0,9,0,100,0,8,40,9200,12400,0,'',11,53425,0,0,0,0,0,2,0,0,0,0,0,0,0,'Harold Lane - Within 8-40 Range - Cast \'Throw Bear Pelt\' (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25986 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25986,0,0,1,38,0,100,1,1,1,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ore Cart - On Data Set 1 1 - Set Active On (No Repeat)'),
(25986,0,1,3,61,0,100,0,1,1,0,0,0,'',53,0,25986,0,0,0,0,1,0,0,0,0,0,0,0,'Ore Cart - On Data Set 1 1 - Start Waypoint (No Repeat)'),
(25986,0,2,4,40,0,100,0,15,25986,0,0,0,'',41,2000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ore Cart - On Waypoint 15 Reached - Despawn In 2 Seconds'),
(25986,0,3,0,61,0,100,0,1,1,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ore Cart - On Data Set 1 1 - Say Line 0 (No Repeat)'),
(25986,0,4,0,61,0,100,0,15,25986,0,0,0,'',48,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ore Cart - On Waypoint 15 Reached - Set Active Off');
DELETE FROM `smart_scripts` WHERE `entryorguid`=26161 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26161,0,0,0,8,0,100,1,46574,0,0,0,0,'',80,2616100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farshire Grain Credit - On Spellhit \'Burn Grain\' - Action list');
DELETE FROM `smart_scripts` WHERE `entryorguid`=26174 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26174,0,0,0,6,0,100,512,0,0,0,0,0,'',11,46221,2,0,0,0,0,7,0,0,0,0,0,0,0,'Carrion Condor - On Just Died - Cast \'Animal Blood\''),
(26174,0,1,0,0,0,100,0,3000,9000,9000,18000,0,'',11,5708,0,0,0,0,0,2,0,0,0,0,0,0,0,'Carrion Condor - In Combat - Cast \'Swoop\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=26206 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26206,0,0,1,62,0,100,0,9262,0,0,0,0,'',11,46772,0,0,0,0,0,7,0,0,0,0,0,0,0,'Keristrasza - On Gossip Option 0 Selected - Cast \'Teleport\''),
(26206,0,1,0,61,0,100,512,9262,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Keristrasza - On Gossip Option 0 Selected - Close Gossip'),
(26206,0,2,3,62,0,100,0,9262,1,0,0,0,'',11,46824,0,0,0,0,0,7,0,0,0,0,0,0,0,'Keristrasza - On Gossip Option 1 Selected - Cast \'Teleport\''),
(26206,0,3,0,61,0,100,512,9262,1,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Keristrasza - On Gossip Option 1 Selected - Close Gossip'),
(26206,0,4,0,38,0,100,0,1,1,0,0,0,'',80,2620600,0,0,0,0,0,1,0,0,0,0,0,0,0,'Keristrasza - On Data 1 1 Set - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=26452 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26452,0,0,1,8,0,100,512,47170,0,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Leviroth - On Spellhit (Impale Leviroth) - Remove Unit flags (Immune to PC)'),
(26452,0,1,2,61,0,100,512,0,0,0,0,0,'',11,46767,2,0,0,0,0,1,0,0,0,0,0,0,0,'Leviroth - On Spellhit (Impale Leviroth) - Cast Cosmetic - Underwater Blood'),
(26452,0,2,0,61,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Leviroth - On Spellhit (Impale Leviroth) - Start Attack');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2519700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2519700,9,0,0,0,0,100,0,0,0,0,0,0,'',11,45324,0,0,0,0,0,7,0,0,0,0,0,0,0,'King Mrgl-Mrgl - On Script - Cast \'Imbue With Understanding\''),
(2519700,9,1,0,0,0,100,0,3000,3000,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'King Mrgl-Mrgl - On Script - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2532100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2532100,9,0,0,0,0,100,0,0,0,0,0,0,'',22,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kaskala Craftsman - On Script - Set Event Phase 0'),
(2532100,9,1,0,0,0,100,0,1000,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kaskala Craftsman - On Script - Say Line 0'),
(2532100,9,2,0,0,0,100,0,1000,1000,0,0,0,'',33,25321,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kaskala Craftsman - On Script - Quest Credit \'The Lost Spirits\''),
(2532100,9,3,0,0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kaskala Craftsman - On Script - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2532200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2532200,9,0,0,0,0,100,0,0,0,0,0,0,'',22,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kaskala Shaman - On Script - Set Event Phase 0'),
(2532200,9,1,0,0,0,100,0,1000,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kaskala Shaman - On Script - Say Line 0'),
(2532200,9,2,0,0,0,100,0,1000,1000,0,0,0,'',33,25322,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kaskala Shaman - On Script - Quest Credit \'The Lost Spirits\''),
(2532200,9,3,0,0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kaskala Shaman - On Script - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2533500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2533500,9,0,0,0,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - Script - Set NPC Flags'),
(2533500,9,1,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,25336,0,0,0,0,0,0,'Longrunner Proudhoof - Script - Set Data to Grunt Ragefist'),
(2533500,9,2,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,9,25338,0,200,0,0,0,0,'Longrunner Proudhoof - Script - Set Data to Warsong Caravan Guard'),
(2533500,9,3,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Longrunner Proudhoof - Script - Say Line 0'),
(2533500,9,4,0,0,0,100,0,0,0,0,0,0,'',2,232,0,0,0,0,0,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - Script - Set Faction'),
(2533500,9,5,0,0,0,100,0,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - Script - Set Hostile'),
(2533500,9,6,0,0,0,100,0,0,0,0,0,0,'',102,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Longrunner Proudhoof - Script - Switch HP Regen off'),
(2533500,9,7,0,0,0,100,0,11000,11000,0,0,0,'',1,1,0,0,0,0,0,12,1,0,0,0,0,0,0,'Longrunner Proudhoof - Script - Say Line 0'),
(2533500,9,8,0,0,0,100,0,1000,1000,0,0,0,'',45,2,2,0,0,0,0,19,25336,0,0,0,0,0,0,'Longrunner Proudhoof - Script - Set Data to Grunt Ragefist'),
(2533500,9,9,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,9,25338,0,200,0,0,0,0,'Longrunner Proudhoof - Script - Set Data to Warsong Caravan Guard'),
(2533500,9,10,0,0,0,100,0,0,0,0,0,0,'',53,1,25335,0,0,0,2,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - Script - Start WP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2533501 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2533501,9,0,0,0,0,100,0,0,0,0,0,0,'',1,5,0,0,0,0,0,12,1,0,0,0,0,0,0,'Longrunner Proudhoof - Script 2 - Say Line 5'),
(2533501,9,1,0,0,0,100,0,0,0,0,0,0,'',15,11592,0,0,0,0,0,12,1,0,0,0,0,0,0,'Longrunner Proudhoof - Script 2 - Complete Quest (We Strike)'),
(2533501,9,2,0,0,0,100,0,6000,6000,0,0,0,'',45,3,3,0,0,0,0,19,25336,0,0,0,0,0,0,'Longrunner Proudhoof - Script 2 - Set Data to Grunt Ragefist'),
(2533501,9,3,0,0,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,9,25338,0,200,0,0,0,0,'Longrunner Proudhoof - Script 2 - Set Data to Warsong Caravan Guard'),
(2533501,9,4,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Longrunner Proudhoof - Script 2 - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2545600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2545600,9,0,0,0,0,100,0,1000,1000,0,0,0,'',11,45595,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vision of Kaganishu - Script - Cast Fireball'),
(2545600,9,1,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vision of Kaganishu - Script - Say');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2546700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2546700,9,0,0,0,0,100,0,0,0,0,0,0,'',22,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodspore Harvester/Firestarter - On Script - Set Event Phase 3'),
(2546700,9,1,0,0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodspore Harvester/Firestarter - On Script - Say Line 1'),
(2546700,9,2,0,0,0,100,0,1000,1000,0,0,0,'',49,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Bloodspore Harvester/Firestarter - On Script - Start attack');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2561800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2561800,9,0,0,0,0,100,0,0,0,0,0,0,'',45,5,5,0,0,0,0,19,25730,10,0,0,0,0,0,'Varidus the Flenser script - Set data 0 5 En\'kilah Necrolord'),
(2561800,9,1,0,0,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser script - Say line'),
(2561800,9,2,0,0,0,100,0,5000,5000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser script - Say line'),
(2561800,9,3,0,0,0,100,0,3000,3000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser script - Say line'),
(2561800,9,4,0,0,0,100,0,4000,4000,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser script - Say line'),
(2561800,9,5,0,0,0,100,0,6000,6000,0,0,0,'',66,0,0,0,0,0,0,19,25730,10,0,0,0,0,0,'Varidus the Flenser script - Turn to'),
(2561800,9,6,0,0,0,100,0,1000,1000,0,0,0,'',1,6,0,0,0,0,0,12,1,0,0,0,0,0,0,'Varidus the Flenser script - Say line'),
(2561800,9,7,0,0,0,100,0,6000,6000,0,0,0,'',45,5,1,0,0,0,0,19,25730,10,0,0,0,0,0,'Varidus the Flenser script - Set data 0 1 En\'kilah Necrolord'),
(2561800,9,8,0,0,0,100,0,1000,1000,0,0,0,'',45,5,2,0,0,0,0,19,25751,10,0,0,0,0,0,'Varidus the Flenser script - Set data 0 2 High Overlord Saurfang'),
(2561800,9,9,0,0,0,100,0,1500,1500,0,0,0,'',1,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser script - Say line'),
(2561800,9,10,0,0,0,100,0,2000,2000,0,0,0,'',45,5,3,0,0,0,0,19,25751,10,0,0,0,0,0,'Varidus the Flenser script - Set data 0 3 High Overlord Saurfang'),
(2561800,9,11,0,0,0,100,0,5000,5000,0,0,0,'',45,5,4,0,0,0,0,19,25751,10,0,0,0,0,0,'Varidus the Flenser script - Set data 0 4 High Overlord Saurfang'),
(2561800,9,12,0,0,0,100,0,13000,13000,0,0,0,'',1,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser script - Say line'),
(2561800,9,13,0,0,0,100,0,10000,10000,0,0,0,'',1,9,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser script - Say line'),
(2561800,9,14,0,0,0,100,0,2000,2000,0,0,0,'',1,10,2000,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser - On text 9 over - Say line'),
(2561800,9,15,0,0,0,100,0,0,0,0,0,0,'',11,45949,0,0,0,0,0,1,0,0,0,0,0,0,0,'Varidus the Flenser script - Spellcast Release Aberration'),
(2561800,9,16,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,25729,20,0,0,0,0,0,'Varidus the Flenser script - Set data 1 1 Shadowstalker Getry'),
(2561800,9,17,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,25751,20,0,0,0,0,0,'Varidus the Flenser script - Set data 1 1 Saurfang');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2572400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2572400,9,0,0,0,0,100,0,3000,3000,0,0,0,'',37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Kill Self');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2580200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2580200,9,0,0,0,0,100,1,0,0,0,0,0,'',1,0,2000,0,0,0,0,1,0,0,0,0,0,0,0,'Kaw - Timed - Yell'),
(2580200,9,1,0,0,0,100,1,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Kaw - Timed - Enable Running'),
(2580200,9,2,0,0,0,100,1,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,3974.17,5476.31,35.602,5.564,'Kaw - Timed - Move to Moria'),
(2580200,9,3,0,0,0,100,1,2500,2500,0,0,0,'',11,46260,2,0,0,0,0,19,25881,100,0,0,0,0,0,'Kaw - Timed - Mount to Moria');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2616100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2616100,9,0,0,0,0,100,0,0,0,0,0,0,'',33,26161,0,0,0,0,0,7,0,0,0,0,0,0,0,'Farshire Grain Credit - Action list - Quest Credit \'Take No Chances\''),
(2616100,9,1,0,0,0,100,0,5000,5000,0,0,0,'',99,3,0,0,0,0,0,20,188112,10,0,0,0,0,0,'Farshire Grain Credit - Action list - Set loot state to Despawn gob'),
(2616100,9,2,0,0,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Farshire Grain Credit - Action list - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2620600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2620600,9,0,0,0,0,100,0,0,0,0,0,0,'',83,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Keristrasza - On Script - Remove Gossip+QuestGiver Flag'),
(2620600,9,1,0,0,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Keristrasza - On Script - Set Run Off'),
(2620600,9,2,0,0,0,100,0,0,0,0,0,0,'',11,51347,0,0,0,0,0,1,0,0,0,0,0,0,0,'Keristrasza - On Script - Cast Spell \'Teleport Visual Only\''),
(2620600,9,3,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,3572.74,6651.22,195.181,0,'Keristrasza - On Script - Move To Pos'),
(2620600,9,4,0,0,0,100,0,4000,4000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Keristrasza - On Script - Say Line 0'),
(2620600,9,5,0,0,0,100,0,5000,5000,0,0,0,'',1,2,0,0,0,0,0,19,26117,0,0,0,0,0,0,'Keristrasza - On Script - Say Line 2 (Raelorasz)'),
(2620600,9,6,0,0,0,100,0,8000,8000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Keristrasza - On Script - Say Line 1'),
(2620600,9,7,0,0,0,100,0,8000,8000,0,0,0,'',1,3,0,0,0,0,0,19,26117,0,0,0,0,0,0,'Keristrasza - On Script - Say Line 3 (Raelorasz)'),
(2620600,9,8,0,0,0,100,0,7000,7000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Keristrasza - On Script - Say Line 2'),
(2620600,9,9,0,0,0,100,0,7000,7000,0,0,0,'',1,4,0,0,0,0,0,19,26117,0,0,0,0,0,0,'Keristrasza - On Script - Say Line 4 (Raelorasz)'),
(2620600,9,10,0,0,0,100,0,6000,6000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Keristrasza - On Script - Say Line 3'),
(2620600,9,11,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,3582.69,6632.19,195.175,0,'Keristrasza - On Script - Move To Pos'),
(2620600,9,12,0,0,0,100,0,0,0,0,0,0,'',41,9000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Keristrasza - On Script - Despawn In 9 Seconds');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25335 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25338 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25359 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25729 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25618 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25730 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25418 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25456 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25457 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25629 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25652 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=26452 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25781 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25791 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25321 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25322 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25467 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25470 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=24469 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25789 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25430 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25432 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25802 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25803 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25804 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=26161 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25623 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25724 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25986 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25769 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25675 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=26174 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25197 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=26206 AND `ScriptName`='';
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=25729 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,37,25729,0,0,36,1,0,0,0,0,0,0,'','Only execute SAI if Shadowstalker Getry alive');
DELETE FROM `creature_text` WHERE `CreatureID`=25467 AND `GroupID`=1;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(25467,1,0,'Protect the lifegiver!',14,0,100,0,0,0,24695,0,'Bloodspore Harvester');

-- We Strike!: TDB's ambush group once (ours had every row twice).
DELETE FROM `creature_summon_groups` WHERE `summonerId`=25335 AND `summonerType`=0 AND `groupId`=1;
INSERT INTO `creature_summon_groups` (`summonerId`,`summonerType`,`groupId`,`entry`,`position_x`,`position_y`,`position_z`,`orientation`,`summonType`,`summonTime`) VALUES
(25335,0,1,25351,3981.68,5766.3,71.6903,1.50855,3,100000),
(25335,0,1,25351,3972.01,5783.71,74.185,5.85625,3,100000),
(25335,0,1,25351,3996.72,5773.32,70.84,2.77288,3,100000),
(25335,0,1,25350,3988.27,5792,74.1844,4.44349,3,100000),
(25335,0,1,25351,3969.23,5768.75,72.6969,0.549799,3,100000);

-- Vision of Air: TDB's event (= AC).
DELETE FROM `event_scripts` WHERE `id`=16716;
INSERT INTO `event_scripts` (`id`,`delay`,`command`,`datalong`,`datalong2`,`dataint`,`x`,`y`,`z`,`o`) VALUES
(16716,5,10,25424,16000,0,4529,5679.64,82.3656,3.76991),
(16716,6,10,25457,15000,0,4528.02,5680.72,82.2964,5.49779),
(16716,6,10,25457,15000,0,4530.32,5680.65,82.4566,3.76991),
(16716,6,10,25457,15000,0,4529.92,5678.6,82.3879,2.28638),
(16716,7,10,25456,14000,0,4525.96,5677.24,82.1464,0.629041),
(16716,12,10,25458,9000,0,4528.88,5679.53,82.2391,0.629041);

-- Templates the imported events rely on (TDB values).
UPDATE `creature_template` SET `faction`=1979, `unit_flags`=33024 WHERE `entry`=25751; -- High Overlord Saurfang (was friendly 35)
UPDATE `creature_template` SET `faction`=14, `unit_flags`=33024 WHERE `entry`=25730; -- En'kilah Necrolord
UPDATE `creature_template` SET `faction`=1914, `unit_flags`=33024, `flags_extra`=0 WHERE `entry`=26452; -- Leviroth: immune until impaled
UPDATE `creature_template` SET `unit_flags`=832 WHERE `entry`=26206; -- Keristrasza

-- Keristrasza at the Transitus Shield (TDB guid 27588; respawn 1 s as in TDB, she leaves after Mustering the Reds).
DELETE FROM `creature` WHERE `guid`=735409032;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(735409032,26206,571,3537,0,'0',0,0,0,-1,0,0,3579.63,6653.48,195.515,3.4422,1,0,0,1,0,0,0,0,0,0,0,'',0);
-- Keristrasza's "return me to the Transitus Shield" option needs Saragosa's corpse item (TDB).
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=9262 AND `SourceEntry`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,9262,1,0,0,2,0,35709,1,0,0,0,0,'','Only show gossip if player has item 35709');
-- Raelorasz: TDB rows 3/4 (after Mustering the Reds, send Keristrasza off).
DELETE FROM `smart_scripts` WHERE `entryorguid`=26117 AND `source_type`=0 AND `id` IN (3,4);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26117,0,3,4,20,0,100,0,11967,0,0,0,0,'',44,1,0,0,0,0,0,10,735409032,26206,0,0,0,0,0,'Raelorasz - On Quest \'Mustering the Reds\' Rewarded - Set Phase 1 (Keristrasza)'),
(26117,0,4,0,61,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,10,735409032,26206,0,0,0,0,0,'Raelorasz - On Quest \'Mustering the Reds\' Rewarded - Set Data 1 1 (Keristrasza)');

-- Kara Thricestar: fly out to Bixie once Check in With Bixie 11692 is done (TDB row 3 + condition).
DELETE FROM `smart_scripts` WHERE `entryorguid`=26602 AND `source_type`=0 AND `id`=3;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26602,0,3,0,62,0,100,0,9683,1,0,0,0,'',11,51446,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kara Thricestar - On Gossip Option 1 Selected - Cast Fizzcrank Airstrip to Dens of Dying Taxi');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=9683 AND `SourceEntry`=1;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,9683,1,0,0,28,0,11692,0,0,0,0,0,'','Gossip Option - Show Option if Player has completed quest 11692');

-- Librarian Garren: water breathing on request (AzerothCore).
DELETE FROM `smart_scripts` WHERE `entryorguid`=25291 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25291,0,0,1,62,0,100,0,9761,0,0,0,0,'',11,52909,0,0,0,0,0,7,0,0,0,0,0,0,0,'Librarian Garren - On Gossip Option 0 Selected - Cast Water Breathing'),
(25291,0,1,0,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Librarian Garren - On Gossip Option 0 Selected - Close Gossip');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=25291 AND `ScriptName`='';

-- Fizzcrank Paratrooper: clear the player for the teleporter (AzerothCore).
DELETE FROM `smart_scripts` WHERE `entryorguid`=26619 AND `source_type`=0 AND `id` IN (0,1);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26619,0,0,1,62,0,100,0,9415,0,0,0,0,'',11,47219,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fizzcrank Paratrooper - On Gossip Option 0 Selected - Cast Cleared for Teleport'),
(26619,0,1,0,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fizzcrank Paratrooper - On Gossip Option 0 Selected - Close Gossip');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=26619 AND `ScriptName`='';
