-- Shadowmoon Valley quest pass (Herald, 2026-12-15). Every Shadowmoon Valley quest (QuestSortID 3520) plus the
-- quests started by Shadowmoon Valley NPCs, checked against TDB 8.3.7 with Four's zone checklist:
-- drop rates, quest chains, starters, scripts, gossip, summoned bosses and sniff leftovers.
-- Marks of Sargeras and Sunfury Signets (Aldor/Scryer tokens) are left as they are.

-- ---------------------------------------------------------------------------------------------
-- 1) Drop rates. Quest items from common mobs go to 50% when lower (rows already above 50% stay);
--    items whose only source is one named mob go to 100%.
-- ---------------------------------------------------------------------------------------------
-- Coilskar Chest Key 10522: 23-47% on the Coilskar naga.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30426 AND `Entry` IN (19788,19789,19762,19767,19768,20795) AND `Reference`=0 AND `Chance`<50;
-- Lohn'goron, Bow of the Torn-heart 10537: 4-15% on the Illidari.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30451 AND `Entry` IN (21166,19799,19800,21337,19802,21656) AND `Reference`=0 AND `Chance`<50;
-- Baa'ri Tablet Fragment 10568/10683: 20% on Ashtongue Worker.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30596 AND `Entry`=21455 AND `Reference`=0 AND `Chance`<50;
-- Eclipsion Armor 10576: 2-21% on the Eclipsion.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30640 AND `Entry` IN (19792,19795,19796,19806) AND `Reference`=0 AND `Chance`<50;
-- Elemental Displacer 10585/10602: 7-14% on Deathforge Tinkerer and Smith (TDB 100%).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30672 AND `Entry` IN (19754,19756) AND `Reference`=0 AND `Chance`<50;
-- Sunfury Glaive 10587/10687: 27-30% on the demon hunter trainees.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30679 AND `Entry` IN (21179,21180) AND `Reference`=0 AND `Chance`<50;
-- Legion Teleporter Control 10589/10604: 10% on Mo'arg Weaponsmith.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30695 AND `Entry`=19755 AND `Reference`=0 AND `Chance`<50;
-- Gorefiend's Cloak 10635: 19% on Cleric of Karabor.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30799 AND `Entry`=21815 AND `Reference`=0 AND `Chance`<50;
-- Scroll of Demonic Unbanishing 10637/10688: 6-20% on Sunfury Summoner and Warlock.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30811 AND `Entry` IN (21505,21503) AND `Reference`=0 AND `Chance`<50;
-- Felfire Spleen 10660/10661: 29% on Felfire Diemetradon.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30819 AND `Entry`=21408 AND `Reference`=0 AND `Chance`<50;
-- Overdeveloped Felfire Gizzard 10677: 2% on Greater Felfire Diemetradon (TDB 100%).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30867 AND `Entry`=21462 AND `Reference`=0 AND `Chance`<50;
-- Sketh'lon Commander's Journal pages 10569/10760: 13-15% on the Dark Conclave.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31260 AND `Entry` IN (19826,19827,21386) AND `Reference`=0 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31261 AND `Entry` IN (19826,19827,21386) AND `Reference`=0 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31262 AND `Entry` IN (19826,19827,21386) AND `Reference`=0 AND `Chance`<50;
-- Illidari Tabard 10768/10775: 2-32% on the Eclipsion and Illidari (Val'zareq and Torloth included).
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31278 AND `Entry` IN (22016,22017,22018,22093,21979,22076) AND `Reference`=0 AND `Chance`<50;
-- Lianthe's Key 10778: 4-6% on Eclipsion Centurion, Archmage, Bloodwarder.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=31316 AND `Entry` IN (19792,19796,19806) AND `Reference`=0 AND `Chance`<50;
-- Netherwing Crystal 11015: 35% on Draenor Blood Terror.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=32427 AND `Entry`=23290 AND `Reference`=0 AND `Chance`<50;
-- Fel Gland 11020: 7-26% on the Netherwing Ledge wildlife.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=32502 AND `Entry` IN (21408,21864,21878,21879,21305) AND `Reference`=0 AND `Chance`<50;
-- Ata'mal Armament 11544: 7-21% on the Shadowmoon cultists.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=34500 AND `Entry` IN (22081,22082,22084) AND `Reference`=0 AND `Chance`<50;
-- Single named sources (TDB 100%): Razuun's Orders, the three medallion fragments (Haalum, Eykenen, Uylaru),
-- Sketh'lon War Totem (Asghar), Illidan's Command (Chancellor Bloodleaf, 67%), Zuluhed's Key.
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=30689 AND `Entry`=21287 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=30691 AND `Entry`=21711 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=30692 AND `Entry`=21709 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=30694 AND `Entry`=21710 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=31169 AND `Entry`=22025 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=31271 AND `Entry`=22012 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=31664 AND `Entry`=11980 AND `Reference`=0;

-- ---------------------------------------------------------------------------------------------
-- 2) Quest chains copied from TDB 8.3.7 (every TDB prerequisite; ours-only prerequisites where TDB has none stay).
-- ---------------------------------------------------------------------------------------------
-- Ashtongue (Aldor 10568-10575 / Scryer 10683-10686): the two versions of each step are one exclusive group.
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10568 WHERE `ID` IN (10568,10683);
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10571 WHERE `ID` IN (10571,10684);
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10574 WHERE `ID` IN (10574,10685);
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10575 WHERE `ID` IN (10575,10686);
UPDATE `quest_template_addon` SET `NextQuestID`=10571 WHERE `ID`=10683;
UPDATE `quest_template_addon` SET `NextQuestID`=10574 WHERE `ID`=10684;
UPDATE `quest_template_addon` SET `NextQuestID`=10575 WHERE `ID`=10685;
-- Flanis / Kagrosh: The Fate of ... and The Summoning Chamber are both needed for the next step.
UPDATE `quest_template_addon` SET `PrevQuestID`=10582, `NextQuestID`=10586, `ExclusiveGroup`=-10583 WHERE `ID` IN (10583,10585);
UPDATE `quest_template_addon` SET `PrevQuestID`=10600, `NextQuestID`=10603, `ExclusiveGroup`=-10601 WHERE `ID` IN (10601,10602);
UPDATE `quest_template_addon` SET `PrevQuestID`=11048 WHERE `ID`=10595;  -- Besieged!
-- Gorefiend divinations: all three needed; Armor after 10633, Cloak after 10644.
UPDATE `quest_template_addon` SET `PrevQuestID`=10633, `ExclusiveGroup`=-10634 WHERE `ID`=10634;
UPDATE `quest_template_addon` SET `PrevQuestID`=10644, `ExclusiveGroup`=-10634 WHERE `ID`=10635;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=-10634 WHERE `ID`=10636;
-- The Hermit Smith (two versions) and the Lexicon / Loam / Tear chain.
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10662 WHERE `ID`=10662;
UPDATE `quest_template_addon` SET `PrevQuestID`=10626, `ExclusiveGroup`=10662 WHERE `ID`=10663;
UPDATE `quest_template_addon` SET `NextQuestID`=10667 WHERE `ID`=10665;
UPDATE `quest_template_addon` SET `NextQuestID`=10670 WHERE `ID`=10666;
UPDATE `quest_template_addon` SET `PrevQuestID`=10666, `NextQuestID`=10676 WHERE `ID`=10667;
UPDATE `quest_template_addon` SET `NextQuestID`=10676 WHERE `ID`=10670;
-- The Hand of Gul'dan (two versions), Sketh'lon / Find the Deserter versions.
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10680 WHERE `ID` IN (10680,10681);
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10569 WHERE `ID` IN (10569,10760);
UPDATE `quest_template_addon` SET `NextQuestID`=10759 WHERE `ID`=10760;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10759 WHERE `ID` IN (10759,10761);
-- Netherwing.
UPDATE `quest_template_addon` SET `PrevQuestID`=10870 WHERE `ID`=11012;
UPDATE `quest_template_addon` SET `PrevQuestID`=11014 WHERE `ID`=11041;
UPDATE `quest_template_addon` SET `PrevQuestID`=11019 WHERE `ID`=11053;
UPDATE `quest_template_addon` SET `PrevQuestID`=11053 WHERE `ID`=11084;
UPDATE `quest_template_addon` SET `PrevQuestID`=11084 WHERE `ID`=11092;
UPDATE `quest_template_addon` SET `PrevQuestID`=11095 WHERE `ID`=11097;

