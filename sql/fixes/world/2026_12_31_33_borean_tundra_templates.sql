-- World fixes: Borean Tundra NPC templates set to TDB 8.3.7 (zone 3537), 2026-12-31
-- Template-wide, so every spawn of these NPCs changes ("fix one fixes all"). Safe to run twice.
-- 1. friendly NPCs players could attack: IMMUNE_TO_PC (0x100) as TDB has it (38 templates: Borean Tundra town NPCs).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|256 WHERE `entry` IN (24706,24795,25328,25425,25426,25455,25458,25504,25516,25589,25610,25658,25714,25742,25747,25751,25797,25841,25984,25986,26048,26078,26117,26159,26160,26171,26173,26206,26297,26538,26549,26807,28150,28195,31563,32548,32801,32809);
-- 2. invisible triggers, event bunnies and quest-credit markers that could be clicked: NOT_SELECTABLE as TDB has it (19 templates).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|33554432 WHERE `entry` IN (24921,24959,25308,25309,25310,25471,25472,25473,25510,25511,25512,25513,25781,26161,26175,26297,27064,27610,34381);
-- check
SELECT COUNT(*) AS `attackable_friendlies` FROM `creature_template` WHERE `entry` IN (24706,24795,25328,25425,25426,25455,25458,25504,25516,25589,25610,25658,25714,25742,25747,25751,25797,25841,25984,25986,26048,26078,26117,26159,26160,26171,26173,26206,26297,26538,26549,26807,28150,28195,31563,32548,32801,32809) AND (`unit_flags`&256)=0;
SELECT COUNT(*) AS `selectable_bunnies` FROM `creature_template` WHERE `entry` IN (24921,24959,25308,25309,25310,25471,25472,25473,25510,25511,25512,25513,25781,26161,26175,26297,27064,27610,34381) AND (`unit_flags`&33554432)=0;
