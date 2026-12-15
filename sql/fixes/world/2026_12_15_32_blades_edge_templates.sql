-- World fixes: Blade's Edge Mountains NPC templates set to TDB 8.3.7 (zone 3522), 2026-12-15
-- Template-wide, so every spawn of these NPCs changes ("fix one fixes all"). Safe to run twice.
-- 1. friendly NPCs players could attack: IMMUNE_TO_PC (0x100) as TDB has it (17 templates: Toshley's Station, Sylvanaar and Evergrove NPCs, the Thunderlord sub-chief and Garm Wolfbrother with Lobo, Skyguard officers, the ogre agents, Midsummer flame keepers).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|256 WHERE `entry` IN (21277,21690,21950,21951,21952,22215,22233,22268,22465,22924,23120,23217,23218,23334,23335,25889,25926);
-- 2. invisible triggers, event bunnies and quest-credit markers that could be clicked: NOT_SELECTABLE as TDB has it (34 templates).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|33554432 WHERE `entry` IN (20635,20771,21025,21074,21142,21176,21234,21352,21393,21422,21659,21814,21819,22021,22090,22240,22246,22356,22367,22368,22447,22471,22472,22495,22798,22799,22800,22801,22918,23040,23081,23255,23322,23327);
-- 3. idle work and talk emotes from TDB that the dump lacked: Lashh'an Wing Guards, Deathforge Over-Smith, the three Spiritcallers, Station Technicians, Dullgrom Dredgers, Rally Zapnabber, Zakk, Kronk.
UPDATE `creature_template_addon` SET `emote`=333 WHERE `entry`=19944;
UPDATE `creature_template_addon` SET `emote`=28 WHERE `entry`=19978;
UPDATE `creature_template_addon` SET `emote`=27 WHERE `entry` IN (21103,21105,21106);
UPDATE `creature_template_addon` SET `emote`=133 WHERE `entry`=21114;
UPDATE `creature_template_addon` SET `emote`=173 WHERE `entry`=21254;
UPDATE `creature_template_addon` SET `emote`=69 WHERE `entry`=21461;
UPDATE `creature_template_addon` SET `emote`=10 WHERE `entry`=22142;
UPDATE `creature_template_addon` SET `emote`=13 WHERE `entry`=23253;
-- check
SELECT COUNT(*) AS `attackable_friendlies` FROM `creature_template` WHERE `entry` IN (21277,21690,21950,21951,21952,22215,22233,22268,22465,22924,23120,23217,23218,23334,23335,25889,25926) AND (`unit_flags`&256)=0;
SELECT COUNT(*) AS `selectable_bunnies` FROM `creature_template` WHERE `entry` IN (20635,20771,21025,21074,21142,21176,21234,21352,21393,21422,21659,21814,21819,22021,22090,22240,22246,22356,22367,22368,22447,22471,22472,22495,22798,22799,22800,22801,22918,23040,23081,23255,23322,23327) AND (`unit_flags`&33554432)=0;
