-- The Steamvault (map 545): first pass, 2026-12-16.
--
-- Found (survey against Pandaria 5.4.8, AzerothCore and TDB 8.3.7): the creature spawns are Pandaria's plus a few
-- critters, with no static copies of boss summons; the scenario only counts boss kills (all wired); no boss or
-- trash ability ends combat on a lone player (Siren fear and Thespia's winds are crowd control, not threat wipes).
-- The Main Chambers Door to Kalithresh is missing (Pandaria has none either) and stays out: the instance only opens
-- it when both access panels were used in the same session, and a restart in between would lock the last boss
-- away. Changed here:
--
-- 1. Trash scripts: the dump's older scripts cast the normal spell with no difficulty flag next to a heroic-only
--    copy, so heroic cast both (Sorceress and Siren scripts also swapped the normal and heroic Blizzard). TDB
--    8.3.7's scripts replace them for the 11 entries TDB scripts. TDB's caster template returns Sorceresses and
--    Sirens from their out-of-mana phase with a row that runs in every phase, which knocked them out of their
--    casting phase a moment after the pull (they stood still and stopped casting at range); it now runs only in
--    the out-of-mana phase, as the Leper's already does.
-- 2. Quests:
--    - WANTED: The Warlord's Treatise 11370 (heroic daily): the treatise only dropped from TDB's heroic Kalithresh
--      template, which this core never uses. Now 100% from Kalithresh while on the quest.
--    - Storming the Steamvault 29616 is a breadcrumb from Ysiel Windsinger in Cenarion Refuge to Watcher Jhang in
--      the dungeon; Jhang offered it too (an instant turn-in). Only Ysiel offers it now, as TDB.
--
-- Safe to run again.
-- Undo: DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17721,17722,17800,17801,17802,17803,17805,21338,21694,21695,21696);
--       INSERT IGNORE INTO `smart_scripts` SELECT * FROM `zr_backup_sv_smart_scripts`;
--       DELETE FROM `creature_loot_template` WHERE `Entry` = 17798 AND `Item` = 33827;
--       INSERT IGNORE INTO `creature_queststarter` (`id`, `quest`) VALUES (54848, 29616);

