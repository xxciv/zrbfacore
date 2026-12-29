-- Captured Protectorate Vanguard 20763 (Escape from the Staging Grounds 10425): his idle pacing path 868330 (TDB
-- and AzerothCore) has 6 and 5 ms pauses at its two ends, almost certainly seconds stored as ms, so he marched
-- back and forth nonstop. Four chose seconds (2026-12-28).
UPDATE `waypoint_data` SET `delay`=6000 WHERE `id`=868330 AND `point`=1;
UPDATE `waypoint_data` SET `delay`=5000 WHERE `id`=868330 AND `point`=2;

SELECT 'vanguard_pacing' AS `check`, GROUP_CONCAT(`delay` ORDER BY `point`) AS `pauses_ms` FROM `waypoint_data` WHERE `id`=868330;
