-- Sethekk Halls (map 556): first pass, 2026-12-10.
--
-- Found (survey against Pandaria 5.4.8, AzerothCore and TDB 8.3.7): the creature spawns are Pandaria's plus critters;
-- the scenario (Darkweaver Syth, Talon King Ikiss, heroic Anzu) and the boss scripts are fine. Changed here:
--
-- 1. Avian Ripper flocks: 42 rippers in five flocks of 8-10 (Pandaria too); AzerothCore and TDB have 25, five per flock.
--    The 17 rippers furthest from a TDB spot are parked.
-- 2. Brood of Anzu (23132): Anzu calls his brood during the heroic fight; four static copies hung in the air above
--    his room (none in Pandaria, AzerothCore or TDB). Parked.
-- 3. Talon King Ikiss's door: the instance script opens Gate 177203 when Ikiss dies (the shortcut back from his
--    room), but no such gate was spawned, so the shortcut was open from the start. Added at the TDB 8.3.7 spot
--    (735560001); the uncontrolled swinging door 183398 a few yards further in is parked (TDB has only the gate).
-- 4. Trash scripts: the dump runs an older script set where most spells have no difficulty flag, so heroic cast
--    both the normal and the heroic spell, and the Time-Lost Scryer cast the heroic Arcane Missiles in normal.
--    Pandaria's scripts (same as TDB's) replace them for 13 entries.
-- 5. Mining: each of the three node spots held Adamantite, Khorium and Rich Adamantite stacked, with no pools.
--    Pandaria's pools 2316-2318 restored (one node per spot: 80% Adamantite, 10% each of the others).
-- 6. Eyes of Desire (29607): Cobalt Serpents dropped its quest item (72480) to everyone, quest or not; now quest-only
--    (the heroic copy already was).
-- 7. Lakka offered "I'll have you out of there" to anyone; now only with Brother Against Brother (29605).
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_seh_creatures`;
--       REPLACE INTO `gameobject` SELECT * FROM `zr_parked_seh_gameobjects`; DELETE FROM `gameobject` WHERE `guid` = 735560001;
--       DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (18318,18319,18320,18321,18322,18323,18325,18326,18328,19428,19429,21891,21904);
--       INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_seh_smart_scripts`;
--       DELETE FROM `pool_gameobject` WHERE `pool_entry` IN (2316, 2317, 2318); DELETE FROM `pool_template` WHERE `entry` IN (2316, 2317, 2318);
--       UPDATE `creature_loot_template` SET `QuestRequired` = 0 WHERE `Entry` = 19428 AND `Item` = 72480;
--       DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 18956;

-- 1 + 2. Extra rippers, static brood
CREATE TABLE IF NOT EXISTS `zr_parked_seh_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_seh_creatures` SELECT * FROM `creature` WHERE `map` = 556
    AND ((`id` = 21891 AND `guid` IN (80495,80494,80501,80493,80488,80487,80486,80482,80521,80519,80518,80513,80510,80509,80507,80506,80502)) OR (`id` = 23132 AND `guid` IN (355614,355615,355616,355617)));
DELETE FROM `creature` WHERE `map` = 556 AND ((`id` = 21891 AND `guid` IN (80495,80494,80501,80493,80488,80487,80486,80482,80521,80519,80518,80513,80510,80509,80507,80506,80502)) OR (`id` = 23132 AND `guid` IN (355614,355615,355616,355617)));
DELETE FROM `creature_addon` WHERE `guid` IN (80495,80494,80501,80493,80488,80487,80486,80482,80521,80519,80518,80513,80510,80509,80507,80506,80502,355614,355615,355616,355617);

-- 3. Ikiss's gate
CREATE TABLE IF NOT EXISTS `zr_parked_seh_gameobjects` LIKE `gameobject`;
INSERT IGNORE INTO `zr_parked_seh_gameobjects` SELECT * FROM `gameobject` WHERE `map` = 556 AND `id` = 183398;
DELETE FROM `gameobject` WHERE `map` = 556 AND `id` = 183398;
DELETE FROM `gameobject` WHERE `guid` = 735560001;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`isActive`,`ScriptName`,`VerifiedBuild`) VALUES
(735560001,177203,556,3791,3791,'1,2',0,0,0,-1,44.7867,134.307,0.00827081,4.72703,0,0,0.701912,-0.712264,25,0,1,0,'',0);

