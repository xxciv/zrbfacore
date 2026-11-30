-- World fixes: Arugi (Cooking Trainer, Orgrimmar) stands still by the cooking rugs (2026-11-30)
-- Four: "Can we have Arugi just stand here, shes patrolling and loitering on top of the meat vendor", with the spot
--   from .gps (1771.94, -4485.28, 45.64, facing 5.10).
-- Found: Arugi (46709, guid 195212) walks a short path (735000615) that crosses Borstan the Meat Vendor. TDB 8.3.7
--   gives her a path too; this follows Four's wish instead (the path rows stay, unused).
-- Changed: she stands at Four's spot, no path. Safe to run twice.

UPDATE `creature` SET `position_x`=1771.94, `position_y`=-4485.28, `position_z`=45.6419, `orientation`=5.09618,
       `MovementType`=0, `spawndist`=0 WHERE `guid`=195212 AND `id`=46709;
UPDATE `creature_addon` SET `path_id`=0 WHERE `guid`=195212;

-- Summary: expect 0 0
SELECT `MovementType`, (SELECT `path_id` FROM `creature_addon` WHERE `guid`=195212) AS `path_id`
FROM `creature` WHERE `guid`=195212;
