-- World fixes: Nagrand NPC templates set to TDB 8.3.7 (zone 3518), 2026-12-13
-- Template-wide, so every spawn of these NPCs changes ("fix one fixes all"). Run after 2026_12_13_36. Safe to run twice.
-- 1. friendly quest givers, captives, orphans and holiday NPCs players could attack: IMMUNE_TO_PC (0x100) as TDB has it (33 templates).
--    Not touched: the Fel Cannons and the Ancient Orc / Orc Ancestors (quest targets of spells).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|256 WHERE `entry` IN (17545,18109,18110,18142,18143,18180,18200,18209,18210,18218,18278,18296,18299,18428,18471,18687,19035,19140,19151,19152,19157,19844,22836,23101,23106,23107,23108,25903,25937,25962,25994,26401,26520);
-- 2. Ravenous Windroc carried PLAYER_CONTROLLED (0x8), which makes the server treat it like a player's pet for PvP checks; TDB has 0.
UPDATE `creature_template` SET `unit_flags`=`unit_flags`&~8 WHERE `entry` IN (18220);
-- 3. invisible triggers and quest-credit markers that could be clicked: NOT_SELECTABLE as TDB has it (12 templates).
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|33554432 WHERE `entry` IN (2614,2615,16592,18110,18142,18143,21993,21996,22838,22839,26258,26355);
-- 4. Wilda Bearmane (Telaar stable master) had no stable master flag and a menu whose stable option never shows
--    (OptionNpcFlag 0, Spanish text): TDB flags (gossip, vendor, stable master) and the default menu.
UPDATE `creature_template` SET `npcflag`=4194433,`gossip_menu_id`=0 WHERE `entry`=19018;
-- 5. trade-supply menu sat on the wrong vendor (Mathar G'ochar instead of Borto); Corki had no text.
UPDATE `creature_template` SET `gossip_menu_id`=0 WHERE `entry`=19015;
UPDATE `creature_template` SET `gossip_menu_id`=7888 WHERE `entry`=19017;
UPDATE `creature_template` SET `gossip_menu_id`=7674 WHERE `entry` IN (18369,20812);
-- 6. idle poses from TDB: every Aged Clefthoof lay dead (stand state 7 + feign-death aura 29266), Kurenai Captives
--    kneel, Mo'arg Engineers / Master Planner / Sparik work, Kurenai Pitfighters stand ready.
UPDATE `creature_template_addon` SET `bytes1`=0,`auras`=NULL WHERE `entry`=17133;
UPDATE `creature_template_addon` SET `bytes1`=8 WHERE `entry`=18209;
UPDATE `creature_template_addon` SET `emote`=233 WHERE `entry` IN (16945,18567,19012);
UPDATE `creature_template_addon` SET `emote`=27 WHERE `entry`=19141;
-- check
SELECT COUNT(*) AS `attackable_friendlies` FROM `creature_template` WHERE `entry` IN (17545,18109,18110,18142,18143,18180,18200,18209,18210,18218,18278,18296,18299,18428,18471,18687,19035,19140,19151,19152,19157,19844,22836,23101,23106,23107,23108,25903,25937,25962,25994,26401,26520) AND (`unit_flags`&256)=0;
SELECT `npcflag` AS `wilda_npcflag` FROM `creature_template` WHERE `entry`=19018;
