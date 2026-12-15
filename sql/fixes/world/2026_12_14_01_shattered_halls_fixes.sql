-- The Shattered Halls (map 540): first pass, 2026-12-14.
--
-- Found (survey against Pandaria 5.4.8, AzerothCore and TDB 8.3.7): the creature spawns are Pandaria's plus
-- critters, the scenario only counts kills (all wired), and no boss or trash ability ends combat on a lone
-- player (O'mrogg's threat swap zeroes threat but keeps the player on his list). Changed here (the entrance camps
-- are the core patch shattered-halls-faction-camps.patch):
--
-- 1. The Shattered Hand Executioner stood as a static spawn in both difficulties. The instance script starts its
--    55-minute execution timer whenever an Executioner appears, so normal runs got the heroic timer with no
--    prisoners. In heroic the static one also kept the script from bringing its own Executioner and the three
--    prisoners when you leave Nethekurse's room. Parked (TDB and Pandaria have none; the heroic event now runs as
--    scripted).
-- 2. A Reaver Guard (one of Kargath's summoned adds) stood as a static spawn on Warchief's Portal. Parked.
-- 3. Blood Guard Porung is heroic only (Pandaria, TDB, scenario 607 has no Porung step), but spawned in normal too.
-- 4. Trash scripts: the dump runs an older script set where the normal spell has no difficulty flag, so heroic
--    cast both spells (two Charges, two Mind Blasts, two Sunders...). TDB 8.3.7's scripts replace them for the 21
--    entries TDB scripts. Legionnaire, Fel Orc Convert, Creeping Oozeling and the Executioner keep the dump's
--    (TDB has none, no heroic copies).
-- 5. Quests:
--    - O'mrogg's Warcloth (A Very Special Cloth 29655, O'mrogg's Warcloth 29656) only dropped from an unused
--      heroic loot table: now 100% from O'mrogg while on the quest. Same for the heroic quest items Bladefist's
--      Seal (WANTED: Bladefist's Seal 11363, Kargath) and Tome of Dusk (Kalynna's Request 9637, Nethekurse).
--    - Turning the Tide 29654 and O'mrogg's Warcloth 29656 (Alliance) could only be turned in to an Advance Scout
--      Chadwick by Kargath's portal that was never spawned. He is added on the Horde scout's spot (the core patch
--      keeps one of the two), and both scouts and the entrance quest givers take every quest back, as TDB.
--    - Quest givers as TDB: the portal scouts and Stok'ton only take quests back; Caza'rez gives Honor the Dying.
--    - The portal scouts are immune to players and NPCs, so Kargath's adds don't pull them.
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_sh_creatures`;
--       DELETE FROM `creature` WHERE `guid` = 375517;
--       UPDATE `creature` SET `spawnDifficulties` = '1,2' WHERE `guid` = 122620;
--       DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (16507,16523,16593,16594,16699,16704,17356,17420,17427,17462,17464,17465,17621,17622,17623,17669,17670,17671,17694,17695,20923);
--       INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_sh_smart_scripts`;
--       REPLACE INTO `creature_template` SELECT * FROM `zr_backup_sh_creature_template`;

-- 1 + 2. Static Executioner, static Reaver Guard
CREATE TABLE IF NOT EXISTS `zr_parked_sh_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_sh_creatures` SELECT * FROM `creature` WHERE `map` = 540 AND `guid` IN (372362, 352242);
DELETE FROM `creature` WHERE `map` = 540 AND `guid` IN (372362, 352242);
DELETE FROM `creature_addon` WHERE `guid` IN (372362, 352242);

-- 3. Porung heroic only
UPDATE `creature` SET `spawnDifficulties` = '2' WHERE `map` = 540 AND `guid` = 122620 AND `id` = 20923;

-- 4. Trash scripts
CREATE TABLE IF NOT EXISTS `zr_backup_sh_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_sh_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (16507,16523,16593,16594,16699,16704,17356,17420,17427,17462,17464,17465,17621,17622,17623,17669,17670,17671,17694,17695,20923)
    AND (SELECT COUNT(*) FROM `zr_backup_sh_smart_scripts`) = 0;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (16507,16523,16593,16594,16699,16704,17356,17420,17427,17462,17464,17465,17621,17622,17623,17669,17670,17671,17694,17695,20923);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(16507,0,0,0,0,0,100,7,0,0,1000,1000,0,'',11,22911,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Sentry - In Combat - Cast \'Charge\''),
(16507,0,1,0,0,0,50,6,2000,2000,4000,4000,0,'',11,31553,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Sentry - In Combat - Cast \'Hamstring\''),
(16523,0,0,0,0,0,100,2,1500,1500,12000,14500,0,'',11,36023,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Savage - In Combat - Cast \'Deathblow\' (Phase 2) (No Repeat)'),
(16523,0,1,0,0,0,100,4,1500,1500,12000,14500,0,'',11,36054,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Savage - In Combat - Cast \'Deathblow\' (Phase 2) (No Repeat)'),
(16523,0,2,0,0,0,100,6,4000,4000,8000,14000,0,'',11,30470,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Savage - In Combat - Cast \'Slice and Dice\' (Phase 2) (No Repeat)'),
(16523,0,3,4,2,0,100,6,0,30,60,60,0,'',11,30485,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Savage - Between 0-30% Health - Cast \'Enrage\' (Dungeon)'),
(16523,0,4,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Savage - Between 0-30% Health - Say Line 0 (Dungeon)'),
(16593,0,0,1,0,0,100,0,1500,1500,7000,10000,0,'',11,36020,0,0,0,0,0,5,0,0,0,0,0,0,0,'Shattered Hand Brawler - In Combat - Cast \'Curse of the Shattered Hand\''),
(16593,0,1,0,61,0,100,512,0,0,0,0,0,'',13,100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Brawler - In Combat - Set Single Threat 100-0'),
(16593,0,2,0,0,0,100,6,500,500,9500,9500,0,'',11,36033,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Brawler - In Combat - Cast \'Kick\''),
(16593,0,3,0,0,0,100,6,4000,4000,5500,12500,0,'',11,12787,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Brawler - In Combat - Cast \'Thrash\''),
(16594,0,0,0,11,0,100,519,0,0,0,0,0,'',79,15,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Acolyte - On Respawn - Set Ranged Movement'),
(16594,0,1,0,9,0,100,518,0,5,1,1,0,'',79,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Acolyte - Within 0-5 Range - Set Ranged Movement'),
(16594,0,2,0,9,0,20,6,0,5,2500,2500,0,'',11,15587,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shadowmoon Acolyte - Within 0-5 Range - Cast \'Mind Blast\''),
(16594,0,3,0,9,0,100,518,5,30,1,1,0,'',79,15,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Acolyte - Within 5-30 Range - Set Ranged Movement'),
(16594,0,4,0,9,0,100,6,5,30,2500,2500,0,'',11,15587,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shadowmoon Acolyte - Within 5-30 Range - Cast \'Mind Blast\''),
(16594,0,5,0,0,0,100,2,5000,5000,25000,25000,0,'',11,35944,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Acolyte - In Combat - Cast \'Power Word: Shield\''),
(16594,0,6,0,0,0,100,4,5000,5000,25000,25000,0,'',11,36052,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Acolyte - In Combat - Cast \'Power Word: Shield\''),
(16594,0,7,0,0,0,100,7,0,0,0,0,0,'',11,30479,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Acolyte - In Combat - Cast \'Resist Shadow\''),
(16594,0,8,0,2,0,100,2,0,60,7000,7000,0,'',11,15585,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Acolyte - Between 0-60% Health - Cast \'Prayer of Healing\''),
(16594,0,9,0,2,0,100,4,0,60,7000,7000,0,'',11,35943,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Acolyte - Between 0-60% Health - Cast \'Prayer of Healing\''),
(16699,0,0,0,0,0,100,6,1500,1500,5500,11500,0,'',11,15496,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Reaver - In Combat - Cast \'Cleave\''),
(16699,0,1,0,0,0,100,518,1500,1500,5500,11500,0,'',13,100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Reaver - In Combat - Set Single Threat 100-0'),
(16699,0,2,0,0,0,100,6,500,500,6500,6500,0,'',11,30471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Reaver - In Combat - Cast \'Uppercut\''),
(16699,0,3,4,2,0,100,7,0,25,0,0,0,'',11,30485,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Reaver - Between 0-25% Health - Cast \'Enrage\' (No Repeat) (Dungeon)'),
(16699,0,4,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Reaver - Between 0-25% Health - Say Line 0 (No Repeat) (Dungeon)'),
(16704,0,0,1,1,0,100,512,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Out of Combat - Disable Combat Movement'),
(16704,0,1,0,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Out of Combat - Stop Attacking'),
(16704,0,2,3,4,0,100,0,0,0,0,0,0,'',11,15620,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - On Aggro - Cast \'Shoot\''),
(16704,0,3,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - On Aggro - Increment Phase By 1'),
(16704,0,4,5,9,0,100,0,5,30,2300,5000,0,'',11,15620,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-30 Range - Cast \'Shoot\''),
(16704,0,5,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-30 Range - Set Sheath Ranged'),
(16704,0,6,7,4,0,100,0,0,0,0,0,0,'',11,22907,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - On Aggro - Cast \'Shoot\''),
(16704,0,7,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - On Aggro - Increment Phase By 1'),
(16704,0,8,9,9,0,100,0,5,30,2300,5000,0,'',11,22907,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-30 Range - Cast \'Shoot\''),
(16704,0,9,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-30 Range - Set Sheath Ranged'),
(16704,0,10,11,9,0,100,0,25,80,2000,2000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 25-80 Range - Enable Combat Movement'),
(16704,0,11,0,61,0,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 25-80 Range - Start Attacking'),
(16704,0,12,13,9,0,100,0,0,5,2000,2000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 0-5 Range - Enable Combat Movement'),
(16704,0,13,14,61,0,100,512,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 0-5 Range - Set Sheath Melee'),
(16704,0,14,0,61,0,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 0-5 Range - Start Attacking'),
(16704,0,15,16,9,0,100,0,5,15,2000,2000,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-15 Range - Disable Combat Movement'),
(16704,0,16,0,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-15 Range - Stop Attacking'),
(16704,0,17,18,9,0,100,0,5,90,6000,9000,0,'',11,30481,1,0,0,0,0,5,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-90 Range - Cast \'Incendiary Shot\''),
(16704,0,18,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-90 Range - Set Sheath Ranged'),
(16704,0,19,20,9,0,100,0,5,100,6000,9000,0,'',11,35945,1,0,0,0,0,5,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-100 Range - Cast \'Incendiary Shot\''),
(16704,0,20,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-100 Range - Set Sheath Ranged'),
(16704,0,21,22,9,0,100,0,5,30,10000,14000,0,'',11,37551,1,0,0,0,0,5,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-30 Range - Cast \'Viper Sting\''),
(16704,0,22,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - Within 5-30 Range - Set Sheath Ranged'),
(16704,0,23,0,7,0,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Sharpshooter - On Evade - Set Sheath Melee'),
(17356,0,0,0,0,0,100,6,500,900,3800,6500,0,'',11,30494,0,0,0,0,0,2,0,0,0,0,0,0,0,'Creeping Ooze - In Combat - Cast \'Sticky Ooze\''),
(17420,0,0,0,0,0,100,2,3500,3500,7000,14000,0,'',11,30474,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Heathen - In Combat - Cast \'Bloodthirst\' (Heroic Dungeon)'),
(17420,0,1,0,0,0,100,4,3500,3500,7000,14000,0,'',11,35949,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Heathen - In Combat - Cast \'Bloodthirst\' (Heroic Dungeon)'),
(17420,0,2,3,2,0,100,7,0,30,0,0,0,'',11,30485,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Heathen - Between 0-30% Health - Cast \'Enrage\' (No Repeat) (Dungeon)'),
(17420,0,3,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Heathen - Between 0-30% Health - Say Line 0 (No Repeat) (Dungeon)'),
(17427,0,0,1,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(17427,0,1,0,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Out of Combat - Stop Attacking (No Repeat) (Dungeon)'),
(17427,0,2,3,4,0,100,3,0,0,0,0,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Archer - On Aggro - Cast \'Shoot\' (No Repeat) (Normal Dungeon)'),
(17427,0,3,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(17427,0,4,5,9,0,100,2,5,30,2300,5000,0,'',11,16100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 5-30 Range - Cast \'Shoot\' (Normal Dungeon)'),
(17427,0,5,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 5-30 Range - Set Sheath Ranged (Normal Dungeon)'),
(17427,0,6,7,4,0,100,5,0,0,0,0,0,'',11,22907,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Archer - On Aggro - Cast \'Shoot\' (No Repeat) (Heroic Dungeon)'),
(17427,0,7,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(17427,0,8,9,9,0,100,4,5,30,2300,5000,0,'',11,22907,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 5-30 Range - Cast \'Shoot\' (Heroic Dungeon)'),
(17427,0,9,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 5-30 Range - Set Sheath Ranged (Heroic Dungeon)'),
(17427,0,10,11,9,0,100,519,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 25-80 Range - Enable Combat Movement (No Repeat) (Dungeon)'),
(17427,0,11,0,61,0,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 25-80 Range - Start Attacking (No Repeat) (Dungeon)'),
(17427,0,12,13,9,0,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 0-5 Range - Enable Combat Movement (No Repeat) (Dungeon)'),
(17427,0,13,14,61,0,100,512,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 0-5 Range - Set Sheath Melee (No Repeat) (Dungeon)'),
(17427,0,14,0,61,0,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 0-5 Range - Start Attacking (No Repeat) (Dungeon)'),
(17427,0,15,16,9,0,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 5-15 Range - Disable Combat Movement (No Repeat) (Dungeon)'),
(17427,0,16,0,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 5-15 Range - Stop Attacking (No Repeat) (Dungeon)'),
(17427,0,17,18,9,0,100,6,5,30,6000,9000,0,'',11,30990,1,0,0,0,0,5,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 5-30 Range - Cast \'Multi-Shot\' (Dungeon)'),
(17427,0,18,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - Within 5-30 Range - Set Sheath Ranged (Dungeon)'),
(17427,0,21,0,7,0,100,7,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Archer - On Evade - Set Sheath Melee (Dungeon)'),
(17462,0,0,0,0,0,66,6,3500,3500,4000,5000,0,'',11,30989,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Zealot - In Combat - Cast \'Hamstring\' (No Repeat) (Dungeon)'),
(17464,0,0,0,0,0,100,6,500,500,6000,9000,0,'',11,16856,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Gladiator - In Combat - Cast \'Mortal Strike\' (No Repeat) (Dungeon)'),
(17465,0,0,0,0,0,100,6,500,500,4000,4000,0,'',11,15572,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Centurion - In Combat - Cast \'Sunder Armor\' (No Repeat) (Dungeon)'),
(17465,0,1,0,0,0,100,6,2000,2000,8000,14500,0,'',11,42246,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Centurion - In Combat - Cast \'Propagandized!\' (No Repeat) (Dungeon)'),
(17621,0,0,0,0,0,100,6,500,500,5000,10000,0,'',11,30474,0,0,0,0,0,2,0,0,0,0,0,0,0,'Heathen Guard - In Combat - Cast \'Bloodthirst\' (No Repeat)'),
(17621,0,1,2,2,0,100,7,0,20,0,0,0,'',11,30485,0,0,0,0,0,1,0,0,0,0,0,0,0,'Heathen Guard - Between 0-20% Health - Cast \'Enrage\' (No Repeat) (Dungeon)'),
(17621,0,2,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Heathen Guard - Between 0-20% Health - Say Line 0 (No Repeat) (Dungeon)'),
(17622,0,0,1,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(17622,0,1,0,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Out of Combat - Stop Attacking (No Repeat) (Dungeon)'),
(17622,0,2,3,4,0,100,3,0,0,0,0,0,'',11,15620,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sharpshooter Guard - On Aggro - Cast \'Shoot\' (No Repeat) (Normal Dungeon)'),
(17622,0,3,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(17622,0,4,5,9,0,100,2,5,30,2300,5000,0,'',11,15620,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-30 Range - Cast \'Shoot\' (Normal Dungeon)'),
(17622,0,5,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-30 Range - Set Sheath Ranged (Normal Dungeon)'),
(17622,0,6,7,4,0,100,5,0,0,0,0,0,'',11,22907,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sharpshooter Guard - On Aggro - Cast \'Shoot\' (No Repeat) (Heroic Dungeon)'),
(17622,0,7,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(17622,0,8,9,9,0,100,4,5,30,2300,5000,0,'',11,22907,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-30 Range - Cast \'Shoot\' (Heroic Dungeon)'),
(17622,0,9,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-30 Range - Set Sheath Ranged (Heroic Dungeon)'),
(17622,0,10,11,9,0,100,519,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 25-80 Range - Enable Combat Movement (No Repeat) (Dungeon)'),
(17622,0,11,0,61,0,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 25-80 Range - Start Attacking (No Repeat) (Dungeon)'),
(17622,0,12,13,9,0,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 0-5 Range - Enable Combat Movement (No Repeat) (Dungeon)'),
(17622,0,13,14,61,0,100,512,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 0-5 Range - Set Sheath Melee (No Repeat) (Dungeon)'),
(17622,0,14,0,61,0,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 0-5 Range - Start Attacking (No Repeat) (Dungeon)'),
(17622,0,15,16,9,0,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-15 Range - Disable Combat Movement (No Repeat) (Dungeon)'),
(17622,0,16,0,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-15 Range - Stop Attacking (No Repeat) (Dungeon)'),
(17622,0,17,18,9,0,100,2,5,90,6000,9000,0,'',11,30481,1,0,0,0,0,5,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-90 Range - Cast \'Incendiary Shot\' (Normal Dungeon)'),
(17622,0,18,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-90 Range - Set Sheath Ranged (Normal Dungeon)'),
(17622,0,19,20,9,0,100,4,5,100,6000,9000,0,'',11,35945,1,0,0,0,0,5,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-100 Range - Cast \'Incendiary Shot\' (Heroic Dungeon)'),
(17622,0,20,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-100 Range - Set Sheath Ranged (Heroic Dungeon)'),
(17622,0,21,22,9,0,100,6,5,30,10000,14000,0,'',11,37551,1,0,0,0,0,5,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-30 Range - Cast \'Viper Sting\' (Dungeon)'),
(17622,0,22,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - Within 5-30 Range - Set Sheath Ranged (Dungeon)'),
(17622,0,23,0,7,0,100,7,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sharpshooter Guard - On Evade - Set Sheath Melee (Dungeon)'),
(17623,0,0,0,0,0,100,6,1500,1500,5500,11500,0,'',11,15496,0,0,0,0,0,2,0,0,0,0,0,0,0,'Reaver Guard - In Combat - Cast \'Cleave\' (Dungeon)'),
(17623,0,1,0,0,0,100,518,1500,1500,5500,11500,0,'',13,100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Reaver Guard - In Combat - Set Single Threat 100-0 (Dungeon)'),
(17623,0,2,0,0,0,100,6,500,500,6500,6500,0,'',11,30471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Reaver Guard - In Combat - Cast \'Uppercut\' (Dungeon)'),
(17623,0,3,4,2,0,100,7,0,25,0,0,0,'',11,30485,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reaver Guard - Between 0-25% Health - Cast \'Enrage\' (No Repeat) (Dungeon)'),
(17623,0,4,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reaver Guard - Between 0-25% Health - Say Line 0 (No Repeat) (Dungeon)'),
(17669,0,0,0,0,0,100,6,500,500,7000,10000,0,'',11,30639,0,0,0,0,0,2,0,0,0,0,0,0,0,'Rabid Warhound - In Combat - Cast \'Carnivorous Bite\''),
(17669,0,1,0,0,0,40,2,2000,2000,8000,14000,0,'',11,30636,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rabid Warhound - In Combat - Cast \'Furious Howl\''),
(17669,0,2,0,0,0,40,4,2000,2000,8000,14000,0,'',11,35942,0,0,0,0,0,1,0,0,0,0,0,0,0,'Rabid Warhound - In Combat - Cast \'Furious Howl\''),
(17670,0,0,1,1,0,100,512,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Out of Combat - Disable Combat Movement'),
(17670,0,1,0,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Out of Combat - Stop Attacking'),
(17670,0,2,3,4,0,100,0,0,0,0,0,0,'',11,15620,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - On Aggro - Cast \'Shoot\''),
(17670,0,3,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - On Aggro - Increment Phase By 1'),
(17670,0,4,5,9,0,100,0,5,30,2300,5000,0,'',11,15620,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 5-30 Range - Cast \'Shoot\''),
(17670,0,5,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 5-30 Range - Set Sheath Ranged'),
(17670,0,6,7,4,0,100,0,0,0,0,0,0,'',11,22907,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - On Aggro - Cast \'Shoot\''),
(17670,0,7,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - On Aggro - Increment Phase By 1'),
(17670,0,8,9,9,0,100,0,5,30,2300,5000,0,'',11,22907,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 5-30 Range - Cast \'Shoot\''),
(17670,0,9,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 5-30 Range - Set Sheath Ranged'),
(17670,0,10,11,9,0,100,0,25,80,2000,2000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 25-80 Range - Enable Combat Movement'),
(17670,0,11,0,61,0,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 25-80 Range - Start Attacking'),
(17670,0,12,13,9,0,100,0,0,5,2000,2000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 0-5 Range - Enable Combat Movement'),
(17670,0,13,14,61,0,100,512,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 0-5 Range - Set Sheath Melee'),
(17670,0,14,0,61,0,100,512,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 0-5 Range - Start Attacking'),
(17670,0,15,16,9,0,100,0,5,15,2000,2000,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 5-15 Range - Disable Combat Movement'),
(17670,0,16,0,61,0,100,512,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 5-15 Range - Stop Attacking'),
(17670,0,17,18,0,0,100,0,7000,12000,60000,70000,0,'',11,34100,1,0,0,0,0,5,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - In Combat - Cast \'Volley\''),
(17670,0,18,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - In Combat - Set Sheath Ranged'),
(17670,0,19,20,0,0,100,0,7000,9000,60000,65000,0,'',11,35950,1,0,0,0,0,5,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - In Combat - Cast \'Volley\''),
(17670,0,20,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - In Combat - Set Sheath Ranged'),
(17670,0,21,22,9,0,100,0,5,30,12000,16000,0,'',11,30932,1,0,0,0,0,5,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 5-30 Range - Cast \'Impaling Bolt\''),
(17670,0,22,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 5-30 Range - Set Sheath Ranged'),
(17670,0,23,24,9,0,100,0,5,30,12000,16000,0,'',11,40248,1,0,0,0,0,5,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 5-30 Range - Cast \'Impaling Bolt\''),
(17670,0,24,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - Within 5-30 Range - Set Sheath Ranged'),
(17670,0,25,0,7,0,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shattered Hand Houndmaster - On Evade - Set Sheath Melee'),
(17671,0,0,1,0,0,100,0,1500,1500,5500,8500,0,'',11,32588,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Champion - In Combat - Cast \'Concussion Blow\''),
(17671,0,1,0,61,0,100,512,0,0,0,0,0,'',13,100,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Champion - In Combat - Set Single Threat 100-0'),
(17671,0,2,0,0,0,100,6,500,500,10000,10000,0,'',11,32587,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Champion - In Combat - Cast \'Shield Block\''),
(17671,0,3,0,0,0,100,6,4000,4000,7000,11000,0,'',11,11972,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shattered Hand Champion - In Combat - Cast \'Shield Bash\''),
(17694,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Out of Combat - Disable Combat Movement'),
(17694,0,1,2,4,0,100,0,0,0,0,0,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - On Aggro - Cast \'Shadow Bolt\''),
(17694,0,2,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - On Aggro - Increment Phase By 1'),
(17694,0,3,0,9,0,100,2,0,40,2400,3800,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Within 0-40 Range - Cast \'Shadow Bolt\''),
(17694,0,4,5,4,0,100,0,0,0,0,0,0,'',11,15232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - On Aggro - Cast \'Shadow Bolt\''),
(17694,0,5,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - On Aggro - Increment Phase By 1'),
(17694,0,6,0,9,0,100,4,0,40,2400,3800,0,'',11,15232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Within 0-40 Range - Cast \'Shadow Bolt\''),
(17694,0,7,8,3,0,100,512,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Between 0-15% Mana - Enable Combat Movement'),
(17694,0,8,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Between 0-15% Mana - Increment Phase By 1'),
(17694,0,9,0,9,0,100,519,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Within 35-80 Range - Enable Combat Movement'),
(17694,0,10,0,9,0,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Within 5-15 Range - Disable Combat Movement'),
(17694,0,11,0,9,0,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Within 0-5 Range - Enable Combat Movement'),
(17694,0,12,0,3,0,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Between 30-100% Mana - Decrement Phase By 1'),
(17694,0,13,0,0,0,100,2,2000,6000,15000,18000,0,'',11,11990,1,0,0,0,0,5,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - In Combat - Cast \'Rain of Fire\''),
(17694,0,14,0,0,0,100,4,2000,6000,14000,16000,0,'',11,33508,1,0,0,0,0,5,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - In Combat - Cast \'Rain of Fire\''),
(17694,0,15,0,0,0,100,6,4000,8000,7000,11000,0,'',11,12542,1,0,0,0,0,6,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - In Combat - Cast \'Fear\''),
(17694,0,16,0,2,0,100,519,0,15,0,0,0,'',22,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Between 0-15% Health - Set Event Phase 3'),
(17694,0,17,18,2,0,100,513,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Between 0-15% Health - Enable Combat Movement (No Repeat)'),
(17694,0,18,0,61,0,100,513,0,0,0,0,0,'',25,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Shadowmoon Darkcaster - Between 0-15% Health - Flee For Assist (No Repeat)'),
(17695,0,0,0,25,0,100,6,0,0,0,0,0,'',11,30991,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Stealth on Reset'),
(17695,0,1,0,9,0,100,6,0,8,2000,2000,0,'',11,30986,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Cheap Shot on Close'),
(17695,0,2,0,67,0,100,6,9000,12000,0,0,0,'',11,30992,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Backstab'),
(17695,0,3,0,0,0,100,6,2000,4500,12000,20000,0,'',11,30981,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Crippling Poison'),
(17695,0,4,0,0,0,100,6,8000,11000,22000,25000,0,'',11,36974,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Wound Poison'),
(20923,0,0,0,0,0,100,4,1900,8000,9000,22000,0,'',11,15496,0,0,0,0,0,2,0,0,0,0,0,0,0,'Blood Guard Porung - In Combat - Cast \'Cleave\' (No Repeat) (Dungeon)');

-- 5a. Quest drops (QuestRequired: only while on the quest)
DELETE FROM `creature_loot_template` WHERE (`Entry` = 16809 AND `Item` = 72597) OR (`Entry` = 16808 AND `Item` = 33815) OR (`Entry` = 16807 AND `Item` = 25462);
INSERT INTO `creature_loot_template` (`Entry`, `Item`, `Reference`, `Chance`, `QuestRequired`, `LootMode`, `GroupId`, `MinCount`, `MaxCount`, `Comment`) VALUES
(16809, 72597, 0, 100, 1, 1, 0, 1, 1, 'Warbringer O''mrogg - O''mrogg''s Warcloth'),
(16808, 33815, 0, 100, 1, 1, 0, 1, 1, 'Warchief Kargath Bladefist - Bladefist''s Seal'),
(16807, 25462, 0, 100, 1, 1, 0, 1, 1, 'Grand Warlock Nethekurse - Tome of Dusk');

-- 5b. Advance Scout Chadwick by Kargath's portal (Alliance quest ender), on Stone Guard Stok'ton's spot
DELETE FROM `creature` WHERE `guid` = 375517;
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(375517, 55138, 540, 3714, 3714, '1,2', 0, 0, 0, -1, 0, 0, 322.291, -83.8431, 2.0134, 3.13676, 3600, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, '', 0);

-- 5c. Quest givers and enders as TDB
DELETE FROM `creature_queststarter` WHERE (`id` = 55136 AND `quest` IN (29650, 29651, 29653, 29655))
    OR (`id` = 55138 AND `quest` IN (29649, 29652, 29654, 29656))
    OR (`id` = 54931 AND `quest` = 29651) OR (`id` = 54933 AND `quest` = 29689);
INSERT IGNORE INTO `creature_queststarter` (`id`, `quest`) VALUES (54932, 29651);
INSERT IGNORE INTO `creature_questender` (`id`, `quest`) VALUES
(54931, 29653), (54931, 29655), (54933, 29654), (54933, 29656),
(55136, 29650), (55136, 29651), (55136, 29653), (55136, 29655),
(55138, 29649), (55138, 29652), (55138, 29654), (55138, 29656);

-- 5d. Portal scouts out of Kargath's adds' way (256 immune to players, 512 immune to NPCs)
CREATE TABLE IF NOT EXISTS `zr_backup_sh_creature_template` LIKE `creature_template`;
INSERT IGNORE INTO `zr_backup_sh_creature_template` SELECT * FROM `creature_template` WHERE `entry` IN (55136, 55138);
UPDATE `creature_template` SET `unit_flags` = `unit_flags` | 768 WHERE `entry` IN (55136, 55138);

-- Check: expect parked 2, executioners 0, Porung normal 0, script rows 169, quest drops 3, portal scouts 2, extra givers 0, enders 16
SELECT CONCAT('parked ', (SELECT COUNT(*) FROM `zr_parked_sh_creatures`),
    ', executioners ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 540 AND `id` = 17301),
    ', Porung normal ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 540 AND `id` = 20923 AND FIND_IN_SET('1', `spawnDifficulties`)),
    ', script rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (16507,16523,16593,16594,16699,16704,17356,17420,17427,17462,17464,17465,17621,17622,17623,17669,17670,17671,17694,17695,20923)),
    ', quest drops ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE (`Entry` = 16809 AND `Item` = 72597) OR (`Entry` = 16808 AND `Item` = 33815) OR (`Entry` = 16807 AND `Item` = 25462)),
    ', portal scouts ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 540 AND `id` IN (55136, 55138)),
    ', extra givers ', (SELECT COUNT(*) FROM `creature_queststarter` WHERE `id` IN (55136, 55138) OR (`id` = 54931 AND `quest` = 29651) OR (`id` = 54933 AND `quest` = 29689)),
    ', enders ', (SELECT COUNT(*) FROM `creature_questender` WHERE `quest` BETWEEN 29649 AND 29656)) AS `check`;
