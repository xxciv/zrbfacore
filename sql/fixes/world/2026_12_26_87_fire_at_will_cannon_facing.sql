-- Fire At Will! (10911): both Death's Door Fel Cannons faced away from their warp-gate (TDB 8.3.7 has the same
-- orientations; AzerothCore's cannon script turned them to the target bunny every update).
-- Spawn them facing their gate: south 92096 -> South Warp-Gate 22472, north 92095 -> North Warp-Gate 22471.
UPDATE creature SET orientation=6.0027 WHERE guid=92096 AND id=22443;
UPDATE creature SET orientation=3.3235 WHERE guid=92095 AND id=22443;

SELECT guid, orientation FROM creature WHERE id=22443 ORDER BY guid;
