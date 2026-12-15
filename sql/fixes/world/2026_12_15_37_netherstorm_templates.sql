-- World fixes: Netherstorm NPC templates set to TDB 8.3.7 (zone 3523), 2026-12-15
-- Template-wide, so every spawn of these NPCs changes ("fix one fixes all"). Safe to run twice.
-- 1. friendly NPCs players could attack: IMMUNE_TO_PC (0x100) as TDB has it (38 templates: Area 52 goblins, the Wheelers and their bots, Stormspire and Ethereum Staging Grounds traders, the Protectorate, Kirin'Var and Cosmowrench NPCs, Midsummer flame keepers).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|256 WHERE `entry` IN (19569,19570,19578,19582,19588,19589,19617,19621,19623,19634,19645,19690,19728,19780,19832,19880,20066,20071,20084,20092,20112,20194,20203,20281,20341,20564,20811,20871,20913,20920,21259,21751,22279,22280,22484,22491,25913,25918);
-- 2. invisible triggers, event bunnies and quest-credit markers that could be clicked: NOT_SELECTABLE as TDB has it (12 templates).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|33554432 WHERE `entry` IN (20418,20475,20476,20755,20764,20769,20782,21157,21974,21997,22065,22069);
-- 3. idle work, ready and talk emotes from TDB that the dump lacked (Gan'arg and Sunfury workers, Irradiated Workers, Engineering Crewmembers, Kirin'Var Apprentices, bow-ready Sunfury archers, sword-ready Wrathbringers and Wrath Lords).
UPDATE `creature_template_addon` SET `emote`=233 WHERE `entry` IN (16943,16949,19610,19737,19779,20136);
UPDATE `creature_template_addon` SET `emote`=28 WHERE `entry` IN (16948,18875,20453);
UPDATE `creature_template_addon` SET `emote`=333 WHERE `entry` IN (18858,20435,20929);
UPDATE `creature_template_addon` SET `emote`=376 WHERE `entry` IN (19705,19707,20207);
UPDATE `creature_template_addon` SET `emote`=133 WHERE `entry`=19709;
UPDATE `creature_template_addon` SET `emote`=173 WHERE `entry`=20409;
-- 4. Nuramoc carried PLAYER_CONTROLLED (0x8), which makes the server treat him like a player's pet for PvP checks; TDB has 0. Kaylaan the Lost stood hostile with no script; TDB has him friendly (35).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`&~8 WHERE `entry`=20932;
UPDATE `creature_template` SET `faction`=35 WHERE `entry`=20794;
-- check
SELECT COUNT(*) AS `attackable_friendlies` FROM `creature_template` WHERE `entry` IN (19569,19570,19578,19582,19588,19589,19617,19621,19623,19634,19645,19690,19728,19780,19832,19880,20066,20071,20084,20092,20112,20194,20203,20281,20341,20564,20811,20871,20913,20920,21259,21751,22279,22280,22484,22491,25913,25918) AND (`unit_flags`&256)=0;
SELECT COUNT(*) AS `selectable_bunnies` FROM `creature_template` WHERE `entry` IN (20418,20475,20476,20755,20764,20769,20782,21157,21974,21997,22065,22069) AND (`unit_flags`&33554432)=0;
