-- Escape from Durnholde: Lordaeron Watchman (17814) template flags as TDB 8.3.7, 2026-12-09.
--
-- Found (survey after Four's escort run): the Watchmen Thrall meets on the road carried UNIT_FLAG_FLEEING
-- (0x800000; unit_flags 8421440), which the client treats as a fleeing, control-lost unit. TDB 8.3.7 has 32832.
-- The Watchmen and Lordaeron Sentries stay neutral to players and hostile to Thrall (faction 1749): that is
-- Blizzard's setup.
--
-- Safe to run again.
-- Undo: UPDATE `creature_template` SET `unit_flags` = 8421440 WHERE `entry` = 17814;

UPDATE `creature_template` SET `unit_flags` = 32832 WHERE `entry` = 17814;

-- Check: expect Watchman unit_flags 32832
SELECT CONCAT('Watchman unit_flags ', (SELECT `unit_flags` FROM `creature_template` WHERE `entry` = 17814)) AS `Check`;
