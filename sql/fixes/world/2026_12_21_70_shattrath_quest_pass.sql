-- Shattrath City quest pass (Herald, 2026-12-21), checked against TDB 8.3.7 and AzerothCore.

-- 1) Sunfury Signets / Marks of Sargeras: turn in at Friendly (TDB 8.3.7) OR from level 68 at any
--    non-hostile standing (patch 2.1 behaviour; AzerothCore: MinLevel 68, no Friendly requirement).
--    TDB only had the Friendly rule, so a level 68+ player at Neutral could never turn them in.
--    Shattrath: Magistrix Fyalenn 10656/10658/10659, Adyen the Lightwarden 10653/10654/10655.
--    Shadowmoon Valley: Battlemage Vyara 10822/10823/10824, Exarch 10826/10827/10828.
--    The Friendly floor moves from quest_template_addon (one fixed value) to conditions so it can be
--    OR'ed with the level; Neutral (0) stays the floor, so the other faction (Hostile) still can't.
--    The Revered cap (41999) stays as TDB has it.
UPDATE `quest_template_addon` SET `RequiredMinRepValue`=0 WHERE `ID` IN (10653,10654,10655,10656,10658,10659,10822,10823,10824,10826,10827,10828);
-- TDB exclusive groups for the Shadowmoon Valley Single/More pairs.
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10823 WHERE `ID`=10823;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10827 WHERE `ID` IN (10827,10828);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceGroup`=0 AND `SourceEntry` IN (10653,10654,10655,10656,10658,10659,10822,10823,10824,10826,10827,10828);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(19,0,10656,0,0,27,0,68,3,0,0,0,0,'','Quest 10656 available from level 68'),
(19,0,10656,0,1,5,0,934,240,0,0,0,0,'','Quest 10656 available at Friendly or better with the Scryers'),
(19,0,10658,0,0,27,0,68,3,0,0,0,0,'','Quest 10658 available from level 68'),
(19,0,10658,0,1,5,0,934,240,0,0,0,0,'','Quest 10658 available at Friendly or better with the Scryers'),
(19,0,10659,0,0,27,0,68,3,0,0,0,0,'','Quest 10659 available from level 68'),
(19,0,10659,0,1,5,0,934,240,0,0,0,0,'','Quest 10659 available at Friendly or better with the Scryers'),
(19,0,10822,0,0,27,0,68,3,0,0,0,0,'','Quest 10822 available from level 68'),
(19,0,10822,0,1,5,0,934,240,0,0,0,0,'','Quest 10822 available at Friendly or better with the Scryers'),
(19,0,10823,0,0,27,0,68,3,0,0,0,0,'','Quest 10823 available from level 68'),
(19,0,10823,0,1,5,0,934,240,0,0,0,0,'','Quest 10823 available at Friendly or better with the Scryers'),
(19,0,10824,0,0,27,0,68,3,0,0,0,0,'','Quest 10824 available from level 68'),
(19,0,10824,0,1,5,0,934,240,0,0,0,0,'','Quest 10824 available at Friendly or better with the Scryers'),
(19,0,10653,0,0,27,0,68,3,0,0,0,0,'','Quest 10653 available from level 68'),
(19,0,10653,0,1,5,0,932,240,0,0,0,0,'','Quest 10653 available at Friendly or better with the Aldor'),
(19,0,10654,0,0,27,0,68,3,0,0,0,0,'','Quest 10654 available from level 68'),
(19,0,10654,0,1,5,0,932,240,0,0,0,0,'','Quest 10654 available at Friendly or better with the Aldor'),
(19,0,10655,0,0,27,0,68,3,0,0,0,0,'','Quest 10655 available from level 68'),
(19,0,10655,0,1,5,0,932,240,0,0,0,0,'','Quest 10655 available at Friendly or better with the Aldor'),
(19,0,10826,0,0,27,0,68,3,0,0,0,0,'','Quest 10826 available from level 68'),
(19,0,10826,0,1,5,0,932,240,0,0,0,0,'','Quest 10826 available at Friendly or better with the Aldor'),
(19,0,10827,0,0,27,0,68,3,0,0,0,0,'','Quest 10827 available from level 68'),
(19,0,10827,0,1,5,0,932,240,0,0,0,0,'','Quest 10827 available at Friendly or better with the Aldor'),
(19,0,10828,0,0,27,0,68,3,0,0,0,0,'','Quest 10828 available from level 68'),
(19,0,10828,0,1,5,0,932,240,0,0,0,0,'','Quest 10828 available at Friendly or better with the Aldor');

-- 2) Quest chains (TDB 8.3.7).
-- Heroic WANTED daily: The Exarch's Soul Gem was missing from the one-per-day group.
UPDATE `quest_template_addon` SET `ExclusiveGroup`=11354 WHERE `ID`=11374;
-- The Rokk's cooking dailies: one group for all four (Super Hot Stew was outside it).
UPDATE `quest_template_addon` SET `ExclusiveGroup`=11377 WHERE `ID` IN (11377,11379,11380,11381);
-- Sunwell dailies at Nasuun need their Report to Nasuun step first.
UPDATE `quest_template_addon` SET `PrevQuestID`=11517 WHERE `ID`=11513;
UPDATE `quest_template_addon` SET `PrevQuestID`=11534 WHERE `ID`=11514;
-- Trial of the Naaru: Magtheridon, old copy 10888 (no starter) and live copy 13430: one-or-the-other.
UPDATE `quest_template_addon` SET `PrevQuestID`=0, `ExclusiveGroup`=10888 WHERE `ID`=10888;
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10888 WHERE `ID`=13430;

-- 3) Ilthuril 21517 (stable master on the Aldor Rise) lacked the stable master flag (TDB 4194433).
UPDATE `creature_template` SET `npcflag`=4194433 WHERE `entry`=21517;

-- 4) The Bundle of Bloodthistle 10550: Tobias the Filth Gorger's egg scene on quest accept
--    (drinks the egg, belches with Overwhelming Odor) had no script. TDB SAI; texts and path exist.
--    Our spawn aura (Rotten Apple Aroma) kept as id 4.
DELETE FROM `smart_scripts` WHERE `entryorguid`=21411 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21411,0,0,1,19,0,100,512,10550,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Tobias the Filth Gorger - On Quest 10550 taken - Store Targetlist'),
(21411,0,1,0,61,0,100,512,0,0,0,0,0,'',80,2141100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - On Quest 10550 taken - Run script'),
(21411,0,2,0,34,0,100,512,0,1,0,0,0,'',54,10000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - On Reached WP1 - Pause WP'),
(21411,0,3,0,34,0,100,512,0,2,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.314159,'Tobias the Filth Gorger - On Reached WP2 - Set Orientation'),
(21411,0,4,0,1,0,100,0,500,1000,60000,120000,0,'',11,58511,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - OOC - Cast Rotten Apple Aroma');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2141100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2141100,9,0,0,0,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Set NPC Flags'),
(2141100,9,1,0,0,0,100,0,0,0,0,0,0,'',71,0,0,20468,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Equip Item'),
(2141100,9,2,0,0,0,100,0,2000,2000,0,0,0,'',1,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Say Line 0'),
(2141100,9,3,0,0,0,100,0,2000,2000,0,0,0,'',5,92,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Play Emote OneShotEatNoSheathe'),
(2141100,9,4,0,0,0,100,0,5000,5000,0,0,0,'',66,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Set Orientation'),
(2141100,9,5,0,0,0,100,0,0,0,0,0,0,'',71,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - UnEquip Item'),
(2141100,9,6,0,0,0,100,0,1000,1000,0,0,0,'',1,1,0,0,0,0,0,12,1,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Say Line 1'),
(2141100,9,7,0,0,0,100,0,1000,1000,0,0,0,'',53,0,21411,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Start WP'),
(2141100,9,8,0,0,0,100,0,2000,2000,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Say Line 2'),
(2141100,9,9,0,0,0,100,0,3000,3000,0,0,0,'',11,36823,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Cast Overwhelming Odor'),
(2141100,9,10,0,0,0,100,0,1000,1000,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.54479,'Tobias the Filth Gorger - Script - Set Orientation'),
(2141100,9,11,0,0,0,100,0,1000,1000,0,0,0,'',11,36824,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Cast Overwhelming Odor'),
(2141100,9,12,0,0,0,100,0,7000,7000,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Say Line 2'),
(2141100,9,13,0,0,0,100,0,0,0,0,0,0,'',81,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tobias the Filth Gorger - Script - Set NPC Flags');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21411 AND `ScriptName`='';

-- 5) World's End Tavern comedy show: Perry Gatner 19228 set data on creature guids 22560/22561,
--    which don't exist here (TDB guids). Shattrath Saul is guid 65762, Albert Quarksprocket 65763.
UPDATE `smart_scripts` SET `target_param1`=65762 WHERE `entryorguid`=19228 AND `source_type`=0 AND `id`=1 AND `target_type`=10 AND `target_param1`=22560;
UPDATE `smart_scripts` SET `target_param1`=65763 WHERE `entryorguid`=19228 AND `source_type`=0 AND `id`=3 AND `target_type`=10 AND `target_param1`=22561;

-- 6) Children's Week: Orphan Matron Mercy's "I need a new ... Orphan Whistle" options sat in menu 8568,
--    which her root menu 8561 never opens (TDB has the same gap), so a lost whistle could not be
--    replaced. Options moved onto 8561 with TDB's conditions; her SAI listens to 8561.
DELETE FROM `gossip_menu_option` WHERE `MenuId`=8561 AND `OptionIndex` IN (1,2);
INSERT INTO `gossip_menu_option` (`MenuId`,`OptionIndex`,`OptionIcon`,`OptionText`,`OptionBroadcastTextId`,`OptionType`,`OptionNpcFlag`,`VerifiedBuild`) VALUES
(8561,1,0,'I need a new Blood Elf Orphan Whistle.',20452,1,1,0),
(8561,2,0,'I need a new Draenei Orphan Whistle.',20453,1,1,0);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=8561 AND `SourceEntry` IN (1,2);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,8561,1,0,0,12,0,10,0,0,0,0,0,'','Childrens Week must be active'),
(15,8561,1,0,0,8,0,10942,0,0,0,0,0,'','Quest 10942 must be rewarded'),
(15,8561,1,0,0,2,0,31880,1,0,1,0,0,'','Must not have item 31880'),
(15,8561,2,0,0,12,0,10,0,0,0,0,0,'','Childrens Week must be active'),
(15,8561,2,0,0,8,0,10943,0,0,0,0,0,'','Quest 10943 must be rewarded'),
(15,8561,2,0,0,2,0,31881,1,0,1,0,0,'','Must not have item 31881');
UPDATE `smart_scripts` SET `event_param1`=8561 WHERE `entryorguid`=22819 AND `source_type`=0 AND `event_type`=62 AND `event_param1`=8568;
