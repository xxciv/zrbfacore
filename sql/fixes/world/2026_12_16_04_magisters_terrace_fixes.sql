-- Magisters' Terrace (map 585): first pass, 2026-12-16.
--
-- Found (survey against Pandaria 5.4.8, AzerothCore and TDB 8.3.7): the creature spawns are Pandaria's plus four
-- Wretched Husks the dump added; the scenario only counts boss kills (all wired); no boss or trash ability ends
-- combat on a lone player (Delrissa's rogue Vanish and Kael'thas's phase change zero threat but keep you on the
-- list; Gravity Lapse pulls you to him by spell, still in combat). Changed here:
--
-- 1. Selin's room: four Wretched Husks stood inside four Wretched Bruisers (0.7-1 yd apart), making the two packs
--    by the Fel Crystals 9 and 10 strong. TDB has Husks on those spots and no Bruisers; the Bruisers are parked.
-- 2. The Scryer's Scryer 11490 could not be finished: a human Kalecgos stood by the Scrying Orb from the start.
--    Using the orb only summons the dragon (who lands, gives the credit and turns human) when no Kalecgos is in the
--    instance, so nothing happened. The static one is parked (TDB has none); he also offered the quest, which only
--    Tyrith gives (as TDB).
-- 3. WANTED: Sisters of Torment 11500 (heroic daily) needs 4 Sisters; only 3 stood (TDB 6). Two Sunblade
--    Physicians standing on TDB's Sister spots become Sisters again and the one empty TDB spot gets a Sister back,
--    so there are 6 and the packs keep their size.
-- 4. The Sunwell vision under the Scrying Orb (unreachable, shown by the orb's camera) used the live Sunwell
--    Volatile Felfire Fiend with its combat script; it now uses the vision copy, as TDB.
-- 5. Trash scripts: the normal spell of each normal/heroic pair had no difficulty flag, so heroic cast both
--    (Glaive Throw, Seal and Judgement of Wrath, Holy Light, Frostbolt, Arcane Nova, Incinerate, Immolate, Inject
--    Poison, Shoot, Forked Lightning, Mana Shield). The normal rows are now normal-only. TDB's scripts are not
--    copied here: TDB has the same double casts on the Magister and Witch.
-- 6. Quests:
--    - WANTED: The Signet Ring of Prince Kael'thas 11499 (heroic daily): the ring only dropped from TDB's heroic
--      Kael'thas template and an unused heroic loot table. A Radical Notion 29686: Vexallus's Volatile Essence only
--      dropped from an unused heroic loot table. Both now 100% from the boss while on the quest.
--    - Magisters' Terrace 29682 is a breadcrumb from the Shattered Sun Offensive to Exarch Larethor; Larethor
--      offered it too (an instant turn-in). Only the breadcrumb giver offers it now, as TDB.
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_mgt_creatures`;
--       DELETE FROM `creature` WHERE `guid` = 375518;
--       UPDATE `creature` SET `id` = 24687 WHERE `guid` IN (100628, 100647);
--       UPDATE `creature` SET `id` = 25598 WHERE `map` = 585 AND `id` = 25958;
--       REPLACE INTO `smart_scripts` SELECT * FROM `zr_backup_mgt_smart_scripts`;
--       DELETE FROM `creature_loot_template` WHERE (`Entry` = 24664 AND `Item` = 34160) OR (`Entry` = 24744 AND `Item` = 73084);
--       INSERT IGNORE INTO `creature_queststarter` (`id`, `quest`) VALUES (24848, 11490), (55007, 29682);

-- 1 + 2. Bruisers inside the Husks, static Kalecgos
CREATE TABLE IF NOT EXISTS `zr_parked_mgt_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_mgt_creatures` SELECT * FROM `creature` WHERE `map` = 585 AND `guid` IN (100520, 100521, 100524, 100526, 100584);
DELETE FROM `creature` WHERE `map` = 585 AND `guid` IN (100520, 100521, 100524, 100526, 100584);
DELETE FROM `creature_addon` WHERE `guid` IN (100520, 100521, 100524, 100526, 100584);
DELETE FROM `creature_queststarter` WHERE `id` = 24848 AND `quest` = 11490;

-- 3. Sisters of Torment
UPDATE `creature` SET `id` = 24697 WHERE `map` = 585 AND `guid` IN (100628, 100647) AND `id` = 24687;
DELETE FROM `creature` WHERE `guid` = 375518;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(375518, 24697, 585, 4131, 4131, '1,2', 0, 0, 0, -1, 0, 0, 110.489, -114.372, -20.697, 1.13446, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0);

-- 4. Sunwell vision fiends
UPDATE `creature` SET `id` = 25958 WHERE `map` = 585 AND `id` = 25598;

-- 5. Normal-only rows of the normal/heroic pairs
CREATE TABLE IF NOT EXISTS `zr_backup_mgt_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_mgt_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (24683, 24684, 24685, 24686, 24687, 24696)
    AND (SELECT COUNT(*) FROM `zr_backup_mgt_smart_scripts`) = 0;
UPDATE `smart_scripts` SET `event_flags` = `event_flags` | 2 WHERE `source_type` = 0 AND `event_flags` & 6 = 0 AND (
       (`entryorguid` = 24683 AND `id` = 0 AND `action_param1` = 44478)
    OR (`entryorguid` = 24684 AND `id` = 0 AND `action_param1` = 44480)
    OR (`entryorguid` = 24684 AND `id` = 2 AND `action_param1` = 44482)
    OR (`entryorguid` = 24684 AND `id` = 4 AND `action_param1` = 44479)
    OR (`entryorguid` = 24685 AND `id` = 0 AND `action_param1` = 44606)
    OR (`entryorguid` = 24685 AND `id` = 2 AND `action_param1` = 44644)
    OR (`entryorguid` = 24686 AND `id` = 0 AND `action_param1` = 44519)
    OR (`entryorguid` = 24686 AND `id` = 3 AND `action_param1` = 44518)
    OR (`entryorguid` = 24687 AND `id` = 0 AND `action_param1` = 44599)
    OR (`entryorguid` = 24687 AND `id` = 2 AND `action_param1` = 44583)
    OR (`entryorguid` = 24696 AND `id` = 0 AND `action_param1` = 35946)
    OR (`entryorguid` = 24696 AND `id` = 3 AND `action_param1` = 20299)
    OR (`entryorguid` = 24696 AND `id` = 5 AND `action_param1` = 17741));

-- 6. Quests
DELETE FROM `creature_loot_template` WHERE (`Entry` = 24664 AND `Item` = 34160) OR (`Entry` = 24744 AND `Item` = 73084);
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(24664, 34160, 0, 100, 1, 1, 0, 1, 1, 'The Signet Ring of Prince Kael''thas (quest 11499)'),
(24744, 73084, 0, 100, 1, 1, 0, 1, 1, 'Volatile Essence (quest 29686)');
DELETE FROM `creature_queststarter` WHERE `id` = 55007 AND `quest` = 29682;

-- Check: expect parked 5, Bruisers 7, Husks 4, Kalecgos 0, Sisters 6, live fiends 0, normal-only pair rows 13, quest drops 2, extra givers 0
SELECT CONCAT('parked ', (SELECT COUNT(*) FROM `zr_parked_mgt_creatures`),
    ', Bruisers ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 585 AND `id` = 24689),
    ', Husks ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 585 AND `id` = 24690),
    ', Kalecgos ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 585 AND `id` IN (24844, 24848)),
    ', Sisters ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 585 AND `id` = 24697),
    ', live fiends ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 585 AND `id` = 25598),
    ', normal-only pair rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (24683, 24684, 24685, 24686, 24687, 24696) AND `event_flags` & 2 AND `action_param1` IN (44478, 44480, 44482, 44479, 44606, 44644, 44519, 44518, 44599, 44583, 35946, 20299, 17741)),
    ', quest drops ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE ((`Entry` = 24664 AND `Item` = 34160) OR (`Entry` = 24744 AND `Item` = 73084)) AND `QuestRequired` = 1),
    ', extra givers ', (SELECT COUNT(*) FROM `creature_queststarter` WHERE (`id` = 24848 AND `quest` = 11490) OR (`id` = 55007 AND `quest` = 29682))) AS `check`;
