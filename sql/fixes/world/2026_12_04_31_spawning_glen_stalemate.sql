-- World fixes: the Spawning Glen fight becomes a stalemate, so the Natural Enemies mobs live (2026-12-04)
-- Four (Zangarmarsh, Spawning Glen): "the sporeloks appear to be not targettable (orange) and are killing all the bog
--   lords, which are needed for quests" (Natural Enemies 9743: Bog Lord Tendrils from Starving Fungal Giants 18125
--   or Starving Bog Lords 19519).
-- Found: the "sporeloks" are the 87 Sporeggar Spawn (18358, faction Sporeggar) of the Spawning Glen. Their faction
--   and the starving giants' (1706) are enemies, so they fight; with 87 sporelings against 35 starving giants and bog
--   lords, the quest mobs die before you get to them. TDB 8.3.7 has the same factions (63 sporelings), so the fight
--   is there too, only smaller. Ours also differed from TDB in:
--   - an extra aura 35360 on the sporelings and on the Sporelok (18912) next door, from the dump; TDB gives them only
--     Sporeskin (35230)
--   - respawn: starving giants and bog lords 10 minutes (TDB 5), sporelings 3 minutes (TDB 5)
-- Changed: a stalemate, as our other staged battles (staged-npc-battles.patch): sporelings, starving giants and
--   starving bog lords take no damage from other creatures below 85% health (flags_extra 0x400), so they fight on
--   but none of them dies; players deal full damage, and since the capped hits make no more threat, the mob you
--   hit turns on you. Not blizzlike (TDB lets them kill each other). Aura 35360 removed (TDB), respawn times as TDB.
--   Nothing deleted. A first version of this file made the sporelings immune to NPCs (unit_flags 0x200); that flag
--   is taken off again here.
-- Safe to run twice.

UPDATE `creature_template` SET `unit_flags`=`unit_flags`&~512 WHERE `entry`=18358;
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|1024 WHERE `entry` IN (18358,18125,19519);
UPDATE `creature_template_addon` SET `auras`='35230' WHERE `entry` IN (18358,18912);
UPDATE `creature` SET `spawntimesecs`=300 WHERE `id` IN (18125,19519,18358);

-- Summary: expect 0 3 2 0 122
SELECT (SELECT `unit_flags`&512 FROM `creature_template` WHERE `entry`=18358) AS `immune_to_npc`,
       (SELECT COUNT(*) FROM `creature_template` WHERE `entry` IN (18358,18125,19519) AND `flags_extra`&1024) AS `stalemate`,
       (SELECT COUNT(*) FROM `creature_template_addon` WHERE `entry` IN (18358,18912) AND `auras`='35230') AS `sporeskin_only`,
       (SELECT COUNT(*) FROM `creature_template_addon` WHERE `auras` LIKE '%35360%') AS `aura_35360_left`,
       (SELECT COUNT(*) FROM `creature` WHERE `id` IN (18125,19519,18358) AND `spawntimesecs`=300) AS `respawn_5min`;
