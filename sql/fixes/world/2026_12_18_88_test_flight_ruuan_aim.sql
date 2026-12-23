-- Test Flight: Ruuan Weald (list 2210483): the 6.198 rad launch line passed 8.7 yd from a spike
-- at 2574.16,5526.27 (z 294, Four hit it 2026-12-18). Aim 6.17 rad instead: the line passes
-- 27 yd south of the spike and still lands in Evergrove (about 2960-3050, 5445-5455).
-- Stalker sits 2 yd behind the invoker on the far side: dx = -2cos(6.17), dy = -2sin(6.17).
UPDATE `smart_scripts` SET `target_x`=-1.987, `target_y`=0.226,
  `comment`='Test Flight: Ruuan Weald - Summon aiming stalker 2 yd behind invoker, away from Evergrove (aim 6.17, clears spike)'
WHERE `entryorguid`=2210483 AND `source_type`=9 AND `id`=5 AND `action_type`=12;
