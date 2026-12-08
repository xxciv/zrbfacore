-- Critters flee and drop combat again (CritterAI instead of an empty SmartAI), 2026-12-08.
--
-- Found (Four, 2026-12-08, Mana-Tombs): a Spider critter (14881, spawn 355566) kept the player in combat until it was
-- killed. The core gives a critter its own CritterAI (on being hit it flees, and it leaves combat as soon as nobody is
-- attacking it) only when the template names no AI. Our dump set AIName 'SmartAI' on 1,630 critter templates, 1,548
-- of them with no script rows at all, so those critters got an empty SmartAI instead: no fleeing, and a fight with
-- one could hang. Pandaria leaves AIName empty on critters.
-- Changed: AIName cleared on every critter template (type 8) that has no ScriptName and no script rows of its own or
-- on any of its spawns. Critters with a real script keep SmartAI. Two Spider spawns carry their own scripts (190749
-- in the Swamp of Sorrows, 272803 in Stonetalon); they move to a copy of the Spider template (9101000, SmartAI) so
-- their scripts keep running and the other 723 Spiders become plain critters. Wild battle pets are not affected (none of these
-- templates carries the wild battle pet flag). Backup in zr_backup_critter_ainame. Safe to run again.
-- Undo: UPDATE `creature` SET `id` = 14881 WHERE `guid` IN (190749, 272803);
--       UPDATE `creature_template` t JOIN `zr_backup_critter_ainame` b ON b.`entry` = t.`entry` SET t.`AIName` = b.`AIName`;

-- Scripted Spider spawns onto their own copy of the template
DELETE FROM `creature_template` WHERE `entry` = 9101000;
CREATE TEMPORARY TABLE `zr_tmp_spider` AS SELECT * FROM `creature_template` WHERE `entry` = 14881;
UPDATE `zr_tmp_spider` SET `entry` = 9101000, `AIName` = 'SmartAI';
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_spider`;
DROP TEMPORARY TABLE `zr_tmp_spider`;
DELETE FROM `creature_template_model` WHERE `CreatureID` = 9101000;
CREATE TEMPORARY TABLE `zr_tmp_spider` AS SELECT * FROM `creature_template_model` WHERE `CreatureID` = 14881;
UPDATE `zr_tmp_spider` SET `CreatureID` = 9101000;
INSERT INTO `creature_template_model` SELECT * FROM `zr_tmp_spider`;
DROP TEMPORARY TABLE `zr_tmp_spider`;
DELETE FROM `creature_template_addon` WHERE `entry` = 9101000;
CREATE TEMPORARY TABLE `zr_tmp_spider` AS SELECT * FROM `creature_template_addon` WHERE `entry` = 14881;
UPDATE `zr_tmp_spider` SET `entry` = 9101000;
INSERT INTO `creature_template_addon` SELECT * FROM `zr_tmp_spider`;
DROP TEMPORARY TABLE `zr_tmp_spider`;
DELETE FROM `creature_template_scaling` WHERE `Entry` = 9101000;
CREATE TEMPORARY TABLE `zr_tmp_spider` AS SELECT * FROM `creature_template_scaling` WHERE `Entry` = 14881;
UPDATE `zr_tmp_spider` SET `Entry` = 9101000;
INSERT INTO `creature_template_scaling` SELECT * FROM `zr_tmp_spider`;
DROP TEMPORARY TABLE `zr_tmp_spider`;
UPDATE `creature` SET `id` = 9101000 WHERE `guid` IN (190749, 272803) AND `id` = 14881;

-- Critters without scripts: no AIName
CREATE TABLE IF NOT EXISTS `zr_backup_critter_ainame` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY, `AIName` VARCHAR(64) NOT NULL);
INSERT IGNORE INTO `zr_backup_critter_ainame` (`entry`, `AIName`)
SELECT t.`entry`, t.`AIName` FROM `creature_template` t
WHERE t.`type` = 8 AND t.`AIName` = 'SmartAI' AND t.`ScriptName` = ''
  AND NOT EXISTS (SELECT 1 FROM `smart_scripts` s WHERE s.`source_type` = 0 AND s.`entryorguid` = t.`entry`)
  AND NOT EXISTS (SELECT 1 FROM `smart_scripts` s JOIN `creature` c ON s.`entryorguid` = -CAST(c.`guid` AS SIGNED) WHERE s.`source_type` = 0 AND c.`id` = t.`entry`);
UPDATE `creature_template` t JOIN `zr_backup_critter_ainame` b ON b.`entry` = t.`entry`
SET t.`AIName` = '' WHERE t.`type` = 8 AND t.`AIName` = 'SmartAI';

-- Check: expect Spider and Roach AI none none, critters cleared 1548, scripted critters still SmartAI 82, scripted spiders 2
SELECT CONCAT('Spider and Roach AI ', (SELECT IF(`AIName` = '', 'none', `AIName`) FROM `creature_template` WHERE `entry` = 14881),
    ' ', (SELECT IF(`AIName` = '', 'none', `AIName`) FROM `creature_template` WHERE `entry` = 4076),
    ', critters cleared ', (SELECT COUNT(*) FROM `zr_backup_critter_ainame`),
    ', scripted critters still SmartAI ', (SELECT COUNT(*) FROM `creature_template` WHERE `type` = 8 AND `AIName` = 'SmartAI' AND `entry` <> 9101000),
    ', scripted spiders ', (SELECT COUNT(*) FROM `creature` WHERE `id` = 9101000)) AS `check`;
