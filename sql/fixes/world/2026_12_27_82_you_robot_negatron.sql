-- You, Robot (10248): the Scrap Reaver X6000 Controller charms the robot (pet-style control is how the spell works),
-- but Negatron never came. The dump only had a static Negatron standing ~170 yd south at the spot where he is
-- summoned (TDB has him static there too, with no event). Now AzerothCore's event: charming the robot makes
-- Doctor Vomisa summon Negatron, who teleports in, walks up the road to the Proving Grounds (Vomisa yells for help
-- on the way), announces himself, then turns hostile and attacks the robot. When he dies the robot gets the
-- credit for you and your party, falls to pieces and comes back after 2 minutes. AC's Area 52 rampage when you
-- lose is left out; Negatron just stays where he is until he leaves combat for 5 minutes.
-- Guid targets in AC's rows (Vomisa 70967, robot 70975) are TDB guids; ours use nearest-creature targets.

-- Controller only works while the quest is not done and Negatron isn't already out (AzerothCore).
DELETE FROM `conditions` WHERE `SourceTypeOrReferenceId`=17 AND `SourceEntry`=34630;
INSERT INTO `conditions` (`SourceTypeOrReferenceId`,`SourceGroup`,`SourceEntry`,`SourceId`,`ElseGroup`,`ConditionTypeOrReference`,`ConditionTarget`,`ConditionValue1`,`ConditionValue2`,`ConditionValue3`,`NegativeCondition`,`ErrorType`,`ErrorTextId`,`ScriptName`,`Comment`) VALUES
(17,0,34630,0,0,28,0,10248,0,0,1,0,0,'','Scrap Reaver X6000 - only if You, Robot is not complete'),
(17,0,34630,0,0,29,0,19851,200,0,1,0,0,'','Scrap Reaver X6000 - only if Negatron is not out');

