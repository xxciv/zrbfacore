-- Altar of Damnation, Shadowmoon Valley: the five Remnants (Aspect of Gul'dan) and the spirit of Gul'dan.
-- Ours: Remnants of Hate/Malice/Greed/Corruption/Pride (22094, 22437-22440) had dump faction 14 (hostile to everyone)
-- and a dump script casting an invisibility aura meant for an unrelated quest; Gul'dan 17008 lacked IMMUNE_TO_PC, so
-- hitting a Remnant pulled Gul'dan into the fight. TDB 8.3.7: Remnants faction 1841 (friendly to players), no script,
-- only their spirit-particle aura; Gul'dan unit_flags 33536 (immune to players and NPCs) + civilian. Now as TDB.
-- Safe to run twice.

UPDATE `creature_template` SET `faction`=1841, `AIName`='' WHERE `entry` IN (22094,22437,22438,22439,22440);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (22094,22437,22438,22439,22440) AND `source_type`=0;
UPDATE `creature_template` SET `unit_flags`=33536, `flags_extra`=`flags_extra`|2 WHERE `entry`=17008;

SELECT 'altar' AS `check`,
 (SELECT COUNT(*) FROM `creature_template` WHERE `entry` IN (22094,22437,22438,22439,22440) AND `faction`=1841) AS `friendly_remnants_5`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (22094,22437,22438,22439,22440) AND `source_type`=0) AS `remnant_rows_0`,
 (SELECT `unit_flags` FROM `creature_template` WHERE `entry`=17008) AS `guldan_flags_33536`;
