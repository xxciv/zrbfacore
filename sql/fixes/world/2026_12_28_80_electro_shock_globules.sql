-- Electro-Shock Goodness! (10411, Netherstorm): killing a Void Waste 20778 or Seeping Sludge 20501 summoned its
-- globules (20805 / 20806, 30 of each needed) with summon type 4 (despawn out of combat) and a 0 ms timer, so they
-- vanished on the spot. Our dump scripts also carried duplicate row ids. TDB breaks the slimes with the
-- Electro-Shock proc of Navuud's Concoction, but its summon spells 35687/35688 are not in the 8.3.7 client.
-- Kept our death trigger (works without the proc) and its 4 globules per slime, now staying 60 s out of combat
-- at the slime's corpse, with TDB's emote; TDB's combat rows (Toxic Burst, Seeping Split at 50%) copied.
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (20778,20501) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20778,0,0,0,0,0,100,0,2000,6000,7000,10000,0,'',11,36519,32,0,0,0,0,5,0,0,0,0,0,0,0,'Void Waste - In Combat - Cast Toxic Burst'),
(20778,0,1,2,6,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Void Waste - On Death - Emote Breaks Down Into Globules'),
(20778,0,2,3,61,0,100,0,0,0,0,0,0,'',12,20805,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Void Waste - On Death - Summon Void Waste Globule'),
(20778,0,3,4,61,0,100,0,0,0,0,0,0,'',12,20805,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Void Waste - On Death - Summon Void Waste Globule'),
(20778,0,4,5,61,0,100,0,0,0,0,0,0,'',12,20805,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Void Waste - On Death - Summon Void Waste Globule'),
(20778,0,5,0,61,0,100,0,0,0,0,0,0,'',12,20805,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Void Waste - On Death - Summon Void Waste Globule'),
(20501,0,0,1,2,0,100,0,0,50,30000,45000,0,'',11,36465,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seeping Sludge - Between 0-50% Health - Cast Seeping Split'),
(20501,0,1,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seeping Sludge - Between 0-50% Health - Emote Split'),
(20501,0,2,3,6,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Seeping Sludge - On Death - Emote Breaks Down Into Globules'),
(20501,0,3,4,61,0,100,0,0,0,0,0,0,'',12,20806,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Seeping Sludge - On Death - Summon Seeping Sludge Globule'),
(20501,0,4,5,61,0,100,0,0,0,0,0,0,'',12,20806,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Seeping Sludge - On Death - Summon Seeping Sludge Globule'),
(20501,0,5,6,61,0,100,0,0,0,0,0,0,'',12,20806,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Seeping Sludge - On Death - Summon Seeping Sludge Globule'),
(20501,0,6,0,61,0,100,0,0,0,0,0,0,'',12,20806,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Seeping Sludge - On Death - Summon Seeping Sludge Globule');

SELECT 'electro_shock_globules' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (20778,20501) AND `source_type`=0 AND `action_type`=12 AND `action_param3`=60000) AS `summon_rows`,
 (SELECT COUNT(*) - COUNT(DISTINCT `entryorguid`,`id`) FROM `smart_scripts` WHERE `entryorguid` IN (20778,20501) AND `source_type`=0) AS `duplicate_ids`;
