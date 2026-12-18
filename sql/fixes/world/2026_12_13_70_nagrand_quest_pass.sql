-- Nagrand quest pass (Herald, 2026-12-13). Checked every Nagrand quest (QuestSortID 3518) plus the
-- quests started by Nagrand NPCs (Altruis, Ogri'la breadcrumbs) against TDB 8.3.7, using Four's zone
-- checklist (drop rates, quest chains, starters, scripts, gossip).

-- ---------------------------------------------------------------------------------------------
-- 1) Drop rates. Quest items from common mobs go to 50% when lower (rows already above 50% stay);
--    items whose only source is one named mob go to 100%.
-- ---------------------------------------------------------------------------------------------
-- Muck Diving 9815: Muck-Ridden Core on Muck Spawn 37%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24469 AND `Entry`=17154 AND `Reference`=0 AND `Chance`<50;
-- Gurok the Usurper 9853: Warmaul Skull (the item that calls Gurok) 1-7% on Warmaul ogres.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24502 AND `Entry` IN (17138,18037,18064,18065) AND `Reference`=0 AND `Chance`<50;
-- Vile Idolatry 9863 (x10): Murkblood Idol 8-28% on the Murkblood camp.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=24542 AND `Entry` IN (18202,18203,18204,18207,18211,18238) AND `Reference`=0 AND `Chance`<50;
-- Do My Eyes Deceive Me 9917: Boulderfist Plans 26% on Boulderfist Hunter.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=25468 AND `Entry`=18352 AND `Reference`=0 AND `Chance`<50;
-- HELP! 9923: Boulderfist Key (opens Corki's cage) 1.5%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=25490 AND `Entry` IN (17134,17135) AND `Reference`=0 AND `Chance`<50;
-- Corki's Gone Missing Again! 9924: Northwind Cleft Key 0.7%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=25509 AND `Entry` IN (17136,17137) AND `Reference`=0 AND `Chance`<50;
-- Finding the Survivors 9948: Warmaul Prison Key 4.5%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=25604 AND `Entry` IN (18037,18065) AND `Reference`=0 AND `Chance`<50;
-- I Must Have Them! 10109: Air Elemental Gas 7-25% on the air elementals.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=27807 AND `Entry` IN (17158,17159,17160) AND `Reference`=0 AND `Chance`<50;
-- Vision of the Dead 10252: Mountain Gronn Eyeball 45%, Flawless Greater Windroc Beak 15%, Aged Clefthoof Blubber 8%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=28665 AND `Entry`=19201 AND `Reference`=0 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=28667 AND `Entry`=17129 AND `Reference`=0 AND `Chance`<50;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=28668 AND `Entry`=17133 AND `Reference`=0 AND `Chance`<50;
-- Against the Legion 10641: Freshly Drawn Blood 48% on Wrath Priestess.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Item`=30850 AND `Entry`=18859 AND `Reference`=0 AND `Chance`<50;
-- Single named sources -> 100%: Cho'war's Key 35% (Cho'war the Pillager 9955), Fel Cannon Activators
-- 80% / 89% (Demos and Xirkos, Forge Camp: Annihilated 10011).
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=25648 AND `Entry`=18423 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=25770 AND `Entry`=18535 AND `Reference`=0;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Item`=25771 AND `Entry`=18536 AND `Reference`=0;
-- Murkblood Leaders... 9867 (Horde): Head of Ortor of Murkblood had no loot row at all, so the quest
-- could never finish. TDB: Ortor 18204, 100%, quest-only.
DELETE FROM `creature_loot_template` WHERE `Entry`=18204 AND `Item`=24543;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(18204,24543,0,100,1,1,0,1,1,'Ortor of Murkblood - Head of Ortor of Murkblood (Murkblood Leaders...)');
-- A Head Full of Ivory 9914 / More Heads Full of Ivory 9915: Pair of Ivory Tusks only had stray
-- 0.01% rows. TDB: Wild Elekk 18334 (QuestRequired 0, since 9915 is a turn-in repeatable). Added at
-- 50% per Four's rule (TDB has 100%).
DELETE FROM `creature_loot_template` WHERE `Entry`=18334 AND `Item`=25463;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(18334,25463,0,50,0,1,0,1,1,'Wild Elekk - Pair of Ivory Tusks (A Head Full of Ivory)');

-- ---------------------------------------------------------------------------------------------
-- 2) Quest chains (copy TDB).
-- ---------------------------------------------------------------------------------------------
-- He Called Himself Altruis... 9982 / 9983 are the same breadcrumb from two NPCs: only one of them.
UPDATE `quest_template_addon` SET `ExclusiveGroup`=9982 WHERE `ID` IN (9982,9983) AND `ExclusiveGroup`=0;
-- Off To Area 52 10183 / A Strange Vision 11037 / A Mystifying Vision 11042: breadcrumbs to You're
-- Hired! 10186; only one of them.
UPDATE `quest_template_addon` SET `ExclusiveGroup`=10183 WHERE `ID` IN (10183,11037,11042) AND `ExclusiveGroup`=0;
-- Altruis trio -> Illidan's Pupil 10646. The dump opened Against the Illidari 10668 and Against All
-- Odds 10669 right after Forge Camp: Annihilated, and Illidan's Pupil needed only Against the Legion
-- 10641. TDB: 10668 needs Altruis 10689 (Scryer), 10669 needs Altruis 10640 (Aldor), and all three
-- lead into 10646 (group -10641 = all three required). Taken literally that locks every player out
-- of one of the two and so out of Illidan's Pupil, so 10668/10669 accept EITHER Altruis quest
-- (conditions below), and 10646 needs all three, as in TDB and the quest's progression.
UPDATE `quest_template_addon` SET `NextQuestID`=10646 WHERE `ID` IN (10641,10668,10669);
UPDATE `quest_template_addon` SET `PrevQuestID`=0 WHERE `ID` IN (10668,10669) AND `PrevQuestID`=10011;
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceGroup`=0 AND `SourceEntry` IN (10668,10669);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(19,0,10668,0,0,8,0,10640,0,0,0,0,0,'','Against the Illidari - needs Altruis (Aldor) rewarded'),
(19,0,10668,0,1,8,0,10689,0,0,0,0,0,'','Against the Illidari - or Altruis (Scryers) rewarded'),
(19,0,10669,0,0,8,0,10640,0,0,0,0,0,'','Against All Odds - needs Altruis (Aldor) rewarded'),
(19,0,10669,0,1,8,0,10689,0,0,0,0,0,'','Against All Odds - or Altruis (Scryers) rewarded');

-- Quest givers the dump added on the quest's own ender (breadcrumb taken and handed in on the spot,
-- or a step offered without its lead-in). TDB has only the real giver; that one stays.
DELETE FROM `creature_queststarter` WHERE (`id`,`quest`) IN (
(18063,9934),   -- Garrosh: Message to Garadar (giver: Lantresor of the Blade)
(18141,10044),  -- Greatmother Geyah: A Visit With the Greatmother (giver: Garrosh)
(18445,9923),   -- second Corki copy: HELP! (giver: Corki 18369)
(18481,10102),  -- A'dal: A Secret Revealed (giver: K'ure)
(18584,10004),  -- Sal'salabim: Patience and Understanding (giver: Altruis)
(19570,10183),  -- Rocket-Chief Fuselage: Off To Area 52 (giver: Netherologist Coppernickels)
(19570,11042),  -- Rocket-Chief Fuselage: A Mystifying Vision (giver: Seer Jovar)
(21357,11044)); -- Wing Commander Nuainn: Visions of Destruction (giver: Seer Jovar)

-- Gossip options that should only show while the quest is in the log (TDB).
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND ((`SourceGroup`=7719 AND `SourceEntry`=1) OR (`SourceGroup`=7768 AND `SourceEntry`=1));
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,7719,1,0,0,9,0,10646,0,0,0,0,0,'','Altruis - show option only while Illidan''s Pupil is taken'),
(15,7768,1,0,0,9,0,10172,0,0,0,0,0,'','Greatmother Geyah - show option only while There Is No Hope is taken');

-- ---------------------------------------------------------------------------------------------
-- 3) Scripts.
-- ---------------------------------------------------------------------------------------------
-- Blessing of Incineratus 9805: the Hut 03 credit bunny 18144 carried a windroc's combat script
-- instead of its Living Fire spellhit, so the 4th hut never burned or gave credit. TDB row restored.
DELETE FROM `smart_scripts` WHERE `entryorguid`=18144 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18144,0,0,0,8,0,100,0,31927,0,0,0,80,1814400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Windyreed Quest Credit (Hut 03) - On Spellhit Living Fire - Run Script');
-- The hut fires were summoned for 20000 seconds (5.5 hours); TDB uses 20 seconds.
UPDATE `smart_scripts` SET `action_param2`=20 WHERE `source_type`=9 AND `entryorguid` IN (1811000,1814200,1814300,1814400) AND `action_type`=50 AND `action_param1`=182146 AND `action_param2`=20000;
-- The Windyreed Scavengers inside each hut die when it burns; the script pointed at guids that do
-- not exist here. Re-pointed to our scavenger standing on each TDB spot (within 3.5 yards).
UPDATE `smart_scripts` SET `target_param1`=70505 WHERE `source_type`=9 AND `entryorguid`=1814200 AND `id`=6 AND `action_type`=51 AND `target_param1`=14029;
UPDATE `smart_scripts` SET `target_param1`=70535 WHERE `source_type`=9 AND `entryorguid`=1814300 AND `id`=6 AND `action_type`=51 AND `target_param1`=14023;
UPDATE `smart_scripts` SET `target_param1`=70547 WHERE `source_type`=9 AND `entryorguid`=1814400 AND `id`=5 AND `action_type`=51 AND `target_param1`=14021;
UPDATE `smart_scripts` SET `target_param1`=70496 WHERE `source_type`=9 AND `entryorguid`=1811000 AND `id`=7 AND `action_type`=51 AND `target_param1`=14030;
UPDATE `smart_scripts` SET `target_param1`=70527 WHERE `source_type`=9 AND `entryorguid`=1811000 AND `id`=8 AND `action_type`=51 AND `target_param1`=14031;

-- Shattering the Veil 9849: a Shattered Rumbler hit by Gordawg's Boulder runs its split script
-- (3 Minions of Gurok, then dies), but the script was set to run only out of combat, and the boulder
-- puts the Rumbler in combat. TDB runs it in and out of combat.
UPDATE `smart_scripts` SET `action_param2`=2, `action_param3`=0 WHERE `entryorguid`=17157 AND `source_type`=0 AND `action_type`=80 AND `action_param1`=1715700;

-- Not On My Watch! 9918: Lump's surrender at 30% called an action list that did not exist (and only
-- out of combat). TDB script: at 30% he turns friendly, says "OK, OK! Lump give up!", stops
-- fighting and wakes up so you can talk to him; the gossip gives the credit. (TDB's auto-attack row
-- uses 9, which would mean "keep attacking"; 0 = stop.)
DELETE FROM `smart_scripts` WHERE `entryorguid`=18351 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=1835100 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18351,0,0,0,25,0,100,0,0,0,0,0,11,42648,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lump - On Reset - Cast Sleeping Sleep'),
(18351,0,1,0,4,0,100,0,0,0,0,0,1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lump - On Aggro - Say Line 0'),
(18351,0,2,0,62,0,100,0,21293,3,0,0,33,18354,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lump - On Gossip Option 3 Selected - Quest Credit Not On My Watch!'),
(18351,0,3,0,2,0,100,1,0,30,0,0,80,1835100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Lump - Between 0-30% Health - Run Script (No Repeat)'),
(18351,0,4,0,9,0,100,0,8,25,1500,2000,11,31994,1,0,0,0,0,2,0,0,0,0,0,0,0,'Lump - Within 8-25 Range - Cast Shoulder Charge'),
(18351,0,5,0,9,0,100,0,5,40,1500,2000,11,32248,1,0,0,0,0,2,0,0,0,0,0,0,0,'Lump - Within 5-40 Range - Cast Spear Throw'),
(1835100,9,0,0,0,0,100,0,0,0,0,0,2,1080,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lump - Script - Set Faction 1080 (friendly)'),
(1835100,9,1,0,0,0,100,0,0,0,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lump - Script - Say Line 1'),
(1835100,9,2,0,0,0,100,0,1000,1000,0,0,5,447,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lump - Script - Play Emote 447'),
(1835100,9,3,0,0,0,100,0,0,0,0,0,20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lump - Script - Stop Attacking'),
(1835100,9,4,0,0,0,100,0,0,0,0,0,24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lump - Script - Evade'),
(1835100,9,5,0,0,0,100,0,0,0,0,0,28,42648,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lump - Script - Remove Sleeping Sleep');
