-- zrbfacore: Caverns of Time, the Time Watcher bronze dragons (19918) stood in mid-air in their ground pose
-- (Four, 2026-12-04: "The Time Watcher dragons are also standing in the air", guid 276396).
-- Cause: neither the template addon nor the one spawn addon (276361) sets an animation tier, so the airborne
-- dragons play the standing animation. bytes1 50331648 puts 3 (fly) in the animation tier byte, which this core
-- sends as the fly pose (same value used for other flyers, e.g. Thunder Bluff wind riders). Dragons have a fly
-- animation, so tier 3 suits them (humanoids would swim, see 2026_11_11_07).
UPDATE `creature_template_addon` SET `bytes1` = 50331648 WHERE `entry` = 19918;
INSERT INTO `creature_template_addon` (`entry`, `path_id`, `mount`, `bytes1`, `bytes2`, `emote`, `aiAnimKit`, `movementAnimKit`, `meleeAnimKit`, `visibilityDistanceType`, `auras`)
SELECT 19918, 0, 0, 50331648, 1, 0, 0, 0, 0, 3, '' FROM DUAL WHERE NOT EXISTS (SELECT 1 FROM `creature_template_addon` WHERE `entry` = 19918);
UPDATE `creature_addon` SET `bytes1` = 50331648 WHERE `guid` IN (SELECT `guid` FROM `creature` WHERE `id` = 19918);

SELECT CONCAT('Time Watchers flying ', (SELECT COUNT(*) FROM `creature` c LEFT JOIN `creature_addon` a ON a.`guid` = c.`guid`
    JOIN `creature_template_addon` ta ON ta.`entry` = c.`id` WHERE c.`id` = 19918 AND COALESCE(a.`bytes1`, ta.`bytes1`) = 50331648),
  ' of ', (SELECT COUNT(*) FROM `creature` WHERE `id` = 19918)) AS `check`;
