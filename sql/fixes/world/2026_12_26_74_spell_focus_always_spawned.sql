-- Spell focus objects (gameobject type 8) that were spawned with a negative spawntimesecs (despawned until a
-- script respawns them) although nothing respawns them (no event_scripts / SmartAI / pool / game event), so
-- the quest spell that needs the focus always failed with "Requires <focus>". Same bug as the Altar of Goc
-- (2026_12_26_73). Four asked for all of them (2026-12-26). Kept at the same respawn time, made positive.
--   49596 TEMP Equinex Monolith (focus 283, Kalimdor)        49591 Bank (focus 705, Kalimdor)
--   49590 TEMP Foulweald Totem Mound (focus 1063, Ashenvale)  25265 Preserved Threshadon Carcass (focus 604)
--   39297 / 39280 Witherbark Village (focus 303)              49549 Earthbinder's Circle (focus 1417, Outland)
--   1931 / 1932 First Burning Blade Pyre (focus 1393, Nagrand; TDB 181 s, positive)
UPDATE `gameobject` SET `spawntimesecs` = -`spawntimesecs`
WHERE `guid` IN (49596, 49591, 49590, 25265, 39297, 39280, 49549, 1931, 1932) AND `spawntimesecs` < 0;

SELECT 'focus_still_despawned' AS `check`, COUNT(*) AS `n` FROM `gameobject`
WHERE `guid` IN (49596, 49591, 49590, 25265, 39297, 39280, 49549, 1931, 1932) AND `spawntimesecs` < 0;
