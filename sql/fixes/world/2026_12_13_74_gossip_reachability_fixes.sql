-- Gossip reachability pass (Nagrand, Zangarmarsh, Terokkar, Shattrath), Herald 2026-12-13.
-- Found by walking every quest NPC's gossip menu chain and checking that each option a quest
-- needs actually shows (OptionType/OptionNpcFlag vs the NPC's npcflag) and does something.
-- TDB 8.3.7 shares most of these gaps, which is why the TDB compare missed them.

-- ---------------------------------------------------------------------------------------------
-- Lantresor of the Blade 18261 (Diplomatic Measures 10107/10108, Nagrand).
-- The last page had two identical "What do I need to do?" options. Only option 0 gives the
-- credit; option 1 (no broadcast text, no script) did nothing. TDB hides option 1.
UPDATE `gossip_menu_option` SET `OptionType`=0, `OptionNpcFlag`=0 WHERE `MenuId`=7676 AND `OptionIndex`=1;

-- ---------------------------------------------------------------------------------------------
-- Lump 18351 (Not On My Watch! 9918, Nagrand).
-- First option showed the cut-off French text "J'ai besoin de r" (no broadcast text): TDB text.
UPDATE `gossip_menu_option` SET `OptionText`='I need answers, ogre!', `OptionBroadcastTextId`=15283
    WHERE `MenuId`=21290 AND `OptionIndex`=0;
-- Second page had an extra "Is the trial complete?" option that does nothing (TDB hides it).
UPDATE `gossip_menu_option` SET `OptionType`=0, `OptionNpcFlag`=0 WHERE `MenuId`=21291 AND `OptionIndex`=0;

-- ---------------------------------------------------------------------------------------------
-- Private Weeks 18715 (Who Are They? 10040, Terokkar, Alliance).
-- "Private Weeks, I need another disguise." did nothing: his script listened on menu 21253, which
-- in this database is a BfA menu (Sentinel Quoram 124070, The Longest Vigil 47883), so it never
-- matched. Mirror Scout Neftis 18714 (Horde side): option shows while 10040 is taken and casts
-- Who Are They: Cast from Questgiver 48917.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=7771 AND `SourceEntry`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,7771,0,0,0,9,0,10040,0,0,0,0,0,'','Private Weeks - Another disguise only while Who Are They? is taken');
UPDATE `smart_scripts` SET `event_param1`=7771, `comment`='Private Weeks - On Gossip 7771 Option 0 - Cast Who Are They: Cast from Questgiver'
    WHERE `entryorguid`=18715 AND `source_type`=0 AND `event_type`=62 AND `event_param1`=21253 AND `action_type`=11 AND `action_param1`=48917;

-- ---------------------------------------------------------------------------------------------
-- Empoor 18482 + Empoor's Bodyguard 18483 (By Any Means Necessary 9978, Terokkar).
-- Empoor opened menu 7705 (his "after the beating" page) so the threat option on 7704 never
-- showed, and nothing made him fight. Retail: threaten him, he and his bodyguard attack, at low
-- health both stop and he talks. Event ported from TDB 12.1 (TDB 8.3.7 has none).
-- Kept his quest marker on at all times (TDB 12.1 hides it until he is beaten and for 2 minutes
-- after, which can lock out Wind Trader Lathrai 9979 if that window is missed).
UPDATE `creature_template` SET `gossip_menu_id`=7704 WHERE `entry`=18482;

