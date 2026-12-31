-- World fixes: Shadowmoon Valley NPC templates set to TDB 8.3.7 (zone 3520), 2026-12-15
-- Template-wide, so every spawn of these NPCs changes ("fix one fixes all"). Safe to run twice.
-- 1. friendly NPCs players could attack: IMMUNE_TO_PC (0x100) as TDB has it (12 templates: Xi'ri, Ar'tor, Kagrosh, Flanis Swiftwing, the Earthmenders, Marcus Auralion, the flame keepers, and the Altar of Shadows chains and Illidari blade targets).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|256 WHERE `entry` IN (18528,21292,21725,21727,21876,21937,21938,21939,21940,22073,25905,25938);
-- 2. invisible triggers, event bunnies and quest-credit markers that could be clicked: NOT_SELECTABLE as TDB has it (8 templates).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|33554432 WHERE `entry` IN (19381,21252,22066,22071,22078,22079,22934,24925);
-- 3. Coilskar Defenders lay dead and could not be targeted (stand state 7 and NOT_SELECTABLE on the template); Coilskar Cobras lay dead too. TDB stands both up and lets Defenders be targeted.
UPDATE `creature_template_addon` SET `bytes1`=0 WHERE `entry` IN (19762,19784);
UPDATE `creature_template` SET `unit_flags`=`unit_flags`&~33554432 WHERE `entry`=19762;
-- 4. idle work, ready and talk emotes from TDB that the dump lacked (Dragonmaw and Shadowmoon Peons, Ashtongue Workers, Dragonmaw Wranglers, the Wildhammer Defenders and Shadowmoon Scouts and Slayers at their battle lines, Wrathwalkers, Gnomus, Gug).
UPDATE `creature_template_addon` SET `emote`=233 WHERE `entry` IN (21455,22252);
UPDATE `creature_template_addon` SET `emote`=333 WHERE `entry` IN (21717,21736,21749,22082);
UPDATE `creature_template_addon` SET `emote`=69 WHERE `entry`=19355;
UPDATE `creature_template_addon` SET `emote`=27 WHERE `entry`=19740;
UPDATE `creature_template_addon` SET `emote`=10 WHERE `entry`=21777;
UPDATE `creature_template_addon` SET `emote`=133 WHERE `entry`=23144;
-- check
SELECT COUNT(*) AS `attackable_friendlies` FROM `creature_template` WHERE `entry` IN (18528,21292,21725,21727,21876,21937,21938,21939,21940,22073,25905,25938) AND (`unit_flags`&256)=0;
SELECT COUNT(*) AS `selectable_bunnies` FROM `creature_template` WHERE `entry` IN (19381,21252,22066,22071,22078,22079,22934,24925) AND (`unit_flags`&33554432)=0;
