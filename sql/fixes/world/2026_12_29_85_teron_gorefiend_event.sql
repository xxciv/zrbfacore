-- Teron Gorefiend, I am... (10639 Alliance / 10645 Horde) + Four's report on Lore and Legend:
-- a Teron Gorefiend (guid 315443) and a Karsius the Ancient Watcher (guid 315433) stood next to the Ancient
-- Shadowmoon Spirit for good. TDB 8.3.7 and AzerothCore spawn neither: the quest event creates both.
-- Our event was a stub (Alliance only, just summoned a hostile Karsius). Now AzerothCore's event:
--  * accept: the spirit says "Your body is mine!", becomes Teron Gorefiend and you possess him (spell 37748;
--    AC's server-side 37769/37782 don't exist in 8.3.7, so you cast 37748 directly and your body keeps its look);
--    Teron Freed summons the Chains of Shadows (event 14092), Karsius appears and the Voice of Gorefiend speaks.
--  * Teron's bar: Unholy Armor, Touch of Darkness, Death and Decay, Haste (TDB template spells).
--  * Karsius dies: possession ends, chains vanish, Teron mounts, speaks and rides off; quest credit for the kill.
--  * Teron dies or Karsius resets: everything despawns; abandon and retake the quest (spirit back in 2 min).
-- Templates as TDB: Teron faction 35, no quest/gossip flags, immune until the fight starts; Karsius faction 1821.
-- Our change to AC: the success script ends the possession BEFORE telling Teron to ride off (a possessed creature
-- runs no SmartAI, so the order in AC would lose the signal here).
-- Safe to run twice.

DELETE FROM `creature` WHERE `guid` IN (315443,315433) AND `id` IN (21867,21877);
DELETE FROM `creature_addon` WHERE `guid` IN (315443,315433);

