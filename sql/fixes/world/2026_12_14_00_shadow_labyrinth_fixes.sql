-- Shadow Labyrinth (map 555): first pass, 2026-12-14.
--
-- Found (survey against Pandaria 5.4.8, AzerothCore and TDB 8.3.7): the creature spawns are Pandaria's plus critters;
-- the bosses, doors and quests are wired. Changed here (Ambassador Hellmaw's banishment is the core patch
-- shadow-labyrinth-hellmaw.patch):
--
-- 1. Static copies of fight summons, none in AzerothCore or TDB: 15 "Blackheart the Inciter" images (19300-19304, the
--    Incite Chaos dummies, standing selectable around his room), Grandmaster Vorpil's 5 Void Portals and 3 Void
--    Travelers (he opens his own portals when pulled, so the static ones doubled them; the Travelers stood on top of
--    him) and a Voidwalker Summoner trigger beside him. Parked, with the two stray "feign death" scripts on the
--    portals' spawns.
-- 2. Seven Cabal Familiars wandered around one Cabal Warlock near the entrance (TDB: five), so the pull was eight.
--    Two are parked.
-- 3. Trash scripts: the dump runs an older script set where most spells have no difficulty flag, so heroic cast both
--    spells, rows carried duplicate ids, and the Ritualists ran two sets at once. TDB 8.3.7's scripts replace them
--    for 11 entries (Acolyte, Summoner, Deathsworn, Shadow Priest, Zealot, Spellbinder, Warlock, Familiar,
--    Ritualist, Summoned Acolyte, Summoned Deathsworn).
-- 4. Mining: the one node spot in Blackheart's room held Adamantite, Khorium and Rich Adamantite stacked, with no
--    pool. Pooled as Pandaria (80/10/10, one node). Also: Mana-Tombs' pools 2319/2320 (2026_12_06_00) had members but
--    no pool_template rows, so the server skipped them and those spots stayed stacked; the templates are added here.
-- 5. Quest givers as TDB: Spy Grik'tha only ends The Soul Devices (29641; Spy To'gun gives it), and Field Commander
--    Mahfuun no longer offers Into the Heart of the Labyrinth (29644; the Codex of Blood gives it, after 29643).
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_sl_creatures`;
--       DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (18633,18634,18635,18637,18638,18639,18640,18641,18794,19208,19209);
--       INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_sl_smart_scripts` WHERE `entryorguid` > 0;
--       REPLACE INTO `smart_scripts` SELECT * FROM `zr_backup_sl_smart_scripts` WHERE `entryorguid` < 0;
--       DELETE FROM `pool_gameobject` WHERE `pool_entry` = 2321; DELETE FROM `pool_template` WHERE `entry` = 2321;
--       INSERT IGNORE INTO `creature_queststarter` (`id`, `quest`) VALUES (54891, 29641), (54890, 29644);

-- 1 + 2. Static summons, familiar pile
CREATE TABLE IF NOT EXISTS `zr_parked_sl_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_sl_creatures` SELECT * FROM `creature` WHERE `map` = 555 AND `guid` IN (91994,91995,91996,91997,91998,91999,92000,92001,123173,123174,123175,123176,123177,123178,123179,123180,123181,123182,123183,123184,123185,123186,123187,351848,80639,80643);
DELETE FROM `creature` WHERE `map` = 555 AND `guid` IN (91994,91995,91996,91997,91998,91999,92000,92001,123173,123174,123175,123176,123177,123178,123179,123180,123181,123182,123183,123184,123185,123186,123187,351848,80639,80643);
DELETE FROM `creature_addon` WHERE `guid` IN (91994,91995,91996,91997,91998,91999,92000,92001,123173,123174,123175,123176,123177,123178,123179,123180,123181,123182,123183,123184,123185,123186,123187,351848,80639,80643);

