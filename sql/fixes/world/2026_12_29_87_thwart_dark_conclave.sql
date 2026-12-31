-- Thwart the Dark Conclave (10808), Shadowmoon Valley.
-- Ours had only "spellhit 38482 -> credit" on the Summoned Old God 22137 and a static Unguarded Summoning Site
-- (184750, spell focus 1448, 25 yd) floating 18 yd above the lava pit, so the Staff of Parshah only worked from
-- inside the lava, and nothing happened after the credit. TDB 8.3.7 event:
--  * each Dark Conclave Ritualist 22138 channels at the Invis Arakkoa Target and on death sets data 1 1 on the Old God
--    (respawn sets 2 2 = reset);
--  * after all 4 ritualists die the Old God puts the Summoning Site on the ledge by the ritualists
--    (-4161.26, 1985.77, 59.09) for 4 minutes;
--  * the staff then gives credit to the player's group and the Old God casts Infernal Oversoul's Wrath, which kills
--    itself and the Summoning Voidstorm 22146 (conditions as TDB).
-- Ritualists respawn on TDB's 5 minutes, same as the Old God. Safe to run twice.

DELETE FROM `gameobject` WHERE `guid`=43947 AND `id`=184750;
UPDATE `creature` SET `spawntimesecs`=300 WHERE `id`=22138 AND `map`=530;
UPDATE `creature_template` SET `AIName`='SmartAI', `flags_extra`=`flags_extra`|2 WHERE `entry`=22137;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=22138;

DELETE FROM `smart_scripts` WHERE `entryorguid` IN (22137,22138) AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22137,0,1,0,1,8,100,512,0,0,240000,240000,0,'',50,184750,240,0,0,0,0,8,0,0,0,-4161.26,1985.77,59.0944,6.21021,'Summoned Old God - OOC (Phase 4) - Summon Unguarded Summoning Site'),
(22137,0,2,0,38,0,100,512,1,1,0,0,0,'',23,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Old God - On Data Set 1 1 - Increment Phase'),
(22137,0,3,0,38,0,100,512,2,2,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Old God - On Data Set 2 2 - Set Phase 0'),
(22137,0,4,0,11,0,100,512,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Old God - On Spawn - Set Active'),
(22137,0,5,6,8,0,100,512,38482,0,0,0,0,'',33,22137,0,0,0,0,0,16,0,0,0,0,0,0,0,'Summoned Old God - On Spellhit Disrupt Ritual - Give Kill Credit (group)'),
(22137,0,6,7,61,0,100,512,0,0,0,0,0,'',11,37281,0,0,0,0,0,1,0,0,0,0,0,0,0,'Summoned Old God - On Spellhit - Cast Infernal Oversoul''s Wrath'),
(22137,0,7,0,61,0,100,512,0,0,0,0,0,'',41,1000,0,0,0,0,0,19,22146,0,0,0,0,0,0,'Summoned Old God - On Spellhit - Despawn Summoning Voidstorm'),
(22138,0,0,0,1,0,100,1,1000,1000,1000,1000,0,'',11,38469,64,0,0,0,0,19,22139,100,0,0,0,0,0,'Dark Conclave Ritualist - Out of Combat - Cast Dark Conclave Ritualist Channel'),
(22138,0,1,0,6,0,100,512,0,0,0,0,0,'',45,1,1,0,0,0,0,19,22137,100,0,0,0,0,0,'Dark Conclave Ritualist - On Death - Set Data 1 1 on Summoned Old God'),
(22138,0,2,0,11,0,100,512,0,0,0,0,0,'',45,2,2,0,0,0,0,19,22137,100,0,0,0,0,0,'Dark Conclave Ritualist - On Respawn - Set Data 2 2 on Summoned Old God');

DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=37281 AND `SourceGroup`=1 AND `ElseGroup` IN (2,3);
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(13,1,37281,0,2,31,0,3,22137,0,0,0,0,'','Infernal Oversouls Wrath targets Summoned Old God'),
(13,1,37281,0,3,31,0,3,22146,0,0,0,0,'','Infernal Oversouls Wrath targets Summoning Voidstorm');

SELECT 'thwart_dark_conclave' AS `check`,
 (SELECT COUNT(*) FROM `gameobject` WHERE `id`=184750) AS `static_site_0`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (22137,22138) AND `source_type`=0) AS `rows_10`,
 (SELECT COUNT(*) FROM `conditions` WHERE `SourceTypeOrReferenceId`=13 AND `SourceEntry`=37281) AS `wrath_conds_4`;
