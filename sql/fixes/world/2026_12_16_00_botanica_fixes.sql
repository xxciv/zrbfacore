-- The Botanica (map 553): first pass, 2026-12-16.
--
-- Found (survey against Pandaria 5.4.8, AzerothCore and TDB 8.3.7): the creature spawns are Pandaria's plus a few
-- static copies of boss summons; the scenario only counts boss kills (all wired); no boss or trash ability ends
-- combat on a lone player (Laj's teleport and Thorngrin's Sacrifice keep him in combat). Changed here:
--
-- 1. Static copies of summoned adds stood in the dungeon from the start: two Thorn Lasher + Thorn Flayer pairs
--    stacked on the same spot in Laj's room (Laj summons these himself) and one Summoned Bloodwarder Reservist and
--    Mender (Commander Sarannis's reinforcements). Parked (Pandaria, AzerothCore and TDB have none).
-- 2. Five spawns carried per-spawn scripts from another map (a gnome rescue event: feign death, passive, force
--    mount onto a vehicle, invisible/teleport action lists). One Frayer in the big Frayer patch lay feign-dead and
--    passive, and two Nethervine Inciters and a Reaper were passive. Removed, with their two action lists.
-- 3. Trash scripts: the dump's older scripts cast the normal spell with no difficulty flag next to a heroic-only
--    copy, so heroic cast both. TDB 8.3.7's scripts replace them for the 21 entries TDB scripts (TDB's 10% 'Suicide'
--    on Bloodwarder Protector is left out: it robbed the kill). Greater Frayer and Frayer Wildling keep the dump's
--    Lash, now normal-only next to the heroic one.
-- 4. Quests:
--    - Culling the Herd 29667: Laj's Mutated Fleshlasher sample only dropped 12.9% (100% only on an unused heroic
--      loot table). Now 100% while on the quest.
--    - WANTED: A Warp Splinter Clipping 11384 (heroic daily): the clipping only dropped from TDB's heroic Warp
--      Splinter template, which this core never uses. Now 100% from Warp Splinter while on the quest.
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_bot_creatures`;
--       DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17993,17994,18155,18404,18405,18419,18420,18421,18422,19486,19505,19507,19508,19509,19511,19512,19633,19843,19865,20078,20083,19557,19608);
--       INSERT IGNORE INTO `smart_scripts` SELECT * FROM `zr_backup_bot_smart_scripts`;
--       DELETE FROM `creature_loot_template` WHERE (`Entry` = 17977 AND `Item` = 33859);
--       UPDATE `creature_loot_template` SET `Chance` = 12.8925, `QuestRequired` = 0 WHERE `Entry` = 17980 AND `Item` = 72706;

-- 1. Static copies of boss summons
CREATE TABLE IF NOT EXISTS `zr_parked_bot_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_bot_creatures` SELECT * FROM `creature` WHERE `map` = 553 AND `guid` IN (127031, 127032, 127033, 127034, 350514, 350517);
DELETE FROM `creature` WHERE `map` = 553 AND `guid` IN (127031, 127032, 127033, 127034, 350514, 350517);
DELETE FROM `creature_addon` WHERE `guid` IN (127031, 127032, 127033, 127034, 350514, 350517);

-- 2 + 3. Scripts (backup holds the old entry and per-spawn rows)
CREATE TABLE IF NOT EXISTS `zr_backup_bot_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_bot_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE ((`source_type` = 0 AND `entryorguid` IN (17993,17994,18155,18404,18405,18419,18420,18421,18422,19486,19505,19507,19508,19509,19511,19512,19633,19843,19865,20078,20083,19557,19608,-85068,-85076,-85079,-85090,-85091))
        OR (`source_type` = 9 AND `entryorguid` IN (8509000, 8509100)))
    AND (SELECT COUNT(*) FROM `zr_backup_bot_smart_scripts`) = 0;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (-85068, -85076, -85079, -85090, -85091);