-- 1. Trash scripts
CREATE TABLE IF NOT EXISTS `zr_backup_sv_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_sv_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (17721,17722,17800,17801,17802,17803,17805,21338,21694,21695,21696)
    AND (SELECT COUNT(*) FROM `zr_backup_sv_smart_scripts`) = 0;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17721,17722,17800,17801,17802,17803,17805,21338,21694,21695,21696);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17721,0,0,0,0,0,100,2,6000,8000,9000,13000,0,'',11,40331,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Engineer - In Combat - Cast \'Bomb\' (No Repeat)'),
(17721,0,1,0,0,0,100,4,6000,8000,9000,13000,0,'',11,40332,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Engineer - In Combat - Cast \'Bomb\' (No Repeat)'),
(17721,0,2,0,0,0,100,6,4000,6000,5000,7000,0,'',11,6533,1,0,0,0,0,5,0,0,0,0,0,0,0,'Coilfang Engineer - In Combat - Cast \'Net\' (No Repeat)'),
(17722,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Sorceress - Out of Combat - Disable Combat Movement (No Repeat)'),
(17722,0,1,2,4,0,100,3,0,0,0,0,0,'',11,12675,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Sorceress - On Aggro - Cast \'Frostbolt\' (No Repeat) (Normal Dungeon)'),
(17722,0,2,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Sorceress - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(17722,0,3,0,9,1,100,2,0,40,2400,3800,0,'',11,12675,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Sorceress - Within 0-40 Range - Cast \'Frostbolt\' (No Repeat) (Normal Dungeon)'),
(17722,0,4,5,4,0,100,5,0,0,0,0,0,'',11,37930,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Sorceress - On Aggro - Cast \'Frostbolt\' (No Repeat) (Heroic Dungeon)'),
(17722,0,5,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Sorceress - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(17722,0,6,0,9,1,100,4,0,40,2400,3800,0,'',11,37930,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Sorceress - Within 0-40 Range - Cast \'Frostbolt\' (No Repeat) (Heroic Dungeon)'),
(17722,0,7,8,3,1,100,519,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Sorceress - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17722,0,8,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Sorceress - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(17722,0,9,0,9,1,100,519,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Sorceress - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17722,0,10,0,9,1,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Sorceress - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17722,0,11,0,9,1,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Sorceress - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17722,0,12,0,3,2,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Sorceress - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(17722,0,13,0,0,0,80,2,18000,20000,25000,27000,0,'',11,31581,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Sorceress - In Combat - Cast \'Blizzard\' (Phase 1) (No Repeat) (Dungeon)'),
(17722,0,14,0,0,0,100,4,18000,20000,25000,27000,0,'',11,39416,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Sorceress - In Combat - Cast \'Blizzard\' (Phase 1) (No Repeat) (Dungeon)'),
(17722,0,15,0,0,0,100,2,6000,8000,15000,15000,0,'',11,15063,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Sorceress - In Combat - Cast \'Frost Nova\' (Phase 1) (No Repeat) (Dungeon)'),
(17722,0,16,0,0,0,100,4,6000,8000,15000,15000,0,'',11,15531,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Sorceress - In Combat - Cast \'Frost Nova\' (Phase 1) (No Repeat) (Dungeon)'),
(17800,0,0,0,0,0,80,6,3000,5000,5000,7500,0,'',11,15496,0,0,0,0,0,5,0,0,0,0,0,0,0,'Coilfang Myrmidon - In Combat - Cast \'Cleave\' (No Repeat) (Dungeon)'),
(17800,0,1,0,12,0,100,7,0,20,0,0,0,'',11,7160,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Myrmidon - Target Between 0-20% Health - Cast \'Execute\' (No Repeat) (Dungeon)'),
(17801,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Siren - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(17801,0,1,2,4,0,100,3,0,0,0,0,0,'',11,15234,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Siren - On Aggro - Cast \'Lightning Bolt\' (No Repeat) (Normal Dungeon)'),
(17801,0,2,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Siren - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(17801,0,3,0,9,1,100,2,0,40,4400,5800,0,'',11,15234,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Siren - Within 0-40 Range - Cast \'Lightning Bolt\' (No Repeat) (Normal Dungeon)'),
(17801,0,4,0,4,0,100,5,0,0,0,0,0,'',11,37664,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Siren - On Aggro - Cast \'Lightning Bolt\' (No Repeat) (Normal Dungeon)'),
(17801,0,5,0,4,0,100,517,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Siren - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(17801,0,6,0,9,1,100,4,0,40,3400,4800,0,'',11,37664,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Siren - Within 0-40 Range - Cast \'Lightning Bolt\' (No Repeat) (Normal Dungeon)'),
(17801,0,7,8,3,1,100,519,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Siren - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17801,0,8,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Siren - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(17801,0,9,0,9,1,100,519,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Siren - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17801,0,10,0,9,1,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Siren - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17801,0,11,0,9,1,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Siren - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17801,0,12,0,3,2,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Siren - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(17801,0,13,0,0,0,85,2,12000,15000,15000,19000,0,'',11,35106,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Siren - In Combat - Cast \'Arcane Flare\' (Phase 1) (No Repeat) (Dungeon)'),
(17801,0,14,0,0,0,100,4,9000,12000,15000,17000,0,'',11,37856,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Siren - In Combat - Cast \'Arcane Flare\' (Phase 1) (No Repeat) (Dungeon)'),
(17801,0,15,0,0,0,100,6,9000,13000,10000,14000,0,'',11,38660,1,0,0,0,0,6,0,0,0,0,0,0,0,'Coilfang Siren - In Combat - Cast \'Fear\' (Phase 1) (No Repeat) (Dungeon)'),
(17802,0,0,0,4,0,100,7,0,0,0,0,0,'',11,7164,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Warrior - On Aggro - Cast \'Defensive Stance\' (Phase 1) (No Repeat) (Dungeon)'),
(17802,0,1,0,0,0,100,6,1000,5000,9000,15000,0,'',11,31403,1,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Warrior - In Combat - Cast \'Battle Shout\' (Phase 1) (No Repeat) (Dungeon)'),
(17802,0,2,0,0,0,100,6,4000,7000,12000,16000,0,'',11,35105,1,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Warrior - In Combat - Cast \'Mortal Blow\' (Phase 1) (No Repeat) (Dungeon)'),
(17803,0,0,0,0,0,100,2,5000,8000,13000,16000,0,'',11,22582,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Oracle - In Combat - Cast \'Frost Shock\' (Phase 1) (No Repeat) (Dungeon)'),
(17803,0,1,0,0,0,100,4,5000,8000,13000,16000,0,'',11,37865,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Oracle - In Combat - Cast \'Frost Shock\' (Phase 1) (No Repeat) (Dungeon)'),
(17803,0,2,0,14,0,100,2,13200,40,9000,14000,0,'',11,22883,1,0,0,0,0,7,0,0,0,0,0,0,0,'Coilfang Oracle - Friendly At 13200 Health - Cast \'Heal\' (Phase 1) (No Repeat) (Dungeon)'),
(17803,0,3,0,14,0,100,4,13200,40,9000,14000,0,'',11,31730,1,0,0,0,0,7,0,0,0,0,0,0,0,'Coilfang Oracle - Friendly At 13200 Health - Cast \'Heal\' (Phase 1) (No Repeat) (Dungeon)'),
(17803,0,4,0,0,0,100,6,9000,12000,14000,18000,0,'',11,8281,1,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Oracle - In Combat - Cast \'Sonic Burst\' (Phase 1) (No Repeat) (Dungeon)'),
(17805,0,0,0,0,0,100,6,4000,7000,11000,15000,0,'',11,6713,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Slavemaster - In Combat - Cast \'Disarm\' (Phase 1) (No Repeat) (Dungeon)'),
(17805,0,1,0,0,0,100,6,8000,12000,12000,15000,0,'',11,10987,1,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Slavemaster - In Combat - Cast \'Geyser\' (Phase 1) (No Repeat) (Dungeon)'),
(17805,0,2,3,2,0,100,7,0,20,0,0,0,'',11,8269,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Slavemaster - Between 0-20% Health - Cast \'Frenzy\' (No Repeat) (Dungeon)'),
(17805,0,3,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Slavemaster - Between 0-20% Health - Say Line 0 (No Repeat) (Dungeon)'),
(21338,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Out of Combat - Disable Combat Movement (Phase 1)'),
(21338,0,1,0,0,0,100,519,0,0,0,0,0,'',30,1,3,5,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - In Combat - Set Random Phase(1, 3, 5) (Phase 1)'),
(21338,0,2,5,4,1,100,3,0,0,0,0,0,'',11,9613,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Leper - On Aggro - Cast \'Shadow Bolt\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(21338,0,3,0,9,1,100,2,0,40,2400,3800,0,'',11,9613,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Leper - Within 0-40 Range - Cast \'Shadow Bolt\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(21338,0,4,5,4,1,100,3,0,0,0,0,0,'',11,12739,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Leper - On Aggro - Cast \'Shadow Bolt\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(21338,0,5,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - On Aggro - Increment Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(21338,0,6,0,9,1,100,4,0,40,2400,3800,0,'',11,12739,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Leper - Within 0-40 Range - Cast \'Shadow Bolt\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(21338,0,7,8,3,1,100,519,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(21338,0,8,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(21338,0,9,0,9,1,100,519,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(21338,0,10,0,9,1,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(21338,0,11,0,9,1,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(21338,0,12,0,0,1,85,2,9000,12000,9000,12000,0,'',11,11831,1,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - In Combat - Cast \'Frost Nova\' (Phase 1) (No Repeat) (Dungeon)'),
(21338,0,13,0,0,1,100,4,9000,12000,9000,12000,0,'',11,15063,1,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - In Combat - Cast \'Frost Nova\' (Phase 1) (No Repeat) (Dungeon)'),
(21338,0,14,0,3,2,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(21338,0,15,16,9,4,100,2,5,30,2300,3800,0,'',11,15547,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Leper - Within 5-30 Range - Cast \'Shoot\' (Phase 4) (Normal Dungeon)'),
(21338,0,16,0,61,4,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 5-30 Range - Set Sheath Ranged (Phase 4) (Normal Dungeon)'),
(21338,0,17,18,9,4,100,4,5,30,2300,3800,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Leper - Within 5-30 Range - Cast \'Shoot\' (Phase 4) (Heroic Dungeon)'),
(21338,0,18,0,61,4,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 5-30 Range - Set Sheath Ranged (Phase 4) (Heroic Dungeon)'),
(21338,0,19,20,9,4,100,519,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 25-80 Range - Enable Combat Movement (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,20,0,61,4,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 25-80 Range - Start Attacking (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,21,22,9,4,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 0-5 Range - Enable Combat Movement (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,22,23,61,4,100,512,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 0-5 Range - Set Sheath Melee (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,23,0,61,4,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 0-5 Range - Start Attacking (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,24,25,9,4,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 5-15 Range - Disable Combat Movement (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,25,0,61,4,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Within 5-15 Range - Stop Attacking (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,26,0,2,4,100,2,0,40,10000,14000,0,'',11,11642,1,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Between 0-40% Health - Cast \'Heal\' (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,27,0,2,4,100,4,0,40,10000,11000,0,'',11,15586,1,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Between 0-40% Health - Cast \'Heal\' (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,28,0,0,8,100,513,1000,1000,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - In Combat - Enable Combat Movement (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,29,0,0,16,100,2,5000,7000,7000,9000,0,'',11,13339,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Leper - In Combat - Cast \'Fire Blast\' (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,30,0,0,16,100,4,5000,7000,7000,8000,0,'',11,14145,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Leper - In Combat - Cast \'Fire Blast\' (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,31,0,0,16,100,6,8000,12000,8000,14000,0,'',11,13444,0,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Leper - In Combat - Cast \'Sunder Armor\' (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,32,0,0,16,100,6,6000,8000,9000,12000,0,'',11,13446,1,0,0,0,0,2,0,0,0,0,0,0,0,'Coilfang Leper - In Combat - Cast \'Strike\' (Phase 4) (No Repeat) (Dungeon)'),
(21338,0,33,34,2,0,100,519,0,15,0,0,0,'',22,6,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Between 0-15% Health - Set Event Phase 6 (No Repeat) (Dungeon)'),
(21338,0,34,35,61,0,100,512,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - Between 0-15% Health - Enable Combat Movement (No Repeat) (Dungeon)'),
(21338,0,35,0,61,0,100,512,0,0,0,0,0,'',25,1,0,0,0,0,0,0,0,0,0,0,0,0,0,'Coilfang Leper - Between 0-15% Health - Flee For Assist (No Repeat) (Dungeon)'),
(21338,0,36,0,7,0,100,7,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Coilfang Leper - On Evade - Set Sheath Melee (No Repeat) (Dungeon)'),
(21694,0,0,0,1,0,100,3,1000,1000,0,0,0,'',11,37266,1,0,0,0,0,1,0,0,0,0,0,0,0,'Bog Overlord - Out of Combat - Cast \'Disease Cloud\' (No Repeat)'),
(21694,0,1,0,1,0,100,5,1000,1000,0,0,0,'',11,37863,1,0,0,0,0,1,0,0,0,0,0,0,0,'Bog Overlord - Out of Combat - Cast \'Disease Cloud\' (No Repeat)'),
(21694,0,2,0,9,0,100,2,0,30,4000,6000,0,'',11,37272,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bog Overlord - Within 0-30 Range - Cast \'Poison Bolt\' (No Repeat)'),
(21694,0,3,0,9,0,100,4,0,30,4000,6000,0,'',11,37862,0,0,0,0,0,2,0,0,0,0,0,0,0,'Bog Overlord - Within 0-30 Range - Cast \'Poison Bolt\' (No Repeat)'),
(21694,0,4,0,0,0,100,6,2000,5000,12000,19000,0,'',11,32065,33,0,0,0,0,5,0,0,0,0,0,0,0,'Bog Overlord - In Combat - Cast \'Fungal Decay\' (No Repeat)'),
(21694,0,5,0,0,0,100,6,7000,9500,12000,15000,0,'',11,40340,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bog Overlord - In Combat - Cast \'Trample\' (No Repeat)'),
(21694,0,6,7,2,0,100,7,0,20,0,0,0,'',11,8599,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bog Overlord - Between 0-20% Health - Cast \'Enrage\' (No Repeat) (Dungeon)'),
(21694,0,7,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Bog Overlord - Between 0-20% Health - Say Line 0 (No Repeat) (Dungeon)'),
(21695,0,0,0,0,0,100,6,3000,7000,14000,18000,0,'',11,37250,0,0,0,0,0,5,0,0,0,0,0,0,0,'Tidal Surger - In Combat - Cast \'Water Spout\' (No Repeat) (Dungeon)'),
(21695,0,1,0,0,0,100,6,9000,14000,12000,15000,0,'',11,15531,1,0,0,0,0,1,0,0,0,0,0,0,0,'Tidal Surger - In Combat - Cast \'Frost Nova\' (No Repeat) (Dungeon)'),
(21696,0,0,0,0,0,100,2,7000,9000,15000,18000,0,'',11,37252,0,0,0,0,0,2,0,0,0,0,0,0,0,'Steam Surger - In Combat - Cast \'Water Bolt\' (No Repeat) (Dungeon)'),
(21696,0,1,0,0,0,100,4,7000,9000,15000,18000,0,'',11,39412,0,0,0,0,0,2,0,0,0,0,0,0,0,'Steam Surger - In Combat - Cast \'Water Bolt\' (No Repeat) (Dungeon)');

-- 2. Quests
DELETE FROM `creature_loot_template` WHERE `Entry` = 17798 AND `Item` = 33827;
INSERT INTO `creature_loot_template` (`Entry`,`Item`,`Reference`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`,`Comment`) VALUES
(17798, 33827, 0, 100, 1, 1, 0, 1, 1, 'Warlord''s Treatise (quest 11370)');
DELETE FROM `creature_queststarter` WHERE `id` = 54848 AND `quest` = 29616;

-- Check: expect script rows 99, every-phase mana returns 0, treatise 1, Jhang offers breadcrumb 0
SELECT CONCAT('script rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17721,17722,17800,17801,17802,17803,17805,21338,21694,21695,21696)),
    ', every-phase mana returns ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17721,17722,17800,17801,17802,17803,17805,21338,21694,21695,21696) AND `event_type` = 3 AND `action_type` = 23 AND `action_param2` > 0 AND `event_phase_mask` = 0),
    ', treatise ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE `Entry` = 17798 AND `Item` = 33827 AND `QuestRequired` = 1),
    ', Jhang offers breadcrumb ', (SELECT COUNT(*) FROM `creature_queststarter` WHERE `id` = 54848 AND `quest` = 29616)) AS `check`;
