-- Test Flight chain 10557/10710/10711/10712 (Four, 2026-12-18): every flight landed somewhere random (Scalewing
-- Shelf instead of the Singing Ridge, a fatal fall at Mok'Nathal on Razaan's Landing, nearly the void on Ruuan Weald).
-- The Soaring spells (37910/37962/36812/37968) are plain knockbacks (effect 98) the player casts on themselves, so
-- they launch along the player's facing. The step meant to place the player in the cannon facing the right way,
-- 'Cannon Port Accepted Loc 0' 37908, is a dummy aura in the 8.3.7 client and does nothing, so the direction was
-- wherever the player faced (TDB 8.3.7 has the same gap). Now each flight's list teleports the player onto the
-- Zephyrium Capacitorium (Beam Channel Bunny spot) facing that flight's landing area 1.5 s before the launch.
-- Facings from the cannon: R-3D0 2.037, Singing Ridge 3.9, Razaan's Landing 5.916, Evergrove 6.198 (ranges from the
-- spells' speeds with feather fall match the landing areas; Four's Ruuan flight already flew the right distance).
-- Also: the cannon beam Set Data pointed at TDB guid 74872 / dump guid 73069 (an SMV NPC); ours is 123440.
DELETE FROM `smart_scripts` WHERE `entryorguid`=2146100 AND `source_type`=9 AND `id` IN (5,6,7);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2146100,9,5,0,0,0,100,0,3000,3000,0,0,0,'',62,530,0,0,0,0,0,7,0,0,0,1924.03,5576.05,271.48,2.037,'Test Flight: The Zephyrium Capacitorium - Place invoker in the cannon facing R-3D0 on Jagged Ridge'),
(2146100,9,6,0,0,0,100,0,1500,1500,0,0,0,'',85,37910,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: The Zephyrium Capacitorium - Invoker Cast Soaring'),
(2146100,9,7,0,0,0,100,0,0,0,0,0,0,'',85,37108,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: The Zephyrium Capacitorium - Invoker Cast Zephyrium Charged');
UPDATE `smart_scripts` SET `target_param1`=123440 WHERE `entryorguid`=2146100 AND `source_type`=9 AND `id`=1 AND `action_type`=45 AND `target_type`=10;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2167561 AND `source_type`=9 AND `id` IN (5,6,7);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2167561,9,5,0,0,0,100,0,3000,3000,0,0,0,'',62,530,0,0,0,0,0,7,0,0,0,1924.03,5576.05,271.48,3.9,'Test Flight: The Singing Ridge - Place invoker in the cannon facing the Singing Ridge'),
(2167561,9,6,0,0,0,100,0,1500,1500,0,0,0,'',85,37962,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: The Singing Ridge - Invoker Cast Soaring'),
(2167561,9,7,0,0,0,100,0,0,0,0,0,0,'',85,37108,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: The Singing Ridge - Invoker Cast Zephyrium Charged');
UPDATE `smart_scripts` SET `target_param1`=123440 WHERE `entryorguid`=2167561 AND `source_type`=9 AND `id`=1 AND `action_type`=45 AND `target_type`=10;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2189022 AND `source_type`=9 AND `id` IN (5,6,7);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2189022,9,5,0,0,0,100,0,3000,3000,0,0,0,'',62,530,0,0,0,0,0,7,0,0,0,1924.03,5576.05,271.48,5.916,'Test Flight: Razaan''s Landing - Place invoker in the cannon facing Razaan''s Landing'),
(2189022,9,6,0,0,0,100,0,1500,1500,0,0,0,'',85,36812,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: Razaan''s Landing - Invoker Cast Soaring'),
(2189022,9,7,0,0,0,100,0,0,0,0,0,0,'',85,37108,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: Razaan''s Landing - Invoker Cast Zephyrium Charged');
UPDATE `smart_scripts` SET `target_param1`=123440 WHERE `entryorguid`=2189022 AND `source_type`=9 AND `id`=1 AND `action_type`=45 AND `target_type`=10;
DELETE FROM `smart_scripts` WHERE `entryorguid`=2210483 AND `source_type`=9 AND `id` IN (5,6,7);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2210483,9,5,0,0,0,100,0,3000,3000,0,0,0,'',62,530,0,0,0,0,0,7,0,0,0,1924.03,5576.05,271.48,6.198,'Test Flight: Ruuan Weald - Place invoker in the cannon facing Evergrove (Ruuan Weald)'),
(2210483,9,6,0,0,0,100,0,1500,1500,0,0,0,'',85,37968,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: Ruuan Weald - Invoker Cast Soaring'),
(2210483,9,7,0,0,0,100,0,0,0,0,0,0,'',85,37108,0,0,0,0,0,7,0,0,0,0,0,0,0,'Test Flight: Ruuan Weald - Invoker Cast Zephyrium Charged');
UPDATE `smart_scripts` SET `target_param1`=123440 WHERE `entryorguid`=2210483 AND `source_type`=9 AND `id`=1 AND `action_type`=45 AND `target_type`=10;
