-- zrbfacore: Slave Pens, Skar'this the Heretic (22421) stood outside his cell (Four, 2026-12-01: "Sark'this is
-- outside the holding cell"). BFA had him on the cell's base (-301.5, -465.3, 3.0); Pandaria and AzerothCore
-- both place him inside, on the raised floor at z 6.15. Pandaria's spot and facing.
UPDATE `creature` SET `position_x` = -298.117, `position_y` = -461.691, `position_z` = 6.14677, `orientation` = 0.921165
WHERE `guid` = 80055 AND `id` = 22421;

SELECT CONCAT('Skar''this in cell ', (SELECT COUNT(*) FROM `creature` WHERE `guid` = 80055 AND ABS(`position_z` - 6.14677) < 0.01)) AS `check`;
