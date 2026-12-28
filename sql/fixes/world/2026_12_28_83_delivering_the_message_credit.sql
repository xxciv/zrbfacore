-- Delivering the Message (10406): _82's credit row used target 18 with the range in the wrong field.
-- In this core target 18 (PLAYER_DISTANCE) takes maxDist in target_param1; _82 left it 0, so nobody got credit.
-- Now every player within 40 yd of the Demolitionist at his last stop gets the event credit.
UPDATE `smart_scripts` SET `target_type`=18, `target_param1`=40, `target_param2`=0, `target_param3`=0
 WHERE `entryorguid`=20802 AND `source_type`=0 AND `id`=10 AND `action_type`=15;

SELECT 'delivering_the_message_credit' AS `check`, `target_type`, `target_param1`, `target_param2`
 FROM `smart_scripts` WHERE `entryorguid`=20802 AND `source_type`=0 AND `id`=10;
