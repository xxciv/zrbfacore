-- Divination: Gorefiend's Armor / Cloak / Truncheon (10634/10635/10636), Shadowmoon Valley.
-- The three form an "all of them" group (ExclusiveGroup -10634) that Teron Gorefiend, I am... (10639/10645) needs.
-- Ours chained them through other group members (Cloak -> Truncheon -> Armor). In this core a prerequisite that sits in
-- an "all of them" group also needs every other member rewarded, including the quest being offered, so after the Cloak
-- nothing more could ever be offered. TDB isn't usable either: Armor needs the Horde Lore and Legend (10633), Cloak the
-- Alliance one (10644), so neither faction can finish all three.
-- Now (as the wiki chain shows): all three are offered together once either Teron Gorefiend - Lore and Legend
-- (10633 Horde / 10644 Alliance) is rewarded. Group -10634 stays. Safe to run twice.

UPDATE `quest_template_addon` SET `PrevQuestID`=0, `NextQuestID`=0 WHERE `ID` IN (10634,10635,10636);

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceEntry` IN (10634,10635,10636);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(19,0,10634,0,0,8,0,10633,0,0,0,0,0,'','Divination: Gorefiend''s Armor - needs Lore and Legend (Horde)'),
(19,0,10634,0,1,8,0,10644,0,0,0,0,0,'','Divination: Gorefiend''s Armor - or Lore and Legend (Alliance)'),
(19,0,10635,0,0,8,0,10633,0,0,0,0,0,'','Divination: Gorefiend''s Cloak - needs Lore and Legend (Horde)'),
(19,0,10635,0,1,8,0,10644,0,0,0,0,0,'','Divination: Gorefiend''s Cloak - or Lore and Legend (Alliance)'),
(19,0,10636,0,0,8,0,10633,0,0,0,0,0,'','Divination: Gorefiend''s Truncheon - needs Lore and Legend (Horde)'),
(19,0,10636,0,1,8,0,10644,0,0,0,0,0,'','Divination: Gorefiend''s Truncheon - or Lore and Legend (Alliance)');

SELECT 'divination' AS `check`,
 (SELECT COUNT(*) FROM `quest_template_addon` WHERE `ID` IN (10634,10635,10636) AND `PrevQuestID`=0 AND `NextQuestID`=0 AND `ExclusiveGroup`=-10634) AS `quests_3`,
 (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceEntry` IN (10634,10635,10636)) AS `conds_6`;
