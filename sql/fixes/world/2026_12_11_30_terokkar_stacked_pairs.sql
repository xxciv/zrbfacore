-- Terokkar Forest: two spawn points the dump filled twice with different mobs (Four, 2026-12-11).
-- 1. Wrekt Warrior 17142 (guid 65203) stood inside Wrekt Seer 17143 (guid 72546) at -2097.91 4284.26.
--    TDB 8.3.7 has only the Seer there (and 7 Wrekt Warriors in the zone; we keep 7).
DELETE FROM `creature` WHERE `guid`=65203 AND `id`=17142;
DELETE FROM `creature_addon` WHERE `guid`=65203;
-- 2. Ethereal Nethermancer 21370 (guid 71964) stood inside Ethereal Plunderer 21368 (guid 65329) in the Tomb of Lights.
--    Both are The Tomb of Lights (10840) targets and we have TDB's counts (16 and 17), so the Nethermancer
--    is moved 2.5 yards instead of removed.
UPDATE `creature` SET `position_x`=-2982.8 WHERE `guid`=71964 AND `id`=21370 AND ABS(`position_x`+2985.3)<0.1;
SELECT COUNT(*) AS warrior_left FROM `creature` WHERE `guid`=65203;
SELECT ROUND(`position_x`,1) AS nethermancer_x FROM `creature` WHERE `guid`=71964;
