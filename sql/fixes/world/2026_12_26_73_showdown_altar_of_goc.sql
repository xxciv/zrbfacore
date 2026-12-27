-- Showdown (10742 Horde with Rexxar / 10806 Alliance with Baron Sablemane): the signets' spells (Call Rexxar
-- 39223, Call Sablemane 39224) need spell focus 1453 "Altar of Goc and that Goc has not been summoned".
-- That focus is our object 300125 at the altar (guid 49587), but it was spawned with spawntimesecs -300
-- (despawned until a script respawns it) and nothing ever respawns it, so the signet always failed with
-- "Requires Altar of Goc..." (Four, 2026-12-26). Keep it spawned; "Goc has not been summoned" is already
-- checked by the spells' conditions (no Goc within 100 yd).
-- It is also the altar model itself and stood 0.7 yd in the air (z -7.42, Four's screenshot); ground there is
-- -8.12 (TDB's Altar of Goc 185309 a few yards away, and the Gronn Showdown Bunny at -8.06).
UPDATE `gameobject` SET `spawntimesecs` = 300, `position_z` = -8.121 WHERE `guid` = 49587 AND `id` = 300125;

SELECT 'altar_focus_spawned' AS `check`, COUNT(*) AS `n` FROM `gameobject` WHERE `guid` = 49587 AND `id` = 300125 AND `spawntimesecs` > 0;