-- 4. Trash scripts
CREATE TABLE IF NOT EXISTS `zr_backup_seh_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_seh_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (18318,18319,18320,18321,18322,18323,18325,18326,18328,19428,19429,21891,21904)
    AND (SELECT COUNT(*) FROM `zr_backup_seh_smart_scripts`) = 0;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (18318,18319,18320,18321,18322,18323,18325,18326,18328,19428,19429,21891,21904);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18318,0,0,0,0,0,100,6,1000,3000,5000,7000,0,'',11,16145,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sethekk Initiate - In Combat - Cast \'Sunder Armor\' (Phase 1) (No Repeat) (Dungeon)'),
(18318,0,1,0,0,0,100,6,5000,7000,12000,18000,0,'',11,33961,1,0,0,0,0,1,0,0,0,0,0,0,0,'Sethekk Initiate - In Combat - Cast \'Spell Reflection\' (Phase 1) (No Repeat) (Dungeon)'),
(18318,0,2,0,14,0,5,7,10000,20,0,0,0,'',11,20223,0,0,0,0,0,7,0,0,0,0,0,0,0,'Sethekk Initiate - Friendly At 10000 Health - Cast \'Magic Reflection\' (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,0,0,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Time-Lost Scryer - Out of Combat - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,1,0,1,0,100,6,1000,1000,1800000,1800000,0,'',11,32689,1,0,0,0,0,1,0,0,0,0,0,0,0,'Time-Lost Scryer - Out of Combat - Cast \'Arcane Destruction\' (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,2,3,4,0,100,3,0,0,0,0,0,'',11,22273,0,0,0,0,0,2,0,0,0,0,0,0,0,'Time-Lost Scryer - On Aggro - Cast \'Arcane Missiles\' (No Repeat) (Normal Dungeon)'),
(18319,0,3,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Time-Lost Scryer - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18319,0,4,0,9,1,100,2,0,30,2400,3800,0,'',11,22273,0,0,0,0,0,2,0,0,0,0,0,0,0,'Time-Lost Scryer - Within 0-30 Range - Cast \'Arcane Missiles\' (No Repeat) (Normal Dungeon)'),
(18319,0,5,6,4,0,100,5,0,0,0,0,0,'',11,33989,0,0,0,0,0,2,0,0,0,0,0,0,0,'Time-Lost Scryer - On Aggro - Cast \'Arcane Missiles\' (No Repeat) (Heroic Dungeon)'),
(18319,0,6,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Time-Lost Scryer - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18319,0,7,0,9,1,100,4,0,30,2400,3800,0,'',11,33989,0,0,0,0,0,2,0,0,0,0,0,0,0,'Time-Lost Scryer - Within 0-30 Range - Cast \'Arcane Missiles\' (No Repeat) (Heroic Dungeon)'),
(18319,0,8,9,3,1,100,7,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Time-Lost Scryer - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,9,0,61,1,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Time-Lost Scryer - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,10,0,9,1,100,7,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Time-Lost Scryer - Within 25-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,11,0,9,1,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Time-Lost Scryer - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,12,0,9,1,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Time-Lost Scryer - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,13,0,3,0,100,6,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Time-Lost Scryer - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,14,0,14,0,100,2,5000,20,7000,10000,0,'',11,17843,0,0,0,0,0,7,0,0,0,0,0,0,0,'Time-Lost Scryer - Friendly At 5000 Health - Cast \'Flash Heal\' (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,15,0,14,0,100,4,8000,20,7000,10000,0,'',11,17138,0,0,0,0,0,7,0,0,0,0,0,0,0,'Time-Lost Scryer - Friendly At 8000 Health - Cast \'Flash Heal\' (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,16,0,14,0,100,2,2000,20,8000,10000,0,'',11,12160,0,0,0,0,0,7,0,0,0,0,0,0,0,'Time-Lost Scryer - Friendly At 2000 Health - Cast \'Rejuvenation\' (Phase 1) (No Repeat) (Dungeon)'),
(18319,0,17,0,14,0,100,4,3500,20,8000,10000,0,'',11,15981,0,0,0,0,0,7,0,0,0,0,0,0,0,'Time-Lost Scryer - Friendly At 3500 Health - Cast \'Rejuvenation\' (Phase 1) (No Repeat) (Dungeon)'),
(18320,0,0,0,0,0,100,3,4000,7000,0,0,0,'',11,32682,0,0,0,0,0,2,0,0,0,0,0,0,0,'Time-Lost Shadowmage - In Combat - Cast \'Curse of the Dark Talon\' (Phase 1) (No Repeat) (Dungeon)'),
(18320,0,1,0,0,0,100,5,4000,7000,0,0,0,'',11,38149,0,0,0,0,0,2,0,0,0,0,0,0,0,'Time-Lost Shadowmage - In Combat - Cast \'Curse of the Dark Talon\' (Phase 1) (No Repeat) (Dungeon)'),
(18321,0,0,0,4,0,100,7,0,0,0,0,0,'',11,32674,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sethekk Talon Lord - On Aggro - Cast \'Avenger\'s Shield\' (Phase 1) (No Repeat) (Dungeon)'),
(18321,0,1,0,0,0,100,6,2000,6000,10000,15000,0,'',11,32654,0,0,0,0,0,5,0,0,0,0,0,0,0,'Sethekk Talon Lord - In Combat - Cast \'Talon of Justice\' (Phase 1) (No Repeat) (Dungeon)'),
(18322,0,0,0,0,0,100,2,2000,6000,10000,18000,0,'',11,33964,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sethekk Ravenguard - In Combat - Cast \'Bloodthirst\' (Phase 1) (No Repeat) (Dungeon)'),
(18322,0,1,0,0,0,100,4,2000,6000,10000,18000,0,'',11,40423,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sethekk Ravenguard - In Combat - Cast \'Bloodthirst\' (Phase 1) (No Repeat) (Dungeon)'),
(18322,0,2,0,0,0,100,6,5000,8000,10000,18000,0,'',11,32651,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sethekk Ravenguard - In Combat - Cast \'Howling Screech\' (Phase 1) (No Repeat) (Dungeon)'),
(18322,0,3,4,14,0,100,3,18000,20,0,0,0,'',11,34970,1,0,0,0,0,1,0,0,0,0,0,0,0,'Sethekk Ravenguard - Friendly At 18000 Health - Cast \'Frenzy\' (No Repeat) (Normal Dungeon)'),
(18322,0,4,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sethekk Ravenguard - Friendly At 18000 Health - Say Line 0 (No Repeat) (Normal Dungeon)'),
(18322,0,5,6,14,0,100,5,41000,20,0,0,0,'',11,34970,1,0,0,0,0,1,0,0,0,0,0,0,0,'Sethekk Ravenguard - Friendly At 41000 Health - Cast \'Frenzy\' (No Repeat) (Heroic Dungeon)'),
(18322,0,6,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sethekk Ravenguard - Friendly At 41000 Health - Say Line 0 (No Repeat) (Heroic Dungeon)'),
(18323,0,0,0,0,0,100,6,3000,5000,10000,13000,0,'',11,33967,0,0,0,0,0,1,0,0,0,0,0,0,0,'Sethekk Guard - In Combat - Cast \'Thunderclap\' (No Repeat) (Heroic Dungeon)'),
(18325,0,0,0,0,0,100,6,1000,3000,8000,12000,0,'',11,27641,0,0,0,0,0,5,0,0,0,0,0,0,0,'Sethekk Prophet - In Combat - Cast \'Fear\' (No Repeat) (Heroic Dungeon)'),
(18326,0,0,0,13,0,100,2,8000,8000,0,0,0,'',11,15501,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sethekk Shaman - Target Casting - Cast \'Earth Shock\' (No Repeat) (Heroic Dungeon)'),
(18326,0,1,0,13,0,100,4,8000,8000,0,0,0,'',11,22885,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sethekk Shaman - Target Casting - Cast \'Earth Shock\' (No Repeat) (Heroic Dungeon)'),
(18326,0,2,0,4,0,100,7,0,0,0,0,0,'',11,32663,1,0,0,0,0,2,0,0,0,0,0,0,0,'Sethekk Shaman - On Aggro - Cast \'Summon Dark Vortex\' (No Repeat) (Heroic Dungeon)'),
(18328,0,0,0,0,0,100,2,1000,2000,8000,14000,0,'',11,32690,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sethekk Oracle - In Combat - Cast \'Arcane Lightning\' (No Repeat) (Heroic Dungeon)'),
(18328,0,1,0,0,0,100,4,1000,2000,8000,14000,0,'',11,38146,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sethekk Oracle - In Combat - Cast \'Arcane Lightning\' (No Repeat) (Heroic Dungeon)'),
(18328,0,2,0,0,0,100,7,4000,7000,0,0,0,'',11,32129,0,0,0,0,0,2,0,0,0,0,0,0,0,'Sethekk Oracle - In Combat - Cast \'Faerie Fire\' (No Repeat) (Heroic Dungeon)'),
(19428,0,0,0,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Serpent - Out of Combat - Disable Combat Movement (No Repeat)'),
(19428,0,1,2,4,0,100,3,0,0,0,0,0,'',11,17503,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Serpent - On Aggro - Cast \'Frostbolt\' (No Repeat) (Normal Dungeon)'),
(19428,0,2,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Serpent - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(19428,0,3,0,9,1,100,2,0,40,3400,4800,0,'',11,17503,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Serpent - Within 0-40 Range - Cast \'Frostbolt\' (No Repeat) (Normal Dungeon)'),
(19428,0,4,5,4,0,100,5,0,0,0,0,0,'',11,38238,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Serpent - On Aggro - Cast \'Frostbolt\' (No Repeat) (Heroic Dungeon)'),
(19428,0,5,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Serpent - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(19428,0,6,0,9,1,100,4,0,40,3400,4800,0,'',11,38238,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Serpent - Within 0-40 Range - Cast \'Frostbolt\' (No Repeat) (Heroic Dungeon)'),
(19428,0,7,8,3,1,100,7,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Serpent - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(19428,0,8,0,61,1,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Serpent - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(19428,0,9,0,9,1,100,7,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Serpent - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(19428,0,10,0,9,1,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Serpent - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(19428,0,11,0,9,1,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Serpent - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(19428,0,12,0,3,0,100,6,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Serpent - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(19428,0,13,0,0,0,100,2,4000,5000,8000,11000,0,'',11,38193,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Serpent - In Combat - Cast \'Lightning Breath\' (Phase 1) (No Repeat) (Dungeon)'),
(19428,0,14,0,0,0,100,4,4000,5000,8000,11000,0,'',11,38133,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cobalt Serpent - In Combat - Cast \'Lightning Breath\' (Phase 1) (No Repeat) (Dungeon)'),
(19428,0,15,0,0,0,100,6,6000,7000,7000,13000,0,'',11,38110,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cobalt Serpent - In Combat - Cast \'Wing Buffet\' (Phase 1) (No Repeat) (Dungeon)'),
(19429,0,0,0,9,0,100,2,8,25,5000,8000,0,'',11,38059,1,0,0,0,0,2,0,0,0,0,0,0,0,'Avian Darkhawk - Within 8-25 Range - Cast \'Sonic Charge\' (Phase 1) (No Repeat) (Dungeon)'),
(19429,0,1,0,9,0,100,4,8,25,5000,8000,0,'',11,39197,1,0,0,0,0,6,0,0,0,0,0,0,0,'Avian Darkhawk - Within 8-25 Range - Cast \'Sonic Charge\' (Phase 1) (No Repeat) (Dungeon)'),
(19429,0,2,0,0,0,100,2,4000,5000,8000,10000,0,'',11,32901,0,0,0,0,0,2,0,0,0,0,0,0,0,'Avian Darkhawk - In Combat - Cast \'Carnivorous Bite\' (Phase 1) (No Repeat) (Dungeon)'),
(19429,0,3,0,0,0,100,4,4000,5000,8000,10000,0,'',11,39198,0,0,0,0,0,2,0,0,0,0,0,0,0,'Avian Darkhawk - In Combat - Cast \'Carnivorous Bite\' (Phase 1) (No Repeat) (Dungeon)'),
(21891,0,0,0,0,0,100,6,4300,12100,15600,19300,0,'',11,38056,32,0,0,0,0,2,0,0,0,0,0,0,0,'Avian Ripper - In Combat - Cast \'Flesh Rip\''),
(21904,0,0,0,0,0,90,2,3000,6000,5000,8000,0,'',11,38059,1,0,0,0,0,6,0,0,0,0,0,0,0,'Avian Warhawk - In Combat - Cast \'Sonic Charge\''),
(21904,0,1,0,0,0,90,4,3000,6000,5000,8000,0,'',11,39197,1,0,0,0,0,6,0,0,0,0,0,0,0,'Avian Warhawk - In Combat - Cast \'Sonic Charge\''),
(21904,0,2,0,0,0,100,2,4000,5000,8000,10000,0,'',11,32901,0,0,0,0,0,2,0,0,0,0,0,0,0,'Avian Warhawk - In Combat - Cast \'Carnivorous Bite\''),
(21904,0,3,0,0,0,100,4,4000,5000,8000,10000,0,'',11,39198,0,0,0,0,0,2,0,0,0,0,0,0,0,'Avian Warhawk - In Combat - Cast \'Carnivorous Bite\''),
(21904,0,4,0,0,0,100,6,7000,9000,10000,12000,0,'',11,18144,0,0,0,0,0,1,0,0,0,0,0,0,0,'Avian Warhawk - In Combat - Cast \'Swoop\'');

-- 5. Mining node pools (Pandaria)
DELETE FROM `pool_gameobject` WHERE `guid` IN (41932, 41935, 42518, 75146, 75151, 75152, 76223, 76228, 76229);
DELETE FROM `pool_template` WHERE `entry` IN (2316, 2317, 2318);
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(2316, 1, 'Sethekk Halls - mining node 1'),
(2317, 1, 'Sethekk Halls - mining node 2'),
(2318, 1, 'Sethekk Halls - mining node 3');
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(41932, 2316, 80, 'Sethekk Halls - Adamantite Deposit'),
(75146, 2316, 10, 'Sethekk Halls - Khorium Vein'),
(76223, 2316, 10, 'Sethekk Halls - Rich Adamantite Deposit'),
(41935, 2317, 80, 'Sethekk Halls - Adamantite Deposit'),
(75152, 2317, 10, 'Sethekk Halls - Khorium Vein'),
(76229, 2317, 10, 'Sethekk Halls - Rich Adamantite Deposit'),
(42518, 2318, 80, 'Sethekk Halls - Adamantite Deposit'),
(75151, 2318, 10, 'Sethekk Halls - Khorium Vein'),
(76228, 2318, 10, 'Sethekk Halls - Rich Adamantite Deposit');

-- 6. Eyes of Desire item quest-only
UPDATE `creature_loot_template` SET `QuestRequired` = 1 WHERE `Entry` = 19428 AND `Item` = 72480;

-- 7. Lakka's gossip needs Brother Against Brother
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 18956 AND `SourceEntry` = 0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15, 18956, 0, 0, 0, 9, 0, 29605, 0, 0, 0, 0, 0, '', 'Lakka - free her only with Brother Against Brother');

-- Check: expect rippers 25, brood 0, gate 1, swinging door 0, script rows 66, pooled nodes 9, eye quest-only 1, Lakka condition 1
SELECT CONCAT('rippers ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 556 AND `id` = 21891),
    ', brood ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 556 AND `id` = 23132),
    ', gate ', (SELECT COUNT(*) FROM `gameobject` WHERE `map` = 556 AND `id` = 177203),
    ', swinging door ', (SELECT COUNT(*) FROM `gameobject` WHERE `map` = 556 AND `id` = 183398),
    ', script rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (18318,18319,18320,18321,18322,18323,18325,18326,18328,19428,19429,21891,21904)),
    ', pooled nodes ', (SELECT COUNT(*) FROM `pool_gameobject` WHERE `pool_entry` IN (2316, 2317, 2318)),
    ', eye quest-only ', (SELECT COUNT(*) FROM `creature_loot_template` WHERE `Entry` = 19428 AND `Item` = 72480 AND `QuestRequired` = 1),
    ', Lakka condition ', (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId` = 15 AND `SourceGroup` = 18956)) AS `check`;
