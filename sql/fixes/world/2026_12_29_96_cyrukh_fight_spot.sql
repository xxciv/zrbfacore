-- The Cipher of Damnation (10588): Cyrukh and Oronok's family never fight (Four, 2026-12-29, after _95).
-- Cause (HavenCore movement): Cyrukh ends his 1-point path 21181 down in the lava at z 39.8, while Oronok and his
-- sons end their TDB paths up on the ledge west of the altar at z 57-58, 35-43 yd away. When Cyrukh attacks Oronok
-- he finds no ground path up the slope, gets flagged "cannot reach target" and, in this core, a creature with that
-- flag counts as evading attacks (Creature::IsEvadingAttacks), so the sons' attack orders are refused too; 5 s later
-- Cyrukh evades back to his spot and nobody fights until the player hits him. TDB and AzerothCore have the same data.
-- Now: Cyrukh walks on to a second point on the ledge, where the dump's own static copy of him stood (-3648.56,
-- 1825.85, 52.642, the retail fight spot, 27 yd from Oronok; the dump's static sons stood 15 yd from it), and his
-- "reached" script (set home, lose immunity, attack Oronok, call the sons) runs there. His walk speed goes back to
-- TDB's (dump 4 = he raced). Safe to run twice.

DELETE FROM `waypoints` WHERE `entry`=21181 AND `pointid`=2;
INSERT INTO `waypoints` (`entry`,`pointid`,`position_x`,`position_y`,`position_z`,`point_comment`) VALUES
(21181,2,-3648.56,1825.85,52.642,'Cyrukh the Firelord - fight spot on the ledge');
UPDATE `smart_scripts` SET `event_param1`=2 WHERE `entryorguid`=21181 AND `source_type`=0 AND `id`=5 AND `event_type`=40;
UPDATE `creature_template` SET `speed_walk`=1.71, `speed_run`=1.14286 WHERE `entry`=21181;

SELECT 'cyrukh' AS `check`,
 (SELECT COUNT(*) FROM `waypoints` WHERE `entry`=21181) AS `path_points_2`,
 (SELECT `event_param1` FROM `smart_scripts` WHERE `entryorguid`=21181 AND `source_type`=0 AND `id`=5) AS `release_at_point_2`;
