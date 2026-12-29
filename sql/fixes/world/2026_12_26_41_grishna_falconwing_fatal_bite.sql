-- Grishna Falconwing 19988 (Grishnath, Blade's Edge): Four 2026-12-26 took "Fatal Bite hit You 2,517"
-- from her every few seconds. Her script (TDB 8.3.7, imported for the quest pass) casts Wild Wrath
-- 37587 on her current target every 10-11 s. In the 8.3.7 client Wild Wrath also force-casts
-- Fatal Bite 16495 (effect 9, target enemy), so every cast became a 2.5k bite on the player.
-- Her listed ability is Bestial Wrath on her pet (the Grishna Raven 20327 she summons with
-- Grishna Kaliri 35109). Now she casts the creature Bestial Wrath 38371 (pet +50% damage, larger,
-- immune to control; no Fatal Bite) on her raven every 30-35 s, like TDB's Coilfang Beast-Tamer
-- does with 38484. The on-death Understanding Ravenspeech row for the quest stays as it is.
UPDATE `smart_scripts` SET `event_type`=0,`event_param1`=5000,`event_param2`=8000,`event_param3`=30000,`event_param4`=35000,
  `action_param1`=38371,`target_type`=1,`comment`='Grishna Falconwing - In Combat - Cast Bestial Wrath on her Grishna Raven'
  WHERE `entryorguid`=19988 AND `source_type`=0 AND `action_type`=11 AND `action_param1` IN (37587,38371);
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=38371;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,7,38371,0,0,31,0,3,20327,0,0,0,0,'','Bestial Wrath - target Grishna Raven');
SELECT
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=19988 AND `action_param1`=37587 AND `action_type`=11) AS falconwing_wild_wrath,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=19988 AND `action_param1`=38371) AS bestial_wrath_rows;
