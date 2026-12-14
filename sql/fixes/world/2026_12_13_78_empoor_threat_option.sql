-- By Any Means Necessary 9978 (Terokkar), Herald 2026-12-14. Follow-up to 2026_12_13_74.
-- Found (Four): Empoor showed no threat option, only the quest turn-in.
-- The option's condition was "quest taken" (type 9), which in this core only matches an
-- INCOMPLETE quest. 9978 has no objectives, so it is COMPLETE as soon as it is accepted and the
-- option never showed. Use quest state (type 47) incomplete|complete (mask 2|8 = 10) as TDB 12.1.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=15 AND `SourceGroup`=7704 AND `SourceEntry`=0;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(15,7704,0,0,0,47,0,9978,10,0,0,0,0,'','Empoor - Threat option while By Any Means Necessary is in the log (incomplete or complete)');