-- Scrap Reaver X6000
DELETE FROM `smart_scripts` WHERE `entryorguid`=19849 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19849,0,0,1,8,0,100,513,34630,0,0,0,0,'',45,1,1,0,0,0,0,19,19832,60,0,0,0,0,0,'Scrap Reaver X6000 - On Spellhit Controller - Set Data 1 1 on Doctor Vomisa (summon Negatron)'),
(19849,0,1,0,61,0,100,512,0,0,0,0,0,'',64,1,0,0,0,0,0,16,0,0,0,0,0,0,0,'Scrap Reaver X6000 - Linked - Store Invoker Party'),
(19849,0,2,0,38,0,100,512,1,1,0,0,0,'',80,1984900,2,1,0,0,0,1,0,0,0,0,0,0,0,'Scrap Reaver X6000 - On Data Set 1 1 (Negatron died) - Success list'),
(19849,0,3,0,11,0,100,512,0,0,0,0,0,'',80,1984901,2,1,0,0,0,1,0,0,0,0,0,0,0,'Scrap Reaver X6000 - On Respawn - Reset list');
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry` IN (19849,19832,19851);
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (1984900,1984901) AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1984900,9,0,0,0,0,100,512,0,0,0,0,0,'',33,19851,0,0,0,0,0,12,1,0,0,0,0,0,0,'Scrap Reaver X6000 - List - Quest Credit Negatron (stored party)'),
(1984900,9,1,0,0,0,100,512,10000,10000,0,0,0,'',18,33556488,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scrap Reaver X6000 - List - Set Flags PvP Attackable, Pet In Combat, Not Selectable'),
(1984900,9,2,0,0,0,100,512,0,0,0,0,0,'',103,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scrap Reaver X6000 - List - Root'),
(1984900,9,3,0,0,0,100,512,0,0,0,0,0,'',90,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scrap Reaver X6000 - List - Stand State Dead'),
(1984900,9,4,0,0,0,100,512,200,200,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scrap Reaver X6000 - List - Emote: falls to pieces'),
(1984900,9,5,0,0,0,100,512,0,0,0,0,0,'',41,6000,120,0,0,0,0,1,0,0,0,0,0,0,0,'Scrap Reaver X6000 - List - Despawn in 6 s, respawn in 120 s'),
(1984901,9,0,0,0,0,100,512,0,0,0,0,0,'',91,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scrap Reaver X6000 - List - Remove Stand State Dead'),
(1984901,9,1,0,0,0,100,512,0,0,0,0,0,'',19,33556488,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scrap Reaver X6000 - List - Remove Flags'),
(1984901,9,2,0,0,0,100,512,0,0,0,0,0,'',103,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Scrap Reaver X6000 - List - Unroot');

-- Doctor Vomisa, Ph.T.
DELETE FROM `smart_scripts` WHERE `entryorguid`=19832 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19832,0,0,0,38,0,100,0,1,1,0,0,0,'',12,19851,4,300000,0,0,0,8,0,0,0,3148.74,3233.88,97.6867,1.90637,'Doctor Vomisa - On Data Set 1 1 - Summon Negatron'),
(19832,0,1,2,38,0,100,512,2,2,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,5.07232,'Doctor Vomisa - On Data Set 2 2 - Face the road'),
(19832,0,2,0,61,0,100,512,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Doctor Vomisa - Linked - Say Line 0');

-- Negatron: TDB 8.3.7 combat spells + AzerothCore's arrival.
DELETE FROM `smart_scripts` WHERE `entryorguid`=19851 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19851,0,0,0,54,0,100,0,0,0,0,0,0,'',80,1985100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - On Just Summoned - Arrival list'),
(19851,0,1,0,40,0,100,0,3,1985100,0,0,0,'',45,2,2,0,0,0,0,19,19832,200,0,0,0,0,0,'Negatron - On WP 3 - Set Data 2 2 on Doctor Vomisa (yell)'),
(19851,0,2,0,58,0,100,0,6,1985100,0,0,0,'',80,1985101,2,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - On Path Finished - Engage list'),
(19851,0,3,4,6,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,19,19849,100,0,0,0,0,0,'Negatron - On Death - Set Data 1 1 on Scrap Reaver X6000 (credit)'),
(19851,0,4,0,61,0,100,0,0,0,0,0,0,'',41,15000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - Linked - Despawn in 15 s'),
(19851,0,5,0,9,0,100,0,8,25,15000,21000,0,'',11,35570,0,0,0,0,0,2,0,0,0,0,0,0,0,'Negatron - Within 8-25 Range - Cast Charge'),
(19851,0,6,0,9,0,100,0,0,5,15000,21000,0,'',11,34625,0,0,0,0,0,2,0,0,0,0,0,0,0,'Negatron - Within 0-5 Range - Cast Demolish'),
(19851,0,7,0,0,0,100,0,15000,19000,21000,25000,0,'',11,35565,0,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - In Combat - Cast Earthquake'),
(19851,0,8,0,2,0,100,0,0,50,16000,22000,0,'',11,34624,0,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - Between 0-50% Health - Cast Frenzy');
DELETE FROM `smart_scripts` WHERE `entryorguid` IN (1985100,1985101) AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(1985100,9,0,0,0,0,100,0,0,0,0,0,0,'',48,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - List - Set Active'),
(1985100,9,1,0,0,0,100,0,0,0,0,0,0,'',18,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - List - Immune To PC/NPC while walking in'),
(1985100,9,2,0,0,0,100,0,0,0,0,0,0,'',11,15742,2,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - List - Cast Teleport visual'),
(1985100,9,3,0,0,0,100,0,0,0,0,0,0,'',53,0,1985100,0,0,0,2,1,0,0,0,0,0,0,0,'Negatron - List - Start Path 1985100'),
(1985101,9,0,0,0,0,100,0,2000,2000,0,0,0,'',66,0,0,0,0,0,0,19,19832,60,0,0,0,0,0,'Negatron - List - Face Doctor Vomisa'),
(1985101,9,1,0,0,0,100,0,150,150,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - List - Say Line 1 (I AM DEATH)'),
(1985101,9,2,0,0,0,100,0,6000,6000,0,0,0,'',19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Negatron - List - Remove Immune To PC/NPC'),
(1985101,9,3,0,0,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,19,19849,60,0,0,0,0,0,'Negatron - List - Attack Scrap Reaver X6000');

DELETE FROM `waypoints` WHERE `entry`=1985100;
INSERT INTO `waypoints` (`entry`,`pointid`,`position_x`,`position_y`,`position_z`,`point_comment`) VALUES
(1985100,1,3137.21,3268.27,110.691,'Negatron'),
(1985100,2,3128.09,3294.45,107.879,'Negatron'),
(1985100,3,3121.03,3314.78,110.843,'Negatron'),
(1985100,4,3113.22,3336.41,107.649,'Negatron'),
(1985100,5,3104.83,3361.31,104.649,'Negatron'),
(1985100,6,3097.52,3381.6,105.865,'Negatron');

DELETE FROM `creature_text` WHERE `CreatureID` IN (19832,19849) OR (`CreatureID`=19851 AND `GroupID`=1);
INSERT INTO `creature_text` (`CreatureID`,`GroupID`,`ID`,`Text`,`Type`,`Language`,`Probability`,`Emote`,`Duration`,`Sound`,`BroadcastTextId`,`TextRange`,`comment`) VALUES
(19832,0,0,'Oh no! What''s that? Quickly, defend us with the Scrap Reaver X6000!!!',12,0,100,25,0,0,17456,0,'Doctor Vomisa, Ph.T.'),
(19849,0,0,'The %s, having fought the good fight, falls to pieces.',16,0,100,0,0,0,18587,0,'Scrap Reaver X6000'),
(19851,1,0,'I AM DEATH!  PREPARE YOUR TOWN FOR ANNIHILATION!',14,0,100,0,0,0,17455,0,'Negatron');

-- The dump's static Negatron at the summon spot (he now only comes with the event).
DELETE FROM `creature` WHERE `guid`=314117 AND `id`=19851;
DELETE FROM `creature_addon` WHERE `guid`=314117;

SELECT 'you_robot' AS `check`,
  (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=19832 AND `source_type`=0 AND `action_type`=12) AS `negatron_summon`,
  (SELECT COUNT(*) FROM `waypoints` WHERE `entry`=1985100) AS `path_points`,
  (SELECT COUNT(*) FROM `creature` WHERE `id`=19851) AS `static_negatron_left`;