DELETE FROM `smart_scripts` WHERE `source_type` = 9 AND `entryorguid` IN (8509000, 8509100);
UPDATE `smart_scripts` SET `event_flags` = 2 WHERE `source_type` = 0 AND `entryorguid` IN (19557, 19608) AND `id` = 0 AND `action_param1` = 34644;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17993,17994,18155,18404,18405,18419,18420,18421,18422,19486,19505,19507,19508,19509,19511,19512,19633,19843,19865,20078,20083);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17993,0,0,0,0,0,100,7,0,1000,0,0,0,'',11,34784,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodwarder Protector - In Combat - Cast \'Intervene\' (No Repeat) (Dungeon)'),
(17993,0,1,0,0,0,80,6,6900,14700,18000,25000,0,'',11,35399,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodwarder Protector - In Combat - Cast \'Spell Reflection\' (No Repeat) (Dungeon)'),
(17993,0,2,0,0,0,80,6,2000,9000,6000,12000,0,'',11,29765,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodwarder Protector - In Combat - Cast \'Crystal Strike\' (No Repeat) (Dungeon)'),
(17994,0,0,0,0,0,100,6,3200,3200,20000,25000,0,'',11,34852,0,0,0,0,0,5,0,0,0,0,0,0,0,'Bloodwarder Falconer - In Combat - Cast \'Call of the Falcon\' (No Repeat) (Dungeon)'),
(18155,0,0,0,4,0,100,7,0,0,0,0,0,'',11,32323,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodfalcon - On Aggro - Cast \'Charge\''),
(18155,0,1,0,0,0,100,6,7900,7900,12500,12500,0,'',11,34856,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodfalcon - In Combat - Cast \'Bloodburn\''),
(18155,0,2,0,0,0,100,7,16700,20100,0,0,0,'',11,18144,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodfalcon - In Combat - Cast \'Swoop\''),
(18404,0,0,0,0,0,80,6,10000,10000,15000,20000,0,'',11,34821,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodwarder Steward - In Combat - Cast \'Arcane Flurry\' (No Repeat)'),
(18405,0,0,0,0,0,90,6,0,0,17800,21200,0,'',11,34785,0,0,0,0,0,5,0,0,0,0,0,0,0,'Tempest-Forge Peacekeeper - In Combat - Cast \'Arcane Volley\' (No Repeat)'),
(18405,0,1,0,0,0,100,6,5000,7100,7600,14500,0,'',11,34791,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tempest-Forge Peacekeeper - In Combat - Cast \'Arcane Explosion\' (No Repeat)'),
(18419,0,0,0,0,0,80,6,5000,5000,6000,10000,0,'',11,34800,0,0,0,0,0,5,0,0,0,0,0,0,0,'Bloodwarder Greenkeeper - In Combat - Cast \'Impending Coma\' (No Repeat)'),
(18419,0,1,0,0,0,80,2,1000,1000,5000,8000,0,'',11,34798,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodwarder Greenkeeper - In Combat - Cast \'Greenkeeper\'s Fury\' (No Repeat)'),
(18419,0,2,0,0,0,80,4,1000,1000,5000,8000,0,'',11,39121,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodwarder Greenkeeper - In Combat - Cast \'Greenkeeper\'s Fury\' (No Repeat)'),
(18419,0,3,0,0,0,70,2,8000,8000,6000,10000,0,'',11,34797,0,0,0,0,0,5,0,0,0,0,0,0,0,'Bloodwarder Greenkeeper - In Combat - Cast \'Nature Shock\' (No Repeat)'),
(18419,0,4,0,0,0,70,4,8000,8000,6000,10000,0,'',11,39120,0,0,0,0,0,5,0,0,0,0,0,0,0,'Bloodwarder Greenkeeper - In Combat - Cast \'Nature Shock\' (No Repeat)'),
(18420,0,0,0,0,0,100,6,5000,5000,5000,8000,0,'',11,35124,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Geomancer - In Combat - Cast \'Arcane Explosion\' (No Repeat)'),
(18420,0,1,0,1,0,100,6,1000,1000,12000,12000,0,'',11,35265,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Geomancer - Out of Combat - Cast \'Fire Shield\' (No Repeat)'),
(18421,0,0,0,1,0,100,6,1000,1000,60000,60000,0,'',11,34355,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Researcher - Out of Combat - Cast \'Poison Shield\' (No Repeat)'),
(18421,0,1,0,0,0,70,6,2000,2000,10000,14000,0,'',11,34352,0,0,0,0,0,5,0,0,0,0,0,0,0,'Sunseeker Researcher - In Combat - Cast \'Mind Shock\' (No Repeat)'),
(18421,0,2,0,0,0,70,6,5000,5000,10000,14000,0,'',11,34353,0,0,0,0,0,5,0,0,0,0,0,0,0,'Sunseeker Researcher - In Combat - Cast \'Frost Shock\' (No Repeat)'),
(18421,0,3,0,0,0,70,6,8000,8000,10000,14000,0,'',11,34354,0,0,0,0,0,5,0,0,0,0,0,0,0,'Sunseeker Researcher - In Combat - Cast \'Flame Shock\' (No Repeat)'),
(18422,0,0,0,2,0,100,2,0,60,21000,21000,0,'',11,27637,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Botanist - Between 0-60% Health - Cast \'Regrowth\' (No Repeat)'),
(18422,0,1,0,2,0,100,4,0,60,21000,21000,0,'',11,39125,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Botanist - Between 0-60% Health - Cast \'Regrowth\' (No Repeat)'),
(19486,0,0,0,0,0,80,2,10000,10000,20000,25000,0,'',11,34358,0,0,0,0,0,5,0,0,0,0,0,0,0,'Sunseeker Chemist - In Combat - Cast \'Vial of Poison\''),
(19486,0,1,0,0,0,80,4,12700,20500,20000,25000,0,'',11,39127,0,0,0,0,0,5,0,0,0,0,0,0,0,'Sunseeker Chemist - In Combat - Cast \'Vial of Poison\''),
(19486,0,2,0,0,0,80,2,5000,5000,10000,15000,0,'',11,34359,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Chemist - In Combat - Cast \'Fire Breath Potion\''),
(19486,0,3,0,0,0,80,4,9600,15600,10000,15000,0,'',11,39128,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Chemist - In Combat - Cast \'Fire Breath Potion\''),
(19505,0,0,0,1,0,100,6,1000,1000,30000,30000,0,'',11,34173,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Channeler - Out of Combat - Cast \'Sunseeker Blessing\''),
(19505,0,1,0,0,0,70,6,4000,4000,10000,15000,0,'',11,34637,0,0,0,0,0,5,0,0,0,0,0,0,0,'Sunseeker Channeler - In Combat - Cast \'Soul Channel\''),
(19505,0,2,0,0,0,40,6,14000,14000,10000,15000,0,'',11,34634,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Channeler - In Combat - Cast \'Sunseeker Aura\''),
(19507,0,0,0,0,0,100,2,1000,1000,30000,32000,0,'',11,34642,0,0,0,0,0,5,0,0,0,0,0,0,0,'Sunseeker Gene-Splicer - In Combat - Cast \'Death & Decay\''),
(19507,0,1,0,0,0,100,4,1000,1000,30000,32000,0,'',11,39347,0,0,0,0,0,5,0,0,0,0,0,0,0,'Sunseeker Gene-Splicer - In Combat - Cast \'Death & Decay\''),
(19507,0,2,3,2,0,100,7,0,50,0,0,0,'',12,19598,1,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Gene-Splicer - Between 0-50% Health - Summon Creature \'Mutate Fleshlasher\' (No Repeat) (Dungeon)'),
(19507,0,3,0,61,0,100,0,0,0,0,0,0,'',12,19598,1,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Gene-Splicer - Between 0-50% Health - Summon Creature \'Mutate Fleshlasher\' (No Repeat) (Dungeon)'),
(19508,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Herbalist - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(19508,0,1,2,4,0,100,0,0,0,0,0,0,'',11,34641,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Herbalist - On Aggro - Cast \'Spade Toss\''),
(19508,0,2,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Herbalist - On Aggro - Increment Phase By 1'),
(19508,0,3,0,9,0,100,2,5,30,2200,3800,0,'',11,34641,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Herbalist - Within 5-30 Range - Cast \'Spade Toss\''),
(19508,0,4,5,4,0,100,0,0,0,0,0,0,'',11,39129,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Herbalist - On Aggro - Cast \'Spade Toss\''),
(19508,0,5,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Herbalist - On Aggro - Increment Phase By 1'),
(19508,0,6,0,9,0,100,4,5,30,2200,3800,0,'',11,39129,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Herbalist - Within 5-30 Range - Cast \'Spade Toss\''),
(19508,0,7,0,9,0,100,519,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Herbalist - Within 25-80 Range - Enable Combat Movement'),
(19508,0,8,0,9,0,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Herbalist - Within 0-5 Range - Enable Combat Movement'),
(19508,0,9,0,9,0,100,518,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sunseeker Herbalist - Within 5-15 Range - Disable Combat Movement'),
(19508,0,10,0,0,0,100,6,2000,5000,13000,16000,0,'',11,22127,1,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Herbalist - In Combat - Cast \'Entangling Roots\''),
(19509,0,0,0,0,0,100,6,4000,4000,12000,15000,0,'',11,37823,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Harvester - In Combat - Cast \'Entangling Roots\''),
(19509,0,1,0,0,0,60,6,7000,7000,6000,12000,0,'',11,34639,0,0,0,0,0,6,0,0,0,0,0,0,0,'Sunseeker Harvester - In Combat - Cast \'Polymorph\''),
(19509,0,2,3,2,0,100,7,0,50,0,0,0,'',12,19598,1,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Harvester - Between 0-50% Health - Summon Creature \'Mutate Fleshlasher\' (No Repeat) (Dungeon)'),
(19509,0,3,0,61,0,100,0,0,0,0,0,0,'',12,19598,1,0,0,0,0,2,0,0,0,0,0,0,0,'Sunseeker Harvester - Between 0-50% Health - Summon Creature \'Mutate Fleshlasher\' (No Repeat) (Dungeon)'),
(19511,0,0,0,0,0,60,6,5000,5000,5000,10000,0,'',11,34615,0,0,0,0,0,5,0,0,0,0,0,0,0,'Nethervine Inciter - In Combat - Cast \'Mind-numbing Poison\' (No Repeat) (Dungeon)'),
(19511,0,1,0,0,0,100,6,3000,3000,10000,15000,0,'',11,34616,0,0,0,0,0,5,0,0,0,0,0,0,0,'Nethervine Inciter - In Combat - Cast \'Deadly Poison\' (No Repeat) (Dungeon)'),
(19512,0,0,0,0,0,80,6,5000,5000,4000,8000,0,'',11,15284,0,0,0,0,0,2,0,0,0,0,0,0,0,'Nethervine Reaper - In Combat - Cast \'Cleave\' (No Repeat) (Dungeon)'),
(19512,0,1,0,0,0,100,6,1000,1000,12000,16000,0,'',11,34626,0,0,0,0,0,5,0,0,0,0,0,0,0,'Nethervine Reaper - In Combat - Cast \'Pale Death\' (No Repeat) (Dungeon)'),
(19633,0,0,0,1,0,100,6,1000,1000,180000,180000,0,'',11,34809,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodwarder Mender - Out of Combat - Cast \'Holy Fury\' (Dungeon)'),
(19633,0,1,0,0,0,80,2,5000,8000,10000,14000,0,'',11,17194,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodwarder Mender - In Combat - Cast \'Mind Blast\' (Dungeon)'),
(19633,0,2,0,0,0,80,4,5000,8000,10000,14000,0,'',11,17287,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bloodwarder Mender - In Combat - Cast \'Mind Blast\' (Dungeon)'),
(19633,0,3,0,2,0,100,7,0,30,0,0,0,'',11,35096,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bloodwarder Mender - Between 0-30% Health - Cast \'Greater Heal\' (Dungeon)'),
(19843,0,0,0,1,0,100,7,1000,1000,0,0,0,'',11,30831,0,0,0,0,0,1,0,0,0,0,0,0,0,'Nethervine Trickster - Out of Combat - Cast \'Stealth\' (Phase 1) (No Repeat)'),
(19843,0,1,0,0,0,50,6,7000,7000,7000,10000,0,'',11,34614,0,0,0,0,0,2,0,0,0,0,0,0,0,'Nethervine Trickster - In Combat - Cast \'Backstab\' (Phase 1) (No Repeat)'),
(19865,0,0,0,0,0,100,6,6000,6000,10000,15000,0,'',11,34643,0,0,0,0,0,2,0,0,0,0,0,0,0,'Mutate Horror - In Combat - Cast \'Corrode Armor\' (Phase 1) (No Repeat)'),
(20078,0,0,0,63,0,100,7,0,0,0,0,0,'',11,34815,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Bloodwarder Reservist - On Just Created - Cast \'Teleport Effect\' (Phase 1) (No Repeat)'),
(20078,0,1,0,0,0,100,6,4000,8000,10000,12000,0,'',11,34820,0,0,0,0,0,2,0,0,0,0,0,0,0,'Summoned Bloodwarder Reservist - In Combat - Cast \'Arcane Strike\' (Phase 1) (No Repeat)'),
(20083,0,0,0,63,0,100,7,0,0,0,0,0,'',11,34815,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Bloodwarder Mender - On Just Created - Cast \'Teleport Effect\' (Phase 1) (No Repeat)'),
(20083,0,1,0,0,0,100,6,5000,5000,185000,185000,0,'',11,34809,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Bloodwarder Mender - In Combat - Cast \'Holy Fury\' (Phase 1) (No Repeat)'),
(20083,0,2,0,0,0,100,2,8000,8000,10000,14000,0,'',11,17194,0,0,0,0,0,2,0,0,0,0,0,0,0,'Summoned Bloodwarder Mender - In Combat - Cast \'Mind Blast\' (Phase 1) (No Repeat)'),
(20083,0,3,0,0,0,100,4,8000,8000,10000,14000,0,'',11,17287,0,0,0,0,0,2,0,0,0,0,0,0,0,'Summoned Bloodwarder Mender - In Combat - Cast \'Mind Blast\' (Phase 1) (No Repeat)'),
(20083,0,4,0,2,0,100,7,0,30,0,0,0,'',11,35096,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Bloodwarder Mender - Between 0-30% Health - Cast \'Greater Heal\' (Phase 1) (No Repeat)');

-- 4. Quest drops
UPDATE `creature_loot_template` SET `Chance` = 100, `QuestRequired` = 1 WHERE `Entry` = 17980 AND `Item` = 72706;
DELETE FROM `creature_loot_template` WHERE `Entry` = 17977 AND `Item` = 33859;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(17977, 33859, 0, 100, 1, 1, 0, 1, 1, 'Warp Splinter Clipping (quest 11384)');

-- Check: expect parked 6, static summons 0, per-spawn scripts 0, script rows 67, heroic Lash pairs 4, quest drops 2
SELECT CONCAT('parked ', (SELECT COUNT(*) FROM `zr_parked_bot_creatures`),
    ', static summons ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 553 AND `id` IN (19919, 19920, 20078, 20083)),
    ', per-spawn scripts ', (SELECT COUNT(*) FROM `smart_scripts` WHERE (`source_type` = 0 AND `entryorguid` IN (-85068, -85076, -85079, -85090, -85091)) OR (`source_type` = 9 AND `entryorguid` IN (8509000, 8509100))),
    ', script rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17993,17994,18155,18404,18405,18419,18420,18421,18422,19486,19505,19507,19508,19509,19511,19512,19633,19843,19865,20078,20083)),
    ', heroic Lash pairs ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (19557, 19608) AND `event_flags` IN (2, 4)),
    ', quest drops ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE ((`Entry` = 17980 AND `Item` = 72706) OR (`Entry` = 17977 AND `Item` = 33859)) AND `Chance` = 100 AND `QuestRequired` = 1)) AS `check`;
