-- Minigob Manabonk 32838 (Dalaran, Northrend): his script (npc_minigob_manabonk) picks a random
-- player in Dalaran each time he respawns, polymorphs them and mails The Mischief Maker.
-- TDB 8.3.7 and AzerothCore respawn him every 5 minutes, which on a busy realm spreads over
-- many players; on Four's solo realm it is the same player every 5 minutes (2 pages of mail).
-- Four's call 2026-12-26: once an hour.
UPDATE `creature` SET `spawntimesecs`=3600 WHERE `id`=32838;
SELECT `guid`,`spawntimesecs` FROM `creature` WHERE `id`=32838;
