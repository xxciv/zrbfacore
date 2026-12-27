-- Conditions "quest taken" (type 9 = status INCOMPLETE) on quests with no objectives.
-- Such a quest is COMPLETE the moment it is accepted (Player::CanCompleteQuest has nothing to check),
-- unless quest_template_addon.SpecialFlags has 2 (exploration/event), so a type 9 check is never true
-- (and a negated one is always true). Found on Felsworn Gas Mask (10819): Antelarion's replacement mask option never showed.
-- Replaced by type 47 (quest state) mask 10 = incomplete | complete, which is what "has the quest in the log" means.
-- Quests with SpecialFlags 2 (Test Flight, Dirty Larry, ...) really are incomplete until their event and are left alone.
-- Rows (14 on 12 quests):
--   15/8523    Felsworn Gas Mask 10819        Wildlord Antelarion: replacement gas mask option (also in 2026_12_26_84 on the BEM PR)
--   15/8081    Arelion's Secret 10286         gossip option 0
--   15/9045    Street "Cred" 11509            Lou the Cabin Boy gossip option
--   18/32790   The Keeper's Favor 13073       spellclick 57654 (else group 2)
--   19/13226+7 Honor Above All Else 13036     Judgment Day Comes! (A/H) only while 13036 is NOT in the log (negated)
--   19/13308   Orgrim's Hammer 13224 / The Skybreaker 13225   Mind Tricks needs one of them in the log
--   22/49337   Beyond the Graves 25089        SAI event, negated
--   22/127980  Valley of Sorrows 48987        SAI event
--   22/2002001 Rumors of Exile 47314          SAI action list
--   22/1547+8  Escaped From Gilneas 24992     SAI events, negated
--   26/176     The Lich King's Command 12800  phase 176 area 4298
-- No type 47 row with the same key exists, so the primary key stays unique.
UPDATE conditions SET ConditionTypeOrReference=47, ConditionValue2=10
  WHERE ConditionTypeOrReference=9 AND ConditionValue2=0 AND ConditionValue3=0
    AND ConditionValue1 IN (10819,10286,11509,13073,13036,13224,13225,25089,48987,47314,24992,12800);

SELECT COUNT(*) AS objectiveless_taken_conditions_left
  FROM conditions c
  LEFT JOIN quest_template_addon a ON a.ID=c.ConditionValue1
  WHERE c.ConditionTypeOrReference=9
    AND EXISTS (SELECT 1 FROM quest_template q WHERE q.ID=c.ConditionValue1)
    AND NOT EXISTS (SELECT 1 FROM quest_objectives o WHERE o.QuestID=c.ConditionValue1)
    AND COALESCE(a.SpecialFlags,0) & 2 = 0;
