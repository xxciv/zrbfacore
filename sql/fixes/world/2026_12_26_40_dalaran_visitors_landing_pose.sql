-- Dalaran Visitors, follow-up from Four's test 2026-12-26:
-- 1. They "swam" through the air after dismounting: Creature::Update calls UpdateMovementFlags on
--    every tick, and for a template that can fly (InhabitType 7) standing on the ground it sets
--    CAN_FLY again, which the client draws as flying/swimming. flags_extra 0x200
--    (NO_MOVE_FLAGS_UPDATE) leaves the movement flags to their script, which turns flight off
--    when they land.
-- 2. All six flew in together after a restart (they all spawn at once). Each now waits out of
--    sight for a random 1-120 seconds after spawning before it flies in.
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|512 WHERE `entry` IN (32596,32597,32598,32600,32601,32602);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (32596,32597,32598,32600,32601,32602) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(32596,0,0,1,25,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Invisible'),
(32596,0,1,2,61,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32596,0,2,3,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32596,0,3,0,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32596,0,4,5,1,0,100,1,1000,120000,0,0,0,'',47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Set Visible'),
(32596,0,5,0,61,0,100,0,0,0,0,0,0,'',53,1,32596,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Start Flight Path'),
(32596,0,6,7,40,0,100,0,8,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32596,0,7,8,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32596,0,8,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script'),
(32597,0,0,1,25,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Invisible'),
(32597,0,1,2,61,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32597,0,2,3,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32597,0,3,0,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32597,0,4,5,1,0,100,1,1000,120000,0,0,0,'',47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Set Visible'),
(32597,0,5,0,61,0,100,0,0,0,0,0,0,'',53,1,32597,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Start Flight Path'),
(32597,0,6,7,40,0,100,0,8,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32597,0,7,8,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32597,0,8,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script'),
(32598,0,0,1,25,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Invisible'),
(32598,0,1,2,61,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32598,0,2,3,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32598,0,3,0,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32598,0,4,5,1,0,100,1,1000,120000,0,0,0,'',47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Set Visible'),
(32598,0,5,0,61,0,100,0,0,0,0,0,0,'',53,1,32598,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Start Flight Path'),
(32598,0,6,7,40,0,100,0,8,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32598,0,7,8,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32598,0,8,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script'),
(32600,0,0,1,25,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Invisible'),
(32600,0,1,2,61,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32600,0,2,3,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32600,0,3,0,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32600,0,4,5,1,0,100,1,1000,120000,0,0,0,'',47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Set Visible'),
(32600,0,5,0,61,0,100,0,0,0,0,0,0,'',53,1,32600,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Start Flight Path'),
(32600,0,6,7,40,0,100,0,8,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32600,0,7,8,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32600,0,8,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script'),
(32601,0,0,1,25,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Invisible'),
(32601,0,1,2,61,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32601,0,2,3,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32601,0,3,0,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32601,0,4,5,1,0,100,1,1000,120000,0,0,0,'',47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Set Visible'),
(32601,0,5,0,61,0,100,0,0,0,0,0,0,'',53,1,32601,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Start Flight Path'),
(32601,0,6,7,40,0,100,0,8,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32601,0,7,8,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32601,0,8,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script'),
(32602,0,0,1,25,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Invisible'),
(32602,0,1,2,61,0,100,0,0,0,0,0,0,'',119,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Can Fly'),
(32602,0,2,3,61,0,100,0,0,0,0,0,0,'',60,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Disable Gravity'),
(32602,0,3,0,61,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Reset - Set Active'),
(32602,0,4,5,1,0,100,1,1000,120000,0,0,0,'',47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Set Visible'),
(32602,0,5,0,61,0,100,0,0,0,0,0,0,'',53,1,32602,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - 1-120 s after Reset - Start Flight Path'),
(32602,0,6,7,40,0,100,0,8,0,0,0,0,'',119,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Set Can Fly Off'),
(32602,0,7,8,61,0,100,0,0,0,0,0,0,'',60,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Enable Gravity'),
(32602,0,8,0,61,0,100,0,0,0,0,0,0,'',80,3259600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Dalaran Visitor - On Last Point - Run Script');
SELECT
  (SELECT COUNT(*) FROM `creature_template` WHERE `entry` IN (32596,32597,32598,32600,32601,32602) AND `flags_extra`&512) AS visitors_script_moved,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (32596,32597,32598,32600,32601,32602) AND `source_type`=0) AS visitor_script_rows;
