-- Blade's Edge Mountains quest pass (Herald, 2026-12-15). Every Blade's Edge quest (QuestSortID 3522)
-- plus the quests started by Blade's Edge NPCs, checked against TDB 8.3.7 with Four's zone checklist:
-- drop rates, quest chains, starters, scripts, gossip, summoned bosses and sniff leftovers.

-- ---------------------------------------------------------------------------------------------
-- 1) Drop rates. Quest items from common mobs go to 50% when lower (rows already above 50% stay);
--    items whose only source is one named mob go to 100%. Apexis Shards are left as they are.
-- ---------------------------------------------------------------------------------------------
-- Little Embers 10487: Dust of the Fey Drake 37%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30174 AND `Entry`=20713 AND `Reference`=0 AND `Chance`<50;
-- Into the Draenethyst Mine 10510: Draenethyst Mine Crystal 12% on Bloodmaul Drudger.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30315 AND `Entry`=21238 AND `Reference`=0 AND `Chance`<50;
-- Bladespire clan banners 10518: Bladespire Clan Banner 24% on Bladespire Champion.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30416 AND `Entry`=21296 AND `Reference`=0 AND `Chance`<50;
-- Gauging the Resonant Frequency 10565: Vekh'nir Crystal 2-26% on the Vekh'nir arakkoa.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30561 AND `Entry` IN (20161,19982,19983,19984) AND `Reference`=0 AND `Chance`<50;
-- Infused Vekh'nir Crystal 10566: 9-33% on the same arakkoa.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30655 AND `Entry` IN (20161,19982,19983,19984) AND `Reference`=0 AND `Chance`<50;
-- Ruuan'ok Claw 10567: 37% on Ruuan'ok Matriarch.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30704 AND `Entry`=20211 AND `Reference`=0 AND `Chance`<50;
-- What Came First, the Drake or the Egg? 10609: the three drake essences 23% on Nether Whelp.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30743 AND `Entry`=20021 AND `Reference`=0 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30782 AND `Entry`=20021 AND `Reference`=0 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30783 AND `Entry`=20021 AND `Reference`=0 AND `Chance`<50;
-- Extra Sharp Daggermaw Tooth 10632: 20% on Daggermaw Lashtail.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30798 AND `Entry`=20751 AND `Reference`=0 AND `Chance`<50;
-- Ether-Energized Flesh 10671: 25% on Fiendling Flesh Beast.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30840 AND `Entry`=20668 AND `Reference`=0 AND `Chance`<50;
-- Scalewing Lightning Gland 10657: 18% on Scalewing Serpent.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30849 AND `Entry`=20749 AND `Reference`=0 AND `Chance`<50;
-- Wyrmcult Net 10717: 46% on Wyrmcult Poacher.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31119 AND `Entry`=21809 AND `Reference`=0 AND `Chance`<50;
-- Crust Burster Venom Gland 10715/10799: 41-43% on the crust bursters.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31132 AND `Entry` IN (21380,21381) AND `Reference`=0 AND `Chance`<50;
-- Bladespire Totem 10851: 37-40% on Bladespire Crusher and Mystic.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31651 AND `Entry` IN (20765,20766) AND `Reference`=0 AND `Chance`<50;
-- Lesser Nether Drake Spirit 10853: 37% on Lesser Nether Drake.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31656 AND `Entry`=21004 AND `Reference`=0 AND `Chance`<50;
-- Raptor Ribs 10860: 49% on the raptors.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31670 AND `Entry` IN (20751,20634,20728) AND `Reference`=0 AND `Chance`<50;
-- Serpent Flesh 10860: 25-49% on the serpents.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31671 AND `Entry` IN (21123,20749) AND `Reference`=0 AND `Chance`<50;
-- Grisly Totem 10723/10802: 45% on Boulder'mok Shaman, 5% on the Chieftain.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31754 AND `Entry` IN (21047,21048) AND `Reference`=0 AND `Chance`<50;
-- Fel Cannonball 10904: 15-28% on the Deathforge and Death's Watch / Death's Might demons.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31757 AND `Entry` IN (19978,19979,21516,21519) AND `Reference`=0 AND `Chance`<50;
-- Mark of the Nexus-King 10976/10981 and Evidence from Alpha 10974: 24-28% on the freed Ethereum Prisoners.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31941 AND `Entry`=20889 AND `Reference`=0 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=32061 AND `Entry`=20889 AND `Reference`=0 AND `Chance`<50;
-- Single named sources (TDB 100%): Stronglimb Deeproot's Trunk 10489 (95%), Vuuleen's Blade and Shield on Droggam and
-- Mugdorg 10516 (61-62%), The Thunderspike on Gor Grimgut 10526 (99%), Dragon Teeth on Insidion/Rivendark/Furywing 11078 (9-48%).
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=30177 AND `Entry`=21023 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=30413 AND `Entry`=20731 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=30415 AND `Entry`=20726 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=30435 AND `Entry`=21319 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=32732 AND `Entry` IN (23281,23061,23261) AND `Reference`=0;
-- Orb of the Grishna (starts The Truth Unorbed 10825) is a starter drop: TDB 15% on the Grishna arakkoa, ours 3-10%.
UPDATE `creature_loot_template` SET `Chance`=15 WHERE `Item`=31489 AND `Entry` IN (19988,19989,19990,20329) AND `Reference`=0 AND `Chance`<15;

-- ---------------------------------------------------------------------------------------------
-- 2) Quest chains copied from TDB 8.3.7 (every TDB prerequisite; ours-only prerequisites where TDB has none stay).
-- ---------------------------------------------------------------------------------------------
-- Zephyrium test flights: Ruuan Weald 10712 after Razaan's Landing 10711.
UPDATE `quest_template_addon` SET `PrevQuestID`=10711 WHERE `ID`=10712;
-- Ruuan Weald chain: 10784 after 10749, 10786 after 10785.
UPDATE `quest_template_addon` SET `PrevQuestID`=10749 WHERE `ID`=10784;
UPDATE `quest_template_addon` SET `PrevQuestID`=10785 WHERE `ID`=10786;
-- Mog'dorg: Grulloc, Maggoc and Slaag are all needed for Grim(oire) Business 10998 (negative group). The
-- ours-only exclusive group shared by Mog'dorg the Wizened 10983 and Speak with Mog'dorg 11022 hid one of them.
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10983 WHERE `ID`=10983;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=-10995, `NextQuestID`=10998 WHERE `ID` IN (10995,10996,10997);
UPDATE `quest_template_addon` SET `ExclusiveGroup`=0 WHERE `ID`=11022;
-- Ogre Heaven 11009 after Speak with Mog'dorg 11022 (offered by the Bladespire Supplicants Mog'dorg calls, section 4).
UPDATE `quest_template_addon` SET `PrevQuestID`=11022 WHERE `ID`=11009;
-- Ogri'la / Skyguard: TDB prerequisites and exclusive groups.
UPDATE `quest_template_addon` SET `ExclusiveGroup`=11010 WHERE `ID` IN (11010,11102);
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10183 WHERE `ID`=11040;
UPDATE `quest_template_addon` SET `PrevQuestID`=11025 WHERE `ID`=11059;
UPDATE `quest_template_addon` SET `PrevQuestID`=11030 WHERE `ID`=11062;
UPDATE `quest_template_addon` SET `PrevQuestID`=11010 WHERE `ID`=11078;
-- Smuggled Mana Cells 11513/11514 after their breadcrumbs.
UPDATE `quest_template_addon` SET `PrevQuestID`=11517 WHERE `ID`=11513;
UPDATE `quest_template_addon` SET `PrevQuestID`=11534 WHERE `ID`=11514;

