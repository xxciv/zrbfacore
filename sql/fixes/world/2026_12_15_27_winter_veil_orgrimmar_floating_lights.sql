-- World fixes: floating Winter Veil lights in Orgrimmar's Valley of Wisdom (2026-12-15)
-- Found (Four, 2026-12-15, screenshot): Winter Veil Lights (178438) hang in the air around the Pandaren
-- (Huojin) tent near Disciple Jusi. Five Lights spawns sit 7-8 yards above the ground (z 36.1-36.4 over
-- ground at 28.7), left from an older layout; 8.3.7 has no Winter Veil objects there. The presents on the
-- ground under the tree stay.
-- Safe to run twice.

DELETE FROM `game_event_gameobject` WHERE `guid` IN (202641,202880,202945,203172,203173);
DELETE FROM `gameobject` WHERE `guid` IN (202641,202880,202945,203172,203173) AND `id`=178438;
