-- World fixes: Zangarmarsh beacon skirmishes (2026-12-04)
-- Four: the Hellfire and Terokkar tower skirmishes for Zangarmarsh too. While players of one faction capture the East
-- or West Beacon with no enemy players there, waves of the other faction's soldiers attack them (one soldier per wave,
-- a class picked at random from all thirteen, no class twice; wave 4 is an elite and the beacon holds until it is
-- dead). Each soldier gives honor and an honorable kill. With both beacons, that faction's Field Scout hands out a
-- battle standard to plant at Twin Spire Ruins (Twin Spire Blessing). Ten minutes after one faction took both
-- beacons (or after it planted the standard, if later), both beacons and the ruins go back to neutral.
-- This file is the soldiers and the field fixes; the waves and the reset are in
-- tools/bfa/zangarmarsh-beacon-skirmish.patch (after broggok-breather.patch). Needs 2026_11_26_30..32 run first.
-- Our own design, not Blizzard's: copies of the Terokkar soldiers (same classes, stats and spells), renamed
-- Zabra'jin (Horde, attack Alliance players) and Telredor (Alliance, attack Horde players). The warriors wear
-- the looks and weapons of TDB 8.3.7's Zabra'jin Guard and Telredor Guard. Levels scale like Zangarmarsh's mobs
-- (60-83), elites one level above.
--   Horde:    9100209-9100215 warrior, frost mage, fire mage, hunter, shaman, warlock, rogue; 9100216 warrior elite;
--             9100217-9100234 the rest of the pool (same order as 9100173-9100190)
--   Alliance: 9100235-9100241, 9100242 elite, 9100243-9100260 (as 9100191-9100208)
-- Field fixes, against TDB 8.3.7:
--   - static copies of the capture banners removed: both beacon banners (67060, 67061) and three Twin Spire Ruins
--     banners stacked on one spot (67063 Alliance, 49322 Horde, 7319 neutral). The core spawns its own; ours stood
--     on top of them and could not be used. TDB has only one of them.
--   - static copies of the two Field Scouts removed (63582 Horde, 64663 Alliance). TDB has none; the core spawns
--     its own, which are the ones whose battle standard option works. Same entries, so their vendor stays.
--   - the battle standard option: the Alliance one was a plain gossip option (shown always, did nothing); the Horde
--     scout had none. Both are now the outdoor PvP option, shown only while your faction holds both beacons.
-- Safe to run twice.

DROP TEMPORARY TABLE IF EXISTS `zm_map`;
CREATE TEMPORARY TABLE `zm_map` (`old` INT UNSIGNED NOT NULL PRIMARY KEY, `new` INT UNSIGNED NOT NULL);
INSERT INTO `zm_map` (`old`,`new`) VALUES
(9100107,9100209),
(9100108,9100210),
(9100123,9100211),
(9100124,9100212),
(9100125,9100213),
(9100126,9100214),
(9100127,9100215),
(9100109,9100216),
(9100173,9100217),
(9100174,9100218),
(9100175,9100219),
(9100176,9100220),
(9100177,9100221),
(9100178,9100222),
(9100179,9100223),
(9100180,9100224),
(9100181,9100225),
(9100182,9100226),
(9100183,9100227),
(9100184,9100228),
(9100185,9100229),
(9100186,9100230),
(9100187,9100231),
(9100188,9100232),
(9100189,9100233),
(9100190,9100234),
(9100110,9100235),
(9100111,9100236),
(9100128,9100237),
(9100129,9100238),
(9100130,9100239),
(9100131,9100240),
(9100132,9100241),
(9100112,9100242),
(9100191,9100243),
(9100192,9100244),
(9100193,9100245),
(9100194,9100246),
(9100195,9100247),
(9100196,9100248),
(9100197,9100249),
(9100198,9100250),
(9100199,9100251),
(9100200,9100252),
(9100201,9100253),
(9100202,9100254),
(9100203,9100255),
(9100204,9100256),
(9100205,9100257),
(9100206,9100258),
(9100207,9100259),
(9100208,9100260);

-- creature_template: copy, renamed
DELETE FROM `creature_template` WHERE `entry` BETWEEN 9100209 AND 9100260;
DROP TEMPORARY TABLE IF EXISTS `zm_ct`;
CREATE TEMPORARY TABLE `zm_ct` AS SELECT t.* FROM `creature_template` t JOIN `zm_map` m ON m.`old`=t.`entry`;
UPDATE `zm_ct` t JOIN `zm_map` m ON m.`old`=t.`entry` SET t.`entry`=m.`new`;
UPDATE `zm_ct` SET `minlevel`=60, `name`=REPLACE(REPLACE(`name`,'Stonebreaker','Zabra''jin'),'Allerian','Telredor');
INSERT INTO `creature_template` SELECT * FROM `zm_ct`;
DROP TEMPORARY TABLE `zm_ct`;

-- level scaling like Zangarmarsh's mobs (60-83)
DELETE FROM `creature_template_scaling` WHERE `Entry` BETWEEN 9100209 AND 9100260;
DROP TEMPORARY TABLE IF EXISTS `zm_cs`;
CREATE TEMPORARY TABLE `zm_cs` AS SELECT s.* FROM `creature_template_scaling` s JOIN `zm_map` m ON m.`old`=s.`Entry`;
UPDATE `zm_cs` s JOIN `zm_map` m ON m.`old`=s.`Entry` SET s.`Entry`=m.`new`, s.`LevelScalingMin`=60;
INSERT INTO `creature_template_scaling` SELECT * FROM `zm_cs`;
DROP TEMPORARY TABLE `zm_cs`;

