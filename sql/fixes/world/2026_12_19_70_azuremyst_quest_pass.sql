-- Azuremyst Isle + Ammen Vale quest pass (Herald, 2026-12-19). Zone quest directive: drops, chains,
-- quest NPC flags, gossip, event wiring, single-use objects, sniff leftovers. Compared with TDB 8.3.7.

-- 1) DROP RATES (quest items from common mobs >= 50%, TDB higher kept)
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=17202 AND `Item`=23678; -- Faintly Glowing Crystal (Strange Findings), 20% -> TDB 100%
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry` IN (17193,17194,17195) AND `Item`=23759; -- Rune Covered Tablet (starts Rune Covered Tablet), ~5% -> 50%
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry` IN (17186,17188) AND `Item`=23789; -- Remains of Cowlen's Family (All That Remains), 9% -> 50%
UPDATE `creature_loot_template` SET `Chance`=75 WHERE `Entry`=17187 AND `Item`=23789; -- Aberrant Owlbeast 9% -> TDB 75%
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=17217 AND `Item`=23757; -- Skittering Crawler Meat (Cookie's Jumbo Gumbo) on Barbed Crawler 33% -> 50%
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=17199 AND `Item`=23845; -- Ravager Hide (Beasts of the Apocalypse!) 44% -> 50%
-- Stillpine Grain (Murlocs... Why Here? Why Now?): TDB drops it from the Siltfin murlocs and Murgurgula (80%); ours only had 4 grain sacks
DELETE FROM `creature_loot_template` WHERE `Item`=23849 AND `Entry` IN (17190,17191,17192,17475);
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(17190,23849,0,80,1,1,0,1,1,'Stillpine Grain'),
(17191,23849,0,80,1,1,0,1,1,'Stillpine Grain'),
(17192,23849,0,80,1,1,0,1,1,'Stillpine Grain'),
(17475,23849,0,80,1,1,0,1,1,'Stillpine Grain');

-- 2) QUEST CHAINS (copy TDB prerequisites)
UPDATE `quest_template_addon` SET `PrevQuestID`=10302, `NextQuestID`=0 WHERE `ID`=9293; -- What Must Be Done...: required ITSELF (never offered); TDB requires Volatile Mutations
UPDATE `quest_template_addon` SET `ExclusiveGroup`=9280 WHERE `ID` IN (9280,9369); -- Replenishing the Healing Crystals race copies: one or the other
UPDATE `quest_template_addon` SET `NextQuestID`=9565 WHERE `ID`=9560; -- Beasts of the Apocalypse! leads to Search Stillpine Hold
UPDATE `quest_template_addon` SET `PrevQuestID`=9562 WHERE `ID`=9564; -- Gurf's Dignity after Murlocs... Why Here? Why Now?

-- 3) QUEST NPC FLAGS
UPDATE `creature_template` SET `unit_flags`=32768 WHERE `entry`=17556; -- Death Ravager (Strength of One): dump IMMUNE_TO_PC|PLAYER_CONTROLLED kept it unattackable after the cage opened (C++ only clears NON_ATTACKABLE)
UPDATE `creature_template` SET `unit_flags`=768 WHERE `entry`=17375; -- Stillpine Captive: not attackable by players (TDB)

