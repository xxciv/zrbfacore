-- Nagrand: Aged Clefthoof (17133) lie dead and slid around near Oshu'gun.
-- The template is a dying-clefthoof decoration (feign death, stunned, not attackable; same in TDB 8.3.7).
-- The Nagrand review (2026_12_13_34, section 6) copied TDB's random movement (wander 5) onto
-- all 19 spawns; the raw dump had them standing still. A corpse with random movement slides
-- across the ground, so they go back to standing still.
UPDATE `creature` SET `MovementType`=0,`spawndist`=0 WHERE `id`=17133;
SELECT COUNT(*) AS `still_aged_clefthoof` FROM `creature` WHERE `id`=17133 AND `MovementType`=0;
