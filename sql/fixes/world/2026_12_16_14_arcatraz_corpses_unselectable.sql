-- The Arcatraz: Defender Corpse (21303) and Warder Corpse (21304) could be targeted and attacked.
-- They are set dressing that bursts into a Protean Horror when a player walks within 8 yards
-- (out-of-combat line-of-sight script, 2026_12_16_06). TDB 8.3.7 has them feign-dead and civilian.
-- Now not selectable and immune to players and NPCs (as the Shattered Halls corpses, 2026_12_14_02);
-- the line-of-sight burst still fires. Safe to run twice.
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 33555200 WHERE `entry` IN (21303,21304);

SELECT CONCAT('selectable corpses ', (SELECT COUNT(*) FROM `creature_template` WHERE `entry` IN (21303,21304) AND (`unit_flags` & 33555200) <> 33555200)) AS `check`;
