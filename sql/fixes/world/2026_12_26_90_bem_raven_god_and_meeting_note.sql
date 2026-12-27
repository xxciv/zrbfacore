-- Blade's Edge leftovers (Four, 2026-12-27: On the Blade's Edge still missing its Ruuan Weald part =
-- Whispers of the Raven God 10607 and Maxnar Must Die! 10748).
-- 1) Creating the Pendant 10567 (Timeon, Evergrove; Whispers of the Raven God needs it) required Ruuan Weald 10615,
--    the Horde breadcrumb from Dertrok at Thunderlord Stronghold, so Alliance players never got it.
--    TDB 8.3.7 has no prerequisite on 10567: copied.
UPDATE quest_template_addon SET PrevQuestID=0 WHERE ID=10567 AND PrevQuestID=10615;
-- 2) Meeting Note 31120 starts Did You Get The Note? 10719 (-> Wyrmskull Watcher -> Longtail is the Lynchpin ->
--    Meeting at the Blackwing Coven -> Maxnar Must Die!). It dropped 5-6% from the Wyrmcult; TDB 8.3.7 has 100%
--    on Wyrmcult Poacher 21809 and Wyrmcult Hewer 21810. Broodling 21811 (summoned) kept in step.
UPDATE creature_loot_template SET Chance=100 WHERE Item=31120 AND Entry IN (21809,21810,21811);
-- 3) The dump had a static Harbinger of the Raven 21767 (guid 367203, TDB has none) floating 47 yd above the
--    Ruuan'ok Oracle Circle, friendly and idle: the real one is summoned by the Ruuan'ok Claws
--    (spell 37426 -> event 14029, then it turns hostile). Removed.
DELETE FROM creature_addon WHERE guid=367203;
DELETE FROM creature WHERE guid=367203 AND id=21767;

SELECT 'pendant_prev' AS `check`, PrevQuestID AS value FROM quest_template_addon WHERE ID=10567
UNION ALL SELECT CONCAT('meeting_note_', Entry), Chance FROM creature_loot_template WHERE Item=31120 AND Entry IN (21809,21810,21811)
UNION ALL SELECT 'static_harbinger', COUNT(*) FROM creature WHERE id=21767;
