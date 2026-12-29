-- Invasion Point: Cataclysm, follow-up to 2026_12_29_81: the teleport worked only when jumping in the middle.
-- Even a triggered Use Legion Teleporter (37387/37389) still needs the Legion Hold Teleporter focus object
-- (spell focus 1436) within half its Data1 (6 -> 3 yd) of the player, and the pad's areatrigger 4560 is a box
-- about 8.3 x 9.6 yd around it, so walking in from the edge failed silently.
-- Data1 6 -> 18 (9 yd) on our focus object 300110 (the only one with focus 1436), so the whole pad counts.
-- Safe to run twice.

UPDATE `gameobject_template` SET `Data1`=18 WHERE `entry`=300110 AND `type`=8 AND `Data0`=1436;

SELECT 'legion_hold_teleporter_focus' AS `check`,
 (SELECT `Data1` FROM `gameobject_template` WHERE `entry`=300110) AS `focus_size_18`;