-- 4) GOSSIP
-- Admiral Odesyus 'I need another tree disguise kit': gave 'A Letter from the Admiral' 24132; now the Tree Disguise Kit 23792,
-- only while Tree's Company 9531 is in the log and the player has no kit (TDB hides the option).
DELETE FROM `smart_scripts` WHERE `entryorguid`=17240 AND `source_type`=0 AND ((`event_type`=62 AND `event_param1`=7399) OR `id` IN (5,6));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17240,0,5,6,62,0,100,0,7399,0,0,0,0,'',56,23792,1,0,0,0,0,7,0,0,0,0,0,0,0,'Admiral Odesyus - On Gossip Option 0 Selected - Add Tree Disguise Kit'),
(17240,0,6,0,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Admiral Odesyus - On Gossip Option 0 Selected - Close Gossip');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=7399 AND `SourceEntry`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,7399,0,0,0,9,0,9531,0,0,0,0,0,'','Odesyus: tree disguise kit option while Tree''s Company is in the log'),
(15,7399,0,0,0,2,0,23792,1,0,1,0,0,'','Odesyus: tree disguise kit option only without a kit');
-- Parkat Steelfur: the 'purchase' option did nothing (type 1); TDB opens the vendor. Gurf, Moordo and Parkat options after The Prophecy of Akida (TDB).
UPDATE `gossip_menu_option` SET `OptionType`=3, `OptionNpcFlag`=128 WHERE `MenuId`=7431 AND `OptionIndex`=0;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND ((`SourceGroup` IN (7429,7430,7431) AND `SourceEntry`=0) OR (`SourceGroup`=7368 AND `SourceEntry` IN (1,2,3,4)));
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,7429,0,0,0,8,0,9544,0,0,0,0,0,'','Show gossip option 0 if player has quest 9544 rewarded'),
(15,7430,0,0,0,8,0,9544,0,0,0,0,0,'','Show gossip option 0 if player has quest 9544 rewarded'),
(15,7431,0,0,0,8,0,9544,0,0,0,0,0,'','Show gossip option 0 if player has quest 9544 rewarded'),
(15,7368,1,0,0,15,0,4,0,0,0,0,0,'','Acteon: hunter option only for hunters'),
(15,7368,2,0,0,15,0,4,0,0,0,0,0,'','Acteon: hunter option only for hunters'),
(15,7368,3,0,0,9,0,9454,0,0,0,0,0,'','Acteon - Show gossip option if player has quest 9454'),
(15,7368,4,0,0,9,0,10324,0,0,0,0,0,'','Acteon - Show gossip option if player has quest 10324');

