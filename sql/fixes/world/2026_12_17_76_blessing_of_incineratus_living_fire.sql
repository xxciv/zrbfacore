-- Blessing of Incineratus 9805 (Four, 2026-12-17): Living Fire (item 24467, spell 31927) said "You have no
-- target" at every Windyreed hut.
-- 31927: effect 0 = activate a nearby GAMEOBJECT (target 40), effect 1 = dummy on a nearby CREATURE
-- (target 38; the 4 Windyreed Quest Credit bunnies, whose SmartAI burns the hut and gives credit).
-- The conditions (TDB 8.3.7 the same) used effect mask 3 with creature-only checks, so effect 0 could
-- never find its gameobject and the whole cast failed. Creature checks now on effect 1 only (mask 2);
-- effect 0 gets the hut spell-focus object TEMP Windyreed Hut 300077, which stands on each bunny.
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=31927;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,31927,0,0,31,0,5,300077,0,0,0,0,'','Living Fire: effect 0 on Windyreed Hut focus object'),
(13,2,31927,0,0,31,0,3,18110,0,0,0,0,'','Living Fire: Windyreed Quest Credit (Big Hut)'),
(13,2,31927,0,1,31,0,3,18142,0,0,0,0,'','Living Fire: Windyreed Quest Credit (Hut 01)'),
(13,2,31927,0,2,31,0,3,18143,0,0,0,0,'','Living Fire: Windyreed Quest Credit (Hut 02)'),
(13,2,31927,0,3,31,0,3,18144,0,0,0,0,'','Living Fire: Windyreed Quest Credit (Hut 03)');
