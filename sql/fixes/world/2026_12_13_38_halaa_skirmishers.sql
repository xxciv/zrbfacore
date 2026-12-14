-- World fixes: Halaa capture skirmish (2026-12-13)
-- Four: Halaa as a plain capture, with soldiers of the other faction attacking while you claim it, like the
-- Hellfire, Terokkar and Zangarmarsh skirmishes. Halaa starts neutral (no guards). While players of one faction stand
-- at the Halaa banner with no enemy players there, waves of the other faction's soldiers attack them: as the
-- Zangarmarsh beacons, waves 1-4 one soldier, 5-7 one or two, wave 8 an elite, and the bar holds just short of
-- capture until the elite is dead. Then the town is yours (its guards, vendors and roosts spawn, as before) until
-- it has been held 4 hours with nobody challenging it, when Halaa goes back to neutral.
-- Each soldier gives honor and an honorable kill, a Halaa Battle Token and credit for In Defense of Halaa /
-- Enemies, Old and New (the kill credit an enemy player gives).
-- This file is the soldiers; the waves are in tools/bfa/halaa-skirmish.patch (after quest-reward-scaling.patch).
-- Needs 2026_11_26_30..32 and 2026_12_04_30 run first.
-- Our own design, not Blizzard's: copies of the Zangarmarsh soldiers (same classes, stats and spells; those are
-- copies of the Terokkar ones), renamed Garadar (Horde, attack Alliance players) and Telaar (Alliance, attack Horde
-- players). The warriors wear the looks and weapons of the Horde and Alliance Halaani Guards. Levels scale like
-- Nagrand's mobs (64-83), elites one level above.
--   Horde:    9100261-9100267 warrior, frost mage, fire mage, hunter, shaman, warlock, rogue; 9100268 warrior elite;
--             9100269-9100286 the rest of the pool (same order as 9100217-9100234)
--   Alliance: 9100287-9100293, 9100294 elite, 9100295-9100312 (as 9100243-9100260)
-- Safe to run twice.

-- creature_template: copy of 9100209-9100260, 52 entries on, renamed
DELETE FROM `creature_template` WHERE `entry` BETWEEN 9100261 AND 9100312;
DROP TEMPORARY TABLE IF EXISTS `na_ct`;
CREATE TEMPORARY TABLE `na_ct` AS SELECT * FROM `creature_template` WHERE `entry` BETWEEN 9100209 AND 9100260;
UPDATE `na_ct` SET `entry`=`entry`+52, `minlevel`=64,
  `name`=REPLACE(REPLACE(`name`,'Zabra''jin','Garadar'),'Telredor','Telaar');
INSERT INTO `creature_template` SELECT * FROM `na_ct`;
DROP TEMPORARY TABLE `na_ct`;

-- level scaling like Nagrand's mobs (64-83)
DELETE FROM `creature_template_scaling` WHERE `Entry` BETWEEN 9100261 AND 9100312;
DROP TEMPORARY TABLE IF EXISTS `na_cs`;
CREATE TEMPORARY TABLE `na_cs` AS SELECT * FROM `creature_template_scaling` WHERE `Entry` BETWEEN 9100209 AND 9100260;
UPDATE `na_cs` SET `Entry`=`Entry`+52, `LevelScalingMin`=64;
INSERT INTO `creature_template_scaling` SELECT * FROM `na_cs`;
DROP TEMPORARY TABLE `na_cs`;

-- looks
DELETE FROM `creature_template_model` WHERE `CreatureID` BETWEEN 9100261 AND 9100312;
DROP TEMPORARY TABLE IF EXISTS `na_cm`;
CREATE TEMPORARY TABLE `na_cm` AS SELECT * FROM `creature_template_model` WHERE `CreatureID` BETWEEN 9100209 AND 9100260
  AND `CreatureID` NOT IN (9100209,9100216,9100235,9100242);
UPDATE `na_cm` SET `CreatureID`=`CreatureID`+52;
INSERT INTO `creature_template_model` SELECT * FROM `na_cm`;
DROP TEMPORARY TABLE `na_cm`;
-- warriors: Horde Halaani Guard (18192) and Alliance Halaani Guard (18256)
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(9100261,0,18253,1,1,0),(9100261,1,18258,1,1,0),(9100261,2,18259,1,1,0),(9100261,3,18260,1,1,0),
(9100268,0,18253,1,1,0),(9100268,1,18258,1,1,0),(9100268,2,18259,1,1,0),(9100268,3,18260,1,1,0),
(9100287,0,18254,1,1,0),(9100287,1,18255,1,1,0),(9100287,2,18256,1,1,0),(9100287,3,18257,1,1,0),
(9100294,0,18254,1,1,0),(9100294,1,18255,1,1,0),(9100294,2,18256,1,1,0),(9100294,3,18257,1,1,0);

-- weapons
DELETE FROM `creature_equip_template` WHERE `CreatureID` BETWEEN 9100261 AND 9100312;
DROP TEMPORARY TABLE IF EXISTS `na_ce`;
CREATE TEMPORARY TABLE `na_ce` AS SELECT * FROM `creature_equip_template` WHERE `CreatureID` BETWEEN 9100209 AND 9100260
  AND `CreatureID` NOT IN (9100209,9100216,9100235,9100242);
UPDATE `na_ce` SET `CreatureID`=`CreatureID`+52;
INSERT INTO `creature_equip_template` SELECT * FROM `na_ce`;
DROP TEMPORARY TABLE `na_ce`;
INSERT INTO `creature_equip_template` (`CreatureID`,`ID`,`ItemID1`,`ItemID2`,`ItemID3`) VALUES
(9100261,1,27405,27406,5259),(9100268,1,27405,27406,5259),
(9100287,1,27407,24331,2551),(9100294,1,27407,24331,2551);

-- spells (SmartAI)
DELETE FROM `smart_scripts` WHERE `entryorguid` BETWEEN 9100261 AND 9100312 AND `source_type`=0;
DROP TEMPORARY TABLE IF EXISTS `na_ss`;
CREATE TEMPORARY TABLE `na_ss` AS SELECT * FROM `smart_scripts` WHERE `entryorguid` BETWEEN 9100209 AND 9100260 AND `source_type`=0;
UPDATE `na_ss` SET `entryorguid`=`entryorguid`+52,
  `comment`=REPLACE(REPLACE(`comment`,'Zabra''jin','Garadar'),'Telredor','Telaar');
INSERT INTO `smart_scripts` SELECT * FROM `na_ss`;
DROP TEMPORARY TABLE `na_ss`;

-- Summary: expect 52 52 140 46 268 0
SELECT (SELECT COUNT(*) FROM `creature_template` WHERE `entry` BETWEEN 9100261 AND 9100312) AS `soldiers`,
       (SELECT COUNT(*) FROM `creature_template_scaling` WHERE `Entry` BETWEEN 9100261 AND 9100312) AS `scaling`,
       (SELECT COUNT(*) FROM `creature_template_model` WHERE `CreatureID` BETWEEN 9100261 AND 9100312) AS `models`,
       (SELECT COUNT(*) FROM `creature_equip_template` WHERE `CreatureID` BETWEEN 9100261 AND 9100312) AS `weapons`,
       (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` BETWEEN 9100261 AND 9100312 AND `source_type`=0) AS `spells`,
       (SELECT COUNT(*) FROM `creature_template` WHERE `entry` BETWEEN 9100261 AND 9100312 AND `name` LIKE '%Zabra%' OR `entry` BETWEEN 9100261 AND 9100312 AND `name` LIKE '%Telredor%') AS `old_names`;
