-- What Came First, the Drake or the Egg? 10609 (Four, 2026-12-18): opening a Nether Drake Egg 184867 hatched nothing,
-- and Nether Whelps 20021 already stood next to the eggs. The egg's own hatch spell (Data10 37639) is not in the
-- 8.3.7 client, so nothing hatched; TDB 8.3.7 has no static whelps (they hatch), our 33 are sniffed leftovers.
-- Now opening an egg (quest 10609 needed, as before) hatches a Nether Whelp at the egg that goes for the opener;
-- it stays 5 minutes or until its corpse is gone, so it can be modulated, killed and looted. Standing whelps are removed separately in _79, after this is confirmed.
-- (The egg's linked trap still summons its Nether Drake Egg Bunny 21814 as in TDB; that bunny does nothing new.)
DELETE FROM `smart_scripts` WHERE `entryorguid`=184867 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184867,1,0,0,64,0,100,0,1,0,0,0,0,'',12,20021,2,300000,1,0,0,1,0,0,0,0,0,0,0,'Nether Drake Egg - On Use - Summon Nether Whelp, attacks opener (egg hatches)');
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184867 AND `ScriptName`='';
