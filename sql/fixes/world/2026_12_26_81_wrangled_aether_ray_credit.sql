-- Herald 2026-12-26: Wrangle Some Aether Rays! (11065). The wrangled ray (23343) followed the player and
-- vanished at Skyguard Khatie, but gave no credit. The dump script has two rows with id 1 (follow, and a
-- 180 s despawn that leads to the credit row), so the link from the spawn row reached the follow row and
-- the credit row never ran. Now TDB 8.3.7's script (rope channel, follow towards Khatie, credit on spawn),
-- plus ours: despawn after 180 s, and despawn on reaching Khatie. v2 (Four: the ray stood still): the rope
-- channel is cast by the player (invoker), as the dump did; when the ray channels it can't move.
DELETE FROM `smart_scripts` WHERE `entryorguid`=23343 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23343,0,0,1,54,0,100,513,0,0,0,0,0,'',85,40926,3,0,0,0,0,7,0,0,0,0,0,0,0,'Wrangled Aether Ray - On Just Summoned - Invoker Casts Wrangling Rope Channel'),
(23343,0,1,2,61,0,100,512,0,0,0,0,0,'',29,0,0,23335,0,0,0,7,0,0,0,0,0,0,0,'Wrangled Aether Ray - On Just Summoned - Follow Invoker until Skyguard Khatie'),
(23343,0,2,3,61,0,100,512,0,0,0,0,0,'',33,23343,0,0,0,0,0,7,0,0,0,0,0,0,0,'Wrangled Aether Ray - On Just Summoned - Give Kill Credit'),
(23343,0,3,0,61,0,100,512,0,0,0,0,0,'',41,180000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wrangled Aether Ray - On Just Summoned - Despawn In 180 s'),
(23343,0,4,0,65,0,100,0,0,0,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Wrangled Aether Ray - On Follow Complete - Despawn');
SELECT 'wrangled_ray_rows' AS `check`, COUNT(*) AS n, COUNT(DISTINCT `id`) AS ids FROM `smart_scripts` WHERE `entryorguid`=23343 AND `source_type`=0;