-- ---------------------------------------------------------------------------------------------
-- 3) Starters. Dump copies where an NPC also offers its own follow-up or another NPC's quest
--    (TDB: the real giver only; every real giver is spawned).
-- ---------------------------------------------------------------------------------------------
-- Netherstorm's copy of Image of Commander Ameer (20482) also started and ended the Bash'ir quests (the Blade's Edge one is 22919).
DELETE FROM `creature_queststarter` WHERE `id`=20482 AND `quest` IN (10975,10981,10982);
DELETE FROM `creature_questender` WHERE `id`=20482 AND `quest` IN (10975,10981,10982);
-- 21158/21147 (10927/10928, real 22488/22489), 22103 (10798, real 22149), 22215 (10829, real 22007),
-- 22386 (10894, real 22007), 23334 (11062, real 23233), Tree Warden Chawn 22007 (10825 starts from the Orb of the Grishna).
DELETE FROM `creature_queststarter` WHERE (`id`,`quest`) IN ((21158,10927),(21147,10928),(22103,10798),(22215,10829),(22386,10894),(23334,11062),(22007,10825));

-- ---------------------------------------------------------------------------------------------
-- 4) Scripts copied from TDB 8.3.7 (SmartAI rows, action lists, conditions). Spells missing from the
--    8.3.7 client (server-side credit spells) are replaced by the credit they gave.
--    * Banish the Demons 10838: Wrath Hound, Wrath Speaker, Fear Fiend, Furnace Guard, Abyssal Flamebringer
--      give credit 23327 when banished.
--    * Understanding the Mok'Nathal / ravenspeech: Grishna arakkoa on death; Raven God vision + the four Prophecy
--      GOs (credit 22798-22801).
--    * Trapping the Light / Gather the Orbs: Light Orbs, Mini orbs and the Orb Collecting Totem (credit 21929).
--    * Razaan's Landing: Razaan hidden until his raiders die, drops the Collection of Souls chest on death.
--    * Thunderlord Dire Wolf spellhit credit, Leafbeard, Koi-Koi, Aether Ray wrangling, Evergrove Druid
--      (Druid Signal), Baelmon and the Summoned Wrath Hound, Misha, Nekthar, Gor'drek, Gor Grimgut, R-3D0.
--    * Grulloc, Maggoc, Slaag and Vim'gol summon their quest chests on death (the dump had static chests).
--    * Vim'gol's Circle Summon Visual Bunny: standing in a circle now summons Vim'gol (ours had no script
--      and no bunny spawn, so Vim'gol never came).
--    * Mog'dorg: turning in Into the Soulgrinder 11000 calls the Bloodmaul and Bladespire Supplicants, who
--      worship him; the Bladespire Supplicants keep their quest flag so they offer Speak with Mog'dorg 11022.
--    * Fel Crystal Prism and the three terrace demons (Ogri'la).
-- ---------------------------------------------------------------------------------------------
DELETE FROM `smart_scripts` WHERE `entryorguid`=10204 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10204,0,0,0,54,0,100,512,0,0,0,0,0,'',80,1020400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Misha - On Just summoned - Action list');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18248 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18248,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,18248,1,0,0,0,1,0,0,0,0,0,0,0,'Nekthar - On Reset - Start Waypoint'),
(18248,0,1,0,40,0,100,0,1,18248,0,0,0,'',1,0,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Nekthar - On Waypoint 1 Reached - Say Line 0'),
(18248,0,2,0,40,0,100,0,4,18248,0,0,0,'',80,1824800,2,0,0,0,0,1,0,0,0,0,0,0,0,'Nekthar - On Waypoint 4 Reached - Run Script'),
(18248,0,3,0,40,0,100,0,8,18248,0,0,0,'',80,1824801,2,0,0,0,0,1,0,0,0,0,0,0,0,'Nekthar - On Waypoint 8 Reached - Run Script'),
(18248,0,4,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nekthar - On Gossip Hello - Pause Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19747 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19747,0,0,0,11,0,100,512,0,0,0,0,0,'',53,0,19747,1,0,0,2,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - On Spawn - Load Path'),
(19747,0,1,2,40,0,100,512,3,19747,0,0,0,'',54,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Reach wp 3 - pause path'),
(19747,0,2,0,61,0,100,512,0,0,0,0,0,'',80,1974700,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Reach wp 3 - run script'),
(19747,0,3,4,40,0,100,512,6,19747,0,0,0,'',54,21000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Reach wp 6 - pause path'),
(19747,0,4,0,61,0,100,512,0,0,0,0,0,'',80,1974701,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Reach wp 6 - run script'),
(19747,0,5,6,40,0,100,512,7,19747,0,0,0,'',54,49000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Reach wp 7 - pause path'),
(19747,0,6,0,61,0,100,512,0,0,0,0,0,'',80,1974702,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Reach wp 7 - run script'),
(19747,0,7,8,40,0,100,512,10,19747,0,0,0,'',54,8000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Reach wp 10 - pause path'),
(19747,0,8,0,61,0,100,512,0,0,0,0,0,'',80,1974703,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Reach wp 10 - run script'),
(19747,0,9,10,40,0,100,512,11,19747,0,0,0,'',54,300000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Reach wp 11 - pause path'),
(19747,0,10,0,61,0,100,512,0,0,0,0,0,'',80,1974704,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Reach wp 11 - run script'),
(19747,0,11,0,0,0,100,0,5000,9000,18000,25000,0,'',11,11443,0,0,0,0,0,2,0,0,0,0,0,0,0,'Baelmon the Hound-Master - combat - cast spell'),
(19747,0,12,0,0,0,100,0,20000,25000,25000,30000,0,'',11,31598,0,0,0,0,0,2,0,0,0,0,0,0,0,'Baelmon the Hound-Master - combat - cast spell'),
(19747,0,13,14,0,0,100,0,35000,40000,40000,45000,0,'',11,39272,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - combat - cast spell'),
(19747,0,14,0,61,0,100,0,0,0,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - combat - Say4'),
(19747,0,15,0,4,0,100,0,0,0,0,0,0,'',1,3,0,0,0,0,0,2,0,0,0,0,0,0,0,'Summoned Wrath Hound - on aggro - Say3');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19973 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19973,0,0,0,8,0,100,513,40825,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Abyssal Flamebringer - On Spellhit \'Banishment\' - Set Event Phase 1 (Phase 1) (No Repeat)'),
(19973,0,1,0,6,1,100,512,0,0,0,0,0,'',33,23327,0,0,0,0,0,16,0,0,0,0,0,0,0,'Abyssal Flamebringer - On Just Died - Quest Credit \'Banish the Demons\' (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19988 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19988,0,0,0,0,0,100,0,2500,5500,10000,11000,0,'',11,37587,0,0,0,0,0,2,0,0,0,0,0,0,0,'Grishna Falconwing - In Combat - Cast Bestial Wrath'),
(19988,0,1,0,6,0,35,0,0,0,0,0,0,'',85,37466,2,0,0,0,0,7,0,0,0,0,0,0,0,'Grishna Falconwing - On Death - Cast Understanding Ravenspeech');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19989 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19989,0,0,0,0,0,100,0,2500,5500,20000,21000,0,'',11,37589,0,0,0,0,0,2,0,0,0,0,0,0,0,'Grishna Harbinger - In Combat - Cast Shriveling Gaze'),
(19989,0,1,0,0,0,100,0,1000,6000,10000,15000,0,'',11,9532,0,0,0,0,0,2,0,0,0,0,0,0,0,'Grishna Harbinger - In Combat - Cast Lightning Bolt'),
(19989,0,2,0,6,0,35,0,0,0,0,0,0,'',85,37466,2,0,0,0,0,7,0,0,0,0,0,0,0,'Grishna Harbringer - On Death - Cast Understanding Ravenspeech');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19990 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19990,0,0,0,0,0,100,0,2500,5500,10000,11000,0,'',11,35321,0,0,0,0,0,2,0,0,0,0,0,0,0,'Grishna Scorncrow - In Combat - Cast Gushing Wound'),
(19990,0,1,0,6,0,35,0,0,0,0,0,0,'',85,37466,2,0,0,0,0,7,0,0,0,0,0,0,0,'Grishna Scorncrow - On Death - Cast Understanding Ravenspeech');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20216 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20216,0,0,0,0,0,100,0,20000,20000,20000,25000,0,'',11,38771,1,0,0,0,0,1,0,0,0,0,0,0,0,'Grulloc - In Combat - Cast \'Burning Rage\' (No Repeat)'),
(20216,0,1,0,0,0,100,0,7000,7000,12000,16000,0,'',11,21055,0,0,0,0,0,2,0,0,0,0,0,0,0,'Grulloc - In Combat - Cast \'Crush Armor\' (No Repeat)'),
(20216,0,2,0,0,0,100,0,10000,10000,45000,45000,0,'',11,38772,0,0,0,0,0,2,0,0,0,0,0,0,0,'Grulloc - In Combat - Cast \'Grievous Wound\' (No Repeat)'),
(20216,0,3,0,6,0,100,513,0,0,0,0,0,'',11,39890,7,0,0,0,0,1,0,0,0,0,0,0,0,'Grulloc - On Just Died - Cast \'Grulloc: Summon Grulloc\'s Dragon Skull Chest\' (No Repeat)');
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
DELETE FROM `smart_scripts` WHERE `entryorguid`=20557 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20557,0,0,0,8,0,100,513,40825,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wrath Hound - On Spellhit \'Banishment\' - Set Event Phase 1'),
(20557,0,1,0,6,1,100,512,0,0,0,0,0,'',33,23327,0,0,0,0,0,16,0,0,0,0,0,0,0,'Wrath Hound - On Just Died - Quest Credit \'Banish the Demons\''),
(20557,0,2,0,4,0,100,0,0,0,0,0,0,'',11,22911,0,0,0,0,0,2,0,0,0,0,0,0,0,'Wrath Hound - On Aggro - Cast \'Charge\''),
(20557,0,3,0,0,0,100,0,5000,11000,20000,27000,0,'',11,36406,0,0,0,0,0,2,0,0,0,0,0,0,0,'Wrath Hound - In Combat - Cast \'Double Breath\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20600 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20600,0,0,1,2,0,100,1,0,30,0,0,0,'',11,36406,0,0,0,0,0,1,0,0,0,0,0,0,0,'Maggoc - Between 0-30% Health - Cast \'Double Breath\' (No Repeat)'),
(20600,0,1,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Maggoc - Between 0-30% Health - Say Line 0 (No Repeat)'),
(20600,0,2,0,6,0,100,513,0,0,0,0,0,'',11,39891,7,0,0,0,0,1,0,0,0,0,0,0,0,'Maggoc - On Just Died - Cast \'Maggoc: Summon Maggoc\'s Treasure Chest\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20601 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20601,0,0,0,9,0,100,0,0,10,5000,8000,0,'',11,35922,1,0,0,0,0,2,0,0,0,0,0,0,0,'Razaani Raider - On Range - Cast Energy Flare'),
(20601,0,1,0,0,0,100,0,0,5000,8000,15000,0,'',11,32920,1,0,0,0,0,2,0,0,0,0,0,0,0,'Razaani Raider - IC - Cast Warp'),
(20601,0,2,0,6,0,25,512,0,0,0,0,0,'',45,1,1,0,0,0,0,10,76945,21057,0,0,0,0,0,'Razaani Raider - On Death - Set Data on Nexus-Prince Razaan');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20614 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20614,0,0,0,9,0,100,0,0,8,5000,8000,0,'',11,36508,0,0,0,0,0,2,0,0,0,0,0,0,0,'Razaani Spell-Thief - On Range - Cast Arcane Explosion'),
(20614,0,1,0,6,0,25,512,0,0,0,0,0,'',45,1,1,0,0,0,0,10,76945,21057,0,0,0,0,0,'Razaani Spell-Thief - On Death - Set Data on Nexus-Prince Razaan');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20635 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20635,0,3,4,61,0,100,0,0,0,0,0,0,'',33,21929,0,0,0,0,0,12,1,0,0,0,0,0,0,'Razaani Light Orb - Between 0-30% Health - Cast Trapping the Light: Kill Credit (No Repeat) (spell 37903 not in client: action 33 21929)'),
(20635,0,2,3,34,0,100,1,8,1,0,0,0,'',11,35426,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - On Reached Point 1 - Cast \'Arcane Explosion Visual\' (No Repeat)'),
(20635,0,1,0,38,0,100,0,0,1,30000,30000,0,'',69,1,0,0,0,0,0,19,22333,20,0,0,0,0,0,'Razaani Light Orb - On Data Set 0 1 - Move To Closest Creature \'Orb Collecting Totem\' (No Repeat)'),
(20635,0,0,0,8,0,100,512,28337,0,0,0,0,'',80,2063500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - On Spellhit \'Magnetic Pull\' - Run Script (No Repeat)'),
(20635,0,4,0,61,0,100,512,0,0,0,0,0,'',80,2084135,2,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - On Reached Point 1 - Run Script (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20748 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20748,0,0,0,25,0,100,0,0,0,0,0,0,'',11,37691,0,0,0,0,0,1,0,0,0,0,0,0,0,'Thunderlord Dire Wolf - On Reset - Cast Stealth Detection'),
(20748,0,1,0,0,0,100,0,4000,6000,10000,11000,0,'',11,5781,0,0,0,0,0,2,0,0,0,0,0,0,0,'Thunderlord Dire Wolf - IC - Cast Threatening Growl'),
(20748,0,2,0,8,0,100,512,32578,0,120000,120000,0,'',33,21142,0,0,0,0,0,7,0,0,0,0,0,0,0,'Thunderlord Dire Wolf - on spell hit - Credit quest');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20771 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20771,0,0,0,8,0,100,512,28337,0,0,0,0,'',80,2077100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - Mini - On Spellhit \'Magnetic Pull\' - Run Script'),
(20771,0,1,0,38,0,100,0,1,1,30000,30000,0,'',69,1,0,0,0,0,0,19,22333,20,0,0,0,0,0,'Razaani Light Orb - Mini - On Data Set 1 1 - Move To Closest Creature \'Orb Collecting Totem\''),
(20771,0,2,3,34,0,100,1,8,1,0,0,0,'',11,35426,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - Mini - On Reached Point 1 - Cast \'Arcane Explosion Visual\' (No Repeat)'),
(20771,0,3,4,61,0,100,0,0,0,0,0,0,'',33,21929,0,0,0,0,0,12,1,0,0,0,0,0,0,'Razaani Light Orb - Mini - On Reached Point 1 - Cast  Trapping the Light: Kill Credit (No Repeat) (spell 37903 not in client: action 33 21929)'),
(20771,0,4,0,61,0,100,512,0,0,0,0,0,'',80,2097871,2,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - Mini - On Reached Point 1 - Run Script (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21057 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21057,0,0,1,38,0,100,512,1,1,45000,45000,0,'',45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-Prince Razaan - On Data Set 1 1 - Set Data 10'),
(21057,0,1,2,61,0,100,512,0,0,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-Prince Razaan - Linked with Previous Event - Remove unit flags'),
(21057,0,2,3,61,0,100,512,0,0,0,0,0,'',47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-Prince Razaan - Linked with Previous Event - Set Visible'),
(21057,0,3,0,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-Prince Razaan - Linked with Previous Event - Say'),
(21057,0,4,5,25,0,100,512,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-Prince Razaan - On spawn - Add unit flags'),
(21057,0,5,0,61,0,100,512,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-Prince Razaan - Linked with Previous Event - Set Invisible'),
(21057,0,6,7,21,0,100,512,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-Prince Razaan - On Creature reached home - Add unit flags'),
(21057,0,7,0,61,0,100,512,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-Prince Razaan - Linked with Previous Event - Set Invisible'),
(21057,0,8,0,9,0,100,0,0,8,8000,11000,0,'',11,35924,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-Prince Razaan - On Range - Cast Energy Flux'),
(21057,0,9,0,6,0,100,512,0,0,0,0,0,'',50,185033,300,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-Prince Razaan - On Death - Spawn Collection of Souls (spell 37957 not in client: action 50 185033)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21117 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21117,0,0,0,23,0,100,0,12550,0,2000,2000,0,'',11,12550,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gor\'drek - On Has Aura \'Lightning Shield\' - Cast \'Lightning Shield\''),
(21117,0,1,0,11,0,100,512,0,0,0,0,0,'',53,0,21117,1,0,0,0,1,0,0,0,0,0,0,0,'Gor\'drek - On Respawn - Start Waypoint'),
(21117,0,2,0,40,0,100,512,2,21117,0,0,0,'',80,2111700,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gor\'drek - On Waypoint 2 Reached - Run Script'),
(21117,0,3,0,40,0,100,512,4,21117,0,0,0,'',80,2111701,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gor\'drek - On Waypoint 4 Reached - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21319 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21319,0,0,1,63,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,21,20,0,0,0,0,0,0,'Gor Grimgut- Just Summoned - Talk'),
(21319,0,1,0,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,20,0,0,0,0,0,0,'Gor Grimgut- Just Summoned - Attack'),
(21319,0,2,0,0,0,100,512,3000,5000,7000,10000,0,'',75,35492,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gor Grimgut - In Combat - Cast Exhaustion'),
(21319,0,3,0,0,0,100,0,10000,12000,12000,15000,0,'',11,35491,0,0,0,0,0,2,0,0,0,0,0,0,0,'Gor Grimgut - In Combat - Cast Furious Rage');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21326 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21326,0,0,0,0,0,100,0,10000,12000,35000,40000,0,'',11,37696,0,0,0,0,0,1,0,0,0,0,0,0,0,'Raven\'s Wood Leafbeard - IC - cast Force of Nature'),
(21326,0,1,2,38,0,100,512,0,1,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Raven\'s Wood Leafbeard - On Data set  - Set faction'),
(21326,0,2,3,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Raven\'s Wood Leafbeard - On Data set  - Show emote'),
(21326,0,3,4,61,0,100,512,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Raven\'s Wood Leafbeard - On Data set  - Set faction'),
(21326,0,4,5,61,0,100,512,0,0,0,0,0,'',24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Raven\'s Wood Leafbeard - On Data set  - Evade'),
(21326,0,5,0,61,0,100,512,0,0,0,0,0,'',41,30000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Raven\'s Wood Leafbeard - On Data set  - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21690 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21690,0,0,0,64,0,100,0,0,0,0,0,0,'',80,2169000,0,0,0,0,0,1,0,0,0,0,0,0,0,'R-3D0 - On Gossip Hello - Call Actionlist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21837 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21837,0,0,1,54,0,100,512,0,0,0,0,0,'',11,22578,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - On summon - cast aura'),
(21837,0,1,0,61,0,100,512,0,0,0,0,0,'',53,0,21837,0,0,0,2,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - On summon - Load Path'),
(21837,0,2,3,40,0,100,512,1,21837,0,0,0,'',54,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - Reach wp 1 - pause path'),
(21837,0,3,0,61,0,100,512,0,0,0,0,0,'',80,2183700,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - Reach wp 1 - run script'),
(21837,0,4,5,40,0,100,512,7,21837,0,0,0,'',54,4000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - Reach wp 7 - pause path'),
(21837,0,5,0,61,0,100,512,0,0,0,0,0,'',80,2183701,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - Reach wp 7 - run script'),
(21837,0,6,7,40,0,100,512,22,21837,0,0,0,'',54,4000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - Reach wp 22 - pause path'),
(21837,0,7,0,61,0,100,512,0,0,0,0,0,'',80,2183702,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - Reach wp 22 - run script'),
(21837,0,8,0,4,0,100,0,0,0,0,0,0,'',11,22911,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - on aggro - cast spell'),
(21837,0,9,0,0,0,100,0,4000,8000,6000,10000,0,'',11,36406,0,0,0,0,0,2,0,0,0,0,0,0,0,'Summoned Wrath Hound - combat - cast spell');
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
DELETE FROM `smart_scripts` WHERE `entryorguid`=22181 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22181,0,0,0,0,0,100,0,5000,6000,8000,9000,0,'',11,35333,0,0,0,0,0,2,0,0,0,0,0,0,0,'Aether Ray - In Combat - Cast \'Tail Swipe\' (No Repeat)'),
(22181,0,1,0,2,0,100,1,0,40,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Aether Ray - Between 0-40% Health - Say Line 1 (No Repeat)'),
(22181,0,2,3,8,0,100,512,40856,0,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Aether Ray - On Spellhit \'Wrangling Rope\' - Despawn In 1000 ms'),
(22181,0,3,0,61,0,100,512,0,0,0,0,0,'',11,40917,0,0,0,0,0,7,0,0,0,0,0,0,0,'Aether Ray - On Spellhit \'Wrangling Rope\' - Cast \'Wrangle Aether Rays: Character Force Cast\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22195 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22195,0,0,0,8,0,100,513,40825,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wrath Speaker - On Spellhit \'Banishment\' - Set Event Phase 1'),
(22195,0,1,0,6,1,100,512,0,0,0,0,0,'',33,23327,0,0,0,0,0,16,0,0,0,0,0,0,0,'Wrath Speaker - On Just Died - Quest Credit \'Banish the Demons\''),
(22195,0,2,0,0,0,75,0,2500,7500,14000,18000,0,'',11,34017,0,0,0,0,0,2,0,0,0,0,0,0,0,'Wrath Speaker - In Combat - Cast \'Rain of Chaos\''),
(22195,0,3,0,0,0,100,0,10100,14100,122000,130000,0,'',11,11980,0,0,0,0,0,5,0,0,0,0,0,0,0,'Wrath Speaker - In Combat - Cast \'Curse of Weakness\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22199 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22199,0,0,1,2,0,100,0,0,30,120000,120000,0,'',11,33958,1,0,0,0,0,1,0,0,0,0,0,0,0,'Slaag - Between 0-30% Health - Cast \'Enrage\''),
(22199,0,1,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Slaag - Between 0-30% Health - Say Line 0'),
(22199,0,2,0,6,0,100,513,0,0,0,0,0,'',11,39898,7,0,0,0,0,1,0,0,0,0,0,0,0,'Slaag - On Just Died - Cast \'Slaag: Summon Slaag\'s Standard Chest\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22204 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22204,0,0,0,8,0,100,513,40825,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fear Fiend - On Spellhit \'Banishment\' - Set Event Phase 1'),
(22204,0,1,0,6,1,100,512,0,0,0,0,0,'',33,23327,0,0,0,0,0,16,0,0,0,0,0,0,0,'Fear Fiend - On Just Died - Quest Credit \'Banish the Demons\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22226 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22226,0,0,0,0,0,100,0,5000,7000,8000,10000,0,'',11,36093,0,0,0,0,0,2,0,0,0,0,0,0,0,'Koi-Koi Spirit - IC - Ghost Strike'),
(22226,0,1,0,6,0,100,512,0,0,0,0,0,'',45,0,1,0,0,0,0,19,21326,40,0,0,0,0,0,'Koi-Koi Spirit - On death  - Set data');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22291 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22291,0,0,0,8,0,100,513,40825,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Furnace Guard - On Spellhit \'Banishment\' - Set Event Phase 1'),
(22291,0,1,0,6,1,100,512,0,0,0,0,0,'',33,23327,0,0,0,0,0,16,0,0,0,0,0,0,0,'Furnace Guard - On Just Died - Quest Credit \'Banish the Demons\''),
(22291,0,2,0,0,0,100,0,6300,12800,6300,12800,0,'',11,32736,0,0,0,0,0,2,0,0,0,0,0,0,0,'Furnace Guard - In Combat - Cast \'Mortal Strike\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22333 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22333,0,2,0,61,0,100,512,0,0,0,0,0,'',100,1,0,0,0,0,0,19,20635,20,0,0,0,0,0,'Orb Collecting Totem - Between 0-15% Health - Send Target 1 (No Repeat)'),
(22333,0,1,2,61,0,100,512,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Orb Collecting Totem - Between 0-15% Health - Store Targetlist (No Repeat)'),
(22333,0,0,1,54,0,100,512,0,0,0,0,0,'',45,0,1,0,0,0,0,19,20635,20,0,0,0,0,0,'Orb Collecting Totem - On Just Summoned - Set Data 0 1'),
(22333,0,3,4,54,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,19,20771,20,0,0,0,0,0,'Orb Collecting Totem - On Just Summoned - Set Data 1 1'),
(22333,0,4,5,61,0,100,512,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Orb Collecting Totem - On Just Summoned - Store Targetlist'),
(22333,0,5,0,61,0,100,512,0,0,0,0,0,'',100,1,0,0,0,0,0,19,20771,20,0,0,0,0,0,'Orb Collecting Totem - On Just Summoned - Send Target 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22423 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22423,0,0,1,8,0,100,1,38782,0,0,0,0,'',11,38776,0,0,0,0,0,1,0,0,0,0,0,0,0,'Evergrove Druid - On Spellhit \'Druid Signal\' - Cast \'Evergrove Druid Transform Crow\' (No Repeat)'),
(22423,0,1,2,61,0,100,512,0,0,0,0,0,'',19,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Evergrove Druid - On Spellhit \'Druid Signal\' - Remove Flag Not Selectable (No Repeat)'),
(22423,0,2,3,61,0,100,512,0,0,0,0,0,'',69,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Evergrove Druid - On Spellhit \'Druid Signal\' - Move To Invoker (No Repeat)'),
(22423,0,3,0,61,0,100,512,0,0,0,0,0,'',81,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Evergrove Druid - On Spellhit \'Druid Signal\' - Set Npc Flag Questgiver (No Repeat)'),
(22423,0,4,5,64,0,100,1,0,0,0,0,0,'',11,39158,0,0,0,0,0,1,0,0,0,0,0,0,0,'Evergrove Druid - On Gossip Hello - Cast \'Evergrove Druid Transform Druid\' (No Repeat)'),
(22423,0,5,0,61,0,100,512,0,0,0,0,0,'',41,60000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Evergrove Druid - On Gossip Hello - Despawn In 60000 ms (No Repeat)'),
(22423,0,6,0,19,0,100,512,10904,0,0,0,0,'',41,10000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Evergrove Druid - On Quest \'Harvesting the Fel Ammunition\' Taken - Despawn In 10000 ms (No Repeat)'),
(22423,0,7,0,19,0,100,512,10911,0,0,0,0,'',41,10000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Evergrove Druid - On Quest \'Fire At Will!\' Taken - Despawn In 10000 ms (No Repeat)'),
(22423,0,8,0,19,0,100,512,10912,0,0,0,0,'',41,10000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Evergrove Druid - On Quest \'The Hound-Master\' Taken - Despawn In 10000 ms (No Repeat)'),
(22423,0,9,0,11,0,100,512,0,0,0,0,0,'',83,2,0,0,0,0,0,7,0,0,0,0,0,0,0,'Evergrove Druid - On Respawn - Remove Npc Flag Questgiver (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22911 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22911,0,0,0,4,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vim\'gol the Vile - On Agro Say'),
(22911,0,1,0,6,0,100,512,0,0,0,0,0,'',11,39862,2,0,0,0,0,1,0,0,0,0,0,0,0,'Vim\'gol the Vile - On Death - Cast Vim\'gol: Summon Vim\'gol\'s Vile Grimoire Chest'),
(22911,0,2,0,2,0,100,1,0,50,60000,60000,0,'',11,40545,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vim\'gol the Vile - On 50% HP - Cast Unholy Growth (No repeat)'),
(22911,0,3,0,23,0,100,1,40545,1,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vim\'gol the Vile - On 50% HP - Cast Unholy Growth (No repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22941 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22941,0,0,1,20,0,100,0,11000,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mog\'dorg the Wizened - On Quest Complete (Into the Soulgrinder) - Store Target List'),
(22941,0,1,0,61,0,100,0,11000,0,0,0,0,'',80,2294100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mog\'dorg the Wizened - On Quest Complete (Into the Soulgrinder) - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23052 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23052,0,0,1,54,0,100,0,0,0,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodmaul Supplicant - On Just Summoned - Set Faction'),
(23052,0,1,2,61,0,100,0,0,0,0,0,0,'',18,33536,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodmaul Supplicant - On Just Summoned - Set Unit Flags'),
(23052,0,2,0,61,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodmaul Supplicant - On Just Summoned - Set NPC Flags'),
(23052,0,3,0,38,0,100,0,1,1,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodmaul Supplicant - On Data Set - Set Phase 2'),
(23052,0,4,5,1,2,100,0,1000,1000,1000,1000,0,'',66,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Bloodmaul Supplicant - OOC (Phase 2) - Face Target'),
(23052,0,5,0,61,0,100,0,0,0,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodmaul Supplicant - OOC (Phase 2) - Set Bytes 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23053 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23053,0,0,1,54,0,100,0,0,0,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Supplicant - On Just Summoned - Set Faction'),
(23053,0,1,2,61,0,100,0,0,0,0,0,0,'',18,33536,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Supplicant - On Just Summoned - Set Unit Flags'),
(23053,0,2,0,61,0,100,0,0,0,0,0,0,'',81,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Supplicant - On Just Summoned - Set NPC Flags (keep gossip + questgiver for 11022)'),
(23053,0,3,0,38,0,100,0,1,1,0,0,0,'',22,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Supplicant - On Data Set - Set Phase 2'),
(23053,0,4,5,1,2,100,0,1000,1000,1000,1000,0,'',66,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Bladespire Supplicant - OOC (Phase 2) - Face Target'),
(23053,0,5,0,61,0,100,0,0,0,0,0,0,'',90,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bladespire Supplicant - OOC (Phase 2) - Set Bytes 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23081 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23081,0,0,1,38,0,100,0,1,1,60000,60000,0,'',11,39921,0,0,0,0,0,1,0,0,0,0,0,0,0,'Vim gols Summon Bunny - On data set  - Cast pentagram beam'),
(23081,0,1,2,61,0,100,512,0,0,0,0,0,'',67,23081,30000,30000,0,0,100,1,0,0,0,0,0,0,0,'Linked with previous event - Create timed event'),
(23081,0,2,0,61,0,100,512,0,0,0,0,0,'',45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Linked with previous event - Create timed event'),
(23081,0,3,0,59,0,100,0,23081,0,0,0,0,'',12,22911,2,300000,0,0,0,1,0,0,0,0,0,0,0,'Timed event - Summon Vimgol');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23353 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23353,0,0,0,11,0,100,512,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Braxxus - On Spawn - Set Faction'),
(23353,0,1,0,9,0,100,0,0,5,4000,8000,0,'',11,41437,0,0,0,0,0,7,0,0,0,0,0,0,0,'Braxxus - On Range - Cast Double Breath'),
(23353,0,2,0,9,0,100,512,0,10,15000,25000,0,'',11,41439,2,0,0,0,0,7,0,0,0,0,0,0,0,'Braxxus - On Range - Cast Mangle'),
(23353,0,3,0,0,0,100,0,5000,8000,7000,11000,0,'',11,41436,0,0,0,0,0,1,0,0,0,0,0,0,0,'Braxxus - IC - Cast Panic');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23354 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23354,0,0,0,11,0,100,512,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mo arg Incinerator - On Spawn - Set Faction'),
(23354,0,1,0,9,0,100,0,0,40,5000,8000,0,'',11,44431,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mo arg Incinerator - On Range - Cast Acid Geyser'),
(23354,0,2,0,9,0,100,0,10,60,10000,15000,0,'',11,36606,0,0,0,0,0,7,0,0,0,0,0,0,0,'Mo arg Incinerator - On Range - Cast Mighty Charge'),
(23354,0,3,0,9,0,100,512,0,5,15000,25000,0,'',11,25174,2,0,0,0,0,7,0,0,0,0,0,0,0,'Mo arg Incinerator - On Range - Cast Sundering Cleave');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23355 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23355,0,0,0,11,0,100,512,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zarcsin - On Spawn - Set Faction'),
(23355,0,1,0,9,0,100,0,0,5,5000,8000,0,'',11,41444,0,0,0,0,0,7,0,0,0,0,0,0,0,'Zarcsin - On Range - Cast Fel Flames'),
(23355,0,2,0,2,0,100,1,0,50,5000,8000,0,'',11,41447,0,0,0,0,0,1,0,0,0,0,0,0,0,'Zarcsin - 50% HP - Cast Enrage');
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
DELETE FROM `smart_scripts` WHERE `entryorguid`=185927 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(185927,1,0,1,62,0,100,0,8671,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fel Crystal Prism - On Gossip Option 0 Selected - Store Targetlist'),
(185927,1,1,2,61,0,100,0,0,0,0,0,0,'',85,40958,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fel Crystal Prism - On Gossip Option 0 Selected - Invoker Cast Blades Edge Terrace Demon Boss Summon Trigger'),
(185927,1,2,3,61,0,100,0,0,0,0,0,0,'',85,40962,0,0,0,0,0,7,0,0,0,0,0,0,0,'Fel Crystal Prism - On Gossip Option 0 Selected - Invoker Cast Blades Edge Terrace Demon Boss Summon Branch'),
(185927,1,3,0,61,0,100,0,0,0,0,0,0,'',87,18592700,18592701,18592702,18592703,0,0,1,0,0,0,0,0,0,0,'Fel Crystal Prism - On Gossip Option 0 Selected - Run Random Timed Action list');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1020400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1020400,9,0,0,0,0,100,0,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Misha - Action list - Set unit flag'),
(1020400,9,1,0,0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Misha - Action list  - Say text'),
(1020400,9,2,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,3612.91,7193.02,139.651,5.47286,'Misha - Action list - Move to pos'),
(1020400,9,3,0,0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,3612.91,7193.02,139.651,5.47286,'Misha - Action list - Set Orientation'),
(1020400,9,4,0,0,0,100,0,6000,6000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Misha - Action list  - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1824800 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1824800,9,0,0,0,0,100,0,0,0,0,0,0,'',54,240000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nekthar - On Script - Pause Waypoint'),
(1824800,9,1,0,0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.63,'Nekthar - On Script - Set Orientation 5.63'),
(1824800,9,2,0,0,0,100,0,0,0,0,0,0,'',90,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nekthar - On Script - Set Flag Standstate Sit Down'),
(1824800,9,3,0,0,0,100,0,235000,235000,0,0,0,'',91,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nekthar - On Script - Remove Flag Standstate Sit Down');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1824801 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1824801,9,0,0,0,0,100,0,0,0,0,0,0,'',54,240000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nekthar - On Script - Pause Waypoint'),
(1824801,9,1,0,0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.88,'Nekthar - On Script - Set Orientation 3,88'),
(1824801,9,2,0,0,0,100,0,1000,1000,0,0,0,'',1,1,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Nekthar - On Script - Say Line 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1974700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1974700,9,0,0,0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Script - say 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1974701 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1974701,9,0,0,0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.4855,'Baelmon the Hound-Master - Script - turn to'),
(1974701,9,1,0,0,0,100,0,5000,5000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,2.51327,'Baelmon the Hound-Master - Script - turn to'),
(1974701,9,2,0,0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Script - say 1'),
(1974701,9,3,0,0,0,100,0,0,0,0,0,0,'',12,21837,8,0,0,0,0,8,0,0,0,2282.15,5380.95,148.386,3.0603,'Baelmon the Hound-Master - Script - summon Summoned Wrath Hound');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1974702 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1974702,9,0,0,0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.48033,'Baelmon the Hound-Master - Script - turn to'),
(1974702,9,1,0,0,0,100,0,2000,2000,0,0,0,'',11,39218,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Script - cast spell'),
(1974702,9,2,0,0,0,100,0,46000,46000,0,0,0,'',28,39218,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Script - Stop Channeling');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1974703 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1974703,9,0,0,0,0,100,0,2000,2000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Script - say 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1974704 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1974704,9,0,0,0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.48033,'Baelmon the Hound-Master - Script - turn to'),
(1974704,9,1,0,0,0,100,0,2000,2000,0,0,0,'',11,39218,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Script - cast spell'),
(1974704,9,2,0,0,0,100,0,296000,296000,0,0,0,'',28,39218,0,0,0,0,0,1,0,0,0,0,0,0,0,'Baelmon the Hound-Master - Script - Stop Channeling');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2063500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2063500,9,0,0,0,0,100,0,1000,1000,0,0,0,'',11,35426,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - On Script - Cast \'Arcane Explosion Visual\''),
(2063500,9,2,0,0,0,100,0,0,0,0,0,0,'',41,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - On Script - Despawn In 100 ms'),
(2063500,9,1,0,0,0,100,0,500,500,0,0,0,'',45,1,1,0,0,0,0,19,21926,5,0,0,0,0,0,'Razaani Light Orb - On Script - Set Data 1 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2077100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2077100,9,0,0,0,0,100,0,1000,1000,0,0,0,'',11,35426,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - Mini - On Script - Cast \'Arcane Explosion Visual\''),
(2077100,9,1,0,0,0,100,0,500,500,0,0,0,'',45,1,1,0,0,0,0,19,21926,5,0,0,0,0,0,'Razaani Light Orb - Mini - On Script - Set Data 1 1'),
(2077100,9,2,0,0,0,100,0,0,0,0,0,0,'',41,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - Mini - On Script - Despawn In 100 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2084135 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2084135,9,0,0,0,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - On Script - Set Visibility Off'),
(2084135,9,1,0,0,0,100,0,0,0,0,0,0,'',41,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - On Script - Despawn In 100 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2097871 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2097871,9,0,0,0,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - Mini - On Script - Set Visibility Off'),
(2097871,9,1,0,0,0,100,0,0,0,0,0,0,'',41,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Razaani Light Orb - Mini - On Script - Despawn In 100 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2111700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2111700,9,0,0,0,0,100,0,0,0,0,0,0,'',54,128000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gor\'drek - On Script - Pause Waypoint'),
(2111700,9,1,0,0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.65487,'Gor\'drek - On Script - Set Orientation 6'),
(2111700,9,2,0,0,0,100,0,2000,2000,0,0,0,'',11,28892,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gor\'drek - On Script - Cast \'Nature Channeling\''),
(2111700,9,3,0,0,0,100,0,120000,120000,0,0,0,'',92,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gor\'drek - On Script - Interrupt Spell');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2111701 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2111701,9,0,0,0,0,100,0,0,0,0,0,0,'',54,128000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gor\'drek - On Script - Pause Waypoint'),
(2111701,9,1,0,0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.67748,'Gor\'drek - On Script - Set Orientation 5'),
(2111701,9,2,0,0,0,100,0,2000,2000,0,0,0,'',11,28892,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gor\'drek - On Script - Cast \'Nature Channeling\''),
(2111701,9,3,0,0,0,100,0,120000,120000,0,0,0,'',92,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gor\'drek - On Script - Interrupt Spell');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2169000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2169000,9,0,0,0,0,100,0,0,0,0,0,0,'',91,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'R-3D0 - On Script - Remove Standstate Sleep'),
(2169000,9,1,0,0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'R-3D0 - On Script - Talk'),
(2169000,9,2,0,0,0,100,0,6000,6000,0,0,0,'',90,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'R-3D0 - On Gossip Hello - Set Standstate Sleep');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2183700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2183700,9,0,0,0,0,100,0,4500,4500,0,0,0,'',11,37312,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - Script - cast spell');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2183701 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2183701,9,0,0,0,0,100,0,500,500,0,0,0,'',19,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - Script - Set unit flags');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2183702 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2183702,9,0,0,0,0,100,0,4500,4500,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Wrath Hound - Script - despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2294100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2294100,9,0,0,0,0,100,0,0,0,0,0,0,'',107,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mog\'dorg the Wizened - Script - Summon Group'),
(2294100,9,1,0,0,0,100,0,2000,2000,0,0,0,'',4,402,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mog\'dorg the Wizened - Script - Play Sound'),
(2294100,9,2,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Mog\'dorg the Wizened - Script - Say'),
(2294100,9,3,0,0,0,100,0,3000,3000,0,0,0,'',100,1,0,0,0,0,0,9,23052,0,200,0,0,0,0,'Mog\'dorg the Wizened - Script - Send Targetlist to Bloodmaul Supplicant'),
(2294100,9,4,0,0,0,100,0,0,0,0,0,0,'',100,1,0,0,0,0,0,9,23053,0,200,0,0,0,0,'Mog\'dorg the Wizened - Script - Send Targetlist to Bladespire Supplicant'),
(2294100,9,5,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,9,23052,0,200,0,0,0,0,'Mog\'dorg the Wizened - Script - Set Data to Bloodmaul Supplicant'),
(2294100,9,6,0,0,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,9,23053,0,200,0,0,0,0,'Mog\'dorg the Wizened - Script - Set Data to Bladespire Supplicant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18592700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18592700,9,0,0,0,0,100,0,0,0,0,0,0,'',85,40957,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 1 - Invoker Cast Blades Edge Terrace Demon Boss Summon 1'),
(18592700,9,1,0,0,0,100,0,0,0,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fel Crystal Prism - Script 1 - Despawn GO'),
(18592700,9,2,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 1 - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18592701 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18592701,9,0,0,0,0,100,0,0,0,0,0,0,'',85,40959,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 2 - Invoker Cast Blades Edge Terrace Demon Boss Summon 2'),
(18592701,9,1,0,0,0,100,0,0,0,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fel Crystal Prism - Script 2 - Despawn GO'),
(18592701,9,2,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 2 - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18592702 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18592702,9,0,0,0,0,100,0,0,0,0,0,0,'',85,40960,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 3 - Invoker Cast Blades Edge Terrace Demon Boss Summon 3'),
(18592702,9,1,0,0,0,100,0,0,0,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fel Crystal Prism - Script 3 - Despawn GO'),
(18592702,9,2,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 3 - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18592703 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18592703,9,0,0,0,0,100,0,0,0,0,0,0,'',85,40961,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 4 - Invoker Cast Blades Edge Terrace Demon Boss Summon 4'),
(18592703,9,1,0,0,0,100,0,0,0,0,0,0,'',70,300,0,0,0,0,0,1,0,0,0,0,0,0,0,'Fel Crystal Prism - Script 4 - Despawn GO'),
(18592703,9,2,0,0,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Fel Crystal Prism - Script 4 - Close Gossip');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=10204 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18248 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19747 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21837 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19973 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20557 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22195 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22204 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22291 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19988 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19989 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19990 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20216 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20555 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20601 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20614 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21057 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20635 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20771 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22333 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20748 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21117 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21319 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21326 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22226 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21690 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21861 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22181 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22423 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22941 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23353 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23354 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23355 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20600 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22199 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22911 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23052 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23053 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23081 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184950 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184967 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184968 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184969 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=185927 AND `ScriptName`='';
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceEntry`=21057 AND `SourceId`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,21057,0,0,36,1,0,0,0,0,0,0,'','Only execute SAI if Nexus-Prince Razaan alive');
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
-- Mog'dorg's worshippers (TDB summon group 1: 39 Bloodmaul + 39 Bladespire Supplicants and a drum bunny, 60 s).
DELETE FROM `creature_summon_groups` WHERE `summonerId`=22941 AND `summonerType`=0 AND `groupId`=1;
INSERT INTO `creature_summon_groups` (`summonerId`,`summonerType`,`groupId`,`entry`,`position_x`,`position_y`,`position_z`,`orientation`,`summonType`,`summonTime`) VALUES
(22941,0,1,23052,2739.62,5850.99,-0.787997,6.00403,1,60000),
(22941,0,1,23052,2734.68,5812.07,-7.89219,0.438809,1,60000),
(22941,0,1,23053,2730.66,5819.92,-9.73599,0.291154,1,60000),
(22941,0,1,23052,2751.15,5839.31,-3.24009,6.22359,1,60000),
(22941,0,1,23053,2755.51,5861.03,-0.0128957,5.64896,1,60000),
(22941,0,1,23052,2740.93,5826.93,-6.4405,0.212909,1,60000),
(22941,0,1,23052,2762.15,5825.25,-3.42035,0.429736,1,60000),
(22941,0,1,23052,2739.5,5817.31,-7.57064,0.38746,1,60000),
(22941,0,1,23053,2745.61,5845.92,-1.77662,6.0785,1,60000),
(22941,0,1,23052,2772.65,5817.65,-0.888601,0.90189,1,60000),
(22941,0,1,23053,2758.24,5832.05,-3.55924,0.168287,1,60000),
(22941,0,1,23053,2754.57,5846.34,-2.50502,6.0141,1,60000),
(22941,0,1,23052,2739.6,5839.69,-3.1643,6.23009,1,60000),
(22941,0,1,23052,2752.08,5824.34,-4.99764,0.341417,1,60000),
(22941,0,1,23053,2751.39,5810.04,-7.20096,0.636193,1,60000),
(22941,0,1,23053,2748.69,5819.53,-6.32714,0.420302,1,60000),
(22941,0,1,23052,2732.27,5825.77,-8.4093,0.200661,1,60000),
(22941,0,1,23052,2749.2,5856.37,-0.254711,5.82273,1,60000),
(22941,0,1,23053,2759.59,5816.92,-4.29224,0.617289,1,60000),
(22941,0,1,23053,2743.6,5858.12,-0.628875,5.84145,1,60000),
(22941,0,1,23053,2745.67,5831.54,-4.9137,0.130838,1,60000),
(22941,0,1,23053,2767.66,5820.18,-2.21457,0.693381,1,60000),
(22941,0,1,23052,2756.68,5854.32,-1.41843,5.78129,1,60000),
(22941,0,1,23053,2737.8,5833.65,-5.15418,0.0688755,1,60000),
(22941,0,1,23052,2754.41,5814.58,-6.25638,0.590432,1,60000),
(22941,0,1,23053,2707.26,5855.68,-15.4333,6.05722,1,60000),
(22941,0,1,23052,2709.73,5804.64,-13.9679,0.393079,1,60000),
(22941,0,1,23053,2705.11,5824.69,-15.1272,0.148721,1,60000),
(22941,0,1,23052,2706.54,5834.85,-15.4408,0.0277346,1,60000),
(22941,0,1,23052,2722.47,5821.01,-11.9386,0.240894,1,60000),
(22941,0,1,23053,2716.66,5804.32,-12.6736,0.430625,1,60000),
(22941,0,1,23053,2702.98,5839.67,-15.5735,6.25311,1,60000),
(22941,0,1,23053,2714.31,5842.4,-15.2365,6.2116,1,60000),
(22941,0,1,23052,2714.8,5813.44,-13.1415,0.312683,1,60000),
(22941,0,1,23052,2710.64,5852.41,-15.3539,6.08798,1,60000),
(22941,0,1,23053,2721.57,5814.44,-12.0989,0.328756,1,60000),
(22941,0,1,23052,2716.53,5835.83,-15.1392,0.0179792,1,60000),
(22941,0,1,23056,2705.11,5817.06,-14.8214,0.959931,1,60000),
(22941,0,1,23053,2706.64,5847.78,-15.4904,6.15288,1,60000),
(22941,0,1,23053,2723.9,5827.15,-11.4346,0.154074,1,60000),
(22941,0,1,23052,2708.62,5842.04,-15.3776,6.2212,1,60000),
(22941,0,1,23052,2713.04,5826.88,-14.7376,0.135558,1,60000),
(22941,0,1,23053,2728.98,5812.26,-9.93193,0.398365,1,60000),
(22941,0,1,23052,2708.63,5861.86,-15.5475,5.98108,1,60000),
(22941,0,1,23053,2718.17,5822.35,-13.3791,0.208161,1,60000),
(22941,0,1,23052,2725.35,5807.08,-11.0246,0.446804,1,60000),
(22941,0,1,23052,2690.24,5847.79,-15.4941,6.17446,1,60000),
(22941,0,1,23053,2690.06,5830.62,-14.6433,0.0661656,1,60000),
(22941,0,1,23052,2704.86,5808.66,-14.823,0.329619,1,60000),
(22941,0,1,23052,2696.71,5837.7,-15.4793,6.27671,1,60000),
(22941,0,1,23053,2700.24,5861.43,-15.9391,6.01298,1,60000),
(22941,0,1,23052,2693.18,5866.68,-16.0478,5.98096,1,60000),
(22941,0,1,23052,2703.16,5792.93,-15.3006,0.479963,1,60000),
(22941,0,1,23053,2700.72,5830.67,-15.1589,0.0736298,1,60000),
(22941,0,1,23052,2695.54,5814.8,-15.3508,0.236693,1,60000),
(22941,0,1,23052,2700.04,5803.48,-15.5721,0.365104,1,60000),
(22941,0,1,23052,2693.92,5820.99,-14.9989,0.169651,1,60000),
(22941,0,1,23053,2692.45,5841.28,-15.5082,6.23958,1,60000),
(22941,0,1,23053,2696.34,5806.06,-15.8939,0.32651,1,60000),
(22941,0,1,23053,2704.54,5868.83,-15.6527,5.92014,1,60000),
(22941,0,1,23053,2696.57,5848.35,-15.5579,6.16085,1,60000),
(22941,0,1,23052,2695.32,5828.7,-14.8074,0.0905186,1,60000),
(22941,0,1,23053,2705.8,5800.71,-14.6939,0.416755,1,60000),
(22941,0,1,23053,2700.28,5795.28,-15.7762,0.444801,1,60000),
(22941,0,1,23052,2701.35,5847.94,-15.5744,6.1589,1,60000),
(22941,0,1,23053,2698.4,5823.46,-15.0434,0.151089,1,60000),
(22941,0,1,23052,2701.62,5855.96,-15.6445,6.06842,1,60000),
(22941,0,1,23052,2693.6,5855.77,-15.619,6.08815,1,60000),
(22941,0,1,23052,2687.63,5835.82,-15.0111,0.0128777,1,60000),
(22941,0,1,23052,2684.6,5857.13,-15.3336,6.09198,1,60000),
(22941,0,1,23053,2685.47,5843.79,-15.2915,6.21819,1,60000),
(22941,0,1,23053,2673.78,5845.84,-15.3322,6.20693,1,60000),
(22941,0,1,23053,2682.2,5837.67,-15.1666,6.27794,1,60000),
(22941,0,1,23053,2670.34,5853.09,-15.42,6.1482,1,60000),
(22941,0,1,23052,2677.16,5857.23,-15.1273,6.10371,1,60000),
(22941,0,1,23053,2682.67,5850.27,-15.303,6.15895,1,60000),
(22941,0,1,23053,2689.86,5859.69,-15.7386,6.05708,1,60000),
(22941,0,1,23052,2678.95,5845.08,-15.3451,6.21022,1,60000),
(22941,0,1,23053,2681.09,5862.08,-15.4749,6.05381,1,60000);
-- Vim'gol's Circle Summon Visual Bunny (TDB spawn; free guid here).
DELETE FROM `creature` WHERE `guid`=76310;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(76310,23081,530,3522,0,'0',0,0,0,-1,0,0,3279.73,4640.09,216.526,4.08274,120,0,0,1,0,0,0,0,0,0,0,'',0);

-- ---------------------------------------------------------------------------------------------
-- 5) Gossip (options a quest needs, duplicates).
-- ---------------------------------------------------------------------------------------------
-- Rally Zapnabber: TDB texts, the old-location option only once, the duplicate 'Jagged Ridge' entry hidden,
-- and each destination only while its test-flight quest is taken (or rewarded, for the return trips).
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=19667 WHERE `MenuId`=8304 AND `OptionIndex`=0;
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=19671 WHERE `MenuId`=8304 AND `OptionIndex`=1;
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=19668 WHERE `MenuId`=8304 AND `OptionIndex`=2;
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=19669 WHERE `MenuId`=8304 AND `OptionIndex`=3;
UPDATE `gossip_menu_option` SET `OptionText`='I want to fly to an old location!', `OptionBroadcastTextId`=19735 WHERE `MenuId`=8304 AND `OptionIndex`=4;
UPDATE `gossip_menu_option` SET `OptionType`=0, `OptionNpcFlag`=0 WHERE `MenuId`=8304 AND `OptionIndex`=5;
UPDATE `gossip_menu_option` SET `OptionType`=0, `OptionNpcFlag`=0 WHERE `MenuId`=8455 AND `OptionIndex`=0;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup` IN (8304,8455) AND `SourceEntry` IN (1,2,3);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,8304,1,0,0,9,0,10710,0,0,0,0,0,'','Rally Zapnabber - Singing Ridge while The Singing Ridge is taken'),
(15,8304,1,0,0,1,0,37108,0,0,1,0,0,'','Rally Zapnabber - Singing Ridge without Zephyrium Charged'),
(15,8304,2,0,0,9,0,10711,0,0,0,0,0,'','Rally Zapnabber - Razaan''s Landing while Razaan''s Landing is taken'),
(15,8304,2,0,0,1,0,37108,0,0,1,0,0,'','Rally Zapnabber - Razaan''s Landing without Zephyrium Charged'),
(15,8304,3,0,0,9,0,10712,0,0,0,0,0,'','Rally Zapnabber - Ruuan while Ruuan Weald is taken'),
(15,8304,3,0,0,1,0,37108,0,0,1,0,0,'','Rally Zapnabber - Ruuan without Zephyrium Charged'),
(15,8455,1,0,0,8,0,10710,0,0,0,0,0,'','Rally Zapnabber - back to Singing Ridge after The Singing Ridge'),
(15,8455,1,0,0,1,0,37108,0,0,1,0,0,'','Rally Zapnabber - back to Singing Ridge without Zephyrium Charged'),
(15,8455,2,0,0,8,0,10711,0,0,0,0,0,'','Rally Zapnabber - back to Razaan''s Landing after Razaan''s Landing'),
(15,8455,2,0,0,1,0,37108,0,0,1,0,0,'','Rally Zapnabber - back to Razaan''s Landing without Zephyrium Charged'),
(15,8455,3,0,0,8,0,10712,0,0,0,0,0,'','Rally Zapnabber - Ruuan Weald after Ruuan Weald'),
(15,8455,3,0,0,1,0,37108,0,0,1,0,0,'','Rally Zapnabber - Ruuan Weald without Zephyrium Charged');
-- Skyguard Handler Irena: second copy of the Blackwind Landing ride (no Honored check) hidden.
UPDATE `gossip_menu_option` SET `OptionType`=0, `OptionNpcFlag`=0 WHERE `MenuId`=8718 AND `OptionIndex`=1;
-- Fizit 'Doc' Clocktock (Toshley's Station inn): second 'Make this inn your home' hidden.
UPDATE `gossip_menu_option` SET `OptionType`=0, `OptionNpcFlag`=0 WHERE `MenuId`=8375 AND `OptionIndex`=1;

-- ---------------------------------------------------------------------------------------------
-- 6) Templates (TDB values).
-- ---------------------------------------------------------------------------------------------
-- Apexis Guardian 22275 carried IMMUNE_TO_PC (320 -> 64), so the Apexis guardian fight could not start.
UPDATE `creature_template` SET `unit_flags`=64 WHERE `entry`=22275;
-- Sai'kkal the Elder 22932 (Skyguard quest giver) had faction 7 (creature) instead of 190.
UPDATE `creature_template` SET `faction`=190, `unit_flags`=2 WHERE `entry`=22932;
-- Cave Bat 22046: garbled flag mask 0x1FFFF40 (stunned, pacified, etc.) -> TDB 0x2000040.
UPDATE `creature_template` SET `unit_flags`=33554496 WHERE `entry`=22046;

-- ---------------------------------------------------------------------------------------------
-- 7) Sniff leftovers: static copies of objects and NPCs that the scripts above now summon.
-- ---------------------------------------------------------------------------------------------
-- Collection of Souls (Razaan's chest), Maggoc's Treasure Chest, Slaag's Standard, Vim'gol's Vile Grimoire.
DELETE FROM `gameobject` WHERE `guid` IN (37366,216150,216146,216149) AND `id` IN (185033,185569,185574,185562);
-- Summoned Wrath Hound (Baelmon's summon) and Wrangled Aether Rays (the wrangling quest's summons).
DELETE FROM `creature` WHERE `guid` IN (315481,356517,356519,356520) AND `id` IN (21837,23343);
DELETE FROM `creature_addon` WHERE `guid` IN (315481,356517,356519,356520);
