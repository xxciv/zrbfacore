-- Withered Corpse 20561 (Netherstorm, Access Shaft Zeon etc.; The Flesh Lies... 10345 burns them with the Protectorate
-- Igniter): players could attack them. TDB 8.3.7 (sniff) has dynamicflags 32 (UNIT_DYNFLAG_DEAD: shown as a corpse,
-- the client won't start an attack); the dump had 0. Faction/unit flags already equal TDB, so only the dynamic flag changes.
UPDATE `creature_template` SET `dynamicflags`=32 WHERE `entry`=20561;

SELECT 'withered_corpse' AS `check`, `dynamicflags`, `unit_flags`, `unit_flags2` FROM `creature_template` WHERE `entry`=20561;
