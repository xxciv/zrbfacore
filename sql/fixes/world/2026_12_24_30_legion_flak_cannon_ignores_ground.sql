-- Blade's Edge: Legion Flak Cannons (23076, 11 spawns) leave players on the ground alone.
-- The dump's template had unit_flags 0; TDB 8.3.7 has 256 (IMMUNE_TO_PC), so the cannons aggroed and chased
-- players on foot (Four, 2026-12-24). Their anti-air shots come from their script (The Aggro Bunnies /
-- The Bolt spells), which doesn't need combat. No quest kills them. Safe to run twice.

UPDATE creature_template SET unit_flags = unit_flags | 256 WHERE entry = 23076;

SELECT entry, unit_flags FROM creature_template WHERE entry = 23076;
