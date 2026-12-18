-- The Shattered Halls (map 540): Shattered Hand Savage enrage spam, 2026-12-14.
--
-- Found (Four, 2026-12-14, video): below 30% health a Shattered Hand Savage (16523) cast Enrage (30485) and
-- yelled "becomes enraged!" over and over, filling the chat. TDB 8.3.7's script (copied in
-- 2026_12_14_01_shattered_halls_fixes.sql) repeats that health event every 60 ms (repeat 60/60, a typo for 60 s).
-- Changed: enrage once per fight, like the Reavers, Heathens and Heathen Guards (not repeatable, no repeat timer).
--
-- Safe to run again.
-- Undo: UPDATE `smart_scripts` SET `event_flags` = 6, `event_param3` = 60, `event_param4` = 60 WHERE `entryorguid` = 16523 AND `source_type` = 0 AND `id` = 3;

UPDATE `smart_scripts` SET `event_flags` = 7, `event_param3` = 0, `event_param4` = 0
WHERE `entryorguid` = 16523 AND `source_type` = 0 AND `id` = 3 AND `event_type` = 2 AND `action_param1` = 30485;

-- Check: expect savage enrage once 1
SELECT CONCAT('savage enrage once ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = 16523 AND `source_type` = 0 AND `id` = 3 AND `event_flags` = 7 AND `event_param3` = 0)) AS `check`;
