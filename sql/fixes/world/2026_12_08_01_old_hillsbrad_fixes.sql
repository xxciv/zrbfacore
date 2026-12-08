-- Escape from Durnholde / Old Hillsbrad Foothills (map 560): first pass, 2026-12-08.
--
-- Found (survey against Pandaria 5.4.8, AzerothCore and TDB 8.3.7): the town, keep and Tarren Mill spawns are
-- Pandaria's; the scenario (Lieutenant Drake, Captain Skarloc, Epoch Hunter kills) and the instance scripts are
-- bound. Changed here:
--
-- 1. The event's summons were sniffed as permanent spawns (none in Pandaria or TDB 8.3.7):
--    - Lieutenant Drake (351818) standing in the keep before any lodge burns; the instance summons him after the
--      5th barrel.
--    - Captain Skarloc (351824) and his mount (351825, 351826); Thrall's escort summons them on the road.
--    - Epoch Hunter (125642) hovering over the hills; Taretha's gossip summons him at the inn.
--    - 5 Durnholde Mages (351819-351823) in the keep, 7 Infinite Slayers/Defilers/Saboteurs (351835-351841) in
--      Tarren Mill, 26 Tarren Mill Guardsmen/Protectors/Lookouts (351795-351813, 351827-351834) outside the barn,
--      church and inn: copies of the escort ambushes, which Thrall's script summons itself.
--    - Image of Erozion (355576) on the inn balcony (no quests; Erozion is summoned there after Epoch), the two
--      quest credit dummies (351814, 351815; the scripts give that credit directly) and Guerrero (20688), the
--      pet Don Carlos summons when he spawns (TDB has no static Guerrero).
--    All 47 parked in zr_parked_ohb_creatures.
-- 2. Durnholde Rifleman 17820, Lordaeron Sentry 17815, Tarren Mill Lookout 18094 and Don Carlos 28132 ran two
--    overlapping scripts (old and new rows mixed: doubled Shoot/Net/Multi-Shot, conflicting phases). Pandaria's
--    scripts replace them (backup zr_backup_ohb_smart_scripts).
-- 3. Quest givers as TDB 8.3.7: Erozion gives Taretha's Diversion (29598), Thrall gives Escape from Durnholde
--    (29599). Thrall no longer also offers 29598, Erozion no longer also offers 29599, and the Black Morass
--    Andormu (19932) no longer offers Old Hillsbrad (10282; the Andormu in the Caverns, 20130, still does).
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_ohb_creatures`;
--       DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17815, 17820, 18094, 28132);
--       INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_ohb_smart_scripts`;
--       INSERT IGNORE INTO `creature_queststarter` (`id`, `quest`) VALUES (17876, 29598), (18723, 29599), (19932, 10282);

-- 1. Static summons
CREATE TABLE IF NOT EXISTS `zr_parked_ohb_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_ohb_creatures` SELECT * FROM `creature` WHERE `map` = 560
    AND `id` IN (17848, 17862, 18798, 18096, 18934, 18170, 18171, 18172, 18092, 18093, 18094, 23180, 19438, 20155, 20156, 28163)
    AND `guid` IN (125642,351795,351796,351797,351798,351799,351800,351801,351803,351804,351805,351806,351807,351808,351809,351810,351811,351812,351813,351814,351815,351818,351819,351820,351821,351822,351823,351824,351825,351826,351827,351828,351829,351830,351831,351832,351833,351834,351835,351836,351837,351838,351839,351840,351841,355576,20688);
DELETE FROM `creature` WHERE `map` = 560
    AND `id` IN (17848, 17862, 18798, 18096, 18934, 18170, 18171, 18172, 18092, 18093, 18094, 23180, 19438, 20155, 20156, 28163)
    AND `guid` IN (125642,351795,351796,351797,351798,351799,351800,351801,351803,351804,351805,351806,351807,351808,351809,351810,351811,351812,351813,351814,351815,351818,351819,351820,351821,351822,351823,351824,351825,351826,351827,351828,351829,351830,351831,351832,351833,351834,351835,351836,351837,351838,351839,351840,351841,355576,20688);

