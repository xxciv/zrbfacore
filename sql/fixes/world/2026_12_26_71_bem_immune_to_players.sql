-- Blade's Edge Mountains: NPCs that players could attack although TDB 8.3.7 has them immune to players
-- (unit_flags 0x100 IMMUNE_TO_PC). Found by Four 2026-12-26: the Orb of the Grishna memory figures at
-- Evergrove (Grishna Arakkoa, Evil Koi-Koi, Unsuspecting Leafbeard) showed red / attackable names.
-- The rest come from the same zone check (scan of every template spawned in the zone vs TDB).
-- Left out on purpose: Vim'gol the Vile 22911 (summoned group boss, must be attackable), Death's Door
-- Fel Cannons 22443/51612 (quest targets), Legion Flak Cannon 23076 (Wayfarer, PR #157),
-- Enraged Hippogryph 33039 and Wisp 3681.

UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 256 WHERE `entry` IN
(22232, 22233, 22235,             -- Orb of the Grishna memory: Grishna Arakkoa, Unsuspecting Leafbeard, Evil Koi-Koi
 20845, 21277, 21690, 21861,      -- Deadsoul Orb, Vindicator Vuuleen, R-3D0, Vision of the Raven God
 21950, 21951, 21952,             -- Garm Wolfbrother, Thunderlord Clan Sub-Chief, Lobo
 22108, 22130, 22215, 22268,      -- Blackwhelp, Baron Sablemane's Blackwhelp, Treebole, Leokk
 22465, 22924, 23120,             -- Natasha, Arthorn Windsong, Sky Sergeant Vanderlip
 23217, 23218, 23334, 23335,      -- Bladespire / Bloodmaul Agent, Sky Commander Keller, Skyguard Khatie
 25889, 25926);                   -- Blade's Edge Flame Warden / Flame Keeper (Midsummer)

-- Lobo, the whelps, Treebole, Natasha, Vuuleen and the agents had AIName SmartAI with no scripts
-- (TDB: none). The three memory figures get their event in 2026_12_26_72.
UPDATE `creature_template` SET `AIName` = '' WHERE `entry` IN
(21277, 21952, 22108, 22130, 22215, 22465, 23217, 23218) AND `AIName` = 'SmartAI'
AND `entry` NOT IN (SELECT `entryorguid` FROM (SELECT DISTINCT `entryorguid` FROM `smart_scripts` WHERE `source_type` = 0) AS `s`);

SELECT 'bem_immune_left' AS `check`, COUNT(*) AS `n` FROM `creature_template`
WHERE `entry` IN (22232, 22233, 22235, 20845, 21277, 21690, 21861, 21950, 21951, 21952, 22108, 22130, 22215,
                  22268, 22465, 22924, 23120, 23217, 23218, 23334, 23335, 25889, 25926) AND (`unit_flags` & 256) = 0;
