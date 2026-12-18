-- What Came First, the Drake or the Egg? 10609 (Four, 2026-12-18): opening a Nether Drake Egg 184867 hatched nothing,
-- and Nether Whelps 20021 already stood next to the eggs. The egg's own hatch spell (Data10 37639) is not in the
-- 8.3.7 client, so nothing hatched; TDB 8.3.7 has no static whelps (they hatch), our 33 are sniffed leftovers.
-- Now opening an egg (quest 10609 needed, as before) hatches a Nether Whelp at the egg that goes for the opener;
-- it stays 5 minutes or until its corpse is gone, so it can be modulated, killed and looted. Static whelps removed.
-- (The egg's linked trap still summons its Nether Drake Egg Bunny 21814 as in TDB; that bunny does nothing new.)
DELETE FROM `smart_scripts` WHERE `entryorguid`=184867 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184867,1,0,0,64,0,100,0,1,0,0,0,0,'',12,20021,2,300000,1,0,0,1,0,0,0,0,0,0,0,'Nether Drake Egg - On Use - Summon Nether Whelp, attacks opener (egg hatches)');
UPDATE `gameobject_template` SET `AIName`='SmartGameObjectAI' WHERE `entry`=184867 AND `ScriptName`='';
DELETE FROM `creature_addon` WHERE `guid` IN (10656537,10656536,10656535,10656534,10656533,10656532,10656531,10656530,10656529,10656528,10656527,10656526,10656525,10656524,10656523,10656522,10656521,10656520,10656519,10656518,10656517,10656516,10656515,10656514,10656513,10656512,10656511,10656510,373474,373519,373520,373521,373522);
DELETE FROM `creature` WHERE `id`=20021 AND `guid` IN (10656537,10656536,10656535,10656534,10656533,10656532,10656531,10656530,10656529,10656528,10656527,10656526,10656525,10656524,10656523,10656522,10656521,10656520,10656519,10656518,10656517,10656516,10656515,10656514,10656513,10656512,10656511,10656510,373474,373519,373520,373521,373522);
