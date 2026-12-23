-- Test Flight: Ruuan Weald (list 2210483), replaces _88's aim. Four hit a second spike at
-- 2692.68,5494.14 (z 252) on the 6.17 line. Both known spikes (2574.16,5526.27 z 294 and
-- 2692.68,5494.14 z 252) lie west of the 6.17-6.20 lines, so pass them on the other side:
-- aim 6.26 rad clears them by 32 and 61 yd and lands in Evergrove (about 2985-3025, 5547, z 150).
-- Stalker sits 2 yd behind the invoker: dx = -2cos(6.26), dy = -2sin(6.26).
UPDATE `smart_scripts` SET `target_x`=-1.999, `target_y`=0.046,
  `comment`='Test Flight: Ruuan Weald - Summon aiming stalker 2 yd behind invoker, away from Evergrove (aim 6.26, clears both spikes)'
WHERE `entryorguid`=2210483 AND `source_type`=9 AND `id`=5 AND `action_type`=12;
