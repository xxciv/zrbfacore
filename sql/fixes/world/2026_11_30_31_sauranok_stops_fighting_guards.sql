-- World fixes: Sauranok the Mystic stops fighting the Orgrimmar guards (2026-11-30)
-- Four: "Sauranok the Mystic - Fighting Guards by the Zeppelin Tower, no idea why."
-- Found: Sauranok (44120, top of the Zeppelin Tower, the target of Traitor's Bait 26830) had a dump spawn script
--   (action list 4412000, "Npc_AI_BFA") that on every spawn strikes and kills the Suspicious Peon (44160) beside him,
--   says his lines and turns him to faction 14, hostile to everything, so the guards attack him. TDB 8.3.7 keeps him in
--   his own faction 2147 and immune to NPCs (unit_flags 0x8000|0x200), so only players fight him.
-- Changed: the spawn row (and its action list) removed; template unit_flags 33280 as TDB. His combat rows (Enveloping Darkness
--   at 10% health, lines) stay.
-- Not changed: Traitor's Bait.
-- Safe to run twice.

DELETE FROM `smart_scripts` WHERE `entryorguid`=44120 AND `source_type`=0 AND `id`=0 AND `action_type`=80 AND `action_param1`=4412000;
DELETE FROM `smart_scripts` WHERE `entryorguid`=4412000 AND `source_type`=9;
UPDATE `creature_template` SET `unit_flags`=33280 WHERE `entry`=44120;

-- Summary: expect 0 spawn rows, 0 action list rows, unit_flags 33280
SELECT (SELECT COUNT(*) FROM `smart_scripts` WHERE (`entryorguid`=44120 AND `source_type`=0 AND `action_type`=80) OR (`entryorguid`=4412000 AND `source_type`=9)) AS `spawn_script_rows`,
       (SELECT `unit_flags` FROM `creature_template` WHERE `entry`=44120) AS `unit_flags`;
