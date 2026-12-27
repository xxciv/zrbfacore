-- Dalaran Visitors: Four 2026-12-26 picked the flight routes of 32596 (guid 735407026, in from the
-- south-east) and 32598 (735407028, in from the south-west) as the ones all visitors should take.
-- The other four fly copies of them, shifted sideways by up to 6 yards in the air and meeting the
-- original line for the last two points so they land on the same spot:
--   32597 and 32602 follow 32596's route (left and right of it), 32600 and 32601 follow 32598's.
-- Each starts at the first point of its route.
DELETE FROM `waypoints` WHERE `entry` IN (32597,32600,32601,32602);
INSERT INTO `waypoints` (`entry`,`pointid`,`position_x`,`position_y`,`position_z`,`point_comment`) VALUES
(32597,1,5858.31,261.39,679.786,'Dalaran Visitor'),
(32597,2,5844.24,294.82,679.055,'Dalaran Visitor'),
(32597,3,5834.01,324.42,677.155,'Dalaran Visitor'),
(32597,4,5821.47,351.60,675.249,'Dalaran Visitor'),
(32597,5,5808.35,377.78,673.138,'Dalaran Visitor'),
(32597,6,5802.00,400.52,670.357,'Dalaran Visitor'),
(32597,7,5800.55,423.25,664.603,'Dalaran Visitor'),
(32597,8,5800.01,437.57,658.823,'Dalaran Visitor'),
(32602,1,5869.37,266.05,679.786,'Dalaran Visitor'),
(32602,2,5855.38,299.30,679.055,'Dalaran Visitor'),
(32602,3,5843.17,328.44,677.155,'Dalaran Visitor'),
(32602,4,5828.55,355.31,675.249,'Dalaran Visitor'),
(32602,5,5813.81,380.26,673.138,'Dalaran Visitor'),
(32602,6,5804.92,401.21,670.357,'Dalaran Visitor'),
(32602,7,5800.55,423.25,664.603,'Dalaran Visitor'),
(32602,8,5800.01,437.57,658.823,'Dalaran Visitor'),
(32600,1,5723.72,219.67,682.970,'Dalaran Visitor'),
(32600,2,5734.46,253.13,681.958,'Dalaran Visitor'),
(32600,3,5751.68,296.23,679.579,'Dalaran Visitor'),
(32600,4,5795.68,351.94,674.791,'Dalaran Visitor'),
(32600,5,5810.94,374.56,672.240,'Dalaran Visitor'),
(32600,6,5821.14,398.38,668.902,'Dalaran Visitor'),
(32600,7,5820.71,418.57,664.116,'Dalaran Visitor'),
(32600,8,5811.20,432.38,658.771,'Dalaran Visitor'),
(32601,1,5735.14,216.01,682.970,'Dalaran Visitor'),
(32601,2,5745.78,249.17,681.958,'Dalaran Visitor'),
(32601,3,5760.26,291.11,679.579,'Dalaran Visitor'),
(32601,4,5802.16,347.24,674.791,'Dalaran Visitor'),
(32601,5,5816.34,371.93,672.240,'Dalaran Visitor'),
(32601,6,5824.10,397.92,668.902,'Dalaran Visitor'),
(32601,7,5820.71,418.57,664.116,'Dalaran Visitor'),
(32601,8,5811.20,432.38,658.771,'Dalaran Visitor');
UPDATE `creature` SET `position_x`=5858.31,`position_y`=261.39,`position_z`=679.786,`orientation`=1.9691 WHERE `guid`=735407027 AND `id`=32597;
UPDATE `creature` SET `position_x`=5869.37,`position_y`=266.05,`position_z`=679.786,`orientation`=1.9691 WHERE `guid`=735407031 AND `id`=32602;
UPDATE `creature` SET `position_x`=5723.72,`position_y`=219.67,`position_z`=682.970,`orientation`=1.2602 WHERE `guid`=735407029 AND `id`=32600;
UPDATE `creature` SET `position_x`=5735.14,`position_y`=216.01,`position_z`=682.970,`orientation`=1.2603 WHERE `guid`=735407030 AND `id`=32601;
UPDATE `smart_scripts` SET `event_param1`=8 WHERE `entryorguid` IN (32597,32600,32601,32602) AND `source_type`=0 AND `id`=4 AND `event_type`=40;
SELECT `entry`,COUNT(*) AS points FROM `waypoints` WHERE `entry` IN (32596,32597,32598,32600,32601,32602) GROUP BY `entry`;
