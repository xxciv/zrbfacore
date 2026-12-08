-- Terokkar Forest quest pass (Herald, 2026-12-08). Compared every Terokkar quest with TDB 8.3.7
-- and the core scripts; only quests that could not be finished (or were clearly wrong) change.

-- ---------------------------------------------------------------------------------------------
-- The Final Code (10446 Alliance / 10447 Horde): using the Mana Bomb at Firewing Point gave no
-- credit. The world dump only had "Mana Bomb Kill Credit Trigger 21039 - On Just Summoned - kill
-- credit", but 21039 is a static spawn, so that never fires, and the Mana Bomb object 184725 had
-- no script at all. TDB 8.3.7 rows: activating the bomb gives the credit to you (and your party),
-- then the trigger counts down 5..1 and the bomb explodes with lightning.
-- TDB's creature guid 73864 is guid 122757 here (same entry, same spot).
DELETE FROM `smart_scripts` WHERE `entryorguid`=184725 AND `source_type`=1;
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (21039,20767,21898) AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2103900 AND `source_type`=9;
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184725;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (21039,20767,21898);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184725,1,0,1,70,0,100,0,2,0,0,0,45,1,1,0,0,0,0,10,122757,21039,0,0,0,0,0,'Mana Bomb - On Gameobject State Changed - Set Data 1 1 on Mana Bomb Kill Credit Trigger'),
(184725,1,1,2,61,0,100,0,0,0,0,0,33,21039,0,0,0,0,0,16,0,0,0,0,0,0,0,'Mana Bomb - On Gameobject State Changed - Quest Credit ''The Final Code'''),
(184725,1,2,0,61,0,100,0,0,0,0,0,45,1,1,0,0,0,0,9,16769,0,50,0,0,0,0,'Mana Bomb - On Gameobject State Changed - Set Data 1 1 on Firewing Warlocks'),
(21039,0,0,1,38,0,100,512,1,1,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Data Set 1 1 - Set Data 1 0'),
(21039,0,1,2,61,0,100,512,0,0,0,0,1,0,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Data Set 1 1 - Say Line 0'),
(21039,0,2,0,61,0,100,512,0,0,0,0,80,2103900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Data Set 1 1 - Run Script'),
(21039,0,3,4,52,0,100,0,0,21039,0,0,1,1,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Text 0 Over - Say Line 1'),
(21039,0,4,0,61,0,100,512,0,0,0,0,80,2103900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Text 0 Over - Run Script'),
(21039,0,5,6,52,0,100,0,1,21039,0,0,1,2,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Text 1 Over - Say Line 2'),
(21039,0,6,0,61,0,100,512,0,0,0,0,80,2103900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Text 1 Over - Run Script'),
(21039,0,7,8,52,0,100,0,2,21039,0,0,1,3,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Text 2 Over - Say Line 3'),
(21039,0,8,0,61,0,100,512,0,0,0,0,80,2103900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Text 2 Over - Run Script'),
(21039,0,9,10,52,0,100,0,3,21039,0,0,1,4,3000,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Text 3 Over - Say Line 4'),
(21039,0,10,0,61,0,100,512,0,0,0,0,80,2103900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Text 3 Over - Run Script'),
(21039,0,12,0,52,0,100,512,4,21039,0,0,45,1,1,0,0,0,0,9,20767,0,200,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Text 4 Over - Set Data 1 1 on Mana Bomb Explosion Trigger'),
(2103900,9,0,0,0,0,100,0,0,0,0,0,45,1,1,0,0,0,0,9,21898,0,200,0,0,0,0,'Mana Bomb Kill Credit Trigger - On Script - Set Data 1 1 on Mana Bomb Lightning Triggers'),
(20767,0,0,1,38,0,100,512,1,1,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Explosion Trigger - On Data Set 1 1 - Set Data 1 0'),
(20767,0,1,0,61,0,100,512,0,0,0,0,11,35513,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Explosion Trigger - On Data Set 1 1 - Cast Mana Bomb Explosion'),
(21898,0,0,1,38,0,100,512,1,1,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Mana Bomb Lightning Trigger - On Data Set 1 1 - Set Data 1 0'),
(21898,0,1,0,61,0,100,512,0,0,0,0,11,37843,0,0,0,0,0,9,21899,0,200,0,0,0,0,'Mana Bomb Lightning Trigger - On Data Set 1 1 - Cast Mana Bomb: Lightning');

-- ---------------------------------------------------------------------------------------------
-- Who Are They? (10040 Alliance / 10041 Horde): only the Shadowy Laborer gave credit. The
-- Shadowy Initiate 18716 and Shadowy Advisor 18719 had their gossip options (7759 / 7760, shown
-- while the quest is active) but no script behind them. TDB 8.3.7 rows: picking the option casts
-- the kill credit spell on you.
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (18716,18719) AND `source_type`=0 AND `id`=10;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(18716,0,10,0,62,0,100,0,7759,0,0,0,11,47068,0,0,0,0,0,7,0,0,0,0,0,0,0,'Shadowy Initiate - On Gossip Option 0 Selected - Cast Who Are They: Shadowy Initiate Kill Credit'),
(18719,0,10,0,62,0,100,0,7760,0,0,0,11,47070,0,0,0,0,0,7,0,0,0,0,0,0,0,'Shadowy Advisor - On Gossip Option 0 Selected - Cast Who Are They: Shadowy Advisor Kill Credit');

-- ---------------------------------------------------------------------------------------------
-- Hungry Nether Rays (11093): the ray from the Nether Ray Cage never fed, so no credit. In TDB
-- 8.3.7 a dying Blackwind Warp Chaser 23219 tells rays within 50 yards, and the ray emotes and
-- casts the feed credit spell on its owner. Neither half was in the world dump.
DELETE FROM `smart_scripts` WHERE `entryorguid`=23219 AND `source_type`=0 AND `id`=6;
DELETE FROM `smart_scripts` WHERE `entryorguid`=23439 AND `source_type`=0;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (23219,23439);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23219,0,6,0,6,0,100,512,0,0,0,0,45,1,1,0,0,0,0,9,23439,0,50,0,0,0,0,'Blackwind Warp Chaser - On Just Died - Set Data 1 1 on Hungry Nether Rays'),
(23439,0,0,1,38,0,100,512,1,1,0,0,45,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hungry Nether Ray - On Data Set 1 1 - Set Data 1 0'),
(23439,0,1,2,61,0,100,512,0,0,0,0,11,41427,0,0,0,0,0,23,0,0,0,0,0,0,0,'Hungry Nether Ray - On Data Set 1 1 - Cast Lucille Feed Credit Trigger on owner'),
(23439,0,2,0,61,0,100,512,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Hungry Nether Ray - On Data Set 1 1 - Say Line 0');

-- ---------------------------------------------------------------------------------------------
-- Veil Skith: Darkstone of Terokk (10839): the Rod of Purification makes you cast 38729, whose
-- effect 1 completes the quest. Its conditions named the Darkstone object 185191 for effects 0 AND
-- 2, but effect 2 (target 38, nearby entry) only searches units, so it found nothing and the whole
-- cast failed (same problem as Disrupt Their Reinforcements, 2026_11_25_70). Effect 0 keeps the
-- Darkstone; effect 2 now points at the Terokkar Quest Target 22288 standing on the Darkstone.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=38729;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,38729,0,0,51,0,8,185191,0,0,0,0,'','Rod of Purification - effect 0 activates the Darkstone of Terokk'),
(13,4,38729,0,0,51,0,5,22288,0,0,0,0,'','Rod of Purification - effect 2 targets the Terokkar Quest Target on the Darkstone');

-- ---------------------------------------------------------------------------------------------
-- An Improper Burial (10913): every Slain Auchenai Warrior counted twice (two copies of the
-- credit row), and the corpses vanished after 0.65 s with a placeholder aura. TDB 8.3.7 rows:
-- one credit per corpse, the corpse burns (Burning Corpse 59216) and despawns after 15 s, and a
-- burnt Sha'tar Vindicator releases its Draenei Guardian Spirit (37759).
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (21846,21859) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21846,0,0,1,8,0,100,1,39189,0,0,0,11,59216,0,0,0,0,0,1,0,0,0,0,0,0,0,'Slain Auchenai Warrior - On Spellhit Sha''tari Torch - Cast Burning Corpse'),
(21846,0,1,2,61,0,100,512,0,0,0,0,33,21846,0,0,0,0,0,7,0,0,0,0,0,0,0,'Slain Auchenai Warrior - On Spellhit Sha''tari Torch - Quest Credit ''An Improper Burial'''),
(21846,0,2,0,61,0,100,512,0,0,0,0,41,15000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Slain Auchenai Warrior - On Spellhit Sha''tari Torch - Despawn In 15 s'),
(21859,0,0,1,8,0,100,1,39189,0,0,0,11,59216,0,0,0,0,0,1,0,0,0,0,0,0,0,'Slain Sha''tar Vindicator - On Spellhit Sha''tari Torch - Cast Burning Corpse'),
(21859,0,1,2,61,0,100,512,0,0,0,0,33,21859,0,0,0,0,0,7,0,0,0,0,0,0,0,'Slain Sha''tar Vindicator - On Spellhit Sha''tari Torch - Quest Credit ''An Improper Burial'''),
(21859,0,2,3,61,0,100,512,0,0,0,0,11,37759,0,0,0,0,0,1,0,0,0,0,0,0,0,'Slain Sha''tar Vindicator - On Spellhit Sha''tari Torch - Summon Draenei Guardian Spirit'),
(21859,0,3,0,61,0,100,512,0,0,0,0,41,15000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Slain Sha''tar Vindicator - On Spellhit Sha''tari Torch - Despawn In 15 s');

-- ---------------------------------------------------------------------------------------------
-- Summon-only quest bosses that the world dump also had as permanent spawns (copies of summons
-- caught by the sniffer). Each one is still summoned by its quest, as in TDB 8.3.7, which has none
-- of these spawns:
--   Torgos 18707 (guid 65459): Trachela's Carcass (from Trachela 21515), quest Torgos! 10035/10036
--   Teribus the Cursed 22441 (guid 307686): the Dread Relic with 20 Doom Skulls, Evil Draws Near 10923
--   Terokk 21838 (guid 315423): the Time-Lost Offering at the Ancient Skull Pile, Terokk's Downfall 11073
--     (the Offering is the reward of Adversarial Blood 11885)
--   Reanimated Exarch 22452 (guid 314094): the Auchenai Coffin, The Fallen Exarch 10915
--   Gezzarak 23163 (308373), Darkscreecher Akkarai 23161 (308374), Karrog 23165 (307689),
--   Vakkiz 23162 (315424) and its second entry 23204 (318174): ten Time-Lost Scrolls at a Skull
--   Pile, Adversarial Blood 11885. Guid 308373 also carried two leftover per-guid script rows
--   (Dark Iron Golem summons from another zone); those go too.
-- Kept on purpose: Hai'shulud 22038 and the ten Mature Bone Sifters 22482. Their Fumper summon
-- spells are gone from the 8.3.7 client, so these spawns are the only way to finish Fumping and
-- The Big Bone Worm.
DELETE FROM `creature` WHERE `guid` IN (65459,307686,315423,314094,308373,308374,307689,315424,318174);
DELETE FROM `creature_addon` WHERE `guid` IN (65459,307686,315423,314094,308373,308374,307689,315424,318174);
DELETE FROM `smart_scripts` WHERE `entryorguid`=-308373 AND `source_type`=0;

-- ---------------------------------------------------------------------------------------------
-- Ironjaw 18670 (The Elusive Ironjaw 10022 / Patriarch Ironjaw 10023) had 24 spawns along one
-- path (guids 78249-78272), so two dozen copies of a named boss roamed the forest. TDB 8.3.7 has a
-- single spawn. Keep one (78262) and put it where TDB has it.
DELETE FROM `creature` WHERE `id`=18670 AND `guid` BETWEEN 78249 AND 78272 AND `guid`<>78262;
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 78249 AND 78272 AND `guid`<>78262;
UPDATE `creature` SET `position_x`=-2257.22, `position_y`=3547.44, `position_z`=-21.6101, `orientation`=1.83568, `spawntimesecs`=300, `spawndist`=0, `MovementType`=0 WHERE `guid`=78262;

-- ---------------------------------------------------------------------------------------------
-- Single-source named quest drops to 100% (Four's rule; TDB 8.3.7 has 100 for both).
--   Ironjaw's Pelt 25837 from Ironjaw: 84% (left out of 2026_11_01_03 because of the 24 spawns).
--   Ishaal's Almanac 32523 from Talonpriest Ishaal 23066: 15%. It starts Ishaal's Almanac 11021.
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=18670 AND `Item`=25837;
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=23066 AND `Item`=32523;
