-- Gaining the Advantage 11875 (Four, 2026-12-12; chain rule "nothing out of order").
-- TDB 8.3.7 offers it only to Master gatherers: spell 29354 Mining / 32678 Skinning / 28695 Herb Gathering.
-- Journeyman checked: nothing on our server teaches those rank spells any more (2026_11_29_80 removed the
-- rank rows, as BfA), so copying TDB would hide the quest from everyone. Same intent with the BfA skill
-- lines instead: Outland Herbalism 2555, Outland Mining 2571 or Outland Skinning 2563 (any rank), OR'd.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=19 AND `SourceGroup`=0 AND `SourceEntry`=11875;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(19,0,11875,0,0,7,0,2571,1,0,0,0,0,'','Gaining the Advantage requires Outland Mining'),
(19,0,11875,0,1,7,0,2563,1,0,0,0,0,'','Gaining the Advantage requires Outland Skinning OR'),
(19,0,11875,0,2,7,0,2555,1,0,0,0,0,'','Gaining the Advantage requires Outland Herbalism OR');
