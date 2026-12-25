-- Feast of Winter Veil, custom (Four, 2026-12-25): The Danger Zone ("Shoot down another player's Crashin' Thrashin'
-- Flyer with yours") needs a second player. Like the Practice Racers, Practice Flyers (9510013) sit in Ironforge and
-- Orgrimmar during Winter Veil (game_event 2): shooting one down counts as a Crashin' Thrashin' Flyer (73743) kill
-- (KillCredit1). Needs tools/bfa/winter-veil-flyers.patch (Rocket Attack script).
-- Entry 9510013, guids 975100030-975100037.

-- The flyer's own button: Rocket Attack (148581) was not on its action bar (no creature spells in the dump or TDB).
UPDATE `creature_template` SET `spell1`=148581 WHERE `entry`=73743;

-- Rocket Attack is a dummy cone that hits flyers (conditions for its "cone, entry" target; the script shoots them down).
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=148581;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`, `SourceGroup`, `SourceEntry`, `SourceId`, `ElseGroup`, `ConditionTypeOrReference`, `ConditionTarget`, `ConditionValue1`, `ConditionValue2`, `ConditionValue3`, `NegativeCondition`, `ErrorType`, `ErrorTextId`, `ScriptName`, `Comment`) VALUES
(13,1,148581,0,0,31,0,3,73743,0,0,0,0,'','Rocket Attack: Crashin'' Thrashin'' Flyer'),
(13,1,148581,0,1,31,0,3,9510013,0,0,0,0,'','Rocket Attack: Practice Flyer');
DELETE FROM `spell_script_names` WHERE `spell_id`=148581;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES (148581,'spell_winter_veil_flyer_rocket_attack');

-- Template: copy of the Practice Racer, level 1 (no experience), Flyer model, kill credit as a Crashin' Thrashin' Flyer.
DELETE FROM `creature_template` WHERE `entry`=9510013;
DELETE FROM `creature_template_model` WHERE `CreatureID`=9510013;
DELETE FROM `game_event_creature` WHERE `guid` BETWEEN 975100030 AND 975100037;
DELETE FROM `creature` WHERE `guid` BETWEEN 975100030 AND 975100037;
DROP TEMPORARY TABLE IF EXISTS `zr_tmp_wv`;
CREATE TEMPORARY TABLE `zr_tmp_wv` AS SELECT * FROM `creature_template` WHERE `entry`=9510012;
UPDATE `zr_tmp_wv` SET `entry`=9510013, `name`='Practice Flyer', `subname`='Crashin'' Thrashin''', `KillCredit1`=73743,
  `minlevel`=1, `maxlevel`=1, `type`=9, `unit_class`=1;
INSERT INTO `creature_template` SELECT * FROM `zr_tmp_wv`;
DROP TEMPORARY TABLE IF EXISTS `zr_tmp_wv`;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(9510013,0,51507,1,1,0);

-- Four next to the Practice Racers in each city, wandering a little, back 15 seconds after being shot down.
INSERT INTO `creature` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`modelid`,`equipment_id`,`position_x`,`position_y`,`position_z`,`orientation`,`spawntimesecs`,`spawndist`,`currentwaypoint`,`curhealth`,`curmana`,`MovementType`,`npcflag`,`unit_flags`,`unit_flags2`,`unit_flags3`,`dynamicflags`,`ScriptName`,`VerifiedBuild`) VALUES
(975100030,9510013,0,1537,5719,'0',0,0,0,-1,0,0,-4925.00,-990.00,501.60,0,15,3,0,0,0,1,0,0,0,0,0,'',0),
(975100031,9510013,0,1537,5719,'0',0,0,0,-1,0,0,-4907.00,-990.00,501.60,0,15,3,0,0,0,1,0,0,0,0,0,'',0),
(975100032,9510013,0,1537,5719,'0',0,0,0,-1,0,0,-4933.00,-980.00,501.60,0,15,3,0,0,0,1,0,0,0,0,0,'',0),
(975100033,9510013,0,1537,5719,'0',0,0,0,-1,0,0,-4896.71,-947.04,501.47,0,15,3,0,0,0,1,0,0,0,0,0,'',0),
(975100034,9510013,1,1637,5170,'0',0,0,0,-1,0,0,1579.16,-4363.64,20.71,0,15,3,0,0,0,1,0,0,0,0,0,'',0),
(975100035,9510013,1,1637,5170,'0',0,0,0,-1,0,0,1593.76,-4347.41,21.12,0,15,3,0,0,0,1,0,0,0,0,0,'',0),
(975100036,9510013,1,1637,5170,'0',0,0,0,-1,0,0,1602.21,-4338.62,21.12,0,15,3,0,0,0,1,0,0,0,0,0,'',0),
(975100037,9510013,1,1637,5170,'0',0,0,0,-1,0,0,1566.94,-4382.90,16.55,0,15,3,0,0,0,1,0,0,0,0,0,'',0);
INSERT INTO `game_event_creature` (`eventEntry`,`guid`) VALUES
(2,975100030),(2,975100031),(2,975100032),(2,975100033),(2,975100034),(2,975100035),(2,975100036),(2,975100037);
