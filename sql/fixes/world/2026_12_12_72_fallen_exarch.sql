-- The Fallen Exarch 10915 (Four, 2026-12-12).
-- 1) Reanimated Exarch 22452: our dump has a plain combat script, so he attacks the moment the
--    Auchenai Coffin summons him and never speaks. TDB 8.3.7: he rises unattackable (768), takes his
--    form, says "You have brought me back too soon!...", buffs, then attacks the nearest player.
--    Copied TDB's template flags and SAI. (The static Reanimated Exarch 314094 was already removed
--    in 2026_12_08_71.)
-- 2) Greatfather Aldrimus 19698 (starts Everything Will Be Alright 29595, the Auchenai Crypts quest)
--    stood up top beside the coffin; he is not part of The Fallen Exarch. TDB has him down in the Ring
--    of Observance by the Auchenai Crypts entrance. Moved there (guid 84743 kept).
-- The "fire" on the coffin is Ethereal Particles 184807, a spell focus TDB has on the same spot: left as is.

UPDATE `creature_template` SET `unit_flags`=768 WHERE `entry`=22452;

DELETE FROM `smart_scripts` WHERE `entryorguid`=22452 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2245200 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22452,0,0,0,63,0,100,0,0,0,0,0,80,2245200,2,0,0,0,0,1,0,0,0,0,0,0,0,'Reanimated Exarch - Just created - Run action list'),
(22452,0,1,0,0,0,100,1,2000,2000,0,0,11,8258,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reanimated Exarch - In Combat - Cast Devotion Aura'),
(2245200,9,0,0,0,0,100,0,0,0,0,0,3,0,21024,0,0,0,0,1,0,0,0,0,0,0,0,'Reanimated Exarch - Action list - Morph'),
(2245200,9,1,0,0,0,100,0,1000,1000,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reanimated Exarch - Action list - Say Line 0'),
(2245200,9,2,0,0,0,100,0,3000,3000,0,0,11,36004,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reanimated Exarch - Action list - Cast Power Word: Fortitude'),
(2245200,9,3,0,0,0,100,0,3000,3000,0,0,66,0,0,0,0,0,0,8,0,0,0,0,0,0,4.72,'Reanimated Exarch - Action list - Set Orientation'),
(2245200,9,4,0,0,0,100,0,1000,1000,0,0,19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reanimated Exarch - Action list - Remove Unit Flags 768'),
(2245200,9,5,0,0,0,100,0,500,500,0,0,49,0,0,0,0,0,0,21,40,0,0,0,0,0,0,'Reanimated Exarch - Action list - Attack Closest Player');

UPDATE `creature` SET `position_x`=-3345.28,`position_y`=5189.06,`position_z`=-100.966,`orientation`=5.77704 WHERE `guid`=84743 AND `id`=19698;
