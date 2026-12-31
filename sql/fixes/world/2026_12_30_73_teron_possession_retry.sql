-- Teron Gorefiend, I am... (10639 / 10645), Four 2026-12-30: Teron and Karsius appeared, but the possession
-- (37748) from the accept script never landed, so Karsius stayed friendly (only the possession's forced
-- reaction makes him hostile to you). The same spell cast by hand a little later (.cast 37748) worked.
--  * Second try 3 s after Karsius appears, only if you don't already have the possession aura.
--  * Rows 7 and 8 (event phase, Teron Freed) also run while Teron is possessed; before, a possessed Teron
--    skipped them, so the event never summoned the Chains of Shadows.
--  * The 9 static Chains of Shadows (TDB and AzerothCore spawn none) are removed: Teron Freed summons all 9
--    on the same spots for the event, so they were doubled.
-- Safe to run twice.

UPDATE `smart_scripts` SET `event_flags`=512 WHERE `entryorguid`=2179700 AND `source_type`=9 AND `id` IN (7,8);

DELETE FROM `smart_scripts` WHERE `entryorguid`=2179700 AND `source_type`=9 AND `id`=13;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2179700,9,13,0,0,0,100,512,3000,3000,0,0,85,37748,34,0,0,0,0,12,1,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - Stored player casts ''Teron Gorefiend'' again if the first try missed');

DELETE FROM `creature_addon` WHERE `guid` IN (SELECT `guid` FROM `creature` WHERE `id`=21876 AND `guid` BETWEEN 315434 AND 315442);
DELETE FROM `creature` WHERE `id`=21876 AND `guid` BETWEEN 315434 AND 315442;

SELECT 'teron_possession_retry' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=2179700 AND `source_type`=9) AS `rows_13`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=2179700 AND `source_type`=9 AND `event_flags`=512) AS `while_possessed_7`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=21876) AS `static_chains_0`;
