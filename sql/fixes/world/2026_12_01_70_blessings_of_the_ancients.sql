-- Blessings of the Ancients (9785): Ashyen (17900) and Keleth (17901) gave the
-- Mark of Lore / Mark of War buffs but the quest never counted them.
-- Their gossip is handled by the C++ script npcs_ashyen_and_keleth, which casts
-- the mark and then calls TalkedToCreature. That only credits "talk to"
-- objectives, and 9785's objectives are kill-credit type (17900 / 17901), so
-- nothing counted. The SmartAI gossip rows that would have given the credit
-- never run, because the C++ script answers the gossip first.
-- Fix: credit the player when the ancient's mark spell lands on them (any of
-- the four reputation ranks).
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (17900,17901) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(17900,0,0,0,31,0,100,0,31808,0,0,0,0,'',33,17900,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ashyen - On Mark of Lore (Friendly) Hit Target - Quest Credit'),
(17900,0,1,0,31,0,100,0,31810,0,0,0,0,'',33,17900,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ashyen - On Mark of Lore (Honored) Hit Target - Quest Credit'),
(17900,0,2,0,31,0,100,0,31811,0,0,0,0,'',33,17900,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ashyen - On Mark of Lore (Revered) Hit Target - Quest Credit'),
(17900,0,3,0,31,0,100,0,31815,0,0,0,0,'',33,17900,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ashyen - On Mark of Lore (Exalted) Hit Target - Quest Credit'),
(17901,0,0,0,31,0,100,0,31807,0,0,0,0,'',33,17901,0,0,0,0,0,7,0,0,0,0,0,0,0,'Keleth - On Mark of War (Friendly) Hit Target - Quest Credit'),
(17901,0,1,0,31,0,100,0,31812,0,0,0,0,'',33,17901,0,0,0,0,0,7,0,0,0,0,0,0,0,'Keleth - On Mark of War (Honored) Hit Target - Quest Credit'),
(17901,0,2,0,31,0,100,0,31813,0,0,0,0,'',33,17901,0,0,0,0,0,7,0,0,0,0,0,0,0,'Keleth - On Mark of War (Revered) Hit Target - Quest Credit'),
(17901,0,3,0,31,0,100,0,31814,0,0,0,0,'',33,17901,0,0,0,0,0,7,0,0,0,0,0,0,0,'Keleth - On Mark of War (Exalted) Hit Target - Quest Credit');
