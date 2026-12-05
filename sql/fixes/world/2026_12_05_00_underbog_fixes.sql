-- The Underbog (map 546): first pass, 2026-12-05.
--
-- Found (survey against Pandaria 5.4.8 and AzerothCore): the creature spawns are exactly Pandaria's plus a few extras;
-- the quests, quest loot, objects and the scenario (four boss kills) are fine. Changed here:
--
-- 1. Ten Underbog Mushrooms (17990, guids 350754-350763) stood around Hungarfen as permanent spawns. Pandaria and
--    AzerothCore have none: Hungarfen grows them during the fight (one every 10 s, gone after 22 s). Static ones
--    sit there spewing spore clouds before the pull. Parked in zr_parked_ub_creatures. No quest ties.
-- 2. A second Windcaller Claw (17894, guid 350603) stood next to Swamplord Musel'ek. Pandaria and AzerothCore have
--    none: Claw (17827) himself turns into Windcaller Claw at 20% health, sits down and gives the Rescuing the
--    Expedition credit (29570) when you talk to him. The extra one gave that credit just for walking past, before
--    the fight. Parked in zr_parked_ub_creatures; the credit stays on Claw's gossip (same as Pandaria).
-- 3. Three Murkblood/Swamplord scripts were doubled or tripled (an old script merged on top of the current one):
--    Swamplord Musel'ek 17826 (44 rows: Shoot x4, Aimed Shot x3, Multi-Shot x3, Hunter's Mark x3, Knock Away x3),
--    Murkblood Oracle 17771 (65 rows: every bolt, nova, Scorch and Corruption cast from several overlapping sets)
--    and Murkblood Spearman 17729 (41 rows: Throw x5). Each is replaced by Pandaria's script (14, 46 and 24 rows).
--    Backup in zr_backup_ub_smart_scripts.
-- 4. The two invisible Generic Bunnies at the entrance (54638, guids 355881, 355882) carried the shared template's
--    later-expansion fel set-up (aura 251467, Chain Beam, Fel Lava Pillar), same as the Blood Furnace entrance.
--    Same fix: own addon row with no aura and a one-line spawn script that clears the fel aura. Template untouched.
-- 5. Two formation groups (leaders Fen Ray 80219 and Lykul Wasp 80235) were imported from AzerothCore, where their
--    member guids were Underbog mobs; here those guids (79850, 79855, 79856, 79858) are Naxxramas creatures.
--    Pandaria has no formations here. The six rows are removed (backup zr_backup_ub_formations).
--
-- Safe to run again.
-- Undo: REPLACE INTO `creature` SELECT * FROM `zr_parked_ub_creatures`;
--       DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17729, 17771, 17826);
--       INSERT INTO `smart_scripts` SELECT * FROM `zr_backup_ub_smart_scripts`;
--       DELETE FROM `creature_addon` WHERE `guid` IN (355881, 355882);
--       DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-355881, -355882) AND `source_type` = 0;
--       INSERT IGNORE INTO `creature_formations` SELECT * FROM `zr_backup_ub_formations`;

-- 1 + 2. Static mushrooms and the extra Windcaller Claw
CREATE TABLE IF NOT EXISTS `zr_parked_ub_creatures` LIKE `creature`;
INSERT IGNORE INTO `zr_parked_ub_creatures` SELECT * FROM `creature` WHERE `map` = 546 AND
    ((`id` = 17990 AND `guid` BETWEEN 350754 AND 350763) OR (`id` = 17894 AND `guid` = 350603));
DELETE FROM `creature` WHERE `map` = 546 AND
    ((`id` = 17990 AND `guid` BETWEEN 350754 AND 350763) OR (`id` = 17894 AND `guid` = 350603));
DELETE FROM `creature_addon` WHERE `guid` IN (350603, 350754, 350755, 350756, 350757, 350758, 350759, 350760, 350761, 350762, 350763);

-- 3. Murkblood Spearman, Murkblood Oracle, Swamplord Musel'ek: Pandaria's scripts
CREATE TABLE IF NOT EXISTS `zr_backup_ub_smart_scripts` LIKE `smart_scripts`;
INSERT IGNORE INTO `zr_backup_ub_smart_scripts` SELECT * FROM `smart_scripts`
    WHERE `source_type` = 0 AND `entryorguid` IN (17729, 17771, 17826) AND (SELECT COUNT(*) FROM `zr_backup_ub_smart_scripts`) = 0;
