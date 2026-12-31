-- Energy Field Testing 10426, step 2 (run only after _82 is confirmed): the 6 static Mutated Farahlon Lashers 20983
-- are dump leftovers; TDB 8.3.7 has none (the Energy Field Modulator turns a Farahlon Lasher into one).
DELETE FROM `creature_addon` WHERE `guid` IN (315475,315476,315477,315478,315479,315480);
DELETE FROM `creature` WHERE `id`=20983 AND `guid` IN (315475,315476,315477,315478,315479,315480);
