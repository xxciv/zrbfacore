-- TBC dungeon casters: TDB 8.3.7 caster template, 2026-12-16.
--
-- Found while copying The Steamvault's trash scripts: TDB's caster template (Shadow Bolt / Frostbolt at range,
-- walk in when out of mana) returns the caster from its out-of-mana phase (phase 2) with "Between 30-100% Mana -
-- Decrement Phase By 1", but that row has no phase mask, so it runs in every phase. A fraction of a second after
-- the pull it drops the caster from phase 1 (casting) to phase 0: its ranged bolt rows (phase 1) stop and combat
-- movement stays off, so it stands still and only fights in melee. Earlier first passes copied these scripts for:
--   Shadowmoon Warlock 17371 (Blood Furnace), Infinite Defiler 18171 (Caverns of Time waves),
--   Time-Lost Scryer 18319 and Cobalt Serpent 19428 (Sethekk Halls), Auchenai Soulpriest 18493 and
--   Phasing Sorcerer 18558 (Auchenai Crypts), Cabal Summoner 18634, Cabal Spellbinder 18639 and
--   Cabal Warlock 18640 (Shadow Labyrinth).
-- Each of these enters phase 2 at 0-15% mana; the return row now only runs in phase 2 (mask 2), as TDB's Coilfang
-- Leper already has it. A melee player won't see a difference; ranged players get bolts again.
--
-- Safe to run again.
-- Undo: UPDATE `smart_scripts` SET `event_phase_mask` = 0 WHERE `source_type` = 0 AND (`entryorguid`, `id`) IN
--       ((17371,12),(18171,12),(18319,13),(18493,12),(18558,12),(18634,12),(18639,12),(18640,13),(19428,12));

UPDATE `smart_scripts` SET `event_phase_mask` = 2
WHERE `source_type` = 0 AND `event_type` = 3 AND `event_param1` = 30 AND `event_param2` = 100
    AND `action_type` = 23 AND `action_param1` = 0 AND `action_param2` = 1 AND `event_phase_mask` = 0
    AND (`entryorguid`, `id`) IN ((17371,12),(18171,12),(18319,13),(18493,12),(18558,12),(18634,12),(18639,12),(18640,13),(19428,12));

-- Check: expect fixed 9
SELECT CONCAT('fixed ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `event_type` = 3 AND `event_phase_mask` = 2 AND `action_type` = 23
    AND (`entryorguid`, `id`) IN ((17371,12),(18171,12),(18319,13),(18493,12),(18558,12),(18634,12),(18639,12),(18640,13),(19428,12)))) AS `check`;
