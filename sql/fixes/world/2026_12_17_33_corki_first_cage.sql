-- HELP! (9923): Corki's first cage (Corki's Prison 182349, guid 21657, Boulderfist camp) spawned
-- open (state 0) with no respawn time, so it could not be unlocked with the Boulderfist Key.
-- Closed (state 1) with the 300 s respawn of the other two Corki cages (TDB: state 1).
-- Goes with tools/bfa/nagrand-corki-cages.patch (the cage script looked for the wrong Corki).
UPDATE `gameobject` SET `state`=1,`spawntimesecs`=300 WHERE `guid`=21657 AND `id`=182349;
SELECT `state`,`spawntimesecs` FROM `gameobject` WHERE `guid`=21657;
