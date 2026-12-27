-- Blade's Edge: the four Ogri'la nest dragons appear on the ground by their nest, where players can hit them.
-- Their egg/nest events (event_scripts 15002-15005) summon them high above the nest. TDB 8.3.7 then flies them
-- down with an SAI move (Rivendark, Furywing, Insidion: on respawn, move to the nest; Obsidia: whelp sets data,
-- she flies to waypoint 1). Our dragon scripts have no move, so Obsidia stayed where the summon put her, under
-- the ground (Four, 2026-12-24: attacks failed, needed .die). Summoned at TDB's landing spot instead.
-- Safe to run twice.

UPDATE event_scripts SET x = 2428.08, y = 6980.77, z = 369.768 WHERE id = 15005 AND command = 10 AND datalong = 23282; -- Obsidia (TDB waypoint 1)
UPDATE event_scripts SET x = 2064.69, y = 7372.69, z = 371.159 WHERE id = 15004 AND command = 10 AND datalong = 23061; -- Rivendark
UPDATE event_scripts SET x = 3891.27, y = 5227.05, z = 270.094 WHERE id = 15003 AND command = 10 AND datalong = 23261; -- Furywing
UPDATE event_scripts SET x = 4143.16, y = 5441.75, z = 274.503 WHERE id = 15002 AND command = 10 AND datalong = 23281; -- Insidion

SELECT id, datalong AS dragon, x, y, z FROM event_scripts WHERE id BETWEEN 15002 AND 15005 AND command = 10 AND datalong IN (23061, 23261, 23281, 23282);
