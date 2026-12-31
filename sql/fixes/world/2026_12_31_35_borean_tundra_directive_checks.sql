-- World fixes: Borean Tundra directive checks (Wayfarer W1, W3, W3b, W8), 2026-12-31. Run after 2026_12_31_31.
-- Safe to run twice (absolute values; the SAI row is DELETE then INSERT).

-- W3b: real objects the dump marked as invisible triggers (flags_extra 0x80 = trigger model 11686, players see nothing).
-- TDB 8.3.7 has no trigger flag on them: the three Valiance Keep Drill Dummies the footmen practise on (TDB also has
-- them immune to players) and Bess the cow. InhabitType to TDB's ground value so they stand on the ground once visible.
UPDATE `creature_template` SET `flags_extra`=`flags_extra`&~128,`unit_flags`=`unit_flags`|256,`InhabitType`=3 WHERE `entry`=25297;
UPDATE `creature_template` SET `flags_extra`=`flags_extra`&~128,`InhabitType`=3 WHERE `entry`=26098;

-- W1: InhabitType to TDB 8.3.7 where ours could not fly but TDB's can (the NPC slid or dropped between its air path points)
-- or ours was fly-only where TDB walks (wandering birds and spiders hovered and jittered in the air):
-- Warsong Wind Rider, Spirit of the North, Warmages Moran/Preston/Austin/Archus (4 = fly);
-- Scourge Plague Spreader, Bloodspore Moth, Kvaldir Mistweaver, Fizzcrank Bomber, Carrion Condor (7 = walk, swim, fly);
-- Nerub'ar Corpse Harvester (5 = walk, fly); Oiled Fledgeling and Oil-covered Hawk (3 = walk, swim: oil-soaked, grounded).
UPDATE `creature_template` SET `InhabitType`=4 WHERE `entry` IN (25286,25711,25727,25732,25733,27888);
UPDATE `creature_template` SET `InhabitType`=7 WHERE `entry` IN (25349,25464,25479,25765,26174);
UPDATE `creature_template` SET `InhabitType`=5 WHERE `entry`=25445;
UPDATE `creature_template` SET `InhabitType`=3 WHERE `entry` IN (25748,25817);

-- W3: Loot Crazed Poachers cast Stealth out of combat and never dropped it once fighting (players fought an invisible
-- poacher). TDB removes it in combat; add the same on aggro.
DELETE FROM `smart_scripts` WHERE `entryorguid`=25806 AND `source_type`=0 AND `id`=2;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25806,0,2,0,4,0,100,0,0,0,0,0,0,'',28,34189,0,0,0,0,0,1,0,0,0,0,0,0,0,'Loot Crazed Poacher - On Aggro - Remove Aura ''Stealth''');

-- W8: still spawns sunk into the ground on the TDB height; AzerothCore has them 0.4-0.7 yd higher. Raised to AC's height:
-- two Nerub'ar Victim cocoons, an Unliving Swine and a Winterfin Shorestriker (the last two are new spawns from _31).
UPDATE `creature` SET `position_z`=39.0515 WHERE `guid`=95352 AND `id`=25284;
UPDATE `creature` SET `position_z`=54.6921 WHERE `guid`=95362 AND `id`=25284;
UPDATE `creature` SET `position_z`=66.8733 WHERE `guid`=735408056 AND `id`=25600;
UPDATE `creature` SET `position_z`=-116.495 WHERE `guid`=735407387 AND `id`=25215;

-- check
SELECT COUNT(*) AS `hidden_objects` FROM `creature_template` WHERE `entry` IN (25297,26098) AND `flags_extra`&128;
SELECT COUNT(*) AS `inhabit_as_tdb` FROM `creature_template` WHERE (`entry` IN (25286,25711,25727,25732,25733,27888) AND `InhabitType`=4) OR (`entry` IN (25349,25464,25479,25765,26174) AND `InhabitType`=7) OR (`entry`=25445 AND `InhabitType`=5) OR (`entry` IN (25748,25817,25297,26098) AND `InhabitType`=3);
SELECT COUNT(*) AS `poacher_unstealth` FROM `smart_scripts` WHERE `entryorguid`=25806 AND `source_type`=0 AND `event_type`=4 AND `action_type`=28;
SELECT COUNT(*) AS `raised` FROM `creature` WHERE (`guid`=95352 AND ABS(`position_z`-39.0515)<0.01) OR (`guid`=95362 AND ABS(`position_z`-54.6921)<0.01) OR (`guid`=735408056 AND ABS(`position_z`-66.8733)<0.01) OR (`guid`=735407387 AND ABS(`position_z`+116.495)<0.01);
