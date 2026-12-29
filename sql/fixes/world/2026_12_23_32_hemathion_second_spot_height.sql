-- Blade's Edge: Hemathion (18692) at his second spot (guid 124627, Vortex Summit) stood 1.16 yd under the
-- ground (spawn z 366.064, ground 367.225 per Four's .gps 2026-12-22), so he fought players unseen.
-- TDB 8.3.7 has the same height. Raised to the ground. Safe to run twice.

UPDATE creature SET position_z = 367.23 WHERE guid = 124627 AND id = 18692;

SELECT guid, position_z FROM creature WHERE guid = 124627;
