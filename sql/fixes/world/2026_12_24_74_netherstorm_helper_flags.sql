-- Netherstorm: directive checks added 2026-12-24 after Ogri'la (helper bunny flags, empty AI, layout, C++ text,
-- hard-hitting normal-rank quest targets). Values copied from TDB 8.3.7.
-- Invisible helpers the dump left without TDB's trigger (128) / civilian (2) flags; the hostile ones (factions 12,
-- 114, 954, 1797, 1799) could start fights with players, like Blade's Legion Target did. Empty SmartAI dropped
-- where TDB has none and we have no rows (the core then gives them no AI at all).
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `AIName`='' WHERE `entry` IN (2334,19439,19727,20858);  -- Event Generator 001, Work Mining / Shoot Targets, Arena Event Controller
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `unit_flags`=33554688, `AIName`='' WHERE `entry`=20796;  -- Netherstorm Target
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130 WHERE `entry` IN (20520,20825);  -- Ethereum Prisoners in stasis (keep their banish visual SAI)
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `unit_flags`=`unit_flags`|256 WHERE `entry`=20676;  -- Ethereum Sparring Dummy
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `unit_flags`=33555200, `faction`=35 WHERE `entry` IN (20473,20475,20476);  -- Surveying Markers (Two/Three were hostile 114)
-- Hostile static NPCs TDB keeps out of fights until their event:
-- Kaylaan the Lost 20794 stood hostile (faction 14); TDB friendly civilian.
UPDATE `creature_template` SET `faction`=35, `flags_extra`=`flags_extra`|2 WHERE `entry`=20794;
-- Ethereum Gladiator 20854 (spars with the dummies) attacked players with a dump-only combat script; TDB: faction 1796, immune to players, no script.
UPDATE `creature_template` SET `faction`=1796, `unit_flags`=`unit_flags`|256, `AIName`='' WHERE `entry`=20854;
DELETE FROM `smart_scripts` WHERE `entryorguid`=20854 AND `source_type`=0;
-- Scrapped Fel Reaver 20243 lacked TDB's immune-to-players flag (its script removes it when the Fel Zapper hits),
-- so the hostile wreck could be pulled any time; the dump also had a duplicate first script row. TDB script.
UPDATE `creature_template` SET `unit_flags`=768 WHERE `entry`=20243;
DELETE FROM `smart_scripts` WHERE `entryorguid`=20243 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20243,0,0,1,8,0,100,512,35282,0,0,0,0,'',19,256,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scrapped Fel Reaver - On Spellhit \'Fel Zapper\' - Remove Flags Immune To Players'),
(20243,0,1,2,61,0,100,512,0,0,0,0,0,'',1,0,1000,0,0,0,0,1,0,0,0,0,0,0,0,'Scrapped Fel Reaver - On Spellhit \'Fel Zapper\' - Say Line 0'),
(20243,0,2,0,61,0,100,512,0,0,0,0,0,'',18,131076,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scrapped Fel Reaver - On Spellhit \'Fel Zapper\' - Set Flags Disable Movement & Pacified'),
(20243,0,3,0,0,0,100,0,2000,2000,30000,30000,0,'',12,20287,2,180000,1,0,0,8,0,0,0,2547.08,3982.24,131.39,2.01,'Scrapped Fel Reaver - In Combat - Summon Creature \'Zaxxis Ambusher\''),
(20243,0,4,0,0,0,100,0,17000,17000,45000,45000,0,'',12,20287,2,180000,1,0,0,8,0,0,0,2537.7,3975.96,130.4,1.58,'Scrapped Fel Reaver - In Combat - Summon Creature \'Zaxxis Ambusher\''),
(20243,0,5,0,0,0,100,0,32000,32000,45000,45000,0,'',12,20287,2,180000,1,0,0,8,0,0,0,2506.46,4008.93,133.8,6.19,'Scrapped Fel Reaver - In Combat - Summon Creature \'Zaxxis Ambusher\''),
(20243,0,6,0,0,0,100,0,60000,60000,45000,45000,0,'',12,20287,2,180000,1,0,0,8,0,0,0,2537.3,4027.11,135.5,4.3,'Scrapped Fel Reaver - In Combat - Summon Creature \'Zaxxis Ambusher\''),
(20243,0,7,0,6,0,100,512,0,0,0,0,0,'',51,0,0,0,0,0,0,9,20287,0,150,0,0,0,0,'Scrapped Fel Reaver - On Just Died - Kill Target'),
(20243,0,8,0,7,0,100,512,0,0,0,0,0,'',51,0,0,0,0,0,0,9,20287,0,150,0,0,0,0,'Scrapped Fel Reaver - On Evade - Kill Target');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=20243 AND `ScriptName`='';
SELECT `entry`, `name`, `faction`, `unit_flags`, `flags_extra`, `AIName` FROM `creature_template` WHERE `entry` IN (2334,19439,19727,20858,20796,20520,20825,20676,20473,20475,20476,20794,20854,20243);
