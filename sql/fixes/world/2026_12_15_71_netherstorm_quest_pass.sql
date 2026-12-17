-- Netherstorm quest pass (Herald, 2026-12-15). Every Netherstorm quest (QuestSortID 3523) plus the
-- quests started by Netherstorm NPCs, checked against TDB 8.3.7 with Four's zone checklist:
-- drop rates, quest chains, starters, scripts, gossip, summoned bosses and sniff leftovers.

-- ---------------------------------------------------------------------------------------------
-- 1) Drop rates. Quest items from common mobs go to 50% when lower (rows already above 50% stay);
--    items whose only source is one named mob go to 100%.
-- ---------------------------------------------------------------------------------------------
-- Mana Wraith Essence 10224: 34% on Mana Wraith.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=28527 AND `Entry`=18864 AND `Reference`=0 AND `Chance`<50;
-- Flaming Torch 10233: 46% on Sunfury Flamekeeper.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=28550 AND `Entry`=20221 AND `Reference`=0 AND `Chance`<50;
-- Sunfury disguise 10197: robes 4%, gloves 7%, medallion 6% (TDB 100%).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=28635 AND `Entry`=20134 AND `Reference`=0 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=28636 AND `Entry`=20136 AND `Reference`=0 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=28637 AND `Entry`=18850 AND `Reference`=0 AND `Chance`<50;
-- Flawless Crystal Shard 10300: 16-24% on the disembodied draenei.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=29216 AND `Entry` IN (21058,18872,18873) AND `Reference`=0 AND `Chance`<50;
-- Ethereum Essence 10385: 2-11% on the Ethereum.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=29482 AND `Entry` IN (20770,20452,20453,20456,20458,20459,20854,20474) AND `Reference`=0 AND `Chance`<50;
-- Sunfury Briefings 10328: military 2-6%, arcane 5%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=29545 AND `Entry` IN (20140,20207) AND `Reference`=0 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=29546 AND `Entry`=20139 AND `Reference`=0 AND `Chance`<50;
-- Prepared Ethereum Wrapping 10405: 6-7% on Ethereum Archon and Overlord.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=29591 AND `Entry` IN (20458,20459) AND `Reference`=0 AND `Chance`<50;
-- Orders From Kael'thas 10432: 12-24% on the Socrethar camp.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=29797 AND `Entry` IN (20326,18860,20285) AND `Reference`=0 AND `Chance`<50;
-- Fragment of Dimensius 10437: 31-32% on Unstable Voidwraith and Voidshrieker.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=29822 AND `Entry` IN (18869,18870) AND `Reference`=0 AND `Chance`<50;
-- Bloodgem Shard (used for Bloodgem Crystals 10204, not an objective): 27% on Sunfury Magister.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=28452 AND `Entry`=18855 AND `Reference`=0 AND `Chance`<50;
-- Mark of the Nexus-King and Evidence from Alpha (Ameer's Bash'ir quests): 24-28% on the freed Ethereum Prisoners.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31941 AND `Entry`=20889 AND `Reference`=0 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=32061 AND `Entry`=20889 AND `Reference`=0 AND `Chance`<50;
-- Missing sources (TDB has them): Sunfury Guardsman Medallion on Sunfury Arch Mage, Ethereum Essence on Nexus-King Salhadaar.
DELETE FROM `creature_loot_template` WHERE (`Entry`,`Item`) IN ((20135,28637),(20454,29482));
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(20135,28637,0,50,1,1,0,1,1,'Sunfury Arch Mage - Sunfury Guardsman Medallion (10197)'),
(20454,29482,0,50,1,1,0,1,1,'Nexus-King Salhadaar - Ethereum Essence (10385)');
-- Single named sources (TDB 100%): Vargoth's Staff (Ekkorash), Sigil of Krasus (Maryana), B'naar Personnel Roster
-- (Arathyn), Heliotrope Oculus (Marathelle), Stone of Glacius (Kanthin), Apex's Crystal Focus, Arklon Crystal Artifact
-- (Pentatharon), Ata'mal Crystal (Culuthas), Raw Farahlite and Farahlite Core (Cragskaar), Annals of Kirin'Var
-- (Dathric), the three Manaforge access crystals (Theredis, Seylanna, Azarad), Socrethar's Stone halves (Morug,
-- Silroth), The Warden's Key (Icoshock). Ours had them at 7-99%.
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=28292 AND `Entry`=19493 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=28368 AND `Entry`=19593 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=28376 AND `Entry`=19635 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=28475 AND `Entry`=19926 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=28479 AND `Entry`=19657 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=28786 AND `Entry`=19940 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=28829 AND `Entry`=20215 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=29026 AND `Entry`=20138 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=29163 AND `Entry`=20202 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=29164 AND `Entry`=20202 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=29331 AND `Entry`=19543 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=29366 AND `Entry`=20416 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=29396 AND `Entry`=20397 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=29411 AND `Entry`=20685 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=29624 AND `Entry`=20800 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=29625 AND `Entry`=20801 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=29742 AND `Entry`=20770 AND `Reference`=0;

-- ---------------------------------------------------------------------------------------------
-- 2) Quest chains copied from TDB 8.3.7 (every TDB prerequisite; ours-only prerequisites where TDB has none stay).
-- ---------------------------------------------------------------------------------------------
UPDATE `quest_template_addon` SET `PrevQuestID`=10174 WHERE `ID`=10185;  -- A Fate Worse Than Death after Curse of the Violet Tower
UPDATE `quest_template_addon` SET `PrevQuestID`=10186 WHERE `ID`=10203;  -- Invaluable Asset Zapping after You're Hired!
UPDATE `quest_template_addon` SET `PrevQuestID`=10189 WHERE `ID`=10204;  -- Bloodgem Crystals after Manaforge B'naar
UPDATE `quest_template_addon` SET `PrevQuestID`=10265 WHERE `ID`=10206;  -- Pick Your Part after Consortium Crystal Collection
UPDATE `quest_template_addon` SET `PrevQuestID`=10203 WHERE `ID`=10221;  -- Dr. Boom! after Invaluable Asset Zapping
UPDATE `quest_template_addon` SET `PrevQuestID`=10192 WHERE `ID`=10233;  -- Torching Sunfury Hold after Krasus's Compendium
UPDATE `quest_template_addon` SET `PrevQuestID`=10313 WHERE `ID`=10246;  -- Attack on Manaforge Coruu after Measuring Warp Energies
UPDATE `quest_template_addon` SET `PrevQuestID`=-10855 WHERE `ID`=10850; -- Nether Gas In a Fel Fire Engine while Fel Reavers, No Thanks! is in the log
UPDATE `quest_template_addon` SET `PrevQuestID`=10970 WHERE `ID`=10971;  -- Ethereum Secrets after A Mission of Mercy
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10263 WHERE `ID` IN (10263,10264); -- the two Assisting the Consortium versions
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10183 WHERE `ID`=11040; -- Parts for the Rocket-Chief

