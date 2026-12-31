-- Kindness (10804), Shadowmoon Valley.
-- Placing Rocknail Flayer Carcass (38439) effect 1 picks the NEAREST Mature Netherwing Drake 21648 (target 38, no range
-- limit). The drake script (npc_mature_netherwing_drake, same in TDB and AzerothCore) ignores the carcass while the drake
-- has Has Eaten Recently (38502, 1 minute), so after one feeding the same full drake stays "nearest" and nothing comes
-- for a minute. Added a target condition so the spell picks the nearest drake that is NOT full; a hungry drake then
-- flies in. Small playability change on top of TDB/AC (their condition only names the entry). Safe to run twice.

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceGroup`=2 AND `SourceEntry`=38439 AND `ConditionTypeOrReference`=1 AND `ConditionValue1`=38502;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,2,38439,0,0,1,0,38502,0,0,1,0,0,'','Placing Rocknail Flayer Carcass - target drake must not have Has Eaten Recently');

SELECT 'kindness' AS `check`,
 (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=38439) AS `conds_2`;
