-- To Catch A Thistlehead (10570), Shadowmoon Valley.
-- Planting Bundle of Bloodthistle (37062) summons the bundle object 184798 AND sends event 13888, which summons Envoy
-- Icarius 21409 and Blood Lord Zarath 21410. Our dump's bundle script summoned both of them a second time on spawn,
-- so two envoys and two Zaraths came. Bundle script replaced by TDB 8.3.7's (it only reacts to Icarius picking it up).
-- Safe to run twice.

DELETE FROM `smart_scripts` WHERE `entryorguid`=184798 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(184798,1,0,0,38,0,100,0,3,3,0,0,0,'',44,170,1,0,0,0,0,1,0,0,0,0,0,0,0,'Bundle of Bloodthistle - On Data Set 3 3 - Set Phase 170');

SELECT 'thistlehead' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=184798 AND `source_type`=1) AS `bundle_rows_1`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=1 AND `action_type`=12 AND `action_param1` IN (21409,21410)) AS `extra_summons_0`;
