-- World fixes: Azuremyst Isle NPC templates set to TDB 8.3.7 (zone 3524), 2026-12-19
-- Template-wide, so every spawn of these NPCs changes ("fix one fixes all"). Safe to run twice.
-- 1. friendly NPCs players could attack: IMMUNE_TO_PC (0x100) as TDB has it (21 templates: Azure Watch and Odesyus' Landing NPCs, the Stillpine totems and captives, Hallow's End and Noblegarden NPCs, pack mules).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|256 WHERE `entry` IN (16225,16554,17101,17205,17312,17360,17361,17362,17363,17364,17375,17435,17481,17929,17930,23712,24519,25888,32799,32836,43991);
-- 2. invisible triggers, event bunnies and quest-credit markers that could be clicked: NOT_SELECTABLE as TDB has it (2 templates).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|33554432 WHERE `entry` IN (18814,23537);
-- 3. hostile beasts carrying the player-controlled flag (0x8) that TDB does not have (they were treated like player pets for PvP and combat rules): Ravager Specimen, Infected Nightstalker Runt, Nightstalker, Barbed Crawler, The Kurken, Death Ravager.
UPDATE `creature_template` SET `unit_flags`=`unit_flags`&~8 WHERE `entry` IN (17199,17202,17203,17217,17447,17556);
-- check
SELECT COUNT(*) AS `attackable_friendlies` FROM `creature_template` WHERE `entry` IN (16225,16554,17101,17205,17312,17360,17361,17362,17363,17364,17375,17435,17481,17929,17930,23712,24519,25888,32799,32836,43991) AND (`unit_flags`&256)=0;
SELECT COUNT(*) AS `selectable_bunnies` FROM `creature_template` WHERE `entry` IN (18814,23537) AND (`unit_flags`&33554432)=0;
