-- The Arcatraz (map 552): first pass, 2026-12-16.
--
-- Found (survey against Pandaria 5.4.8, AzerothCore and TDB 8.3.7): Warden Mellichar's prison event stalled. It
-- opens the next pod only when the prisoner from the last one has died, and only the Phase-Hunter told the
-- instance so: with the Blazing Trickster (half the runs), Akkiris, Sulfuron or a Drakonaar the event stopped and
-- Harbinger Skyriss never came out. Harbinger Skyriss and the Spiteful Temptress cast Domination (a charm) on a
-- random target and fall back to their only target when alone; Skyriss's is the core patch
-- arcatraz-skyriss-domination.patch, the Temptress's is fixed here. Changed here:
--
-- 1. Prison event: Blazing Trickster, Akkiris Lightning-Waker, Sulfuron Magma-Thrower and both Drakonaars report
--    their death to the instance (TDB's rows), so Mellichar opens the next pod and finally releases Skyriss.
-- 2. Spiteful Temptress: Domination only on a second player (TDB has no script for her; target was the lowest
--    threat, which is the lone player).
-- 3. Corpses: Defender and Warder Corpses burst into Protean Spawns when a player comes close (AzerothCore's
--    script: Bloody Explosion, Corpse Burst, corpse gone after 5 s). The dump had 15 Protean Spawns standing on
--    top of the corpses instead (none in Pandaria, AzerothCore or TDB) and only the Warder Corpses could burst,
--    adding more on top. Those 15 are parked; Defender Corpse gets the corpse faction all three references use.
-- 4. One Protean Horror stacked 0.7 yd from another by the first feeding pack (not in TDB). Parked.
-- 5. Heroic spell copies: 47 normal spell rows on trash and prisoners had no difficulty flag next to their heroic
--    copy, so heroic cast both. Normal-only now (bosses use their core scripts and are left alone).
-- 6. WANTED: The Scroll of Skyriss 11388 (heroic daily): the scroll only dropped from Skyriss's unused heroic
--    templates. Now 100% from Harbinger Skyriss while on the quest.
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_arc_creatures`;
--       DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (20857, 20859, 20864, 20866, 20867, 20868, 20869, 20875, 20879, 20880, 20881, 20882, 20883, 20896, 20897, 20898, 20900, 20901, 20902, 20905, 20908, 20909, 20910, 20911, 21303, 21304, 21702);
--       INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_arc_smart_scripts`;
--       DELETE FROM `smart_scripts` WHERE `source_type` = 9 AND `entryorguid` = 2130400;
--       UPDATE `creature_template` SET `faction` = 35 WHERE `entry` = 21303;
--       DELETE FROM `creature_loot_template` WHERE `Entry` = 20912 AND `Item` = 33861;

CREATE TABLE IF NOT EXISTS `zr_backup_arc_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_arc_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (20857, 20859, 20864, 20866, 20867, 20868, 20869, 20875, 20879, 20880, 20881, 20882, 20883, 20896, 20897, 20898, 20900, 20901, 20902, 20905, 20908, 20909, 20910, 20911, 21303, 21304, 21702)
    AND (SELECT COUNT(*) FROM `zr_backup_arc_smart_scripts`) = 0;

-- 1. Prisoners report their death (DATA_WARDEN_1 = 5, DATA_WARDEN_3 = 7, DATA_WARDEN_4 = 8; 3 = DONE)
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `id` = 20 AND `entryorguid` IN (20905, 20908, 20909, 20910, 20911);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20905,0,20,0,6,0,100,519,0,0,0,0,0,'',34,5,3,0,0,0,0,1,0,0,0,0,0,0,0,'Blazing Trickster - On Just Died - Set Instance Data 5 to 3'),
(20908,0,20,0,6,0,100,519,0,0,0,0,0,'',34,7,3,0,0,0,0,1,0,0,0,0,0,0,0,'Akkiris Lightning-Waker - On Just Died - Set Instance Data 7 to 3'),
(20909,0,20,0,6,0,100,519,0,0,0,0,0,'',34,7,3,0,0,0,0,1,0,0,0,0,0,0,0,'Sulfuron Magma-Thrower - On Just Died - Set Instance Data 7 to 3'),
(20910,0,20,0,6,0,100,519,0,0,0,0,0,'',34,8,3,0,0,0,0,1,0,0,0,0,0,0,0,'Twilight Drakonaar - On Just Died - Set Instance Data 8 to 3'),
(20911,0,20,0,6,0,100,519,0,0,0,0,0,'',34,8,3,0,0,0,0,1,0,0,0,0,0,0,0,'Blackwing Drakonaar - On Just Died - Set Instance Data 8 to 3');

-- 2. Spiteful Temptress Domination: random target other than the top of the threat list, players only
UPDATE `smart_scripts` SET `target_type` = 6, `target_param1` = 0, `target_param2` = 1
    WHERE `source_type` = 0 AND `entryorguid` = 20883 AND `action_type` = 11 AND `action_param1` = 36866;

-- 3. Corpses burst on approach; static Protean Spawns parked
CREATE TABLE IF NOT EXISTS `zr_parked_arc_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_arc_creatures` SELECT * FROM `creature` WHERE `map` = 552 AND (`id` = 21395 OR `guid` = 80804);
DELETE FROM `creature_addon` WHERE `guid` IN (SELECT `guid` FROM `zr_parked_arc_creatures`);
DELETE FROM `creature` WHERE `map` = 552 AND (`id` = 21395 OR `guid` = 80804);
UPDATE `creature_template` SET `faction` = 1814 WHERE `entry` = 21303;
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (21303, 21304);
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (21303, 21304);
DELETE FROM `smart_scripts` WHERE `source_type` = 9 AND `entryorguid` = 2130400;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21303,0,0,0,4,0,100,1,0,0,0,0,0,'',80,2130400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Defender Corpse - On Aggro - Run Script'),
(21303,0,1,0,10,0,100,1,0,8,0,0,0,'',80,2130400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Defender Corpse - Within 0-8 Range Out of Combat LoS - Run Script'),
(21304,0,0,0,4,0,100,1,0,0,0,0,0,'',80,2130400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Warder Corpse - On Aggro - Run Script'),
(21304,0,1,0,10,0,100,1,0,8,0,0,0,'',80,2130400,2,0,0,0,0,1,0,0,0,0,0,0,0,'Warder Corpse - Within 0-8 Range Out of Combat LoS - Run Script'),
(2130400,9,0,0,0,0,100,0,0,0,0,0,0,'',11,36599,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warder/Defender Corpse - On Script - Cast \'Bloody Explosion\''),
(2130400,9,1,0,0,0,100,0,0,0,0,0,0,'',11,36593,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warder/Defender Corpse - On Script - Cast \'Corpse Burst\''),
(2130400,9,2,0,0,0,100,0,5000,5000,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Warder/Defender Corpse - On Script - Despawn');

-- 5. Heroic spell copies: normal row normal-only (entry, id, spell)
UPDATE `smart_scripts` SET `event_flags` = `event_flags` | 2
    WHERE `source_type` = 0 AND `event_flags` & 6 = 0 AND (`entryorguid`, `id`, `action_param1`) IN (
    (20857, 0, 36638),
    (20859, 0, 15620),
    (20859, 2, 36609),
    (20859, 4, 36608),
    (20864, 1, 36617),
    (20864, 3, 36619),
    (20866, 0, 36654),
    (20867, 0, 36664),
    (20867, 2, 36655),
    (20867, 4, 36657),
    (20868, 1, 36664),
    (20869, 0, 36716),
    (20869, 2, 36719),
    (20875, 0, 36738),
    (20875, 2, 36742),
    (20875, 4, 36741),
    (20875, 6, 36736),
    (20879, 2, 36786),
    (20880, 0, 27987),
    (20880, 2, 36787),
    (20880, 4, 36789),
    (20881, 0, 36891),
    (20881, 2, 36887),
    (20882, 3, 36864),
    (20882, 5, 36863),
    (20883, 0, 36868),
    (20896, 1, 36838),
    (20897, 2, 36840),
    (20898, 0, 38855),
    (20898, 2, 36837),
    (20900, 2, 36835),
    (20901, 0, 22907),
    (20901, 2, 36827),
    (20901, 4, 35964),
    (20901, 7, 36984),
    (20902, 1, 36832),
    (20902, 3, 36829),
    (20905, 0, 36906),
    (20908, 1, 36915),
    (20909, 0, 36987),
    (20909, 3, 19717),
    (20910, 0, 22560),
    (20910, 2, 22559),
    (20910, 4, 22642),
    (20910, 7, 22558),
    (21702, 0, 37480),
    (21702, 2, 15654));

-- 6. The Scroll of Skyriss
DELETE FROM `creature_loot_template` WHERE `Entry` = 20912 AND `Item` = 33861;
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(20912, 33861, 0, 100, 1, 1, 0, 1, 1, 'The Scroll of Skyriss (WANTED 11388)');

SELECT CONCAT('protean spawns ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 552 AND `id` = 21395),
    ', horrors ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 552 AND `id` = 20865),
    ', corpse rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE (`source_type` = 0 AND `entryorguid` IN (21303, 21304)) OR (`source_type` = 9 AND `entryorguid` = 2130400)),
    ', prisoner death rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (20905, 20906, 20908, 20909, 20910, 20911) AND `event_type` = 6 AND `action_type` = 34),
    ', temptress charm on lone player ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 20883 AND `action_param1` = 36866 AND `target_type` <> 6),
    ', heroic double casts ', (SELECT COUNT(*) FROM `smart_scripts` a JOIN `smart_scripts` b ON b.`entryorguid` = a.`entryorguid` AND b.`source_type` = 0 AND b.`id` = a.`id` + 1 AND b.`event_type` = a.`event_type` AND b.`action_type` = a.`action_type` AND b.`event_param1` = a.`event_param1` AND b.`event_param3` = a.`event_param3` AND b.`event_flags` & 6 = 4
        WHERE a.`source_type` = 0 AND a.`event_flags` & 6 = 0 AND a.`entryorguid` IN (20857, 20859, 20864, 20866, 20867, 20868, 20869, 20875, 20879, 20880, 20881, 20882, 20883, 20896, 20897, 20898, 20900, 20901, 20902, 20905, 20908, 20909, 20910, 21702)),
    ', scroll ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE `Entry` = 20912 AND `Item` = 33861)) AS `check`;
