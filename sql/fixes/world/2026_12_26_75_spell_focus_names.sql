-- Spell focus objects with placeholder names ("TEMP ...", the requirement text) showed that name when you
-- hovered the spot, e.g. "TEMP Altar of Goc and that Goc has not been summoned" (Four 2026-12-26).
-- 1) Plain names for the three from today's focus fixes.
-- 2) Every spell focus object (type 8) still named "TEMP ..." gets GO_FLAG_NOT_SELECTABLE (0x10): no
--    tooltip or highlight, as retail focus spots. Spell focus checks don't need the object selectable.
--    `.gobject target` still finds them. Delete the client's Cache folder to see the change.
UPDATE `gameobject_template` SET `name` = 'Altar of Goc' WHERE `entry` = 300125;
UPDATE `gameobject_template` SET `name` = 'Equinex Monolith' WHERE `entry` = 300138;
UPDATE `gameobject_template` SET `name` = 'Foulweald Totem Mound' WHERE `entry` = 300131;

DROP TEMPORARY TABLE IF EXISTS `zr_focus_hide`;
CREATE TEMPORARY TABLE `zr_focus_hide` (`entry` INT UNSIGNED NOT NULL PRIMARY KEY);
INSERT INTO `zr_focus_hide` SELECT `entry` FROM `gameobject_template`
WHERE `type` = 8 AND (`name` LIKE 'TEMP %' OR `entry` IN (300125, 300138, 300131));

INSERT IGNORE INTO `gameobject_template_addon` (`entry`, `faction`, `flags`, `mingold`, `maxgold`, `WorldEffectID`, `AIAnimKitID`)
SELECT `entry`, 0, 0, 0, 0, 0, 0 FROM `zr_focus_hide`;
UPDATE `gameobject_template_addon` a JOIN `zr_focus_hide` h ON h.`entry` = a.`entry` SET a.`flags` = a.`flags` | 16;

SELECT 'focus_hidden' AS `check`, COUNT(*) AS `n` FROM `gameobject_template_addon` a JOIN `zr_focus_hide` h ON h.`entry` = a.`entry` WHERE (a.`flags` & 16) <> 0;
DROP TEMPORARY TABLE `zr_focus_hide`;
