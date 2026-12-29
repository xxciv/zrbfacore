-- The Mechanar (map 554): spawns where TDB 8.3.7 and AzerothCore agree, 2026-12-16.
--
-- Four (2026-12-16): Pandaria weighs less than TDB and AzerothCore; where those two agree, go with them.
-- Compared spawn by spawn:
-- 1. Three Mechanar Tinkerers stood in a clump by the first gnome pack upstairs from the entrance (x 106, y -49),
--    where TDB and AzerothCore have only the two Drillers. Parked.
-- 2. The two packs on the walkway before Nethermancer Sepethrea are two Bloodwarder Centurions and two Sunseeker
--    Astromages each in both TDB and AzerothCore. The dump had Slayers, a Physician and Netherbinders there.
--    Those six change entry on their own spots.
-- Not changed: the bridge packs before Pathaleon (TDB and AzerothCore summon that area in waves, which this core
-- has no script for, and they disagree on what stands there); the gnome packs' Crusher/Driller/Wrecker mix (same
-- number of spots in all three, a different pick of the random entry).
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_mech_align_creatures`;
--       UPDATE `creature` SET `id` = 19167, `modelid` = 17775 WHERE `guid` IN (80718, 80719, 80721);
--       UPDATE `creature` SET `id` = 20990 WHERE `guid` = 80714;
--       UPDATE `creature` SET `id` = 20059 WHERE `guid` IN (80744, 80747);

CREATE TABLE IF NOT EXISTS `zr_parked_mech_align_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_mech_align_creatures` SELECT * FROM `creature` WHERE `guid` IN (80730, 80732, 80733) AND `id` = 19716;
DELETE FROM `creature_addon` WHERE `guid` IN (80730, 80732, 80733);
DELETE FROM `creature` WHERE `guid` IN (80730, 80732, 80733) AND `id` = 19716;

UPDATE `creature` SET `id` = 19510, `modelid` = 0 WHERE `map` = 554 AND `guid` IN (80718, 80719, 80721);
UPDATE `creature` SET `id` = 19168, `modelid` = 0 WHERE `map` = 554 AND `guid` IN (80714, 80744, 80747);

SELECT CONCAT('tinkerers ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 554 AND `id` = 19716),
    ', walkway centurions ', (SELECT COUNT(*) FROM `creature` WHERE `guid` IN (80707, 80718, 80719, 80721) AND `id` = 19510),
    ', walkway astromages ', (SELECT COUNT(*) FROM `creature` WHERE `guid` IN (80714, 80743, 80744, 80747) AND `id` = 19168)) AS `check`;
