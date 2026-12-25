-- Ruthless Cunning 9927 (Four, 2026-12-17): the Warmaul Ogre Banner (item 25552, spell 32307 Plant Warmaul
-- Ogre Banner) landed on the player (who then stood stuck inside it), went onto standing Kil'sorrow, and
-- gave 2 credits for 1 banner.
-- 32307 = summon banner GO 182353 at a nearby creature (target 46) + script effect on that creature
-- (target 38) + event 11669 (kill credit 18388). Both "nearby creature" targets need conditions to know which
-- creature; ours had none, so the banner fell back to the caster's spot and any creature could be hit.
-- Conditions as TDB 8.3.7 (Kil'sorrow Deathsworn 17148, Ritualist 18658, Cultist 17147, Spellbinder 17146,
-- Giselda the Crone 18391), with the target-must-be-dead check on every entry (TDB had it on the Ritualist
-- only; the quest is "drive a banner through each fallen Kil'sorrow").
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=32307;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,3,32307,0,0,31,0,3,17148,0,0,0,0,'','Plant Warmaul Ogre Banner: Kil''sorrow Deathsworn'),
(13,3,32307,0,0,36,0,0,0,0,1,0,0,'','Plant Warmaul Ogre Banner: target dead'),
(13,3,32307,0,1,31,0,3,18658,0,0,0,0,'','Plant Warmaul Ogre Banner: Kil''sorrow Ritualist'),
(13,3,32307,0,1,36,0,0,0,0,1,0,0,'','Plant Warmaul Ogre Banner: target dead'),
(13,3,32307,0,2,31,0,3,17147,0,0,0,0,'','Plant Warmaul Ogre Banner: Kil''sorrow Cultist'),
(13,3,32307,0,2,36,0,0,0,0,1,0,0,'','Plant Warmaul Ogre Banner: target dead'),
(13,3,32307,0,3,31,0,3,17146,0,0,0,0,'','Plant Warmaul Ogre Banner: Kil''sorrow Spellbinder'),
(13,3,32307,0,3,36,0,0,0,0,1,0,0,'','Plant Warmaul Ogre Banner: target dead'),
(13,3,32307,0,4,31,0,3,18391,0,0,0,0,'','Plant Warmaul Ogre Banner: Giselda the Crone'),
(13,3,32307,0,4,36,0,0,0,0,1,0,0,'','Plant Warmaul Ogre Banner: target dead');
-- Dump SAI (ytdb): Cultist/Deathsworn despawned at once when hit by the banner (TDB has none). With no
-- conditions that removed standing orcs; on a corpse it leaves the banner in the air. Removed.
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (17147,17148) AND `source_type`=0 AND `event_type`=8 AND `event_param1`=32307;
