-- Felsworn Gas Mask (10819): Wildlord Antelarion's "The Felsworn Gas Mask was destroyed, do you have another one?"
-- (menu 8523) needed condition 9 (quest taken = incomplete). 10819 has no objectives, so it is complete right after
-- accepting and the option never showed: a lost or expired mask (1 hour duration) could not be replaced.
-- Use condition 47 (quest state) mask 10 = incomplete | complete instead.
UPDATE conditions SET ConditionTypeOrReference=47, ConditionValue2=10,
  Comment='Show gossip if Felsworn Gas Mask quest taken (incomplete or complete)'
  WHERE SourceTypeOrReferenceId=15 AND SourceGroup=8523 AND SourceEntry=0 AND ElseGroup=0
    AND ConditionTypeOrReference=9 AND ConditionValue1=10819;

SELECT ElseGroup, ConditionTypeOrReference AS cond, ConditionValue1, ConditionValue2, NegativeCondition
  FROM conditions WHERE SourceTypeOrReferenceId=15 AND SourceGroup=8523 ORDER BY ElseGroup, ConditionTypeOrReference;
