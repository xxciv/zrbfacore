-- World fixes: Sauranok the Mystic at the Zeppelin Tower only while you're on Traitor's Bait (2026-11-30)
-- Four (after 2026_11_30_31): "Sauranok the Mystic now is just lingering in front of the second Zepplin tower, and
--   attacks players on sight."
-- Found: this Sauranok (44120, guid 372907) is the unmasked traitor, the kill target of Traitor's Bait (26830). With
--   the dump's spawn script gone he no longer fights the guards, but he is a hostile mob (faction 2147) standing by
--   the tower all the time. TDB 8.3.7 spawns him there for everyone too; the friendly Sauranok in Grommash Hold
--   (42637) is a separate creature and is not touched.
-- Changed: he is in a new phase 320 that Orgrimmar gives while Traitor's Bait is taken or completed (not after it
--   is turned in), with phase 169 next to it so every other spawn stays visible. Nothing is deleted.
-- Safe to run twice.

UPDATE `creature` SET `PhaseId`=320, `PhaseGroup`=0 WHERE `guid`=372907 AND `id`=44120;
DELETE FROM `phase_area` WHERE `AreaId`=1637 AND `PhaseId` IN (169,320);
INSERT INTO `phase_area` (`AreaId`,`PhaseId`,`Comment`) VALUES
(1637,169,'Orgrimmar - default phase next to quest phases'),
(1637,320,'Orgrimmar - Sauranok the Mystic at the Zeppelin Tower while on Traitor''s Bait');
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceGroup`=320 AND `SourceEntry`=1637;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(26,320,1637,0,0,47,0,26830,10,0,0,0,0,'','Sauranok the Mystic (44120) - Traitor''s Bait (26830) taken or completed');

-- Summary: expect 320 2 1
SELECT (SELECT `PhaseId` FROM `creature` WHERE `guid`=372907) AS `phase`,
       (SELECT COUNT(*) FROM `phase_area` WHERE `AreaId`=1637) AS `phase_rows`,
       (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId`=26 AND `SourceGroup`=320) AS `conditions`;