-- 5) EVENT WIRING
-- 5a) Stillpine totems (Totem of Coo/Tikti/Yor/Vark, The Prophecy of Akida): each totem cast a 'summon ancestor' spell that the
-- 8.3.7 client lacks (30437/30442/30443/30444/30453; Yor cast Armor 89344 instead), so no ancestor spirit appeared, and the dump
-- kept one static copy of each ancestor standing around. Now the totem summons its ancestor on quest accept; the ancestors run
-- TDB 8.3.7's scripts (guide, Ghost Walk / Embrace of the Serpent / Shadow of the Forest), aimed at the closest player instead
-- of the invoker (the summoner is now the totem).
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (17360,17361,17362,17363,17364) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17360,0,0,0,19,0,100,0,9539,0,0,0,0,'',12,17379,3,600000,0,0,0,1,0,0,0,-6.10,1.70,0.06,0,'Totem of Akida - On Quest ''Totem of Coo'' Accepted - Summon Stillpine Ancestor Akida'),
(17361,0,0,0,19,0,100,0,9540,0,0,0,0,'',12,17391,3,600000,0,0,0,1,0,0,0,2.04,1.80,0.04,0,'Totem of Coo - On Quest ''Totem of Tikti'' Accepted - Summon Stillpine Ancestor Coo'),
(17362,0,0,0,19,0,100,0,9541,0,0,0,0,'',12,17392,3,600000,0,0,0,1,0,0,0,2.00,2.00,0.00,0,'Totem of Tikti - On Quest ''Totem of Yor'' Accepted - Summon Stillpine Ancestor Tikti'),
(17363,0,0,0,19,0,100,0,9542,0,0,0,0,'',12,17393,3,600000,0,0,0,1,0,0,0,-3.55,-6.70,-0.22,0,'Totem of Yor - On Quest ''Totem of Vark'' Accepted - Summon Stillpine Ancestor Yor'),
(17364,0,0,0,19,0,100,0,9544,0,0,0,0,'',12,17410,3,600000,0,0,0,1,0,0,0,-3.59,-5.80,0.67,0,'Totem of Vark - On Quest ''The Prophecy of Akida'' Accepted - Summon Stillpine Ancestor Vark');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17379 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17379,0,0,0,54,0,100,512,0,1,0,0,0,'',80,1737900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Akida - On Just Summoned - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17391 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17391,0,0,0,54,0,100,512,0,1,0,0,0,'',80,1739100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Coo - On Just Summoned - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17392 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17392,0,0,0,54,0,100,512,0,1,0,0,0,'',80,1739200,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Just Summoned - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17393 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17393,0,2,0,40,0,100,0,63,17393,0,0,0,'',80,1739301,2,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Waypoint 63 Reached - Run Script'),
(17393,0,1,0,61,0,100,0,0,0,0,0,0,'',64,1,0,0,0,0,0,21,30,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Respawn - Store Targetlist (No Repeat)'),
(17393,0,0,1,11,0,100,1,0,0,0,0,0,'',80,1739300,2,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Respawn - Run Script (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=17410 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17410,0,0,0,54,0,100,512,0,1,0,0,0,'',80,1741000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Vark - On Just Summoned - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1737900 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1737900,9,0,0,0,0,100,0,0,0,0,0,0,'',3,0,16995,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Akida - On Script - Morph To Model 16995'),
(1737900,9,1,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Stillpine Ancestor Akida - On Script - Set Orientation Invoker'),
(1737900,9,2,0,0,0,100,0,0,0,0,0,0,'',11,25035,0,0,0,0,0,1,0,0,0,0,0,0,0.0174532,'Stillpine Ancestor Akida - On Script - Cast \'Elemental Spawn-in\''),
(1737900,9,3,0,0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Akida - On Script - Set Run On'),
(1737900,9,4,0,0,0,100,0,4000,4000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Akida - On Script - Say Line 0'),
(1737900,9,5,0,0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-4154.22,-12514.8,45.3553,0,'Stillpine Ancestor Akida - On Script - Move To Position'),
(1737900,9,6,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-4123.56,-12517.2,44.9127,0,'Stillpine Ancestor Akida - On Script - Move To Position'),
(1737900,9,7,0,0,0,100,0,3500,3500,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-4091.88,-12524,42.3735,0,'Stillpine Ancestor Akida - On Script - Move To Position'),
(1737900,9,8,0,0,0,100,0,5500,5500,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-4058.04,-12538.6,43.961,0,'Stillpine Ancestor Akida - On Script - Move To Position'),
(1737900,9,9,0,0,0,100,0,4500,4500,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-4026.53,-12568.4,45.8222,0,'Stillpine Ancestor Akida - On Script - Move To Position'),
(1737900,9,10,0,0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-4000.16,-12598.5,54.1972,0,'Stillpine Ancestor Akida - On Script - Move To Position'),
(1737900,9,11,0,0,0,100,0,7500,7500,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3977.5,-12627.2,63.1442,0,'Stillpine Ancestor Akida - On Script - Move To Position'),
(1737900,9,12,0,0,0,100,0,3500,3500,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3952.25,-12660.4,74.2378,0,'Stillpine Ancestor Akida - On Script - Move To Position'),
(1737900,9,13,0,0,0,100,0,6500,6500,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3933.18,-12698.3,85.6515,0,'Stillpine Ancestor Akida - On Script - Move To Position'),
(1737900,9,14,0,0,0,100,0,4500,4500,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3925.84,-12718.8,89.9455,0,'Stillpine Ancestor Akida - On Script - Move To Position'),
(1737900,9,15,0,0,0,100,0,3500,3500,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3915.91,-12743.4,98.5678,0,'Stillpine Ancestor Akida - On Script - Move To Position'),
(1737900,9,16,0,0,0,100,0,4500,4500,0,0,0,'',66,0,0,0,0,0,0,19,17361,10,0,0,0,0,0,'Stillpine Ancestor Akida - On Script - Set Orientation Closest Creature \'Totem of Coo\''),
(1737900,9,17,0,0,0,100,0,2000,2000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Akida - On Script - Say Line 1'),
(1737900,9,18,0,0,0,100,0,3000,3000,0,0,0,'',11,30428,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Akida - On Script - Cast \'Stillpine Ancestor Despawn DND\''),
(1737900,9,19,0,0,0,100,0,1000,1000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Akida - On Script - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1739100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1739100,9,0,0,0,0,100,0,0,0,0,0,0,'',3,0,16995,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Coo - On Script - Morph To Model 16995'),
(1739100,9,1,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Stillpine Ancestor Coo - On Script - Set Orientation Invoker'),
(1739100,9,2,0,0,0,100,0,0,0,0,0,0,'',11,25035,0,0,0,0,0,1,0,0,0,0,0,0,0.0174532,'Stillpine Ancestor Coo - On Script - Cast \'Elemental Spawn-in\''),
(1739100,9,3,0,0,0,100,0,3000,3000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Coo - On Script - Say Line 0'),
(1739100,9,4,0,0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3926.04,-12746.7,96.0678,0,'Stillpine Ancestor Coo - On Script - Move To Position'),
(1739100,9,5,0,0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3926.33,-12753.7,98.4428,0,'Stillpine Ancestor Coo - On Script - Move To Position'),
(1739100,9,6,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3924.27,-12761.5,101.693,0,'Stillpine Ancestor Coo - On Script - Move To Position'),
(1739100,9,7,0,0,0,100,0,6000,6000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Coo - On Script - Say Line 1'),
(1739100,9,8,0,0,0,100,0,4000,4000,0,0,0,'',11,30424,0,0,0,0,0,7,0,0,0,0,0,0,0.0174532,'Stillpine Ancestor Coo - On Script - Cast \'Ghost Walk\''),
(1739100,9,9,0,0,0,100,0,1000,1000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Coo - On Script - Say Line 2'),
(1739100,9,10,0,0,0,100,0,4000,4000,0,0,0,'',11,30473,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Coo - On Script - Cast \'Coo Transform Furbolg DND\''),
(1739100,9,11,0,0,0,100,0,0,0,0,0,0,'',3,0,17019,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Coo - On Script - Morph To Model 17019'),
(1739100,9,12,0,0,0,100,0,3000,3000,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Coo - On Script - Set Fly On'),
(1739100,9,13,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3926.07,-12767.3,104.38,0,'Stillpine Ancestor Coo - On Script - Move To Position'),
(1739100,9,14,0,0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3923.5,-12795,98.4632,0,'Stillpine Ancestor Coo - On Script - Move To Position'),
(1739100,9,15,0,0,0,100,0,4000,4000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3922.69,-12832.4,89.241,0,'Stillpine Ancestor Coo - On Script - Move To Position'),
(1739100,9,16,0,0,0,100,0,8000,8000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Coo - On Script - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1739200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1739200,9,0,0,0,0,100,0,0,0,0,0,0,'',3,0,16999,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Script - Morph To Model 16999'),
(1739200,9,1,0,0,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Script - Set Orientation Invoker'),
(1739200,9,2,0,0,0,100,0,0,0,0,0,0,'',11,25035,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Script - Cast \'Elemental Spawn-in\''),
(1739200,9,3,0,0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Script - Set Run On'),
(1739200,9,4,0,0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Script - Say Line 0'),
(1739200,9,5,0,0,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3885.67,-13096.5,3.56383,0,'Stillpine Ancestor Tikti - On Script - Move To Position'),
(1739200,9,6,0,0,0,100,0,16000,16000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Script - Say Line 1'),
(1739200,9,7,0,0,0,100,0,6000,6000,0,0,0,'',11,30430,2,0,0,0,0,7,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Script - Cast \'Embrace of the Serpent\''),
(1739200,9,8,0,0,0,100,0,2000,2000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Script - Say Line 2'),
(1739200,9,9,0,0,0,100,0,1000,1000,0,0,0,'',11,30431,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Script - Cast \'Tikti Transform DND\''),
(1739200,9,10,0,0,0,100,0,0,0,0,0,0,'',3,0,17000,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Script - Morph To Model 17000'),
(1739200,9,11,0,0,0,100,0,3000,3000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-3939.13,-13024.1,-5.92465,0,'Stillpine Ancestor Tikti - On Script - Move To Position'),
(1739200,9,12,0,0,0,100,0,25000,25000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Tikti - On Script - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1739300 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1739300,9,5,0,0,0,100,0,13000,13000,0,0,0,'',11,30446,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Cast \'Yor Transform Furbolg DND\''),
(1739300,9,4,0,0,0,100,0,1000,1000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-4646.63,-13015.4,-1.38673,1.6751,'Stillpine Ancestor Yor - On Script - Move To Position'),
(1739300,9,3,0,0,0,100,0,0,0,0,0,0,'',1,0,5000,0,0,0,0,12,1,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Say Line 0'),
(1739300,9,2,0,0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Set Orientation Stored Player'),
(1739300,9,1,0,0,0,100,0,1000,1000,0,0,0,'',11,25035,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Cast \'Elemental Spawn-in\''),
(1739300,9,0,0,0,0,100,0,0,0,0,0,0,'',3,0,17002,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Morph To Model 17002'),
(1739300,9,6,0,0,0,100,0,2000,2000,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-4679.14,-12985,0.5803,1.93085,'Stillpine Ancestor Yor - On Script - Move To Position'),
(1739300,9,7,0,0,0,100,0,13000,13000,0,0,0,'',66,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Set Orientation Stored Player'),
(1739300,9,8,0,0,0,100,0,3000,3000,0,0,0,'',1,1,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Say Line 1'),
(1739300,9,9,0,0,0,100,0,3000,3000,0,0,0,'',11,30448,0,0,0,0,0,12,1,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Cast \'Shadow of the Forest\''),
(1739300,9,10,0,0,0,100,0,1000,1000,0,0,0,'',11,30447,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Invoker Cast \'Shadow of the Forest\''),
(1739300,9,11,0,0,0,100,0,2000,2000,0,0,0,'',1,2,5000,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Say Line 2'),
(1739300,9,12,0,0,0,100,0,5000,5000,0,0,0,'',53,1,17393,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Start Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1739301 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1739301,9,2,0,0,0,100,0,3000,3000,0,0,0,'',41,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Despawn Instant'),
(1739301,9,1,0,0,0,100,0,3000,3000,0,0,0,'',11,25035,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Cast \'Elemental Spawn-in\''),
(1739301,9,0,0,0,0,100,0,1000,1000,0,0,0,'',1,3,5000,0,0,0,0,12,1,0,0,0,0,0,0,'Stillpine Ancestor Yor - On Script - Say Line 3');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1741000 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1741000,9,0,0,0,0,100,0,0,0,0,0,0,'',3,0,17109,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Vark - On Script - Morph To Model 17109'),
(1741000,9,1,0,0,0,100,0,0,0,0,0,0,'',11,25035,0,0,0,0,0,1,0,0,0,0,0,0,0.0174532,'Stillpine Ancestor Vark - On Script - Cast \'Elemental Spawn-in\''),
(1741000,9,2,0,0,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Vark - On Script - Set Run On'),
(1741000,9,3,0,0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Stillpine Ancestor Vark - On Script - Set Orientation Invoker'),
(1741000,9,4,0,0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Vark - On Script - Say Line 0'),
(1741000,9,5,0,0,0,100,0,8000,8000,0,0,0,'',11,30428,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Vark - On Script - Cast \'Stillpine Ancestor Despawn DND\''),
(1741000,9,6,0,0,0,100,0,3000,3000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stillpine Ancestor Vark - On Script - Despawn Instant');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17379 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17391 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17392 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17393 AND `ScriptName`='';
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=17410 AND `ScriptName`='';
UPDATE `smart_scripts` SET `target_type`=21, `target_param1`=40 WHERE `target_type`=7 AND ((`source_type`=0 AND `entryorguid` IN (17379,17391,17392,17393,17410)) OR (`source_type`=9 AND `entryorguid` IN (1737900,1739100,1739200,1739300,1739301,1741000)));
DELETE FROM `creature` WHERE `guid` IN (369032,358644,308067,358645,358646) AND `id` IN (17379,17391,17392,17393,17410); -- static ancestors (TDB: summoned only)

-- 5b) The Emitter (Ammen Vale): Technician Dyvuun ran action list 1655100 at his 4th waypoint, but the list did not exist, so the
-- emitter never lit and the Image of Technician Zhanaa never appeared (a static copy stood there instead). TDB 8.3.7 list.
DELETE FROM `smart_scripts` WHERE `entryorguid`=16551 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16551,0,7,0,40,0,100,0,5,16551,0,0,0,'',54,100000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Technician Dyvuun - On Waypoint 5 Reached - Pause Waypoint'),
(16551,0,6,0,61,0,100,0,4,16551,0,0,0,'',80,1655100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Technician Dyvuun - On Waypoint 4 Reached - Run Script'),
(16551,0,5,6,40,0,100,0,4,16551,0,0,0,'',54,65000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Technician Dyvuun - On Waypoint 4 Reached - Pause Waypoint'),
(16551,0,4,0,40,0,100,0,3,16551,0,0,0,'',54,90000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Technician Dyvuun - On Waypoint 3 Reached - Pause Waypoint'),
(16551,0,3,0,40,0,100,0,2,16551,0,0,0,'',54,46000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Technician Dyvuun - On Waypoint 2 Reached - Pause Waypoint'),
(16551,0,2,0,40,0,100,0,1,16551,0,0,0,'',54,20000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Technician Dyvuun - On Waypoint 1 Reached - Pause Waypoint'),
(16551,0,1,0,64,0,100,0,0,0,0,0,0,'',54,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Technician Dyvuun - On Gossip Hello - Pause Waypoint'),
(16551,0,0,0,25,0,100,0,0,0,0,0,0,'',53,0,16551,1,0,0,0,1,0,0,0,0,0,0,0,'Technician Dyvuun - On Reset - Start Waypoint');
DELETE FROM `smart_scripts` WHERE `entryorguid`=1655100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1655100,9,10,0,0,0,100,0,15000,15000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 0'),
(1655100,9,9,0,0,0,100,0,6000,6000,0,0,0,'',17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 69'),
(1655100,9,8,0,0,0,100,0,9000,9000,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Say Line 1'),
(1655100,9,7,0,0,0,100,0,9000,9000,0,0,0,'',1,1,0,0,0,0,0,19,17268,100,0,0,0,0,0,'On Script - Say Line 1'),
(1655100,9,6,0,0,0,100,0,4000,4000,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Say Line 0'),
(1655100,9,5,0,0,0,100,0,5000,5000,0,0,0,'',1,0,0,0,0,0,0,19,17268,100,0,0,0,0,0,'On Script - Say Line 0'),
(1655100,9,4,0,0,0,100,0,0,0,0,0,0,'',12,17268,3,27000,0,0,0,8,0,0,0,-4156.35,-12477.5,46.1839,3.12414,'On Script - Summon Creature \'Image of Technician Zhanaa\''),
(1655100,9,3,0,0,0,100,0,2000,2000,0,0,0,'',5,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Play Emote 4'),
(1655100,9,2,0,0,0,100,0,0,0,0,0,0,'',9,0,0,0,0,0,0,20,181805,100,0,0,0,0,0,'On Script - Activate Gameobject'),
(1655100,9,0,0,0,0,100,0,3000,3000,0,0,0,'',17,69,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 69'),
(1655100,9,1,0,0,0,100,0,7000,7000,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Script - Set Emote State 0');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=16551 AND `ScriptName`='';
DELETE FROM `creature` WHERE `guid`=91929 AND `id`=17268; -- static Image of Technician Zhanaa (TDB: summoned by Dyvuun)

-- 5c) Control (mage, 9595): Siltfin Murloc and Murgurgula summoned the Quel'dorei Magewraith with no target, which summons nothing.
-- Now it appears next to the killer and attacks, 30% as before, also from Siltfin Oracles and Hunters (TDB), only while Control is in the log.
UPDATE `smart_scripts` SET `action_param2`=4, `action_param4`=1, `target_type`=7, `target_x`=2, `target_y`=2, `comment`='On Death - Summon Quel''dorei Magewraith next to killer (Control)' WHERE `entryorguid` IN (17190,17475) AND `source_type`=0 AND `event_type`=6 AND `action_type`=12 AND `action_param1`=17612;
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `action_type`=12 AND `action_param1`=17612 AND `entryorguid` IN (17191,17192);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17191,0,5,0,6,0,30,0,0,0,0,0,0,'',12,17612,4,300000,1,0,0,7,0,0,0,2,2,0,0,'On Death - Summon Quel''dorei Magewraith next to killer (Control)'),
(17192,0,3,0,6,0,30,0,0,0,0,0,0,'',12,17612,4,300000,1,0,0,7,0,0,0,2,2,0,0,'On Death - Summon Quel''dorei Magewraith next to killer (Control)');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `ConditionTypeOrReference`=9 AND `ConditionValue1`=9595;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(22,1,17190,0,0,9,0,9595,0,0,0,0,0,'','Magewraith only while Control is in the killer''s log'),
(22,1,17475,0,0,9,0,9595,0,0,0,0,0,'','Magewraith only while Control is in the killer''s log'),
(22,6,17191,0,0,9,0,9595,0,0,0,0,0,'','Magewraith only while Control is in the killer''s log'),
(22,4,17192,0,0,9,0,9595,0,0,0,0,0,'','Magewraith only while Control is in the killer''s log');

-- 6) SNIFF LEFTOVERS: 4 Angry Murlocs 17102 floating at the Red Snapper schools (TDB: none; the fishing net was meant to pull one up).
DELETE FROM `creature` WHERE `guid` IN (308064,308065,308066,308068) AND `id`=17102;