-- ---------------------------------------------------------------------------------------------
-- 3) Starters. Dump copies where a quest's ender also offered it although TDB has another (spawned) giver.
-- ---------------------------------------------------------------------------------------------
-- Battle of the Crimson Watch 10781 (Journal of Val'zareq), The Hand of Gul'dan 10680 (Earthmender Sophurus),
-- Seek Out Neltharaku 10811 and In Service of the Illidari 11013 (22113), Teron Gorefiend - Lore and Legend 10644 (Zorus),
-- Stand Tall, Captain! 11084 and The Netherwing Mines 11075 (23140), The Deadliest Trap Ever Laid 11097 (23434).
DELETE FROM `creature_queststarter` WHERE (`id`,`quest`) IN ((18481,10781),(21024,10680),(21657,10811),(21797,10644),(23139,11013),(23139,11084),(23139,11097),(23149,11075));

-- ---------------------------------------------------------------------------------------------
-- 4) Scripts copied from TDB 8.3.7. Item spells missing from the 8.3.7 client add the item directly.
--    * The Fate of Flanis 10583 / The Fate of Kagrosh 10601: searching the corpse did nothing (no script);
--      now gives Flanis' Pack / Kagrosh's Pack.
--    * Borak: replacement Bundle of Bloodthistle / Blood Elf Disguise.
--    * Spectrecles: Chief Apothecary Hildagard's script listened to Zorus's menu, so her option did nothing;
--      both now hand out T1 / T2 Spectrecles as in TDB.
--    * The Cipher of Damnation - Truth and History 10519: Oronok's story completes the quest.
--    * What Illidan Wants, Illidan Gets... 10577: Grand Commander Ruusk gives the credit (combat spells kept).
--    * A Necessary Distraction: unbanishing Azaloth gives the credit (combat spells kept).
--    * Infiltrating Dragonmaw Fortress: Dragonmaw Subjugators give credit on death.
--    * The Booterang (Netherwing daily): Disobedient Dragonmaw Peons give credit when booted.
--    * The Great Murkblood Revolt: the Murkblood Overseer completes the quest.
--    * Infernal Oversoul (Deathforge).
-- ---------------------------------------------------------------------------------------------
DELETE FROM `smart_scripts` WHERE `entryorguid`=21183 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21183,0,2,0,0,0,100,0,6700,11200,18100,24900,0,'',11,16006,64,0,0,0,0,2,0,0,0,0,0,0,0,'Oronok Torn-heart - In Combat - Cast \'Chain Lightning\''),
(21183,0,0,1,62,0,100,512,8276,0,0,0,0,'',15,10519,0,0,0,0,0,7,0,0,0,0,0,0,0,'Oronok Torn-heart <Hermit & Trader> - On Gossip Option Select - Complete Quest (The Cipher of Damnation - Truth and History)'),
(21183,0,1,0,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Oronok Torn-heart <Hermit & Trader> - On Gossip Option Select - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21293 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21293,0,0,0,38,0,100,0,1,1,0,0,0,'',1,0,0,0,0,0,0,17,50,100,0,0,0,0,0,'Borak, Son of Oronok - On Data Set 1 1 - Say Line 0 (No Repeat)'),
(21293,0,1,0,38,0,100,0,2,2,0,0,0,'',1,1,0,0,0,0,0,17,50,100,0,0,0,0,0,'Borak, Son of Oronok - On Data Set 2 2 - Say Line 1 (No Repeat)'),
(21293,0,2,3,62,0,100,0,8301,0,0,0,0,'',56,30616,1,0,0,0,0,7,0,0,0,0,0,0,0,'Borak, Son of Oronok - On Gossip Option 0 Selected -Cast Create Bundle of Bloodthistle (spell 37064 not in client: action 56 30616)'),
(21293,0,3,4,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Borak, Son of Oronok - On Gossip Option 0 Selected - Close Gossip'),
(21293,0,4,0,61,0,100,512,0,0,0,0,0,'',1,2,0,0,0,0,0,17,50,100,0,0,0,0,0,'Borak, Son of Oronok - On Gossip Option 0 Selected - Say Line 2'),
(21293,0,5,3,62,0,100,0,8301,1,0,0,0,'',56,30639,1,0,0,0,0,7,0,0,0,0,0,0,0,'Borak, Son of Oronok - On Gossip Option 1 Selected -Cast Create Blood Elf Disguise (spell 37100 not in client: action 56 30639)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21718 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21718,0,10,11,2,0,100,513,0,15,0,0,0,'',22,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Subjugator - Between 0-15% Health - Set Event Phase 3 (No Repeat)'),
(21718,0,9,0,3,2,100,512,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Subjugator - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat)'),
(21718,0,8,0,9,1,100,513,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Subjugator - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat)'),
(21718,0,7,0,9,1,100,513,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Subjugator - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat)'),
(21718,0,6,0,9,1,100,513,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Subjugator - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat)'),
(21718,0,5,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Subjugator - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat)'),
(21718,0,4,5,3,1,100,513,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Subjugator - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat)'),
(21718,0,3,0,9,1,100,0,0,40,2400,3800,0,'',11,9613,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Subjugator - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat)'),
(21718,0,2,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Subjugator - On Aggro - Increment Phase By 1 (No Repeat)'),
(21718,0,1,2,4,0,100,1,0,0,0,0,0,'',11,9613,0,0,0,0,0,2,0,0,0,0,0,0,0,'Dragonmaw Subjugator - On Aggro - Cast \'Shadow Bolt\' (No Repeat)'),
(21718,0,0,0,1,0,100,513,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Subjugator - Out of Combat - Enable Combat Movement (No Repeat)'),
(21718,0,11,12,61,0,100,512,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dragonmaw Subjugator - Between 0-15% Health - Enable Combat Movement (No Repeat)'),
(21718,0,12,0,61,0,100,512,0,0,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Dragonmaw Subjugator - Between 0-15% Health - Flee For Assist (No Repeat)'),
(21718,0,13,0,6,0,100,513,0,0,0,0,0,'',33,22197,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dragonmaw Subjugator - On Just Died - Quest Credit \'Infiltrating Dragonmaw Fortress\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21725 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21725,0,0,1,62,0,100,512,8371,0,0,0,0,'',56,30659,1,0,0,0,0,7,0,0,0,0,0,0,0,'Kagrosh - On Gossip Option 0 Selected - Cast Spell (spell 37245 not in client: action 56 30659)'),
(21725,0,1,0,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kagrosh - On Linked Action - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21727 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21727,0,0,1,62,0,100,512,8356,0,0,0,0,'',56,30658,1,0,0,0,0,7,0,0,0,0,0,0,0,'Flanis Swiftwing - On Gossip Option 0 Selected - Cast Spell (spell 37244 not in client: action 56 30658)'),
(21727,0,1,0,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Flanis Swiftwing - On Linked Action - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21735 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21735,0,0,1,54,0,100,512,0,0,0,0,0,'',11,37281,0,0,0,0,0,1,0,0,0,0,0,0,0,'Infernal Oversoul - On Spawn - Cast Infernal Oversouls Wrath'),
(21735,0,1,2,61,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,9,21210,0,200,0,0,0,0,'Infernal Oversoul - On Spawn - Set Data on Invis Deathforge Caster'),
(21735,0,2,0,61,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,21,100,0,0,0,0,0,0,'Infernal Oversoul - On Spawn - Start Attack');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21772 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21772,0,0,2,62,0,100,0,8383,0,0,0,0,'',85,37602,2,0,0,0,0,7,0,0,0,0,0,0,0,'Chief Apothecary Hildagard - On Gossip Option 0 Selected - Invoker cast Replace Lost Spectrecles T1'),
(21772,0,1,2,62,0,100,0,8383,1,0,0,0,'',85,37700,2,0,0,0,0,7,0,0,0,0,0,0,0,'Chief Apothecary Hildagard - On Gossip Option 1 Selected - Invoker cast Replace Lost Spectrecles T2'),
(21772,0,2,0,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Chief Apothecary Hildagard - Link - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21774 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21774,0,0,2,62,0,100,0,8392,0,0,0,0,'',85,37602,2,0,0,0,0,7,0,0,0,0,0,0,0,'Zorus the Judicator - On Gossip Option 0 Selected - Invoker cast Replace Lost Spectrecles T1'),
(21774,0,1,2,62,0,100,0,8392,1,0,0,0,'',85,37700,2,0,0,0,0,7,0,0,0,0,0,0,0,'Zorus the Judicator - On Gossip Option 1 Selected - Invoker cast Replace Lost Spectrecles T2'),
(21774,0,2,0,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Zorus the Judicator - Link - Close Gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23309 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23309,0,0,1,62,0,100,0,8697,0,0,0,0,'',11,41121,0,0,0,0,0,7,0,0,0,0,0,0,0,'Murkblood Overseer - On Gossip Option 0 Selected - Cast \'Giving a Hand\' (Phase 2)'),
(23309,0,1,0,61,0,100,512,0,0,0,0,0,'',15,11082,0,0,0,0,0,7,0,0,0,0,0,0,0,'Murkblood Overseer - On gossip Option select - Complete quest');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23311 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23311,0,5,6,61,0,100,512,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Linked with Previous Event - Set Run'),
(23311,0,4,5,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Linked with Previous Event - Say'),
(23311,0,3,4,61,0,100,512,0,0,0,0,0,'',28,40735,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Linked with Previous Event - Remove Aura Defiant and Enraged'),
(23311,0,2,3,61,0,100,512,0,0,0,0,0,'',28,40732,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Linked with Previous Event - Remove Aura Lazy and Good for Nothing'),
(23311,0,1,2,61,0,100,512,0,0,0,0,0,'',28,40714,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Linked with Previous Event - Remove Aura Dazed and Confused'),
(23311,0,0,1,8,0,100,513,40742,0,0,0,0,'',33,23311,0,0,0,0,0,7,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - On Spell Hit (Booterang) - Give Kill Credit'),
(23311,0,6,7,61,0,100,512,0,0,0,0,0,'',69,0,0,0,0,0,0,19,23308,200,0,0,0,0,0,'Disobedient Dragonmaw Peon - Linked with Previous Event - Move to closest Dragonmaw Peon Work Node'),
(23311,0,7,8,61,0,100,512,0,0,0,0,0,'',11,39160,0,0,0,0,0,7,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Linked with Previous Event - Cast Booterang'),
(23311,0,8,12,61,0,100,512,0,0,0,0,0,'',41,30000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Linked with Previous Event - Despawn After 30 seconds'),
(23311,0,9,10,38,0,100,512,1,1,0,0,0,'',45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - On Data Set - Set Data'),
(23311,0,10,0,61,0,100,512,0,0,0,0,0,'',5,233,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Linked with Previous Event - Play emote'),
(23311,0,11,0,25,0,100,512,0,0,0,0,0,'',87,2331100,2331101,2331102,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - On Spawn - Run Random Script'),
(23311,0,12,0,61,0,100,512,0,0,0,0,0,'',2,62,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Linked with Previous Event - Set Faction');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2331100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2331100,9,0,0,0,0,100,0,0,0,0,0,0,'',75,40714,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Script 1 - Add Aura Dazed and Confused'),
(2331100,9,1,0,0,0,100,0,0,0,0,0,0,'',89,10,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Script 1 - Set Random Movement');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2331101 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2331101,9,0,0,0,0,100,0,0,0,0,0,0,'',75,40732,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Script 2 - Add Aura Lazy and Good for Nothing');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2331102 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2331102,9,0,0,0,0,100,0,0,0,0,0,0,'',75,40735,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Script 3 - Add Aura Defiant and Enraged'),
(2331102,9,1,0,0,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Disobedient Dragonmaw Peon - Script 3 - Set Faction');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21293 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21725 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21727 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21735 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21718 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23311 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=23309 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21183 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21772 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21774 AND `ScriptName`='';
DELETE FROM `smart_scripts` WHERE `entryorguid`=20563 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20563,0,0,1,62,0,100,512,8338,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Grand Commander Ruusk - On Gossip Option 0 Selected - Close Gossip'),
(20563,0,1,0,61,0,100,512,0,0,0,0,0,'',26,10577,0,0,0,0,0,7,0,0,0,0,0,0,0,'Grand Commander Ruusk - On Gossip Option 0 Selected - Quest Credit \'What Illidan Wants, Illidan Gets...\''),
(20563,0,2,0,0,0,100,0,2000,3000,10000,12000,0,'',11,16856,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Mortal Strike'),
(20563,0,3,0,9,0,100,0,0,5,15000,17000,0,'',11,37704,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Whirlwind on Close');
DELETE FROM `smart_scripts` WHERE `entryorguid`=21506 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21506,0,0,1,8,0,100,512,37834,0,0,0,0,'',33,21892,0,0,0,0,0,7,0,0,0,0,0,0,0,'Azaloth - On Spellhit \'Unbanish Azaloth\' - Quest Credit \'A Necessary Distraction\''),
(21506,0,1,0,61,0,100,512,0,0,0,0,0,'',28,37833,0,0,0,0,0,1,0,0,0,0,0,0,0,'Azaloth - On Spellhit \'Unbanish Azaloth\' - Remove Banish'),
(21506,0,2,0,9,0,100,0,0,5,12000,13000,0,'',11,40504,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Cleave on Close'),
(21506,0,3,0,0,0,100,0,4000,4500,14000,16000,0,'',11,11443,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Cripple'),
(21506,0,4,0,0,0,100,0,7000,9000,22000,25000,0,'',11,38741,0,0,0,0,0,4,0,0,0,0,0,0,0,'Cast Rain of Fire'),
(21506,0,5,0,9,0,100,0,0,10,22000,28000,0,'',11,38750,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast War Stomp on Close');

-- ---------------------------------------------------------------------------------------------
-- 5) Gossip. Spirit of Ar'tor (another spirit hunter) and Oronok Torn-heart (start the fight with Cyrukh, The
--    Cipher of Damnation) had no menu, so their options never showed. TDB conditions for the options above.
-- ---------------------------------------------------------------------------------------------
UPDATE `creature_template` SET `gossip_menu_id`=8288 WHERE `entry`=21318 AND `gossip_menu_id`=0;
UPDATE `creature_template` SET `gossip_menu_id`=8350 WHERE `entry`=21685 AND `gossip_menu_id`=0;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND (`SourceGroup`,`SourceEntry`) IN ((8383,0),(8383,1),(8392,0),(8392,1),(8301,0),(8301,1),(8371,0),(8356,0),(8259,1),(8754,0));
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,8383,0,0,0,9,0,10625,0,0,0,0,0,'','Gossip Option requires Spectrecles taken'),
(15,8383,0,0,0,2,0,30719,1,0,1,0,0,'','Gossip Option requires Player does not have Spectrecles T1'),
(15,8383,1,0,0,9,0,10633,0,0,0,0,0,'','Gossip Option requires Teron Gorefiend - Lore and Legend taken'),
(15,8383,1,0,0,2,0,30721,1,0,1,0,0,'','Gossip Option requires Player does not have Spectrecles T2'),
(15,8383,1,0,1,8,0,10633,0,0,0,0,0,'','Gossip Option requires Teron Gorefiend - Lore and Legend rewarded'),
(15,8383,1,0,1,2,0,30721,1,0,1,0,0,'','Gossip Option requires Player does not have Spectrecles T2'),
(15,8383,1,0,2,28,0,10633,0,0,0,0,0,'','Gossip Option requires Teron Gorefiend - Lore and Legend Complete'),
(15,8383,1,0,2,2,0,30721,1,0,1,0,0,'','Gossip Option requires Player does not have Spectrecles T2'),
(15,8392,0,0,0,9,0,10643,0,0,0,0,0,'','Gossip Option requires Harbringers of Shadowmoon taken'),
(15,8392,0,0,0,2,0,30719,1,0,1,0,0,'','Gossip Option requires Player does not have Spectrecles T1'),
(15,8392,1,0,0,9,0,10644,0,0,0,0,0,'','Gossip Option requires Teron Gorefiend - Lore and Legend taken'),
(15,8392,1,0,0,2,0,30721,1,0,1,0,0,'','Gossip Option requires Player does not have Spectrecles T2'),
(15,8392,1,0,1,8,0,10644,0,0,0,0,0,'','Gossip Option requires Teron Gorefiend - Lore and Legend rewarded'),
(15,8392,1,0,1,2,0,30721,1,0,1,0,0,'','Gossip Option requires Player does not have Spectrecles T2'),
(15,8392,1,0,2,28,0,10644,0,0,0,0,0,'','Gossip Option requires Teron Gorefiend - Lore and Legend Complete'),
(15,8392,1,0,2,2,0,30721,1,0,1,0,0,'','Gossip Option requires Player does not have Spectrecles T2'),
(15,8301,0,0,0,9,0,10570,0,0,0,0,0,'','Show gossip menu option if player has quest To Catch a Thistlehead'),
(15,8301,0,0,0,2,0,30616,1,0,1,0,0,'','Show gossip menu option if player doesn''t have item Bundle of Bloodthistle'),
(15,8301,1,0,0,9,0,10577,0,0,0,0,0,'','Show gossip menu option if player has quest What Illidan Wants, Illidan Gets...'),
(15,8301,1,0,0,2,0,30639,1,0,1,0,0,'','Show gossip menu option if player does not have item Blood Elf Disguise'),
(15,8371,0,0,0,9,0,10601,0,0,0,0,0,'','Kagrosh - Show gossip option 0 if player has accepted quest 10601'),
(15,8371,0,0,0,2,0,30659,1,0,1,0,0,'','Kagrosh - Show gossip option 0 if player does not have item 30659 in inventory'),
(15,8356,0,0,0,9,0,10583,0,0,0,0,0,'','Flanis Swiftwing - Show gossip option 0 if player has accepted quest 10583'),
(15,8356,0,0,0,2,0,30658,1,0,1,0,0,'','Flanis Swiftwing - Show gossip option 0 if player does not have item 30658 in inventory'),
(15,8259,1,0,0,9,0,10519,0,0,0,0,0,'','Oronok Torn-heart <Hermit & Trader> - Show gossip option only if player has The Cipher of Damnation - Truth and History taken'),
(15,8754,0,0,0,5,0,1015,128,0,0,0,0,'','Drake Dealer Hurlunk - Show gossip option 0 if player is exalted with faction 1015');

-- ---------------------------------------------------------------------------------------------
-- 6) Templates (TDB values).
-- ---------------------------------------------------------------------------------------------
-- Coilskar Defender 19762 (13 spawns, Coilskar Point) was unselectable and immune to players (0x2008300 -> TDB 0x8000).
UPDATE `creature_template` SET `unit_flags`=32768 WHERE `entry`=19762;
