-- The Botanica (map 553): Bloodwarder Protectors are hostile again, 2026-12-16.
--
-- Found (Four, 2026-12-16): the 20 Bloodwarder Protectors (17993) stood neutral (yellow). The dump gives them
-- faction 190 (as Pandaria); TDB 8.3.7 and AzerothCore use 16 (monster), like every other Bloodwarder. No other
-- mob in Botanica, Mechanar, Steamvault, Magisters' Terrace, Black Morass or Arcatraz differs this way.
--
-- Safe to run again.
-- Undo: UPDATE `creature_template` SET `faction` = 190 WHERE `entry` = 17993;

UPDATE `creature_template` SET `faction` = 16 WHERE `entry` = 17993;

SELECT CONCAT('neutral protectors ', (SELECT COUNT(*) FROM `creature_template` WHERE `entry` = 17993 AND `faction` <> 16)) AS `check`;
