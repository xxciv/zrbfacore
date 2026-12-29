-- Western Apexis Monument (Blade's Edge, ~2726 7283): the dump spawned the Simon game's own helpers as
-- static NPCs (Four, 2026-12-23). TDB 8.3.7 spawns none of them; npc_simon_bunny / go_apexis_relic summon
-- what the game needs (Simon Game Bunny, and the Apexis Guardian as the Monument's punishment/reward).
-- 298765/298766/298776/298777 Simon Game Bunny 22923, 298775 Simon Game Summon Target 23382,
-- 298778 Simon Unit 23385 (hostile, with dump combat SmartAI), 298779 Apexis Guardian 22275,
-- 298781 Simon Game Bunny Large 23378.
DELETE FROM `creature_addon` WHERE `guid` IN (298765,298766,298775,298776,298777,298778,298779,298781);
DELETE FROM `creature` WHERE `guid` IN (298765,298766,298775,298776,298777,298778,298779,298781);

-- Templates as TDB 8.3.7: the Simon helpers are hidden triggers, not mobs.
UPDATE `creature_template` SET `faction`=35, `flags_extra`=128, `AIName`='' WHERE `entry`=23385;
DELETE FROM `smart_scripts` WHERE `entryorguid`=23385 AND `source_type`=0;
UPDATE `creature_template` SET `flags_extra`=130 WHERE `entry`=23378;
UPDATE `creature_template` SET `flags_extra`=128 WHERE `entry`=23382;
-- Apexis Guardian: TDB unit_flags 64; the dump's 320 adds IMMUNE_TO_PC (0x100) to the summoned guardian.
UPDATE `creature_template` SET `unit_flags`=64 WHERE `entry`=22275;
