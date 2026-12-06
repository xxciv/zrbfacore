-- The Underbog (map 546): the dead Fen Rays around The Black Stalker can't be targeted, 2026-12-06.
--
-- Found (Four, 2026-12-06): "a bunch of fen rays are attackable but 'dead' around the black stalker". Nine Fen Rays
-- (17731) there carry Permanent Feign Death (29266): they are her victims, scenery. Pandaria has the same, but
-- AzerothCore also makes its corpse rays unselectable and immune (unit_flags 33555264). Same here, on these nine
-- spawns only; the living Fen Rays elsewhere are untouched. Safe to run again.
-- Undo: UPDATE `creature` SET `unit_flags` = 0 WHERE `guid` IN (80217,80218,80219,80220,80221,80224,80226,80227,80228);

UPDATE `creature` SET `unit_flags` = 33555264
WHERE `map` = 546 AND `id` = 17731 AND `guid` IN (80217,80218,80219,80220,80221,80224,80226,80227,80228);

-- Check: expect corpse rays unselectable 9
SELECT CONCAT('Corpse rays unselectable ', COUNT(*)) AS `check` FROM `creature` c JOIN `creature_addon` a ON a.`guid` = c.`guid`
WHERE c.`map` = 546 AND c.`id` = 17731 AND a.`auras` = '29266' AND c.`unit_flags` = 33555264;