-- ---------------------------------------------------------------------------------------------
-- 3) Starters. Dump copies where a quest's ender also offered it although TDB has another (spawned) giver.
-- ---------------------------------------------------------------------------------------------
-- Rocket-Chief Fuselage 19570 (Warn Area 52! 10237 -> Mama Wheeler, Back to the Chief! 10249 -> Doctor Vomisa,
-- Breaking Down Netherock 10701 -> Wanted poster), Mark V 19578 (10191 -> 19589), Lead Engineer 19634 (10203 -> Fuselage),
-- 19644 (Curse of the Violet Tower 10174 -> Ravandwyr), 19645 (WANTED: Annihilator Servo! 10261 -> Wanted poster),
-- 19709 (10225 -> Fuselage), Mama Wheeler 19728 (10333 -> 19645), Doctor Vomisa 19832 (10247 -> Fuselage),
-- 20281 (Drijya Needs Your Help 10311 -> 20066).
DELETE FROM `creature_queststarter` WHERE (`id`,`quest`) IN ((19570,10237),(19570,10249),(19570,10701),(19578,10191),(19634,10203),(19644,10174),(19645,10261),(19709,10225),(19728,10333),(19832,10247),(20281,10311));

-- ---------------------------------------------------------------------------------------------
-- 4) Scripts copied from TDB 8.3.7 (SmartAI rows, action lists, conditions). Spells missing from the
--    8.3.7 client are replaced by what they did.
--    * Shutting Down Manaforge B'naar / Coruu / Duro / Ara (Aldor and Scryer versions): the four control
--      consoles had no script, so <Begin emergency shutdown> did nothing. They now start the shutdown
--      (console NPC, technicians, kill credit) as in TDB.
--    * The Flesh Lies... 10345: burning a Withered Corpse with the Protectorate Igniter gave no credit.
--      Now credit + Charred Remains; walking close to an unburnt corpse can burst out a Parasitic Fleshbeast.
--    * Escape from the Staging Grounds 10425: the Captured Protectorate Vanguard escort gives its credit.
--    * You, Robot 10248: Negatron gives credit when he dies.
--    * Ravandwyr: "I've lost Archmage Vargoth's Staff" now gives a new staff (the summon spell is missing,
--      so it adds the item directly).
--    * Kirin'Var ghosts (Dathric, Luminrath, Frostweaver, Belmara), Netherologist Coppernickels' walk,
--      Wind Trader Marid (Nether-Stalkers on aggro), Nexus-King Salhadaar, Warp Chaser / Zeppit (Warp Chaser
--      Blood), Inactive Fel Reaver.
-- ---------------------------------------------------------------------------------------------
DELETE FROM `smart_scripts` WHERE `entryorguid`=18884 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18884,0,0,0,11,0,100,0,0,0,0,0,0,'',11,32942,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warp Chaser - On Respawn - Cast \'Phasing Invisibility\' (Phase 32) (No Repeat)'),
(18884,0,1,0,0,0,100,0,500,2000,7000,15000,0,'',11,37417,0,0,0,0,0,2,0,0,0,0,0,0,0,'Warp Chaser - In Combat - Cast \'Warp Charge\' (Phase 32) (No Repeat)'),
(18884,0,2,0,0,0,100,0,3000,5000,10000,15000,0,'',11,32739,0,0,0,0,0,2,0,0,0,0,0,0,0,'Warp Chaser - In Combat - Cast \'Venomous Bite\' (Phase 32) (No Repeat)'),
(18884,0,3,0,6,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,19,22484,10,0,0,0,0,0,'Warp Chaser - On Just Died - Set Data 1 1 (Phase 32) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19217 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19217,0,0,0,38,0,100,512,1,1,0,0,0,'',87,1921700,1921701,1921702,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - On Data Set - Run Script'),
(19217,0,1,2,1,0,100,512,420000,600000,420000,600000,0,'',45,1,1,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - OOC - Set Data'),
(19217,0,2,3,61,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - OOC - Set Data'),
(19217,0,3,0,61,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - OOC - Set Data'),
(19217,0,4,5,38,0,100,512,2,2,0,0,0,'',45,1,1,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - On Data Set - Set Data'),
(19217,0,5,6,61,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - On Data Set - Set Data'),
(19217,0,6,0,61,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - On Data Set - Set Data'),
(19217,0,7,8,62,0,100,0,7981,0,0,0,0,'',56,28455,1,0,0,0,0,7,0,0,0,0,0,0,0,'Ravandwyr - On Gossip Option 0 Selected - Invoker Cast Summon Archmages Staff (spell 35378 not in client: action 56 28455)'),
(19217,0,8,0,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ravandwyr - On Gossip Option 0 Selected - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19543 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19543,0,0,1,54,0,100,512,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Battle-Mage Dathric - On Just Summoned - Store Targetlist'),
(19543,0,1,2,61,0,100,512,0,0,0,0,0,'',71,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Battle-Mage Dathric - On Just Summoned - Remove Weapon'),
(19543,0,2,3,61,0,100,512,0,0,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Battle-Mage Dathric - On Just Summoned - Set Faction 7'),
(19543,0,3,4,61,0,100,512,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Battle-Mage Dathric - On Just Summoned - Set Flags Immune to NPC/PC'),
(19543,0,4,0,61,0,100,512,0,0,0,0,0,'',53,0,19543,0,0,0,0,1,0,0,0,0,0,0,0,'Battle-Mage Dathric - On Just Summoned - Start WP'),
(19543,0,5,0,40,0,100,512,5,19543,0,0,0,'',80,1954300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Battle-Mage Dathric - On Reached WP5 - Run Script'),
(19543,0,6,0,0,0,100,0,0,3000,3000,8000,0,'',11,36104,64,0,0,0,0,2,0,0,0,0,0,0,0,'Battle-Mage Dathric - In Combat - Cast \'Torrent of Flames\''),
(19543,0,7,0,0,0,100,0,0,2500,8500,12000,0,'',11,17273,64,0,0,0,0,2,0,0,0,0,0,0,0,'Battle-Mage Dathric - In Combat - Cast \'Pyroblast\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19544 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19544,0,2,3,61,0,100,512,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Luminrath - On Just Summoned - Set Flags Immune to NPC/PC'),
(19544,0,1,2,61,0,100,512,0,0,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Luminrath - On Just Summoned - Set Faction 7'),
(19544,0,0,1,54,0,100,512,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Conjurer Luminrath - On Just Summoned - Store Targetlist'),
(19544,0,3,0,61,0,100,512,0,0,0,0,0,'',53,0,19544,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Luminrath - On Just Summoned - Start WP'),
(19544,0,4,0,40,0,100,512,3,19544,0,0,0,'',80,1954400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Luminrath - On Reached WP3 - Run Script'),
(19544,0,5,0,0,0,100,0,0,2500,1000,7500,0,'',11,9532,0,0,0,0,0,2,0,0,0,0,0,0,0,'Conjurer Luminrath - In Combat - Cast \'Lightning Bolt\''),
(19544,0,6,0,0,0,100,0,0,5000,15000,30000,0,'',11,36110,64,0,0,0,0,2,0,0,0,0,0,0,0,'Conjurer Luminrath - In Combat - Cast \'Summon Dancing Sword\''),
(19544,0,7,0,0,0,100,0,0,10000,5000,15000,0,'',11,36109,0,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Luminrath - In Combat - Cast \'Blink\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19545 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19545,0,7,0,0,0,100,0,0,2500,2500,11000,0,'',11,9672,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cohlien Frostweaver - In Combat - Cast \'Frostbolt\''),
(19545,0,6,0,0,0,100,0,0,10000,2500,9500,0,'',11,11831,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cohlien Frostweaver - In Combat - Cast \'Frost Nova\''),
(19545,0,5,0,0,0,100,0,0,1000,25000,30000,0,'',11,33245,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cohlien Frostweaver - In Combat - Cast \'Ice Barrier\''),
(19545,0,4,0,40,0,100,512,6,19545,0,0,0,'',80,1954500,2,0,0,0,0,1,0,0,0,0,0,0,0,'Cohlien Frostweaver - On Reached WP6 - Run Script'),
(19545,0,0,1,54,0,100,512,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Cohlien Frostweaver - On Just Summoned - Store Targetlist'),
(19545,0,1,2,61,0,100,512,0,0,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cohlien Frostweaver - On Just Summoned - Set Faction 7'),
(19545,0,2,3,61,0,100,512,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cohlien Frostweaver - On Just Summoned - Set Flags Immune to NPC/PC'),
(19545,0,3,0,61,0,100,512,0,0,0,0,0,'',53,0,19545,0,0,0,0,1,0,0,0,0,0,0,0,'Cohlien Frostweaver - On Just Summoned - Start WP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19546 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19546,0,0,1,54,0,100,512,0,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Abjurist Belmara - On Just Summoned - Store Targetlist'),
(19546,0,1,2,61,0,100,512,0,0,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Abjurist Belmara - On Just Summoned - Set Faction 7'),
(19546,0,2,3,61,0,100,512,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Abjurist Belmara - On Just Summoned - Set Flags Immune to NPC/PC'),
(19546,0,3,0,61,0,100,512,0,0,0,0,0,'',53,0,19546,0,0,0,0,1,0,0,0,0,0,0,0,'Abjurist Belmara - On Just Summoned - Start WP'),
(19546,0,4,0,40,0,100,512,5,19546,0,0,0,'',80,1954600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Abjurist Belmara - On Reached WP5 - Run Script'),
(19546,0,5,0,4,0,100,0,0,0,0,0,0,'',11,12544,0,0,0,0,0,1,0,0,0,0,0,0,0,'Abjurist Belmara - On Aggro - Cast \'Frost Armor\''),
(19546,0,6,0,0,0,100,0,2000,5000,12000,22000,0,'',11,17740,0,0,0,0,0,1,0,0,0,0,0,0,0,'Abjurist Belmara - In Combat - Cast \'Mana Shield\''),
(19546,0,7,0,0,0,100,0,0,6000,2500,8000,0,'',11,34447,64,0,0,0,0,2,0,0,0,0,0,0,0,'Abjurist Belmara - In Combat - Cast \'Arcane Missiles\''),
(19546,0,8,0,25,0,100,512,0,0,0,0,0,'',28,12544,0,0,0,0,0,1,0,0,0,0,0,0,0,'Abjurist Belmara - On Reset - Remove Aura \'Frost Armor\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19569 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19569,0,0,0,64,0,100,0,0,0,0,0,0,'',54,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Gossip Hello - Pause Waypoint'),
(19569,0,1,0,25,0,100,0,0,0,0,0,0,'',53,0,19569,1,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Reset - Start Waypoint'),
(19569,0,2,0,40,0,100,0,1,19569,0,0,0,'',80,1956900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Waypoint 1 Reached - Run Script'),
(19569,0,3,0,40,0,100,0,7,19569,0,0,0,'',80,1956901,2,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Waypoint 7 Reached - Run Script'),
(19569,0,4,0,40,0,100,0,11,19569,0,0,0,'',80,1956902,2,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Waypoint 11 Reached - Run Script'),
(19569,0,5,0,40,0,100,0,14,19569,0,0,0,'',80,1956903,2,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Waypoint 14 Reached - Run Script'),
(19569,0,6,0,40,0,100,0,22,19569,0,0,0,'',80,1956904,2,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Waypoint 22 Reached - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19851 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19851,0,0,0,9,0,100,0,8,25,15000,21000,0,'',11,35570,0,0,0,0,0,2,0,0,0,0,0,0,0,'Negatron - Within 8-25 Range - Cast \'Charge\' (Phase 1) (No Repeat)'),
(19851,0,1,0,9,0,100,0,0,5,15000,21000,0,'',11,34625,0,0,0,0,0,2,0,0,0,0,0,0,0,'Negatron - Within 0-5 Range - Cast \'Demolish\' (Phase 1) (No Repeat)'),
(19851,0,2,0,0,0,100,0,15000,19000,21000,25000,0,'',11,35565,0,0,0,0,0,2,0,0,0,0,0,0,0,'Negatron - In Combat - Cast \'Earthquake\' (Phase 1) (No Repeat)'),
(19851,0,3,0,2,0,100,0,0,50,16000,22000,0,'',11,34624,0,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - Between 0-50% Health - Cast \'Frenzy\' (Phase 1) (No Repeat)'),
(19851,0,4,0,6,0,100,512,0,0,0,0,0,'',15,10248,0,0,0,0,0,7,0,0,0,0,0,0,0,'Negatron - On Just Died - Quest Credit \'You, Robot\' (Phase 1) (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20071 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20071,0,0,1,62,0,100,0,8071,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Wind Trader Marid - On Gossip Select - Set Store Targetlist'),
(20071,0,1,2,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Wind Trader Marid - On Gossip Select - Close Gossip'),
(20071,0,2,3,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Wind Trader Marid - On Gossip Select - Say Line 0'),
(20071,0,3,4,61,0,100,0,0,0,0,0,0,'',81,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Trader Marid - On Gossip Select - Set NPC Flags'),
(20071,0,4,0,61,0,100,0,0,0,0,0,0,'',53,0,20071,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Trader Marid - On Gossip Select - Start WP'),
(20071,0,5,6,40,0,100,0,10,20071,0,0,0,'',66,0,0,0,0,0,0,1,0,0,0,0,0,0,0.453786,'Wind Trader Marid - On Reached WP 10 - Set Orientation'),
(20071,0,6,7,61,0,100,0,0,0,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Trader Marid - On Reached WP 10 - Set Home Position'),
(20071,0,7,8,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Trader Marid - On Reached WP 10 - Say Line 1'),
(20071,0,8,9,61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Trader Marid - On Reached WP 10 - Set Faction'),
(20071,0,9,10,61,0,100,0,0,0,0,0,0,'',19,256,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Trader Marid - On Reached WP 10 - Set Unit Flags'),
(20071,0,10,0,61,0,100,0,0,0,0,0,0,'',8,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Trader Marid - On Reached WP 10 - Set Defensive'),
(20071,0,11,0,7,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wind Trader Marid - On Evade - Despawn'),
(20071,0,12,13,4,0,100,0,0,0,0,0,0,'',12,20101,1,60000,1,0,0,8,0,0,0,4322.22,2148.11,124.918,4.01426,'Wind Trader Marid - On Aggro - Summon Netherstalkwe'),
(20071,0,13,0,61,0,100,0,0,0,0,0,0,'',12,20101,1,60000,1,0,0,8,0,0,0,4327.58,2133.33,126.497,3.50811,'Wind Trader Marid - On Aggro - Summon Netherstalkwe');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20454 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20454,0,0,1,1,3,100,513,1000,1000,1000,1000,0,'',19,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Out of Combat - Remove Flag Not Selectable (Phase 4) (No Repeat)'),
(20454,0,1,2,61,0,100,513,1000,1000,1000,1000,0,'',2,1796,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Out of Combat - Set Faction 1796 (Phase 4) (No Repeat)'),
(20454,0,2,0,61,0,100,513,1,1,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Out of Combat - Say Line 0 (Phase 4)'),
(20454,0,3,0,0,0,100,0,5000,10000,15000,25000,0,'',11,36533,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - In Combat - Cast \'Gravity Flux\''),
(20454,0,4,5,2,0,100,1,5,25,0,0,0,'',11,36848,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Between 5-25% Health - Cast \'Mirror Image\' (No Repeat)'),
(20454,0,5,0,61,0,100,0,5,25,0,0,0,'',11,36847,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - Between 5-25% Health - Cast \'Mirror Image\' (No Repeat)'),
(20454,0,6,0,0,0,100,0,15000,25000,10000,30000,0,'',11,36527,0,0,0,0,0,5,0,0,0,0,0,0,0,'Nexus-King Salhadaar - In Combat - Cast \'Stasis\''),
(20454,0,7,8,7,0,100,512,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - On Evade - Set Faction 35'),
(20454,0,8,10,61,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,11,21425,20,0,0,0,0,0,'Nexus-King Salhadaar - On Evade - Set Data 1 1'),
(20454,0,9,0,38,0,100,512,1,1,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - On Data Set 1 1 - Increment Phase'),
(20454,0,10,0,61,0,100,512,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - On Evade - Set Event Phase 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20561 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20561,0,1,2,61,0,100,0,35372,0,0,0,0,'',50,184445,60,0,0,0,0,1,0,0,0,0,0,0,0,'Withered Corpse - On Spellhit \'Protectorate Igniter\' - Summon Gameobject \'Charred Remains\' (spell 35374 not in client: action 50 184445)'),
(20561,0,0,1,8,0,100,0,35372,0,0,0,0,'',33,20561,0,0,0,0,0,7,0,0,0,0,0,0,0,'Withered Corpse - On Spellhit \'Protectorate Igniter\' - Quest Credit \'The Flesh Lies...\'\''),
(20561,0,5,0,61,0,100,0,0,4,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Withered Corpse - Within 0-4 Range Out of Combat LoS - Despawn In 1000 ms'),
(20561,0,4,5,61,0,100,0,0,4,0,0,0,'',11,35309,0,0,0,0,0,1,0,0,0,0,0,0,0,'Withered Corpse - Within 0-4 Range Out of Combat LoS - Cast \'Bloody Explosion\''),
(20561,0,3,4,10,0,100,1,0,4,0,0,0,'',12,20335,3,120000,0,0,0,1,0,0,0,0,0,0,0,'Withered Corpse - Within 0-4 Range Out of Combat LoS - Summon Creature \'Parasitic Fleshbeast\''),
(20561,0,2,0,61,0,100,0,35372,0,0,0,0,'',51,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Withered Corpse - On Spellhit \'Protectorate Igniter\' - Kill Target');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20763 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20763,0,0,1,19,0,100,0,10425,0,0,0,0,'',1,0,0,0,0,0,0,21,10,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Quest \'Escape from the Staging Grounds\' Taken - Say Line 0'),
(20763,0,1,2,61,0,100,512,10425,0,0,0,0,'',53,0,20763,0,0,0,2,1,0,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Quest \'Escape from the Staging Grounds\' Taken - Start Waypoint'),
(20763,0,2,14,61,0,100,512,10425,0,0,0,0,'',64,1,0,0,0,0,0,21,10,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Quest \'Escape from the Staging Grounds\' Taken - Store Targetlist'),
(20763,0,7,0,40,0,100,512,16,20763,0,0,0,'',54,4000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Waypoint 16 Reached - Pause Waypoint'),
(20763,0,8,10,40,0,100,512,17,20763,0,0,0,'',15,10425,0,0,0,0,0,12,1,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Waypoint 17 Reached - Quest Credit \'Escape from the Staging Grounds\''),
(20763,0,9,0,6,0,100,512,0,0,0,0,0,'',6,10425,0,0,0,0,0,12,1,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Just Died - Fail Quest \'Escape from the Staging Grounds\''),
(20763,0,10,0,61,0,100,512,17,20763,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Waypoint 17 Reached - Say Line 1'),
(20763,0,11,12,40,0,100,0,18,20763,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Waypoint 18 Reached - Say Line 2'),
(20763,0,12,13,61,0,100,0,18,20763,0,0,0,'',11,35517,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Waypoint 18 Reached - Cast \'Teleport\''),
(20763,0,13,0,61,0,100,512,18,20763,0,0,0,'',41,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Waypoint 18 Reached - Despawn In 3000 ms'),
(20763,0,14,0,61,0,100,512,10425,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Quest \'Escape from the Staging Grounds\' Taken - Set Npc Flag '),
(20763,0,15,0,11,0,100,512,0,0,0,0,0,'',81,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Captured Protectorate Vanguard - On Respawn - Set Npc Flag Questgiver');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21425 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21425,0,0,0,54,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,21,20,0,0,0,0,0,0,'Nexus-King Salhadaar - On Just Summoned - Start Attacking'),
(21425,0,1,0,38,0,100,512,1,1,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nexus-King Salhadaar - On Data Set 1 1 - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22293 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22293,0,0,0,20,0,100,512,10850,0,0,0,0,'',80,2229300,0,0,0,0,0,1,0,0,0,0,0,0,0,'Inactive Fel Reaver - On Quest complete - Action list');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22484 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22484,0,0,0,38,0,100,0,1,1,0,0,0,'',11,39244,0,0,0,0,0,21,10,0,0,0,0,0,0,'Zeppit - On Data Set 1 1 - Cast \'Gather Warp Chaser Blood\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=183770 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(183770,1,8,0,61,0,100,0,0,0,0,0,0,'',78,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'B\'naar Control Console - On Data Set - Reset Scripts'),
(183770,1,7,8,61,0,100,0,0,0,0,0,0,'',45,7,7,0,0,0,0,19,20209,0,0,0,0,0,0,'Ara Control Console - On Data Set - Set Data'),
(183770,1,6,7,61,0,100,0,0,0,0,0,0,'',1,5,0,0,0,0,0,19,20209,0,0,0,0,0,0,'B\'naar Control Console - On Data Set - Say'),
(183770,1,5,6,38,0,100,0,1,1,2000,2000,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'B\'naar Control Console - On Data Set - Fail Quest'),
(183770,1,4,0,61,0,100,0,0,0,0,0,0,'',80,18377000,2,0,0,0,0,1,0,0,0,0,0,0,0,'B\'naar Control Console - Linked with previous event - Run Script'),
(183770,1,3,4,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'B\'naar Control Console - Linked with previous event - Close Gossip'),
(183770,1,2,3,61,0,100,0,0,0,0,0,0,'',100,1,0,0,0,0,0,19,20209,0,0,0,0,0,0,'B\'naar Control Console - Linked with previous event - Send Targetlist to B\'naar Control Console'),
(183770,1,1,2,61,0,100,0,0,0,0,0,0,'',12,20209,1,120000,0,0,0,8,0,0,0,2918.95,4189.98,161.88,0.34,'B\'naar Control Console - Linked with previous event - Summon B\'naar Control Console'),
(183770,1,0,1,62,0,100,0,8036,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'B\'naar Control Console - On Gossip Option Select - Store Target List');
DELETE FROM `smart_scripts` WHERE `entryorguid`=183956 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(183956,1,8,0,61,0,100,0,0,0,0,0,0,'',78,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coruu Control Console - On Data Set - Reset Scripts'),
(183956,1,7,8,61,0,100,0,0,0,0,0,0,'',45,7,7,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console - On Data Set - Set Data'),
(183956,1,6,7,61,0,100,0,0,0,0,0,0,'',1,5,0,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console - On Data Set - Say'),
(183956,1,5,6,38,0,100,0,1,1,2000,2000,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coruu Control Console - On Data Set - Fail Quest'),
(183956,1,4,0,61,0,100,0,0,0,0,0,0,'',80,18395600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Coruu Control Console - Linked with previous event - Run Script'),
(183956,1,3,4,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Coruu Control Console - Linked with previous event - Close Gossip'),
(183956,1,2,3,61,0,100,0,0,0,0,0,0,'',100,1,0,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console - Linked with previous event - Send Targetlist to Coruu Control Console'),
(183956,1,1,2,61,0,100,0,0,0,0,0,0,'',12,20417,1,120000,0,0,0,8,0,0,0,2426.77,2750.38,133.24,2.14,'Coruu Control Console - Linked with previous event - Summon Coruu Control Console'),
(183956,1,0,1,62,0,100,0,8113,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Coruu Control Console - On Gossip Option Select - Store Target List');
DELETE FROM `smart_scripts` WHERE `entryorguid`=184311 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184311,1,8,0,61,0,100,0,0,0,0,0,0,'',78,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Duru Control Console - On Data Set - Reset Scripts'),
(184311,1,7,8,61,0,100,0,0,0,0,0,0,'',45,7,7,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console - On Data Set - Set Data'),
(184311,1,6,7,61,0,100,0,0,0,0,0,0,'',1,5,0,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console - On Data Set - Say'),
(184311,1,5,6,38,0,100,0,1,1,2000,2000,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Duru Control Console - On Data Set - Fail Quest'),
(184311,1,4,0,61,0,100,0,0,0,0,0,0,'',80,18431100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Duru Control Console - Linked with previous event - Run Script'),
(184311,1,3,4,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Duru Control Console - Linked with previous event - Close Gossip'),
(184311,1,2,3,61,0,100,0,0,0,0,0,0,'',100,1,0,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console - Linked with previous event - Send Targetlist to Duru Control Console'),
(184311,1,1,2,61,0,100,0,0,0,0,0,0,'',12,20418,1,120000,0,0,0,8,0,0,0,2976.48,2183.29,163.2,1.85,'Duru Control Console - Linked with previous event - Summon Duru Control Console'),
(184311,1,0,1,62,0,100,0,8115,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Duru Control Console - On Gossip Option Select - Store Target List');
DELETE FROM `smart_scripts` WHERE `entryorguid`=184312 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184312,1,0,0,61,0,100,0,0,0,0,0,0,'',78,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ara Control Console - On Data Set - Reset Scripts'),
(184312,1,7,0,61,0,100,0,0,0,0,0,0,'',45,7,7,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console - On Data Set - Set Data'),
(184312,1,6,7,61,0,100,0,0,0,0,0,0,'',1,5,0,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console - On Data Set - Say'),
(184312,1,5,6,38,0,100,0,1,1,2000,2000,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ara Control Console - On Data Set - Fail Quest'),
(184312,1,4,0,61,0,100,0,0,0,0,0,0,'',80,18431200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ara Control Console - Linked with previous event - Run Script'),
(184312,1,3,4,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ara Control Console - Linked with previous event - Close Gossip'),
(184312,1,2,3,61,0,100,0,0,0,0,0,0,'',100,1,0,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console - Linked with previous event - Send Targetlist to Ara Control Console'),
(184312,1,1,2,61,0,100,0,0,0,0,0,0,'',12,20440,1,120000,0,0,0,8,0,0,0,4013.71,4028.76,192.1,1.25,'Ara Control Console - Linked with previous event - Summon Ara Control Console'),
(184312,1,0,1,62,0,100,0,8116,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ara Control Console - On Gossip Option Select - Store Target List');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1921700 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1921700,9,0,0,0,0,100,0,4000,4000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 1 - Say Line 0'),
(1921700,9,1,0,0,0,100,0,4000,4000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 1 - Say Line 1'),
(1921700,9,2,0,0,0,100,0,2000,2000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 1 - Say Line 3'),
(1921700,9,3,0,0,0,100,0,2000,2000,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 1 - Say Line 4'),
(1921700,9,4,0,0,0,100,0,2000,2000,0,0,0,'',11,34326,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 1 - Cast Frost Nova'),
(1921700,9,5,0,0,0,100,0,2000,2000,0,0,0,'',45,3,3,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - Script 1 - Set Data Irradiated Worker'),
(1921700,9,6,0,0,0,100,0,3000,3000,0,0,0,'',1,3,0,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - Script 1 - Say Line 3 on Irradiated Worker'),
(1921700,9,7,0,0,0,100,0,1000,1000,0,0,0,'',5,11,0,0,0,0,0,9,19610,0,20,0,0,0,0,'Ravandwyr - Script 1 - Play Emote OneShotLaugh'),
(1921700,9,8,0,0,0,100,0,3000,3000,0,0,0,'',1,4,0,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - Script 1 - Say Line 4 on Irradiated Worker'),
(1921700,9,9,0,0,0,100,0,4000,4000,0,0,0,'',5,11,0,0,0,0,0,9,19610,0,20,0,0,0,0,'Ravandwyr - Script 1 - Play Emote OneShotLaugh'),
(1921700,9,10,0,0,0,100,0,1000,1000,0,0,0,'',1,5,0,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - Script 1 - Say Line 5 on Irradiated Worker'),
(1921700,9,11,0,0,0,100,0,2000,2000,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 1 - Say Line 5'),
(1921700,9,12,0,0,0,100,0,3000,3000,0,0,0,'',5,4,0,0,0,0,0,9,19610,0,20,0,0,0,0,'Ravandwyr - Script 1 - Play Emote OneShotCheer'),
(1921700,9,13,0,0,0,100,0,3000,3000,0,0,0,'',1,6,0,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - Script 1 - Say Line 6'),
(1921700,9,14,0,0,0,100,0,4000,4000,0,0,0,'',45,2,2,0,0,0,0,9,19610,0,100,0,0,0,0,'Ravandwyr - Script 1 - Set Data on Irradiated Worker');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1921701 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1921701,9,0,0,0,0,100,0,4000,4000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 2 - Say Line 0'),
(1921701,9,1,0,0,0,100,0,4000,4000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 2 - Say Line 1'),
(1921701,9,2,0,0,0,100,0,2000,2000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 2 - Say Line 3'),
(1921701,9,3,0,0,0,100,0,2000,2000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 2 - Say Line 2'),
(1921701,9,4,0,0,0,100,0,4000,4000,0,0,0,'',11,34656,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 2 - Cast Arcane Explosion (Cosmetic)'),
(1921701,9,5,0,0,0,100,0,1000,1000,0,0,0,'',45,1,1,0,0,0,0,19,19482,0,0,0,0,0,0,'Ravandwyr - Script 2 - Set Data Sagan'),
(1921701,9,6,0,0,0,100,0,3000,3000,0,0,0,'',1,0,0,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - Script 2 - Say Line 0 on Irradiated Worker'),
(1921701,9,7,0,0,0,100,0,5000,5000,0,0,0,'',1,1,0,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - Script 2 - Say Line 1 on Irradiated Worker'),
(1921701,9,8,0,0,0,100,0,5000,5000,0,0,0,'',45,2,2,0,0,0,0,19,19482,0,0,0,0,0,0,'Ravandwyr - Script 2 - Set Data Sagan'),
(1921701,9,9,0,0,0,100,0,2000,2000,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 2 - Say Line 5'),
(1921701,9,10,0,0,0,100,0,3000,3000,0,0,0,'',5,4,0,0,0,0,0,9,19610,0,20,0,0,0,0,'Ravandwyr - Script 2 - Play Emote OneShotCheer'),
(1921701,9,11,0,0,0,100,0,3000,3000,0,0,0,'',1,6,0,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - Script 2 - Say Line 6'),
(1921701,9,12,0,0,0,100,0,4000,4000,0,0,0,'',45,2,2,0,0,0,0,9,19610,0,100,0,0,0,0,'Ravandwyr - Script 2 - Set Data on Irradiated Worker');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1921702 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1921702,9,0,0,0,0,100,0,4000,4000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 3 - Say Line 0'),
(1921702,9,1,0,0,0,100,0,4000,4000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 3 - Say Line 1'),
(1921702,9,2,0,0,0,100,0,2000,2000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 3 - Say Line 3'),
(1921702,9,3,0,0,0,100,0,2000,2000,0,0,0,'',1,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 3 - Say Line 6'),
(1921702,9,4,0,0,0,100,0,4000,4000,0,0,0,'',11,29389,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 3 - Cast Firebreathing'),
(1921702,9,5,0,0,0,100,0,2000,2000,0,0,0,'',1,7,0,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - Script 3 - Say Line 7 on Irradiated Worker'),
(1921702,9,6,0,0,0,100,0,5000,5000,0,0,0,'',1,8,0,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - Script 3 - Say Line 8 on Irradiated Worker'),
(1921702,9,7,0,0,0,100,0,2000,2000,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ravandwyr - Script 3 - Say Line 5'),
(1921702,9,8,0,0,0,100,0,3000,3000,0,0,0,'',5,4,0,0,0,0,0,9,19610,0,20,0,0,0,0,'Ravandwyr - Script 3 - Play Emote OneShotCheer'),
(1921702,9,9,0,0,0,100,0,3000,3000,0,0,0,'',1,6,0,0,0,0,0,10,57277,19610,0,0,0,0,0,'Ravandwyr - Script 3 - Say Line 6'),
(1921702,9,10,0,0,0,100,0,4000,4000,0,0,0,'',45,2,2,0,0,0,0,9,19610,0,100,0,0,0,0,'Ravandwyr - Script 3 - Set Data on Irradiated Worker');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1954300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1954300,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.53786,'Battle-Mage Dathric - Script - Set Orientation'),
(1954300,9,1,0,0,0,100,0,3000,3000,0,0,0,'',5,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Battle-Mage Dathric - Script - Play Emote Use_standing'),
(1954300,9,2,0,0,0,100,0,5000,5000,0,0,0,'',5,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Battle-Mage Dathric - Script - Play Emote none'),
(1954300,9,3,0,0,0,100,0,0,0,0,0,0,'',71,0,0,18983,0,0,0,1,0,0,0,0,0,0,0,'Battle-Mage Dathric - Script - Equip Item'),
(1954300,9,4,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Battle-Mage Dathric - Script - Say Line'),
(1954300,9,5,0,0,0,100,0,0,0,0,0,0,'',33,19549,0,0,0,0,0,12,1,0,0,0,0,0,0,'Battle-Mage Dathric - Script - Give Kill Credit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1954400 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1954400,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.9619,'Conjurer Luminrath - Script - Set Orientation'),
(1954400,9,1,0,0,0,100,0,5000,5000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Luminrath - Script - Say Line'),
(1954400,9,2,0,0,0,100,0,0,0,0,0,0,'',5,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Luminrath - Script - Play Emote Use_standing'),
(1954400,9,3,0,0,0,100,0,5000,5000,0,0,0,'',5,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Luminrath - Script - Play Emote none'),
(1954400,9,4,0,0,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Luminrath - Script - Say Line 2'),
(1954400,9,5,0,0,0,100,0,0,0,0,0,0,'',36,19580,0,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Luminrath - Script - Change Entry to Luminrath with Cape'),
(1954400,9,6,0,0,0,100,0,0,0,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Conjurer Luminrath - Script - Set Faction'),
(1954400,9,7,0,0,0,100,0,0,0,0,0,0,'',33,19548,0,0,0,0,0,12,1,0,0,0,0,0,0,'Conjurer Luminrath - Script - Give Kill Credit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1954500 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1954500,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,1.90241,'Cohlien Frostweaver - Script - Set Orientation'),
(1954500,9,1,0,0,0,100,0,3000,3000,0,0,0,'',5,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cohlien Frostweaver - Script - Play Emote Use_standing'),
(1954500,9,2,0,0,0,100,0,3000,3000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cohlien Frostweaver - Script - Say Line'),
(1954500,9,3,0,0,0,100,0,0,0,0,0,0,'',5,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cohlien Frostweaver - Script - Play Emote none'),
(1954500,9,4,0,0,0,100,0,0,0,0,0,0,'',36,19579,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cohlien Frostweaver - Script - Change Entry to Cohlien Frostweaver with Hat'),
(1954500,9,5,0,0,0,100,0,0,0,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cohlien Frostweaver - Script - Set Faction'),
(1954500,9,6,0,0,0,100,0,0,0,0,0,0,'',33,19550,0,0,0,0,0,12,1,0,0,0,0,0,0,'Cohlien Frostweaver - Script - Give Kill Credit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1954600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1954600,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.01426,'Abjurist Belmara - Script - Set Orientation'),
(1954600,9,1,0,0,0,100,0,3000,3000,0,0,0,'',5,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'Abjurist Belmara - Script - Play Emote Use_standing'),
(1954600,9,2,0,0,0,100,0,3000,3000,0,0,0,'',5,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Abjurist Belmara - Script - Play Emote none'),
(1954600,9,3,0,0,0,100,0,0,0,0,0,0,'',71,0,0,12742,0,0,0,1,0,0,0,0,0,0,0,'Abjurist Belmara - Script - Equip Item'),
(1954600,9,4,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Abjurist Belmara - Script - Say Line'),
(1954600,9,5,0,0,0,100,0,0,0,0,0,0,'',33,19547,0,0,0,0,0,12,1,0,0,0,0,0,0,'Abjurist Belmara - Script - Give Kill Credit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1956900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1956900,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.74424,'Netherologist Coppernickels - On Script - Set Orientation 0.74424'),
(1956900,9,1,0,0,0,100,0,0,0,0,0,0,'',54,45000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Pause Waypoint'),
(1956900,9,2,0,0,0,100,0,20000,20000,0,0,0,'',17,133,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Set Emote State 133'),
(1956900,9,3,0,0,0,100,0,19000,19000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Set Emote State 0'),
(1956900,9,4,0,0,0,100,0,1000,1000,0,0,0,'',1,0,10000,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1956901 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1956901,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.159118,'Netherologist Coppernickels - On Script - Set Orientation 0.159118'),
(1956901,9,1,0,0,0,100,0,0,0,0,0,0,'',54,45000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Pause Waypoint'),
(1956901,9,2,0,0,0,100,0,20000,20000,0,0,0,'',17,133,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Set Emote State 133'),
(1956901,9,3,0,0,0,100,0,19000,19000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Set Emote State 0'),
(1956901,9,4,0,0,0,100,0,1000,1000,0,0,0,'',1,1,10000,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Say Line 1');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1956902 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1956902,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.81776,'Netherologist Coppernickels - On Script - Set Orientation 3.81776'),
(1956902,9,1,0,0,0,100,0,0,0,0,0,0,'',54,45000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Pause Waypoint'),
(1956902,9,2,0,0,0,100,0,20000,20000,0,0,0,'',17,133,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Set Emote State 133'),
(1956902,9,3,0,0,0,100,0,19000,19000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Set Emote State 0'),
(1956902,9,4,0,0,0,100,0,1000,1000,0,0,0,'',1,2,10000,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Say Line 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1956903 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1956903,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.200999,'Netherologist Coppernickels - On Script - Set Orientation 0.200999'),
(1956903,9,1,0,0,0,100,0,0,0,0,0,0,'',54,45000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Pause Waypoint'),
(1956903,9,2,0,0,0,100,0,20000,20000,0,0,0,'',17,133,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Set Emote State 133'),
(1956903,9,3,0,0,0,100,0,19000,19000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Set Emote State 0'),
(1956903,9,4,0,0,0,100,0,1000,1000,0,0,0,'',1,2,10000,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Say Line 2');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1956904 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1956904,9,0,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.118525,'Netherologist Coppernickels - On Script - Set Orientation 0.118525'),
(1956904,9,1,0,0,0,100,0,0,0,0,0,0,'',54,45000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Pause Waypoint'),
(1956904,9,2,0,0,0,100,0,20000,20000,0,0,0,'',17,133,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Set Emote State 133'),
(1956904,9,3,0,0,0,100,0,19000,19000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Set Emote State 0'),
(1956904,9,4,0,0,0,100,0,1000,1000,0,0,0,'',1,3,10000,0,0,0,0,1,0,0,0,0,0,0,0,'Netherologist Coppernickels - On Script - Say Line 3');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2229300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2229300,9,0,0,0,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Inactive Fel Reaver - Action list - Say text'),
(2229300,9,1,0,0,0,100,0,0,0,0,0,0,'',83,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Inactive Fel Reaver - Action list  - Remove npc flag'),
(2229300,9,2,0,0,0,100,0,0,0,0,0,0,'',89,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Inactive Fel Reaver - Action list - Random Move'),
(2229300,9,3,0,0,0,100,0,6000,6000,0,0,0,'',33,22293,0,0,0,0,0,7,0,0,0,0,0,0,0,'Inactive Fel Reaver - Action list - Give Credit'),
(2229300,9,5,0,0,0,100,0,0,0,0,0,0,'',51,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Inactive Fel Reaver - Action list - Kill Itself');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18377000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18377000,9,10,0,0,0,100,0,0,0,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'B\'naar Control Console Script - Set Flags'),
(18377000,9,9,0,0,0,100,0,0,0,0,0,0,'',45,8,8,0,0,0,0,19,20209,0,0,0,0,0,0,'B\'naar Control Console Script - Set Data B\'naar Control Console'),
(18377000,9,8,0,0,0,100,0,10000,10000,0,0,0,'',45,6,6,0,0,0,0,19,20209,0,0,0,0,0,0,'B\'naar Control Console Script - Set Data B\'naar Control Console'),
(18377000,9,7,0,0,0,100,0,20000,20000,0,0,0,'',45,5,5,0,0,0,0,19,20209,0,0,0,0,0,0,'B\'naar Control Console Script - Set Data B\'naar Control Console'),
(18377000,9,6,0,0,0,100,0,30000,30000,0,0,0,'',45,4,4,0,0,0,0,19,20209,0,0,0,0,0,0,'B\'naar Control Console Script - Set Data B\'naar Control Console'),
(18377000,9,5,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,20209,0,0,0,0,0,0,'B\'naar Control Console Script - Set Data B\'naar Control Console'),
(18377000,9,4,0,0,0,100,0,30000,30000,0,0,0,'',45,3,3,0,0,0,0,19,20209,0,0,0,0,0,0,'B\'naar Control Console Script - Set Data B\'naar Control Console'),
(18377000,9,2,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,20209,0,0,0,0,0,0,'B\'naar Control Console Script - Set Data B\'naar Control Console'),
(18377000,9,3,0,0,0,100,0,29000,29000,0,0,0,'',45,2,2,0,0,0,0,19,20209,0,0,0,0,0,0,'B\'naar Control Console Script - Set Data B\'naar Control Console'),
(18377000,9,1,0,0,0,100,0,1000,1000,0,0,0,'',45,1,1,0,0,0,0,19,20209,0,0,0,0,0,0,'B\'naar Control Console - Script - Set Data B\'naar Control Console'),
(18377000,9,0,0,0,0,100,0,0,0,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'B\'naar Control Console - Linked with previous event - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18395600 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18395600,9,14,0,0,0,100,0,0,0,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coruu Control Console Script - Set Flags'),
(18395600,9,13,0,0,0,100,0,0,0,0,0,0,'',45,8,8,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console Script - Set Data Coruu Control Console'),
(18395600,9,12,0,0,0,100,0,10000,10000,0,0,0,'',45,6,6,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console Script - Set Data Coruu Control Console'),
(18395600,9,11,0,0,0,100,0,10000,10000,0,0,0,'',45,5,5,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console Script - Set Data Coruu Control Console'),
(18395600,9,10,0,0,0,100,0,10000,10000,0,0,0,'',45,9,9,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console Script - Set Data Coruu Control Console'),
(18395600,9,9,0,0,0,100,0,10000,10000,0,0,0,'',45,4,4,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console Script - Set Data Coruu Control Console'),
(18395600,9,8,0,0,0,100,0,20000,20000,0,0,0,'',45,2,2,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console Script - Set Data Coruu Control Console'),
(18395600,9,6,0,0,0,100,0,0,0,0,0,0,'',45,3,3,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console Script - Set Data Coruu Control Console'),
(18395600,9,5,0,0,0,100,0,20000,20000,0,0,0,'',45,2,2,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console Script - Set Data Coruu Control Console'),
(18395600,9,4,0,0,0,100,0,20000,20000,0,0,0,'',45,2,2,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console Script - Set Data Coruu Control Console'),
(18395600,9,3,0,0,0,100,0,19000,19000,0,0,0,'',45,2,2,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console Script - Set Data Coruu Control Console'),
(18395600,9,2,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console Script - Set Data Coruu Control Console'),
(18395600,9,1,0,0,0,100,0,1000,1000,0,0,0,'',45,1,1,0,0,0,0,19,20417,0,0,0,0,0,0,'Coruu Control Console - Script - Set Data Coruu Control Console'),
(18395600,9,0,0,0,0,100,0,0,0,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coruu Control Console - Linked with previous event - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18431100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18431100,9,14,0,0,0,100,0,0,0,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Duru Control Console Script - Set Flags'),
(18431100,9,13,0,0,0,100,0,0,0,0,0,0,'',45,8,8,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,12,0,0,0,100,0,10000,10000,0,0,0,'',45,6,6,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,11,0,0,0,100,0,5000,5000,0,0,0,'',45,5,5,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,10,0,0,0,100,0,15000,15000,0,0,0,'',45,4,4,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,9,0,0,0,100,0,15000,15000,0,0,0,'',45,2,2,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,8,0,0,0,100,0,15000,15000,0,0,0,'',45,2,2,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,7,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,6,0,0,0,100,0,15000,15000,0,0,0,'',45,3,3,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,5,0,0,0,100,0,15000,15000,0,0,0,'',45,2,2,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,4,0,0,0,100,0,15000,15000,0,0,0,'',45,2,2,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,3,0,0,0,100,0,14000,14000,0,0,0,'',45,2,2,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,2,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console Script - Set Data Duru Control Console'),
(18431100,9,1,0,0,0,100,0,1000,1000,0,0,0,'',45,1,1,0,0,0,0,19,20418,0,0,0,0,0,0,'Duru Control Console - Script - Set Data Duru Control Console'),
(18431100,9,0,0,0,0,100,0,0,0,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Duru Control Console - Linked with previous event - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=18431200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18431200,9,14,0,0,0,100,0,0,0,0,0,0,'',104,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ara Control Console Script - Set Flags'),
(18431200,9,13,0,0,0,100,0,0,0,0,0,0,'',45,8,8,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,12,0,0,0,100,0,10000,10000,0,0,0,'',45,6,6,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,11,0,0,0,100,0,5000,5000,0,0,0,'',45,5,5,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,10,0,0,0,100,0,15000,15000,0,0,0,'',45,4,4,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,9,0,0,0,100,0,15000,15000,0,0,0,'',45,2,2,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,8,0,0,0,100,0,15000,15000,0,0,0,'',45,2,2,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,7,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,6,0,0,0,100,0,15000,15000,0,0,0,'',45,3,3,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,5,0,0,0,100,0,15000,15000,0,0,0,'',45,2,2,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,4,0,0,0,100,0,15000,15000,0,0,0,'',45,2,2,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,3,0,0,0,100,0,14000,14000,0,0,0,'',45,2,2,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,2,0,0,0,100,0,0,0,0,0,0,'',45,2,2,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console Script - Set Data Ara Control Console'),
(18431200,9,1,0,0,0,100,0,1000,1000,0,0,0,'',45,1,1,0,0,0,0,19,20440,0,0,0,0,0,0,'Ara Control Console - Script - Set Data Ara Control Console'),
(18431200,9,0,0,0,0,100,0,0,0,0,0,0,'',104,16,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ara Control Console - Linked with previous event - Run Script');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=18884 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22484 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19217 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19543 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19544 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19545 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19546 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19569 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=19851 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20071 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20454 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21425 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20561 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20763 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22293 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=183770 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=183956 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184311 AND `ScriptName`='';
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184312 AND `ScriptName`='';

-- ---------------------------------------------------------------------------------------------
-- 5) Gossip conditions (TDB).
-- ---------------------------------------------------------------------------------------------
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup` IN (8071,8207) AND `SourceEntry`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,8071,0,0,0,9,0,10273,0,0,0,0,0,'','Wind Trader Marid - business partner option while Troublesome Distractions is taken'),
(15,8207,0,0,0,2,0,29778,1,0,1,0,0,'','Professor Dabiri - option only without the Phase Disruptor'),
(15,8207,0,0,0,9,0,10438,0,0,0,0,0,'','Professor Dabiri - option while On Nethery Wings is taken');

-- ---------------------------------------------------------------------------------------------
-- 6) Sniff leftovers: static copies of NPCs that the scripts above summon.
-- ---------------------------------------------------------------------------------------------
-- The four Manaforge control console NPCs (the console object summons them when the shutdown starts),
-- Manaforge Ara's technicians, engineer and Chief Engineer Gork'lonn (the Ara console summons them),
-- a Parasitic Fleshbeast (from the corpses) and a Nether-Stalker (Wind Trader Marid's add).
DELETE FROM `creature` WHERE `guid` IN (116251,116250,123711,116249,83181,83226,83227,83228,83229,83230,83231,83232,307719,126787)
  AND `id` IN (20209,20417,20418,20440,20438,20439,20460,20335,20101);
DELETE FROM `creature_addon` WHERE `guid` IN (116251,116250,123711,116249,83181,83226,83227,83228,83229,83230,83231,83232,307719,126787);