UPDATE `creature_template` SET `faction`=35,`npcflag`=0,`unit_flags`=768,`flags_extra`=2,`spell1`=37729,`spell2`=37727,`spell3`=39658,`spell4`=37728 WHERE `entry`=21867;
UPDATE `creature_template` SET `faction`=1821,`unit_flags`=33536 WHERE `entry`=21877;
UPDATE `creature_template` SET `AIName`='SmartAI' WHERE `entry`=21872;
UPDATE `creature` SET `spawntimesecs`=120 WHERE `guid`=77160 AND `id`=21797;

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (21797,21867,21872,21876,21877);
DELETE FROM `smart_scripts` WHERE `source_type`=9 AND `entryorguid` IN (2179700,2179701,2187200,2187201,2187700);
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21797,0,0,1,19,0,100,512,10645,0,0,0,64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - On quest ''Teron Gorefiend, I am...'' (Horde) taken - Store targetlist'),
(21797,0,1,0,61,0,100,512,0,0,0,0,80,2179700,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Linked - Run script'),
(21797,0,2,3,19,0,100,512,10639,0,0,0,64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - On quest ''Teron Gorefiend, I am...'' (Alliance) taken - Store targetlist'),
(21797,0,3,0,61,0,100,512,0,0,0,0,80,2179700,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Linked - Run script'),
(21797,0,4,0,38,0,100,512,1,1,0,0,80,2179701,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - On data 1 1 set (Karsius died) - Run ride-off script'),
(21797,0,5,0,40,0,100,512,3,21867,0,0,41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - On WP 3 of path 21867 reached - Despawn'),
(21797,0,6,8,6,0,100,512,0,0,0,0,45,2,2,0,0,0,0,19,21877,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - On death - Set data 2 2 on Karsius (fail)'),
(21797,0,8,0,61,0,100,512,0,0,0,0,28,37748,0,0,0,0,0,12,1,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Linked - Remove aura ''Teron Gorefiend'' from stored player'),
(2179700,9,0,0,0,0,100,0,1400,1400,0,0,66,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - Face stored player'),
(2179700,9,1,0,0,0,100,0,2000,2000,0,0,1,0,0,0,0,0,0,12,1,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - Say line 0'),
(2179700,9,2,0,0,0,100,0,4000,4000,0,0,36,21867,1,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - Update template to ''Teron Gorefiend'''),
(2179700,9,3,0,0,0,100,0,0,0,0,0,18,256,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - Set immune to players'),
(2179700,9,4,0,0,0,100,0,0,0,0,0,81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - Set npcflag 0'),
(2179700,9,6,0,0,0,100,0,1000,1000,0,0,85,37748,2,0,0,0,0,12,1,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - Stored player casts ''Teron Gorefiend'' (possess, replaces serverside 37769)'),
(2179700,9,7,0,0,0,100,0,0,0,0,0,22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - Set event phase 1'),
(2179700,9,8,0,0,0,100,0,0,0,0,0,11,37789,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - Cast ''Teron Freed'' (event 14092 summons the Chains of Shadows)'),
(2179700,9,9,0,0,0,100,512,2000,2000,0,0,12,21877,1,300000,0,0,0,8,0,0,0,-4535.79,1029.28,8.83636,3.78736,'Ancient Shadowmoon Spirit - Script - Summon Karsius the Ancient Watcher'),
(2179700,9,10,0,0,0,100,512,0,0,0,0,1,0,0,0,0,0,0,19,21877,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - Karsius says line 0'),
(2179700,9,11,0,0,0,100,512,9000,9000,0,0,1,0,0,0,0,0,0,19,21872,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - The Voice of Gorefiend says line 0'),
(2179700,9,12,0,0,0,100,512,0,0,0,0,41,300000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ancient Shadowmoon Spirit - Script - Despawn in 5 min (fallback)'),
(2179701,9,0,0,0,0,100,0,0,0,0,0,24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Teron Gorefiend - Ride-off script - Evade'),
(2179701,9,1,0,0,0,100,0,0,0,0,0,22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Teron Gorefiend - Ride-off script - Set event phase 0'),
(2179701,9,2,0,0,0,100,0,3000,3000,0,0,43,0,10720,0,0,0,0,1,0,0,0,0,0,0,0,'Teron Gorefiend - Ride-off script - Mount skeletal horse'),
(2179701,9,3,0,0,0,100,0,0,0,0,0,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Teron Gorefiend - Ride-off script - Say line 0'),
(2179701,9,4,0,0,0,100,0,3000,3000,0,0,1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Teron Gorefiend - Ride-off script - Yell line 1'),
(2179701,9,5,0,0,0,100,0,5000,5000,0,0,53,1,21867,0,0,0,0,1,0,0,0,0,0,0,0,'Teron Gorefiend - Ride-off script - Start WP path 21867'),
(21872,0,0,0,38,0,100,0,1,1,0,0,80,2187200,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Voice of Gorefiend - On data 1 1 set (Karsius died) - Run success script'),
(21872,0,1,0,38,0,100,0,2,2,0,0,80,2187201,0,0,0,0,0,1,0,0,0,0,0,0,0,'The Voice of Gorefiend - On data 2 2 set (Karsius evaded) - Run failure script'),
(2187200,9,0,0,0,0,100,512,0,0,0,0,1,1,0,0,0,0,0,19,21877,100,1,0,0,0,0,'The Voice of Gorefiend - Success - Karsius says line 1'),
(2187200,9,1,0,0,0,100,512,0,0,0,0,41,0,0,0,0,0,0,9,21876,0,200,0,0,0,0,'The Voice of Gorefiend - Success - Despawn Chains of Shadows'),
(2187200,9,2,0,0,0,100,512,0,0,0,0,28,37748,0,0,0,0,0,17,0,200,0,0,0,0,0,'The Voice of Gorefiend - Success - Remove aura ''Teron Gorefiend'' from players (ends possession)'),
(2187200,9,3,0,0,0,100,512,0,0,0,0,28,37748,0,0,0,0,0,9,21867,0,200,0,0,0,0,'The Voice of Gorefiend - Success - Remove aura ''Teron Gorefiend'' from Teron'),
(2187200,9,4,0,0,0,100,512,1000,1000,0,0,45,1,1,0,0,0,0,19,21867,0,0,0,0,0,0,'The Voice of Gorefiend - Success - Set data 1 1 on Teron (after possession ended, so his SmartAI hears it)'),
(2187200,9,5,0,0,0,100,512,0,0,0,0,41,5000,0,0,0,0,0,19,21877,100,1,0,0,0,0,'The Voice of Gorefiend - Success - Despawn Karsius in 5 s'),
(2187201,9,0,0,0,0,100,512,0,0,0,0,1,2,0,0,0,0,0,19,21877,100,0,0,0,0,0,'The Voice of Gorefiend - Failure - Karsius yells line 2'),
(2187201,9,1,0,0,0,100,512,1200,1200,0,0,41,0,0,0,0,0,0,9,21876,0,200,0,0,0,0,'The Voice of Gorefiend - Failure - Despawn Chains of Shadows'),
(2187201,9,2,0,0,0,100,512,0,0,0,0,41,0,0,0,0,0,0,19,21797,0,1,0,0,0,0,'The Voice of Gorefiend - Failure - Despawn Ancient Shadowmoon Spirit'),
(2187201,9,3,0,0,0,100,512,0,0,0,0,41,0,0,0,0,0,0,19,21867,0,1,0,0,0,0,'The Voice of Gorefiend - Failure - Despawn Teron'),
(2187201,9,4,0,0,0,100,512,0,0,0,0,41,0,0,0,0,0,0,19,21877,100,0,0,0,0,0,'The Voice of Gorefiend - Failure - Despawn Karsius'),
(21877,0,0,0,4,0,100,0,0,0,0,0,86,37784,0,9,21876,0,100,19,21867,100,0,0,0,0,0,'Karsius the Ancient Watcher - On aggro - Chains of Shadows cross-cast ''Enforced Submission'' on Teron'),
(21877,0,1,0,38,0,100,512,2,2,0,0,24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Karsius the Ancient Watcher - On data 2 2 set - Evade'),
(21877,0,2,0,11,0,100,0,0,0,0,0,80,2187700,0,0,0,0,0,1,0,0,0,0,0,0,0,'Karsius the Ancient Watcher - On respawn - Run script'),
(21877,0,3,0,6,0,100,0,0,0,0,0,45,1,1,0,0,0,0,19,21872,200,0,0,0,0,0,'Karsius the Ancient Watcher - On death - Set data 1 1 on The Voice of Gorefiend'),
(21877,0,4,0,7,0,100,0,0,0,0,0,45,2,2,0,0,0,0,19,21872,200,0,0,0,0,0,'Karsius the Ancient Watcher - On evade - Set data 2 2 on The Voice of Gorefiend'),
(2187700,9,0,0,0,0,100,0,0,0,0,0,17,333,0,0,0,0,0,1,0,0,0,0,0,0,0,'Karsius the Ancient Watcher - Script - Emote state 333'),
(2187700,9,1,0,0,0,100,0,3000,3000,0,0,19,768,0,0,0,0,0,1,0,0,0,0,0,0,0,'Karsius the Ancient Watcher - Script - Remove immune flags'),
(2187700,9,2,0,0,0,100,0,0,0,0,0,19,768,0,0,0,0,0,19,21867,0,0,0,0,0,0,'Karsius the Ancient Watcher - Script - Remove immune flags from Teron'),
(21876,0,0,1,11,0,100,1,0,0,0,0,11,37761,0,0,0,0,0,1,0,0,0,0,0,0,0,'Chain of Shadows - On respawn - Cast ''Ancient Draenei Warden'''),
(21876,0,1,0,61,0,100,1,0,0,0,0,17,333,0,0,0,0,0,1,0,0,0,0,0,0,0,'Chain of Shadows - Linked - Emote state 333'),
(21876,0,2,0,1,0,33,0,8000,21000,8000,21000,11,37784,0,0,0,0,0,1,0,0,0,0,0,0,0,'Chain of Shadows - OOC - Cast ''Enforced Submission''');

SELECT 'teron_gorefiend_event' AS `check`,
 (SELECT COUNT(*) FROM `creature` WHERE `id` IN (21867,21877)) AS `statics_0`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` IN (21797,21872,21876,21877,2179700,2179701,2187200,2187201,2187700)) AS `rows_50`,
 (SELECT `spell1` FROM `creature_template` WHERE `entry`=21867) AS `teron_spell1_37729`;