-- looks
DELETE FROM `creature_template_model` WHERE `CreatureID` BETWEEN 9100209 AND 9100260;
DROP TEMPORARY TABLE IF EXISTS `zm_cm`;
CREATE TEMPORARY TABLE `zm_cm` AS SELECT c.* FROM `creature_template_model` c JOIN `zm_map` m ON m.`old`=c.`CreatureID`
  WHERE c.`CreatureID` NOT IN (9100107,9100109,9100110,9100112);
UPDATE `zm_cm` c JOIN `zm_map` m ON m.`old`=c.`CreatureID` SET c.`CreatureID`=m.`new`;
INSERT INTO `creature_template_model` SELECT * FROM `zm_cm`;
DROP TEMPORARY TABLE `zm_cm`;
-- warriors: Zabra'jin Guard (18909) and Telredor Guard (18922)
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(9100209,0,18308,1,1,0),(9100209,1,18309,1,1,0),(9100209,2,19665,1,1,0),(9100209,3,19666,1,1,0),
(9100216,0,18308,1,1,0),(9100216,1,18309,1,1,0),(9100216,2,19665,1,1,0),(9100216,3,19666,1,1,0),
(9100235,0,18330,1,1,0),(9100235,1,18331,1,1,0),(9100235,2,19476,1,1,0),(9100235,3,19477,1,1,0),
(9100242,0,18330,1,1,0),(9100242,1,18331,1,1,0),(9100242,2,19476,1,1,0),(9100242,3,19477,1,1,0);

-- weapons
DELETE FROM `creature_equip_template` WHERE `CreatureID` BETWEEN 9100209 AND 9100260;
DROP TEMPORARY TABLE IF EXISTS `zm_ce`;
CREATE TEMPORARY TABLE `zm_ce` AS SELECT e.* FROM `creature_equip_template` e JOIN `zm_map` m ON m.`old`=e.`CreatureID`
  WHERE e.`CreatureID` NOT IN (9100107,9100109,9100110,9100112);
UPDATE `zm_ce` e JOIN `zm_map` m ON m.`old`=e.`CreatureID` SET e.`CreatureID`=m.`new`;
INSERT INTO `creature_equip_template` SELECT * FROM `zm_ce`;
DROP TEMPORARY TABLE `zm_ce`;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`ItemID2`,`ItemID3`) VALUES
(9100209,1,10611,12452,5262),(9100216,1,10611,12452,5262),
(9100235,1,29706,29638,34312),(9100242,1,29706,29638,34312);

-- spells (SmartAI)
DELETE FROM `smart_scripts` WHERE `entryorguid` BETWEEN 9100209 AND 9100260 AND `source_type`=0;
DROP TEMPORARY TABLE IF EXISTS `zm_ss`;
CREATE TEMPORARY TABLE `zm_ss` AS SELECT s.* FROM `smart_scripts` s JOIN `zm_map` m ON m.`old`=s.`entryorguid` WHERE s.`source_type`=0;
UPDATE `zm_ss` s JOIN `zm_map` m ON m.`old`=s.`entryorguid` SET s.`entryorguid`=m.`new`,
  s.`comment`=REPLACE(REPLACE(s.`comment`,'Stonebreaker','Zabra''jin'),'Allerian','Telredor');
INSERT INTO `smart_scripts` SELECT * FROM `zm_ss`;
DROP TEMPORARY TABLE `zm_ss`;
DROP TEMPORARY TABLE `zm_map`;

-- static capture banners and field scouts (the core spawns its own)
DELETE FROM `gameobject_addon` WHERE `guid` IN (67060,67061,67063,49322,7319);
DELETE FROM `gameobject` WHERE `guid` IN (67060,67061,67063,49322,7319) AND `id` IN (182522,182523,182527,182528,182529);
DELETE FROM `creature` WHERE `guid` IN (63582,64663) AND `id` IN (18564,18581);

-- battle standard option: outdoor PvP gossip (type 19), shown by the script only while your faction holds both beacons
UPDATE `gossip_menu_option` SET `OptionType`=19, `OptionNpcFlag`=1 WHERE `MenuId`=7724 AND `OptionIndex`=0;
DELETE FROM `gossip_menu_option` WHERE `MenuId`=7722 AND `OptionIndex`=0;
INSERT INTO `gossip_menu_option` (`MenuId`,`OptionIndex`,`OptionIcon`,`OptionText`,`OptionBroadcastTextId`,`OptionType`,`OptionNpcFlag`,`VerifiedBuild`) VALUES
(7722,0,0,'Give me a battle standard. I will take control of Twin Spire Ruins.',15537,19,1,0);

-- Summary: expect 52 52 140 46 268 0 0 2
SELECT (SELECT COUNT(*) FROM `creature_template` WHERE `entry` BETWEEN 9100209 AND 9100260) AS `soldiers`,
       (SELECT COUNT(*) FROM `creature_template_scaling` WHERE `Entry` BETWEEN 9100209 AND 9100260) AS `scaling`,
       (SELECT COUNT(*) FROM `creature_template_model` WHERE `CreatureID` BETWEEN 9100209 AND 9100260) AS `models`,
       (SELECT COUNT(*) FROM `creature_equip_template` WHERE `CreatureID` BETWEEN 9100209 AND 9100260) AS `weapons`,
       (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` BETWEEN 9100209 AND 9100260 AND `source_type`=0) AS `spells`,
       (SELECT COUNT(*) FROM `gameobject` WHERE `guid` IN (67060,67061,67063,49322,7319)) AS `static_banners`,
       (SELECT COUNT(*) FROM `creature` WHERE `guid` IN (63582,64663)) AS `static_scouts`,
       (SELECT COUNT(*) FROM `gossip_menu_option` WHERE `MenuId` IN (7722,7724) AND `OptionType`=19) AS `standard_options`;