DELETE FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (17729, 17771, 17826);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17729,0,0,1,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(17729,0,1,0,61,0,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Out of Combat - Stop Attacking (No Repeat) (Dungeon)'),
(17729,0,2,3,4,0,100,3,0,0,0,0,0,'',11,22887,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Spearman - On Aggro - Cast \'Throw\' (No Repeat) (Normal Dungeon)'),
(17729,0,3,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - On Aggro - Increment Phase By 1 (No Repeat) (Normal Dungeon)'),
(17729,0,4,5,9,0,100,2,5,30,2100,3500,0,'',11,22887,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Spearman - Within 5-30 Range - Cast \'Throw\' (Normal Dungeon)'),
(17729,0,5,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Within 5-30 Range - Set Sheath Ranged (Normal Dungeon)'),
(17729,0,6,7,4,0,100,5,0,0,0,0,0,'',11,40317,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Spearman - On Aggro - Cast \'Throw\' (No Repeat) (Heroic Dungeon)'),
(17729,0,7,0,61,0,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - On Aggro - Increment Phase By 1 (No Repeat) (Heroic Dungeon)'),
(17729,0,8,9,9,0,100,4,5,30,2100,3500,0,'',11,40317,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Spearman - Within 5-30 Range - Cast \'Throw\' (Heroic Dungeon)'),
(17729,0,9,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Within 5-30 Range - Set Sheath Ranged (Heroic Dungeon)'),
(17729,0,10,11,9,0,100,7,25,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Within 25-80 Range - Enable Combat Movement (No Repeat) (Dungeon)'),
(17729,0,11,0,61,0,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Within 25-80 Range - Start Attacking (No Repeat) (Dungeon)'),
(17729,0,12,13,9,0,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Within 0-5 Range - Enable Combat Movement (No Repeat) (Dungeon)'),
(17729,0,13,14,61,0,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Within 0-5 Range - Set Sheath Melee (No Repeat) (Dungeon)'),
(17729,0,14,0,61,0,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Within 0-5 Range - Start Attacking (No Repeat) (Dungeon)'),
(17729,0,15,16,9,0,100,0,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Within 0-0 Range - Disable Combat Movement'),
(17729,0,16,0,61,0,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Within 0-0 Range - Stop Attacking'),
(17729,0,17,18,0,0,100,2,8800,13600,8200,13300,0,'',11,31407,1,0,0,0,0,5,0,0,0,0,0,0,0,'Murkblood Spearman - In Combat - Cast \'Viper Sting\' (Normal Dungeon)'),
(17729,0,18,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - In Combat - Set Sheath Ranged (Normal Dungeon)'),
(17729,0,19,20,0,0,100,4,8800,13600,8200,13300,0,'',11,39413,1,0,0,0,0,5,0,0,0,0,0,0,0,'Murkblood Spearman - In Combat - Cast \'Viper Sting\' (Heroic Dungeon)'),
(17729,0,20,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - In Combat - Set Sheath Ranged (Heroic Dungeon)'),
(17729,0,21,22,2,0,100,7,0,30,0,0,0,'',11,8599,1,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Between 0-30% Health - Cast \'Enrage\' (No Repeat) (Dungeon)'),
(17729,0,22,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - Between 0-30% Health - Say Line 0 (No Repeat) (Dungeon)'),
(17729,0,23,0,7,0,100,7,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Spearman - On Evade - Set Sheath Melee (No Repeat) (Dungeon)'),
(17771,0,0,0,1,0,100,7,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Out of Combat - Disable Combat Movement (No Repeat) (Dungeon)'),
(17771,0,1,0,1,0,100,6,1000,1000,900000,900000,0,'',11,34880,1,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Out of Combat - Cast \'Elemental Armor\' (No Repeat) (Dungeon)'),
(17771,0,2,0,0,0,100,7,0,0,0,0,0,'',30,1,3,5,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - In Combat - Set Random Phase(1, 3, 5) (No Repeat) (Dungeon)'),
(17771,0,3,6,4,1,100,3,0,0,0,0,0,'',11,15497,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - On Aggro - Cast \'Frostbolt\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(17771,0,4,0,9,1,100,2,0,40,3200,4800,0,'',11,15497,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - Within 0-40 Range - Cast \'Frostbolt\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(17771,0,5,6,4,1,100,3,0,0,0,0,0,'',11,12675,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - On Aggro - Cast \'Frostbolt\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(17771,0,6,0,61,1,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - On Aggro - Increment Phase By 1 (Phase 1) (No Repeat) (Normal Dungeon)'),
(17771,0,7,0,9,1,100,4,0,40,3200,4800,0,'',11,12675,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - Within 0-40 Range - Cast \'Frostbolt\' (Phase 1) (No Repeat) (Normal Dungeon)'),
(17771,0,8,9,3,1,100,7,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 0-15% Mana - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17771,0,9,0,61,1,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 0-15% Mana - Increment Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(17771,0,10,0,9,1,100,7,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Within 35-80 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17771,0,11,0,9,1,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Within 5-15 Range - Disable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17771,0,12,0,9,1,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Within 0-5 Range - Enable Combat Movement (Phase 1) (No Repeat) (Dungeon)'),
(17771,0,13,0,0,1,100,2,8700,8700,19000,19000,0,'',11,32192,1,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - In Combat - Cast \'Frost Nova\' (Phase 1) (No Repeat) (Dungeon)'),
(17771,0,14,0,0,1,100,4,8700,8700,19000,19000,0,'',11,15531,1,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - In Combat - Cast \'Frost Nova\' (Phase 1) (No Repeat) (Dungeon)'),
(17771,0,15,0,3,2,100,6,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 30-100% Mana - Decrement Phase By 1 (Phase 1) (No Repeat) (Dungeon)'),
(17771,0,16,19,4,4,100,3,0,0,0,0,0,'',11,14034,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - On Aggro - Cast \'Fireball\' (Phase 4) (No Repeat) (Normal Dungeon)'),
(17771,0,17,0,9,4,100,2,0,40,2400,3800,0,'',11,14034,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - Within 0-40 Range - Cast \'Fireball\' (Phase 4) (No Repeat) (Normal Dungeon)'),
(17771,0,18,19,4,4,100,3,0,0,0,0,0,'',11,15228,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - On Aggro - Cast \'Fireball\' (Phase 4) (No Repeat) (Normal Dungeon)'),
(17771,0,19,0,61,4,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - On Aggro - Increment Phase By 1 (Phase 4) (No Repeat) (Normal Dungeon)'),
(17771,0,20,0,9,4,100,4,0,40,2400,3800,0,'',11,15228,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - Within 0-40 Range - Cast \'Fireball\' (Phase 4) (No Repeat) (Normal Dungeon)'),
(17771,0,21,22,3,4,100,7,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 0-15% Mana - Enable Combat Movement (Phase 4) (No Repeat) (Dungeon)'),
(17771,0,22,0,61,4,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 0-15% Mana - Increment Phase By 1 (Phase 4) (No Repeat) (Dungeon)'),
(17771,0,23,0,9,4,100,7,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Within 35-80 Range - Enable Combat Movement (Phase 4) (No Repeat) (Dungeon)'),
(17771,0,24,0,9,4,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Within 5-15 Range - Disable Combat Movement (Phase 4) (No Repeat) (Dungeon)'),
(17771,0,25,0,9,4,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Within 0-5 Range - Enable Combat Movement (Phase 4) (No Repeat) (Dungeon)'),
(17771,0,26,0,0,4,100,2,3600,3600,12000,15000,0,'',11,15241,1,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - In Combat - Cast \'Scorch\' (Phase 4) (No Repeat) (Dungeon)'),
(17771,0,27,0,0,4,100,4,3600,3600,9000,12000,0,'',11,36807,1,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - In Combat - Cast \'Scorch\' (Phase 4) (No Repeat) (Dungeon)'),
(17771,0,28,0,3,8,100,6,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 30-100% Mana - Decrement Phase By 1 (Phase 4) (No Repeat) (Dungeon)'),
(17771,0,29,32,4,16,100,3,0,0,0,0,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - On Aggro - Cast \'Shadow Bolt\' (Phase 16) (No Repeat) (Normal Dungeon)'),
(17771,0,30,0,9,16,100,2,0,40,3100,4700,0,'',11,12471,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - Within 0-40 Range - Cast \'Shadow Bolt\' (Phase 16) (No Repeat) (Normal Dungeon)'),
(17771,0,31,32,4,16,100,3,0,0,0,0,0,'',11,15232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - On Aggro - Cast \'Shadow Bolt\' (Phase 16) (No Repeat) (Normal Dungeon)'),
(17771,0,32,0,61,16,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - On Aggro - Increment Phase By 1 (Phase 16) (No Repeat) (Normal Dungeon)'),
(17771,0,33,0,9,16,100,4,0,40,3100,4700,0,'',11,15232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Murkblood Oracle - Within 0-40 Range - Cast \'Shadow Bolt\' (Phase 16) (No Repeat) (Normal Dungeon)'),
(17771,0,34,35,3,16,100,7,0,15,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 0-15% Mana - Enable Combat Movement (Phase 16) (No Repeat) (Dungeon)'),
(17771,0,35,0,61,16,100,0,0,0,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 0-15% Mana - Increment Phase By 1 (Phase 16) (No Repeat) (Dungeon)'),
(17771,0,36,0,9,16,100,7,35,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Within 35-80 Range - Enable Combat Movement (Phase 16) (No Repeat) (Dungeon)'),
(17771,0,37,0,9,16,100,7,5,15,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Within 5-15 Range - Disable Combat Movement (Phase 16) (No Repeat) (Dungeon)'),
(17771,0,38,0,9,16,100,7,0,5,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Within 0-5 Range - Enable Combat Movement (Phase 16) (No Repeat) (Dungeon)'),
(17771,0,39,0,0,16,100,2,7600,7600,3600,10100,0,'',11,31405,32,0,0,0,0,5,0,0,0,0,0,0,0,'Murkblood Oracle - In Combat - Cast \'Corruption\' (Phase 16) (No Repeat) (Dungeon)'),
(17771,0,40,0,0,16,100,4,7600,7600,6700,6700,0,'',11,37113,32,0,0,0,0,5,0,0,0,0,0,0,0,'Murkblood Oracle - In Combat - Cast \'Corruption\' (Phase 16) (No Repeat) (Dungeon)'),
(17771,0,41,0,3,32,100,6,30,100,100,100,0,'',23,0,1,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 30-100% Mana - Decrement Phase By 1 (Phase 16) (No Repeat) (Dungeon)'),
(17771,0,42,0,0,0,100,6,3000,9000,15000,250000,0,'',11,34880,33,0,0,0,0,5,0,0,0,0,0,0,0,'Murkblood Oracle - In Combat - Cast \'Elemental Armor\' (Phase 16) (No Repeat) (Dungeon)'),
(17771,0,43,44,2,0,100,7,0,15,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 0-15% Health - Set Event Phase 0 (No Repeat) (Dungeon)'),
(17771,0,44,45,61,0,100,0,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 0-15% Health - Enable Combat Movement (No Repeat) (Dungeon)'),
(17771,0,45,0,61,0,100,0,0,0,0,0,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Murkblood Oracle - Between 0-15% Health - Flee For Assist (No Repeat) (Dungeon)'),
(17826,0,1,0,0,0,100,6,35000,38000,30000,40000,0,'',11,18813,1,0,0,0,0,2,0,0,0,0,0,0,0,'Swamplord Musel\'ek - In Combat - Cast \'Knock Away\' (No Repeat) (Dungeon)'),
(17826,0,2,0,0,0,100,6,500,1000,2300,3900,0,'',11,22907,1,0,0,0,0,2,0,0,0,0,0,0,0,'Swamplord Musel\'ek - In Combat - Cast \'Shoot\' (No Repeat) (Dungeon)'),
(17826,0,3,0,0,0,100,6,4000,8000,12000,16000,0,'',11,31615,0,0,0,0,0,6,0,0,0,0,0,0,0,'Swamplord Musel\'ek - In Combat - Cast \'Hunter\'s Mark\' (No Repeat) (Dungeon)'),
(17826,0,4,0,0,0,100,6,4000,8000,12000,16000,0,'',11,31946,0,0,0,0,0,5,0,0,0,0,0,0,0,'Swamplord Musel\'ek - In Combat - Cast \'Throw Freezing Trap\' (No Repeat) (Dungeon)'),
(17826,0,5,6,0,0,100,6,12500,21500,20000,30000,0,'',11,31623,0,0,0,0,0,2,0,0,0,0,0,0,0,'Swamplord Musel\'ek - In Combat - Cast \'Aimed Shot\' (Dungeon)'),
(17826,0,6,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Swamplord Musel\'ek - In Combat - Set Sheath Ranged (Dungeon)'),
(17826,0,7,8,0,0,100,6,12500,21500,20000,30000,0,'',11,34974,0,0,0,0,0,2,0,0,0,0,0,0,0,'Swamplord Musel\'ek - In Combat - Cast \'Multi-Shot\' (Dungeon)'),
(17826,0,8,0,61,0,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Swamplord Musel\'ek - In Combat - Set Sheath Ranged (Dungeon)'),
(17826,0,9,0,4,0,100,6,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Swamplord Musel\'ek - On Aggro - Say Line 1 (Dungeon)'),
(17826,0,10,0,5,0,100,6,5,5000,5000,1,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Swamplord Musel\'ek - On Killed Unit - Say Line 2 (Dungeon)'),
(17826,0,11,12,6,0,100,6,0,0,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Swamplord Musel\'ek - On Just Died - Say Line 3 (Dungeon)'),
(17826,0,12,0,61,0,100,0,0,0,0,0,0,'',45,0,1,0,0,0,0,19,17827,100,0,0,0,0,0,'Swamplord Musel\'ek - On Just Died - Set Data 0 1 (Dungeon)'),
(17826,0,13,14,38,0,100,6,0,1,0,0,0,'',70,0,0,0,0,0,0,19,17827,100,1,0,0,0,0,'Swamplord Musel\'ek - On Data Set 0 1 - Respawn Closest Creature \'Claw\' (Dungeon)'),
(17826,0,14,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Swamplord Musel\'ek - On Data Set 0 1 - Say Line 0 (Dungeon)');
UPDATE `creature_template` SET `AIName` = 'SmartAI' WHERE `entry` IN (17729, 17771, 17826);

-- 4. Entrance Generic Bunnies: no fel set-up
DELETE FROM `creature_addon` WHERE `guid` IN (355881, 355882);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(355881,0,0,50331648,1,0,0,0,0,0,''),
(355882,0,0,50331648,1,0,0,0,0,0,'');
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (-355881, -355882) AND `source_type` = 0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-355881,0,0,0,11,0,100,0,0,0,0,0,0,'',28,251467,0,0,0,0,0,1,0,0,0,0,0,0,0,'Generic Bunny (Underbog entrance) - On Spawn - Remove Fel Empowerment (replaces the template fel script)'),
(-355882,0,0,0,11,0,100,0,0,0,0,0,0,'',28,251467,0,0,0,0,0,1,0,0,0,0,0,0,0,'Generic Bunny (Underbog entrance) - On Spawn - Remove Fel Empowerment (replaces the template fel script)');

-- 5. Cross-map formation groups from AzerothCore
CREATE TABLE IF NOT EXISTS `zr_backup_ub_formations` LIKE `creature_formations`;
INSERT IGNORE INTO `zr_backup_ub_formations` SELECT * FROM `creature_formations` WHERE `leaderGUID` IN (80219, 80235);
DELETE FROM `creature_formations` WHERE `leaderGUID` IN (80219, 80235);

-- Check: expect mushrooms 0, windcallers 0, parked 11, scripts 24 46 14, bunny scripts 2, formations 0
SELECT CONCAT('Mushrooms ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 546 AND `id` = 17990),
    ', windcallers ', (SELECT COUNT(*) FROM `creature` WHERE `map` = 546 AND `id` = 17894),
    ', parked ', (SELECT COUNT(*) FROM `zr_parked_ub_creatures`),
    ', scripts ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 17729),
    ' ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 17771),
    ' ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` = 17826),
    ', bunny scripts ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type` = 0 AND `entryorguid` IN (-355881, -355882)),
    ', formations ', (SELECT COUNT(*) FROM `creature_formations` WHERE `leaderGUID` IN (80219, 80235))) AS `check`;
