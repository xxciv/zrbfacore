-- Test Flight chain, follow-up to _86 (Four, 2026-12-18, screen recording): the teleport in _86 moved the player off
-- the spot the cannon cog had placed them and into nearby geometry. Four: the player must keep their x,y,z and only
-- the direction should change. Players can't be turned in place from SmartAI, so instead the launch is aimed:
-- Soaring (effect 98 KNOCK_BACK) pushes the target AWAY from the caster when caster != target
-- (Spell::EffectKnockBack -> Unit::KnockbackFrom(caster x,y)). Each list now summons an invisible stalker
-- (Exodar Invisible Stalker 18814: trigger, faction 35, no script, none spawned in Blade's Edge) 2 yd behind the
-- player on the line away from the landing area, and that stalker casts Soaring on the player (cross-cast, picked as
-- the nearest 18814 to Rally). Player position and facing are untouched. Replaces _86's teleport rows 5-7.
DELETE FROM `smart_scripts` WHERE `entryorguid`=2146100 AND `source_type`=9 AND `id` IN (5,6,7);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2146100,9,5,0,0,0,100,0,3000,3000,0,0,0,'',12,18814,3,60000,0,0,0,7,0,0,0,0.899,-1.787,0,0,'Test Flight: The Zephyrium Capacitorium - Summon aiming stalker 2 yd behind invoker, away from R-3D0 on Jagged Ridge'),
(2146100,9,6,0,0,0,100,0,500,500,0,0,0,'',86,37910,2,19,18814,30,0,7,0,0,0,0,0,0,0,'Test Flight: The Zephyrium Capacitorium - Aiming stalker casts Soaring on invoker (launch away from stalker)'),
(2146100,9,7,0,0,0,100,0,0,0,0,0,0,'',85,37108,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: The Zephyrium Capacitorium - Invoker Cast Zephyrium Charged');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2167561 AND `source_type`=9 AND `id` IN (5,6,7);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2167561,9,5,0,0,0,100,0,3000,3000,0,0,0,'',12,18814,3,60000,0,0,0,7,0,0,0,1.452,1.376,0,0,'Test Flight: The Singing Ridge - Summon aiming stalker 2 yd behind invoker, away from the Singing Ridge'),
(2167561,9,6,0,0,0,100,0,500,500,0,0,0,'',86,37962,2,19,18814,30,0,7,0,0,0,0,0,0,0,'Test Flight: The Singing Ridge - Aiming stalker casts Soaring on invoker (launch away from stalker)'),
(2167561,9,7,0,0,0,100,0,0,0,0,0,0,'',85,37108,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: The Singing Ridge - Invoker Cast Zephyrium Charged');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2189022 AND `source_type`=9 AND `id` IN (5,6,7);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2189022,9,5,0,0,0,100,0,3000,3000,0,0,0,'',12,18814,3,60000,0,0,0,7,0,0,0,-1.867,0.718,0,0,'Test Flight: Razaan''s Landing - Summon aiming stalker 2 yd behind invoker, away from Razaan''s Landing'),
(2189022,9,6,0,0,0,100,0,500,500,0,0,0,'',86,36812,2,19,18814,30,0,7,0,0,0,0,0,0,0,'Test Flight: Razaan''s Landing - Aiming stalker casts Soaring on invoker (launch away from stalker)'),
(2189022,9,7,0,0,0,100,0,0,0,0,0,0,'',85,37108,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: Razaan''s Landing - Invoker Cast Zephyrium Charged');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2210483 AND `source_type`=9 AND `id` IN (5,6,7);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2210483,9,5,0,0,0,100,0,3000,3000,0,0,0,'',12,18814,3,60000,0,0,0,7,0,0,0,-1.993,0.17,0,0,'Test Flight: Ruuan Weald - Summon aiming stalker 2 yd behind invoker, away from Evergrove (Ruuan Weald)'),
(2210483,9,6,0,0,0,100,0,500,500,0,0,0,'',86,37968,2,19,18814,30,0,7,0,0,0,0,0,0,0,'Test Flight: Ruuan Weald - Aiming stalker casts Soaring on invoker (launch away from stalker)'),
(2210483,9,7,0,0,0,100,0,0,0,0,0,0,'',85,37108,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: Ruuan Weald - Invoker Cast Zephyrium Charged');