-- 2. Doubled scripts
CREATE TABLE IF NOT EXISTS `zr_backup_ohb_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_ohb_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (17815, 17820, 18094, 28132) AND (SELECT COUNT(*) FROM `zr_backup_ohb_smart_scripts`) = 0;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17815, 17820, 18094, 28132);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17815,0,0,1,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(17815,0,1,0,61,0,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Out of Combat - Stop Attacking (No Repeat) (Dungeon)'),
(17815,0,2,3,4,0,100,3,0,0,0,0,0,'',11,15620,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lordaeron Sentry - On Aggro - Cast \'Shoot\' (No Repeat) (Normal Dungeon)'),
(17815,0,3,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(17815,0,4,5,9,1,100,2,5,30,2300,5000,0,'',11,15620,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lordaeron Sentry - Within 5-30 Range - Cast \'Shoot\' (Phase 1) (Normal Dungeon)'),
(17815,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Within 5-30 Range - Set Sheath Ranged (Phase 1) (Normal Dungeon)'),
(17815,0,6,7,4,0,100,5,0,0,0,0,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lordaeron Sentry - On Aggro - Cast \'Shoot\' (No Repeat) (Heroic Dungeon)'),
(17815,0,7,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(17815,0,8,9,9,1,100,4,5,30,2300,5000,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Lordaeron Sentry - Within 5-30 Range - Cast \'Shoot\' (Phase 1) (Heroic Dungeon)'),
(17815,0,9,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Within 5-30 Range - Set Sheath Ranged (Phase 1) (Heroic Dungeon)'),
(17815,0,10,11,9,1,100,7,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Within 25-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17815,0,11,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Within 25-80 Range - Start Attacking (Phase 1) (No Repeat) (Dungeon)'),
(17815,0,12,13,9,1,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17815,0,13,14,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Within 0-5 Range - Set Sheath Melee (Phase 1) (No Repeat) (Dungeon)'),
(17815,0,14,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Within 0-5 Range - Start Attacking (Phase 1) (No Repeat) (Dungeon)'),
(17815,0,15,16,9,1,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17815,0,16,0,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Within 5-15 Range - Stop Attacking (Phase 1) (No Repeat) (Dungeon)'),
(17815,0,17,18,2,0,100,7,0,15,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Between 0-15% Health - Increment Phase By 1 (No Repeat) (Dungeon)'),
(17815,0,18,19,61,0,100,0,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Between 0-15% Health - Enable Combat Movement (No Repeat) (Dungeon)'),
(17815,0,19,0,61,0,100,0,0,0,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - Between 0-15% Health - Flee For Assist (No Repeat) (Dungeon)'),
(17815,0,20,0,7,0,100,7,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lordaeron Sentry - On Evade - Set Sheath Melee (No Repeat) (Dungeon)'),
(17820,0,0,1,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(17820,0,1,0,61,0,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Out of Combat - Stop Attacking (No Repeat) (Dungeon)'),
(17820,0,2,3,4,0,100,3,0,0,0,0,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Rifleman - On Aggro - Cast \'Shoot\' (No Repeat) (Normal Dungeon)'),
(17820,0,3,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(17820,0,4,5,9,1,100,2,5,30,2300,5000,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 5-30 Range - Cast \'Shoot\' (Phase 1) (Normal Dungeon)'),
(17820,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 5-30 Range - Set Sheath Ranged (Phase 1) (Normal Dungeon)'),
(17820,0,6,7,4,0,100,5,0,0,0,0,0,'',11,22907,0,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Rifleman - On Aggro - Cast \'Shoot\' (No Repeat) (Heroic Dungeon)'),
(17820,0,7,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(17820,0,8,9,9,1,100,4,5,30,2300,5000,0,'',11,22907,0,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 5-30 Range - Cast \'Shoot\' (Phase 1) (Heroic Dungeon)'),
(17820,0,9,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 5-30 Range - Set Sheath Ranged (Phase 1) (Heroic Dungeon)'),
(17820,0,10,11,9,1,100,7,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 25-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17820,0,11,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 25-80 Range - Start Attacking (Phase 1) (No Repeat) (Dungeon)'),
(17820,0,12,13,9,1,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17820,0,13,14,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 0-5 Range - Set Sheath Melee (Phase 1) (No Repeat) (Dungeon)'),
(17820,0,14,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 0-5 Range - Start Attacking (Phase 1) (No Repeat) (Dungeon)'),
(17820,0,15,16,9,1,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17820,0,16,0,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 5-15 Range - Stop Attacking (Phase 1) (No Repeat) (Dungeon)'),
(17820,0,17,18,9,1,100,2,5,30,9000,15000,0,'',11,31942,1,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 5-30 Range - Cast \'Multi-Shot\' (Phase 1) (Normal Dungeon)'),
(17820,0,18,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 5-30 Range - Set Sheath Ranged (Phase 1) (Normal Dungeon)'),
(17820,0,19,20,9,1,100,4,5,30,9000,15000,0,'',11,38383,1,0,0,0,0,2,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 5-30 Range - Cast \'Multi-Shot\' (Phase 1) (Heroic Dungeon)'),
(17820,0,20,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Within 5-30 Range - Set Sheath Ranged (Phase 1) (Heroic Dungeon)'),
(17820,0,21,22,2,0,100,7,0,15,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Between 0-15% Health - Increment Phase By 1 (No Repeat) (Dungeon)'),
(17820,0,22,23,61,0,100,0,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Between 0-15% Health - Enable Combat Movement (No Repeat) (Dungeon)'),
(17820,0,23,0,61,0,100,0,0,0,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - Between 0-15% Health - Flee For Assist (No Repeat) (Dungeon)'),
(17820,0,24,0,7,0,100,7,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Durnholde Rifleman - On Evade - Set Sheath Melee (No Repeat) (Dungeon)'),
(18094,0,0,1,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(18094,0,1,0,61,0,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Out of Combat - Stop Attacking (No Repeat) (Dungeon)'),
(18094,0,2,3,4,0,100,3,0,0,0,0,0,'',11,15620,0,0,0,0,0,2,0,0,0,0,0,0,0,'Tarren Mill Lookout - On Aggro - Cast \'Shoot\' (No Repeat) (Normal Dungeon)'),
(18094,0,3,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18094,0,4,5,9,1,100,2,5,30,2300,5000,0,'',11,15620,0,0,0,0,0,2,0,0,0,0,0,0,0,'Tarren Mill Lookout - Within 5-30 Range - Cast \'Shoot\' (Phase 1) (Normal Dungeon)'),
(18094,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Within 5-30 Range - Set Sheath Ranged (Phase 1) (Normal Dungeon)'),
(18094,0,6,7,4,0,100,5,0,0,0,0,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Tarren Mill Lookout - On Aggro - Cast \'Shoot\' (No Repeat) (Heroic Dungeon)'),
(18094,0,7,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18094,0,8,9,9,1,100,4,5,30,2300,5000,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Tarren Mill Lookout - Within 5-30 Range - Cast \'Shoot\' (Phase 1) (Heroic Dungeon)'),
(18094,0,9,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Within 5-30 Range - Set Sheath Ranged (Phase 1) (Heroic Dungeon)'),
(18094,0,10,11,9,1,100,7,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Within 25-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18094,0,11,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Within 25-80 Range - Start Attacking (Phase 1) (No Repeat) (Dungeon)'),
(18094,0,12,13,9,1,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18094,0,13,14,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Within 0-5 Range - Set Sheath Melee (Phase 1) (No Repeat) (Dungeon)'),
(18094,0,14,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Within 0-5 Range - Start Attacking (Phase 1) (No Repeat) (Dungeon)'),
(18094,0,15,16,9,1,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18094,0,16,0,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Within 5-15 Range - Stop Attacking (Phase 1) (No Repeat) (Dungeon)'),
(18094,0,17,18,0,1,100,6,14000,19000,14000,19000,0,'',11,17174,1,0,0,0,0,5,0,0,0,0,0,0,0,'Tarren Mill Lookout - In Combat - Cast \'Concussive Shot\' (Phase 1) (Dungeon)'),
(18094,0,18,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - In Combat - Set Sheath Ranged (Phase 1) (Dungeon)'),
(18094,0,19,20,0,1,100,6,8000,11000,17000,21000,0,'',11,35511,1,0,0,0,0,2,0,0,0,0,0,0,0,'Tarren Mill Lookout - In Combat - Cast \'Serpent Sting\' (Phase 1) (Dungeon)'),
(18094,0,20,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - In Combat - Set Sheath Ranged (Phase 1) (Dungeon)'),
(18094,0,21,22,2,0,100,7,0,15,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Between 0-15% Health - Increment Phase By 1 (No Repeat) (Dungeon)'),
(18094,0,22,23,61,0,100,0,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Between 0-15% Health - Enable Combat Movement (No Repeat) (Dungeon)'),
(18094,0,23,0,61,0,100,0,0,0,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - Between 0-15% Health - Flee For Assist (No Repeat) (Dungeon)'),
(18094,0,24,0,7,0,100,7,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Tarren Mill Lookout - On Evade - Set Sheath Melee (No Repeat) (Dungeon)'),
(28132,0,0,1,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(28132,0,1,0,61,0,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Out of Combat - Stop Attacking (No Repeat) (Dungeon)'),
(28132,0,2,0,1,0,100,7,1000,1000,0,0,0,'',11,50736,1,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Out of Combat - Cast \'Summon Guerrero\' (No Repeat) (Dungeon)'),
(28132,0,3,4,4,0,100,3,0,0,0,0,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Don Carlos - On Aggro - Cast \'Shoot\' (No Repeat) (Normal Dungeon)'),
(28132,0,4,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(28132,0,5,6,9,0,100,2,5,30,2300,5000,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Don Carlos - Within 5-30 Range - Cast \'Shoot\' (Normal Dungeon)'),
(28132,0,6,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Within 5-30 Range - Set Sheath Ranged (Normal Dungeon)'),
(28132,0,7,8,4,0,100,5,0,0,0,0,0,'',11,16496,0,0,0,0,0,2,0,0,0,0,0,0,0,'Don Carlos - On Aggro - Cast \'Shoot\' (No Repeat) (Heroic Dungeon)'),
(28132,0,8,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(28132,0,9,10,9,0,100,4,5,30,2300,5000,0,'',11,16496,0,0,0,0,0,2,0,0,0,0,0,0,0,'Don Carlos - Within 5-30 Range - Cast \'Shoot\' (Heroic Dungeon)'),
(28132,0,10,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Within 5-30 Range - Set Sheath Ranged (Heroic Dungeon)'),
(28132,0,11,12,9,0,100,7,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Within 25-80 Range - Enable Combat Movement (No Repeat) (Dungeon)'),
(28132,0,12,0,61,0,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Within 25-80 Range - Start Attacking (No Repeat) (Dungeon)'),
(28132,0,13,14,9,0,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Within 0-5 Range - Enable Combat Movement (No Repeat) (Dungeon)'),
(28132,0,14,15,61,0,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Within 0-5 Range - Set Sheath Melee (No Repeat) (Dungeon)'),
(28132,0,15,0,61,0,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Within 0-5 Range - Start Attacking (No Repeat) (Dungeon)'),
(28132,0,16,17,9,0,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Within 5-15 Range - Disable Combat Movement (No Repeat) (Dungeon)'),
(28132,0,17,0,61,0,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - Within 5-15 Range - Stop Attacking (No Repeat) (Dungeon)'),
(28132,0,18,0,0,0,100,2,9000,14000,22000,26000,0,'',11,12024,1,0,0,0,0,5,0,0,0,0,0,0,0,'Don Carlos - In Combat - Cast \'Net\' (No Repeat) (Dungeon)'),
(28132,0,19,0,0,0,100,4,9000,14000,22000,26000,0,'',11,50762,1,0,0,0,0,5,0,0,0,0,0,0,0,'Don Carlos - In Combat - Cast \'Net\' (No Repeat) (Dungeon)'),
(28132,0,20,0,7,0,100,7,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Don Carlos - On Evade - Set Sheath Melee (No Repeat) (Dungeon)');
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (17815, 17820, 18094, 28132);

-- 3. Quest givers
DELETE FROM `creature_queststarter` WHERE (`id`, `quest`) IN ((17876, 29598), (18723, 29599), (19932, 10282));

-- Check: expect parked 47, static summons 0, script rows 21 25 25 21, Erozion 29598 Thrall 29599
SELECT CONCAT('Parked ', (SELECT COUNT(*) FROM `zr_parked_ohb_creatures`),
    ', static summons ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 560 AND `id` IN (17848, 17862, 18798, 18096, 18934, 18170, 18171, 18172, 19438, 20155, 20156, 28163)),
    ', script rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 17815),
    ' ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 17820),
    ' ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 18094),
    ' ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 28132),
    ', Erozion ', (SELECT GROUP_CONCAT(`quest`) FROM `creature_queststarter` WHERE `id` = 18723 AND `quest` IN (29598, 29599)),
    ' Thrall ', (SELECT GROUP_CONCAT(`quest`) FROM `creature_queststarter` WHERE `id` = 17876 AND `quest` IN (29598, 29599))) AS `Check`;
