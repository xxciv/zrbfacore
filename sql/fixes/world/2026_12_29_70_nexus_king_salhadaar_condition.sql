-- Nexus-King Salhadaar (10408): _28_84's wake condition checked ConditionTarget 0 (the invoker). An out-of-combat timer
-- has no invoker, so the condition always failed and he never woke. ConditionTarget 1 = Salhadaar himself (as AC).
UPDATE `conditions` SET `ConditionTarget`=1
 WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=1 AND `SourceEntry`=20454 AND `SourceId`=0 AND `ConditionTypeOrReference`=29;

SELECT 'salhadaar_condition' AS `check`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `NegativeCondition`
 FROM `conditions` WHERE `SourceTypeOrReferenceId`=22 AND `SourceGroup`=1 AND `SourceEntry`=20454;