-- 3. Trash scripts (+ the portals' stray guid scripts)
CREATE TABLE IF NOT EXISTS `zr_backup_sl_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_sl_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (18633,18634,18635,18637,18638,18639,18640,18641,18794,19208,19209,-91994,-91995)
    AND (SELECT COUNT(*) FROM `zr_backup_sl_smart_scripts`) = 0;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (18633,18634,18635,18637,18638,18639,18640,18641,18794,19208,19209,-91994,-91995);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18633,0,0,0,1,0,100,7,0,0,3600000,3600000,0,'',11,33482,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Acolyte - Out of Combat - Cast \'Shadow Defense\' (No Repeat)'),
(18633,0,1,0,14,0,100,2,9000,20,5000,9000,0,'',11,12039,0,0,0,0,0,7,0,0,0,0,0,0,0,'Cabal Acolyte - Friendly At 9000 Health - Cast \'Heal\' (No Repeat)'),
(18633,0,2,0,14,0,100,4,15000,20,5000,9000,0,'',11,38209,0,0,0,0,0,7,0,0,0,0,0,0,0,'Cabal Acolyte - Friendly At 15000 Health - Cast \'Heal\' (No Repeat)'),
(18633,0,3,0,14,0,100,2,4000,20,12000,15000,0,'',11,25058,0,0,0,0,0,7,0,0,0,0,0,0,0,'Cabal Acolyte - Friendly At 4000 Health - Cast \'Renew\' (No Repeat)'),
(18633,0,4,0,14,0,100,4,7000,20,12000,15000,0,'',11,38210,0,0,0,0,0,7,0,0,0,0,0,0,0,'Cabal Acolyte - Friendly At 7000 Health - Cast \'Renew\' (No Repeat)'),
(18634,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Summoner - Out of Combat - Disable Combat Movement (No Repeat)'),
(18634,0,1,2,4,0,100,3,0,0,0,0,0,'',11,14034,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Summoner - On Aggro - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(18634,0,2,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Summoner - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18634,0,3,0,9,1,100,2,0,40,2400,3800,0,'',11,14034,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Summoner - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Normal Dungeon)'),
(18634,0,4,5,4,0,100,5,0,0,0,0,0,'',11,15228,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Summoner - On Aggro - Cast \'Fireball\' (No Repeat) (Heroic Dungeon)'),
(18634,0,5,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Summoner - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18634,0,6,0,9,1,100,4,0,40,2400,3800,0,'',11,15228,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Summoner - Within 0-40 Range - Cast \'Fireball\' (No Repeat) (Heroic Dungeon)'),
(18634,0,7,8,3,1,100,519,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Summoner - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18634,0,8,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Summoner - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18634,0,9,0,9,1,100,519,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Summoner - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18634,0,10,0,9,1,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Summoner - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18634,0,11,0,9,1,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Summoner - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18634,0,12,0,3,0,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Summoner - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18634,0,13,0,0,0,100,6,0,2000,6000,8000,0,'',11,33335,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Summoner - In Combat - Cast \'Shadow Bolt\' (Phase 1) (No Repeat) (Dungeon)'),
(18634,0,14,0,4,0,50,7,0,0,0,0,0,'',11,33507,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Summoner - On Aggro - Cast \'Summon Cabal Acolyte\' (Phase 1) (No Repeat) (Dungeon)'),
(18634,0,15,0,4,0,50,7,0,0,0,0,0,'',11,33506,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Summoner - On Aggro - Cast \'Summon Cabal Deathsworn\' (Phase 1) (No Repeat) (Dungeon)'),
(18635,0,0,0,0,0,100,2,8000,10000,12000,15000,0,'',11,33480,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Deathsworn - In Combat - Cast \'Black Cleave\' (Phase 1) (No Repeat) (Dungeon)'),
(18635,0,1,0,0,0,100,4,8000,10000,12000,15000,0,'',11,38226,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Deathsworn - In Combat - Cast \'Black Cleave\' (Phase 1) (No Repeat) (Dungeon)'),
(18635,0,2,0,0,0,100,6,3000,7000,10000,12000,0,'',11,11428,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Deathsworn - In Combat - Cast \'Knockdown\' (Phase 1) (No Repeat) (Dungeon)'),
(18635,0,3,0,2,0,100,7,0,30,0,0,0,'',11,8599,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Deathsworn - Between 0-30% Health - Cast \'Enrage\' (Phase 1) (No Repeat) (Dungeon)'),
(18637,0,0,0,1,0,100,7,0,0,0,0,0,'',11,16592,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Shadow Priest - Out of Combat - Cast \'Shadowform\' (Phase 1) (No Repeat) (Dungeon)'),
(18637,0,1,0,0,0,100,2,1000,2000,12000,15000,0,'',11,17165,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Shadow Priest - In Combat - Cast \'Mind Flay\' (Phase 1) (No Repeat) (Dungeon)'),
(18637,0,2,0,0,0,100,4,1000,2000,12000,15000,0,'',11,38243,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Shadow Priest - In Combat - Cast \'Mind Flay\' (Phase 1) (No Repeat) (Dungeon)'),
(18637,0,3,0,0,0,100,2,5000,7000,10000,15000,0,'',11,14032,0,0,0,0,0,5,0,0,0,0,0,0,0,'Cabal Shadow Priest - In Combat - Cast \'Shadow Word: Pain\' (Phase 1) (No Repeat) (Dungeon)'),
(18637,0,4,0,0,0,100,4,5000,7000,10000,15000,0,'',11,17146,0,0,0,0,0,5,0,0,0,0,0,0,0,'Cabal Shadow Priest - In Combat - Cast \'Shadow Word: Pain\' (Phase 1) (No Repeat) (Dungeon)'),
(18638,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Zealot - Out of Combat - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18638,0,1,2,4,0,100,3,0,0,0,0,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Zealot - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18638,0,2,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Zealot - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18638,0,3,0,9,1,100,2,0,40,2400,3800,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Zealot - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18638,0,4,5,4,0,100,5,0,0,0,0,0,'',11,15472,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Zealot - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18638,0,5,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Zealot - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18638,0,6,0,9,1,100,4,0,40,2400,3800,0,'',11,15472,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Zealot - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18638,0,7,8,3,1,100,519,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Zealot - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18638,0,8,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Zealot - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18638,0,9,0,9,1,100,519,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Zealot - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18638,0,10,0,9,1,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Zealot - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18638,0,11,0,9,1,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Zealot - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18638,0,12,0,3,2,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Zealot - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18638,0,13,14,2,0,100,519,0,20,0,0,0,'',22,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Zealot - Between 0-20% Health - Set Event Phase 3 (No Repeat) (Dungeon)'),
(18638,0,14,0,61,0,100,512,0,0,0,0,0,'',11,33499,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Zealot - Between 0-20% Health - Cast \'Shape of the Beast\' (No Repeat) (Dungeon)'),
(18639,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Spellbinder - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(18639,0,1,2,4,0,100,3,0,0,0,0,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Spellbinder - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18639,0,2,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Spellbinder - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18639,0,3,0,9,1,100,2,0,40,2400,3800,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Spellbinder - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18639,0,4,5,4,0,100,5,0,0,0,0,0,'',11,15472,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Spellbinder - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18639,0,5,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Spellbinder - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18639,0,6,0,9,1,100,4,0,40,2400,3800,0,'',11,15472,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Spellbinder - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18639,0,7,8,3,1,100,519,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Spellbinder - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18639,0,8,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Spellbinder - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18639,0,9,0,9,1,100,519,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Spellbinder - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18639,0,10,0,9,1,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Spellbinder - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18639,0,11,0,9,1,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Spellbinder - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18639,0,12,0,3,0,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Spellbinder - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18639,0,13,0,0,0,100,6,5000,10000,20000,30000,0,'',11,33502,1,0,0,0,0,6,0,0,0,0,0,0,0,'Cabal Spellbinder - In Combat - Cast \'Brain Wash\' (Phase 1) (No Repeat) (Dungeon)'),
(18639,0,14,0,13,0,100,6,7000,9000,0,0,0,'',11,32691,1,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Spellbinder - Target Casting - Cast \'Spell Shock\' (Phase 1) (No Repeat) (Dungeon)'),
(18640,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Warlock - Out of Combat - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18640,0,1,0,1,0,100,6,1000,1000,1800000,1800000,0,'',11,13787,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Warlock - Out of Combat - Cast \'Demon Armor\' (Phase 1) (No Repeat) (Dungeon)'),
(18640,0,2,3,4,0,100,3,0,0,0,0,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Warlock - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18640,0,3,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Warlock - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18640,0,4,0,9,1,100,2,0,40,2400,3800,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Warlock - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Normal Dungeon)'),
(18640,0,5,6,4,0,100,5,0,0,0,0,0,'',11,15232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Warlock - On Aggro - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18640,0,6,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Warlock - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(18640,0,7,0,9,1,100,4,0,40,2400,3800,0,'',11,15232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Warlock - Within 0-40 Range - Cast \'Shadow Bolt\' (No Repeat) (Heroic Dungeon)'),
(18640,0,8,9,3,1,100,519,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Warlock - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18640,0,9,0,61,1,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Warlock - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18640,0,10,0,9,1,100,519,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Warlock - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18640,0,11,0,9,1,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Warlock - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18640,0,12,0,9,1,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Warlock - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18640,0,13,0,3,0,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Warlock - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18641,0,0,0,1,0,100,519,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Familiar - Out of Combat - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(18641,0,1,2,4,0,100,3,0,0,0,0,0,'',11,20801,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Familiar - On Aggro - Cast \'Firebolt\' (No Repeat) (Normal Dungeon)'),
(18641,0,2,0,61,0,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Familiar - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18641,0,3,0,9,2,100,2,0,30,2400,3800,0,'',11,20801,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Familiar - Within 0-30 Range - Cast \'Firebolt\' (No Repeat) (Normal Dungeon)'),
(18641,0,4,0,4,0,100,5,0,0,0,0,0,'',11,38239,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Familiar - On Aggro - Cast \'Firebolt\' (No Repeat) (Normal Dungeon)'),
(18641,0,5,0,4,0,100,517,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Familiar - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(18641,0,6,0,9,2,100,4,0,30,2400,3800,0,'',11,38239,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Familiar - Within 0-30 Range - Cast \'Firebolt\' (No Repeat) (Normal Dungeon)'),
(18641,0,7,8,3,2,100,519,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Familiar - Between 0-15% Mana - Enable Combat Movement (Phase 2) (No Repeat) (Dungeon)'),
(18641,0,8,0,61,2,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Familiar - Between 0-15% Mana - Increment Phase By 1 (Phase 2) (No Repeat) (Dungeon)'),
(18641,0,9,0,9,2,100,519,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Familiar - Within 25-80 Range - Enable Combat Movement (Phase 2) (No Repeat) (Dungeon)'),
(18641,0,10,0,9,2,100,519,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Familiar - Within 5-15 Range - Disable Combat Movement (Phase 2) (No Repeat) (Dungeon)'),
(18641,0,11,0,9,2,100,519,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Familiar - Within 0-5 Range - Enable Combat Movement (Phase 2) (No Repeat) (Dungeon)'),
(18641,0,12,0,3,0,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Familiar - Between 30-100% Mana - Decrement Phase By 1 (Phase 2) (No Repeat) (Dungeon)'),
(18794,0,0,0,1,0,100,7,1000,1000,0,0,0,'',11,32958,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Ritualist - Out of Combat - Cast \'Crystal Channel (Dungeon)'),
(18794,0,1,0,1,0,100,517,0,0,0,0,0,'',30,1,4,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Ritualist - Out of Combat - Set Random Phase(1, 4) (No Repeat) (Dungeon)'),
(18794,0,2,0,0,0,100,2,6000,10000,4000,6000,0,'',11,20795,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Ritualist - In Combat - Cast \'Fire Blast\' (Normal Dungeon)'),
(18794,0,3,0,0,0,100,4,6000,10000,4000,6000,0,'',11,14145,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Ritualist - In Combat - Cast \'Fire Blast\' (Heroic Dungeon)'),
(18794,0,4,0,0,0,100,6,2000,2000,10000,12000,0,'',11,9574,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Ritualist - In Combat - Cast \'Flame Buffet\' (Dungeon)'),
(18794,0,5,0,0,0,100,6,4000,4000,6000,8000,0,'',11,12540,0,0,0,0,0,6,0,0,0,0,0,0,0,'Cabal Ritualist - In Combat - Cast \'Gouge\' (Dungeon)'),
(18794,0,6,0,4,1,100,518,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Ritualist - On Aggro - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(18794,0,7,0,0,1,100,2,0,0,2400,3800,0,'',11,15497,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Ritualist - Combat CMC - Cast \'Frostbolt\' (Phase 1) (Normal Dungeon)'),
(18794,0,8,0,0,1,100,4,0,0,2400,3800,0,'',11,12675,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Ritualist - Combat CMC - Cast \'Frostbolt\' (Phase 1) (Heroic Dungeon)'),
(18794,0,9,0,0,1,100,2,7000,7000,7000,12000,0,'',11,15532,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Ritualist - In Combat - Cast \'Frost Nova\' (Phase 1) (Normal Dungeon)'),
(18794,0,10,0,0,1,100,4,7000,7000,7000,12000,0,'',11,15063,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Ritualist - In Combat - Cast \'Frost Nova\' (Phase 1) (Heroic Dungeon)'),
(18794,0,11,0,0,2,100,6,4000,4000,6000,8000,0,'',11,12540,0,0,0,0,0,6,0,0,0,0,0,0,0,'Cabal Ritualist - In Combat - Cast \'Gouge\' (Phase 2) (Dungeon)'),
(18794,0,12,0,3,2,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Ritualist - Between 30-100% Mana - Decrement Phase By 1 (Phase 2) (Dungeon)'),
(18794,0,13,0,4,4,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Ritualist - On Aggro - Increment Phase By 1 (Phase 4) (Dungeon)'),
(18794,0,14,0,0,4,100,2,0,0,2400,3800,0,'',11,33833,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Ritualist - Combat CMC - Cast \'Arcane Missiles\' (Phase 4) (Normal Dungeon)'),
(18794,0,15,0,0,4,100,4,0,0,2400,3800,0,'',11,38264,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cabal Ritualist - Combat CMC - Cast \'Arcane Missiles\' (Phase 4) (Heroic Dungeon)'),
(18794,0,16,0,3,4,100,512,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Ritualist - Between 0-15% Mana - Increment Phase By 1 (Phase 4) (No Repeat) (Dungeon)'),
(18794,0,17,0,0,4,100,6,9000,12000,12000,16000,0,'',11,33487,1,0,0,0,0,6,0,0,0,0,0,0,0,'Cabal Ritualist - In Combat - Cast \'Addle Humanoid\' (Phase 4) (Dungeon)'),
(18794,0,18,0,0,8,100,6,4000,4000,6000,8000,0,'',11,12540,0,0,0,0,0,6,0,0,0,0,0,0,0,'Cabal Ritualist - In Combat - Cast \'Gouge\' (Phase 8) (Dungeon)'),
(18794,0,19,0,3,8,100,518,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Cabal Ritualist - Between 30-100% Mana - Decrement Phase By 1 (Phase 8) (Dungeon)'),
(19208,0,0,0,1,0,100,7,0,0,3600000,3600000,0,'',11,33482,1,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Cabal Acolyte - Out of Combat - Cast \'Shadow Defense\' (No Repeat)'),
(19208,0,1,0,14,0,100,2,9000,20,5000,9000,0,'',11,12039,0,0,0,0,0,7,0,0,0,0,0,0,0,'Summoned Cabal Acolyte - Friendly At 9000 Health - Cast \'Heal\' (No Repeat)'),
(19208,0,2,0,14,0,100,4,15000,20,5000,9000,0,'',11,38209,0,0,0,0,0,7,0,0,0,0,0,0,0,'Summoned Cabal Acolyte - Friendly At 15000 Health - Cast \'Heal\' (No Repeat)'),
(19208,0,3,0,14,0,100,2,4000,20,12000,15000,0,'',11,25058,0,0,0,0,0,7,0,0,0,0,0,0,0,'Summoned Cabal Acolyte - Friendly At 4000 Health - Cast \'Renew\' (No Repeat)'),
(19208,0,4,0,14,0,100,4,7000,20,12000,15000,0,'',11,38210,0,0,0,0,0,7,0,0,0,0,0,0,0,'Summoned Cabal Acolyte - Friendly At 7000 Health - Cast \'Renew\' (No Repeat)'),
(19208,0,5,0,7,0,100,519,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Cabal Acolyte - On Evade - Despawn Instant (No Repeat)'),
(19208,0,6,0,7,0,100,519,0,0,0,0,0,'',18,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Cabal Acolyte - On Evade - Set Flag Not Selectable (No Repeat)'),
(19209,0,0,0,0,0,100,2,8000,10000,12000,15000,0,'',11,33480,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Cabal Deathsworn - In Combat - Cast \'Black Cleave\' (No Repeat)'),
(19209,0,1,0,0,0,100,4,8000,10000,12000,15000,0,'',11,38226,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Cabal Deathsworn - In Combat - Cast \'Black Cleave\' (No Repeat)'),
(19209,0,2,0,0,0,100,6,3000,7000,10000,12000,0,'',11,11428,0,0,0,0,0,2,0,0,0,0,0,0,0,'Summoned Cabal Deathsworn - In Combat - Cast \'Knockdown\' (No Repeat)'),
(19209,0,3,0,2,0,100,7,0,30,0,0,0,'',11,8599,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Cabal Deathsworn - Between 0-30% Health - Cast \'Enrage\' (No Repeat)'),
(19209,0,4,0,7,0,100,519,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Cabal Deathsworn - On Evade - Despawn Instant (No Repeat)'),
(19209,0,5,0,7,0,100,519,0,0,0,0,0,'',18,33554432,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Cabal Deathsworn - On Evade - Set Flag Not Selectable (No Repeat)');

-- 4. Mining node pools
INSERT IGNORE INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(2319, 1, 'Mana-Tombs - mining node 1'),
(2320, 1, 'Mana-Tombs - mining node 2');
DELETE FROM `pool_gameobject` WHERE `guid` IN (42191, 75150, 76227);
DELETE FROM `pool_template` WHERE `entry` = 2321;
INSERT INTO `pool_template` (`entry`, `max_limit`, `description`) VALUES
(2321, 1, 'Shadow Labyrinth - mining node');
INSERT INTO `pool_gameobject` (`guid`, `pool_entry`, `chance`, `description`) VALUES
(42191, 2321, 80, 'Shadow Labyrinth - Adamantite Deposit'),
(75150, 2321, 10, 'Shadow Labyrinth - Khorium Vein'),
(76227, 2321, 10, 'Shadow Labyrinth - Rich Adamantite Deposit');

-- 5. Quest givers
DELETE FROM `creature_queststarter` WHERE (`id` = 54891 AND `quest` = 29641) OR (`id` = 54890 AND `quest` = 29644);

-- Check: expect parked 26, summon copies 0, familiars 10, script rows 120, pooled nodes 6 + 3, extra givers 0
SELECT CONCAT('parked ', (SELECT COUNT(*) FROM `zr_parked_sl_creatures`),
    ', summon copies ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 555 AND `id` IN (19224,19226,19300,19301,19302,19303,19304,19427)),
    ', familiars ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 555 AND `id` = 18641),
    ', script rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (18633,18634,18635,18637,18638,18639,18640,18641,18794,19208,19209)),
    ', pooled nodes ', (SELECT COUNT(*) FROM `pool_gameobject` pg JOIN `pool_template` pt ON pt.`entry` = pg.`pool_entry` WHERE pg.`pool_entry` IN (2319, 2320)),
    ' + ', (SELECT COUNT(*) FROM `pool_gameobject` pg JOIN `pool_template` pt ON pt.`entry` = pg.`pool_entry` WHERE pg.`pool_entry` = 2321),
    ', extra givers ', (SELECT COUNT(*) FROM `creature_queststarter` WHERE (`id` = 54891 AND `quest` = 29641) OR (`id` = 54890 AND `quest` = 29644))) AS `check`;