DELETE FROM `creature_text` WHERE `CreatureID`=18482;
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(18482,0,0,'What is the meaning of this?!',12,0,100,0,0,0,15487,0,'Empoor');

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (18482,18483) AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (1848200,1848201,1848202) AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18482,0,0,0,11,0,100,0,0,0,0,0,42,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - On Respawn - Set Invincibility at 1 HP'),
(18482,0,1,2,62,0,100,0,7704,0,0,0,80,1848200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - On Gossip 7704 Option 0 - Run Script (fight)'),
(18482,0,2,0,61,0,100,0,0,0,0,0,72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Empoor - Linked - Close Gossip'),
(18482,0,3,0,2,0,100,1,0,1,0,0,80,1848201,2,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - Between 0-1% Health - Run Script (give up)'),
(18482,0,4,0,0,0,100,0,3000,5000,9000,12000,11,12548,0,0,0,0,0,2,0,0,0,0,0,0,0,'Empoor - In Combat - Cast Frost Shock'),
(18482,0,5,0,23,0,100,0,12550,0,1000,2000,11,12550,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - On Has No Aura Lightning Shield - Cast Lightning Shield'),
(18482,0,6,0,7,0,100,0,0,0,0,0,80,1848202,2,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - On Evade - Run Script (calm down)'),
(1848200,9,0,0,0,0,100,0,0,0,0,0,2,1679,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - On Script - Set Faction 1679'),
(1848200,9,1,0,0,0,100,0,0,0,0,0,42,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - On Script - Set Invincibility at 1 HP'),
(1848200,9,2,0,0,0,100,0,0,0,0,0,45,1,1,0,0,0,0,19,18483,30,0,0,0,0,0,'Empoor - On Script - Set Data 1 1 on Empoor''s Bodyguard'),
(1848200,9,3,0,0,0,100,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - On Script - Say Line 0'),
(1848200,9,4,0,0,0,100,0,0,0,0,0,49,0,0,0,0,0,0,21,40,0,0,0,0,0,0,'Empoor - On Script - Start Attacking Closest Player'),
(1848201,9,0,0,0,0,100,0,0,0,0,0,2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - On Script - Set Faction 35'),
(1848201,9,1,0,0,0,100,0,0,0,0,0,27,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - On Script - Stop Combat'),
(1848201,9,2,0,0,0,100,0,0,0,0,0,45,2,2,0,0,0,0,19,18483,30,0,0,0,0,0,'Empoor - On Script - Set Data 2 2 on Empoor''s Bodyguard'),
(1848202,9,0,0,0,0,100,0,20000,20000,0,0,2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor - On Script - Set Faction 35'),
(18483,0,0,1,38,0,100,0,1,1,0,0,2,1679,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor''s Bodyguard - On Data Set 1 1 - Set Faction 1679'),
(18483,0,1,0,61,0,100,0,0,0,0,0,49,0,0,0,0,0,0,21,40,0,0,0,0,0,0,'Empoor''s Bodyguard - Linked - Start Attacking Closest Player'),
(18483,0,2,3,38,0,100,0,2,2,0,0,2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor''s Bodyguard - On Data Set 2 2 - Set Faction 35'),
(18483,0,3,0,61,0,100,0,0,0,0,0,27,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor''s Bodyguard - Linked - Stop Combat'),
(18483,0,4,0,0,0,100,0,3000,5000,10000,14000,11,11977,0,0,0,0,0,2,0,0,0,0,0,0,0,'Empoor''s Bodyguard - In Combat - Cast Rend'),
(18483,0,5,0,0,0,100,0,5000,7000,15000,20000,11,13730,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor''s Bodyguard - In Combat - Cast Demoralizing Shout'),
(18483,0,6,0,7,0,100,0,0,0,0,0,2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Empoor''s Bodyguard - On Evade - Set Faction 35');

-- Spawns: the dump has TDB's walking Empoor 66605 (path 666050 missing from its addon) plus a
-- second, standing Empoor 65816 with a bodyguard 65815 elsewhere on the road. The walker's
-- formation pointed at guid 66606, which here is a Bloodmyst creature (17352), not a bodyguard.
-- Keep one Empoor (the TDB walker, same quest starter/ender), give him his path, and move the
-- existing bodyguard 65815 to TDB's bodyguard spot in his formation.
DELETE FROM `creature` WHERE `guid`=65816 AND `id`=18482;
DELETE FROM `creature_addon` WHERE `guid`=65816;
DELETE FROM `creature_addon` WHERE `guid`=66605;
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(66605,666050,0,0,1,0,0,0,0,0,'');
UPDATE `creature` SET `position_x`=-1956.58, `position_y`=4751.76, `position_z`=-2.86066, `orientation`=2.00512, `MovementType`=0, `spawndist`=0
    WHERE `guid`=65815 AND `id`=18483;
DELETE FROM `creature_formations` WHERE `leaderGUID`=66605 OR `memberGUID` IN (66605,65815,65816);
INSERT INTO `creature_formations` (`leaderGUID`,`memberGUID`,`dist`,`angle`,`groupAI`,`point_1`,`point_2`) VALUES
(66605,66605,0,0,515,0,0),
(66605,65815,2,270,515,0,0);
