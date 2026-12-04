-- zrbfacore: Caverns of Time (Tanaris), the captured "Specimen" creatures outside the Black Morass slid around
-- with no animation (Four, 2026-12-04: "two crocolisk looking NPC that have zero animations - they just slide
-- around", then "Make that 3").
-- Cause: the Sable Jaguar (20025), Darkwater Crocolisk (20026) and Blackfang Tarantula (20027) Specimens carry
-- Time Stop (34712, frozen in time, animations stopped) from their template addon, but BFA gives every spawn
-- random movement (MovementType 1, 3 yards), so the frozen model drifts across the floor. AzerothCore has them
-- standing still (MovementType 0). Same here; Time Stop stays.
UPDATE `creature` SET `MovementType` = 0, `spawndist` = 0 WHERE `map` = 1 AND `id` IN (20025, 20026, 20027);

SELECT CONCAT('Specimens wandering ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 1 AND `id` IN (20025, 20026, 20027) AND (`MovementType` <> 0 OR `spawndist` <> 0)),
  ', standing ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 1 AND `id` IN (20025, 20026, 20027) AND `MovementType` = 0)) AS `check`;
