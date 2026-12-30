-- The Cipher of Damnation (10588): Oronok Torn-heart 21685 and his sons Borak 21686 / Gromtor 21687 stand idle in the
-- lava while Cyrukh fights the player (Four, 2026-12-29). Script = TDB = AzerothCore, but it only works by timing:
-- Cyrukh tells the sons to attack (data 2 2) as soon as Oronok arrives, while the sons are still walking their longer
-- paths with the immune-to-NPC flag and passive faction they shed only at their last waypoint, so the attack order is
-- lost; Oronok himself never attacks, he only waits for Cyrukh to hit him. Also Gromtor asks Oronok for a heal with
-- data 4 4 while Oronok listens for 5 5, and Borak's Eviscerate / Gromtor's Heroic Strike target themselves.
-- Now: each helper attacks Cyrukh when he reaches his own spot, Oronok heals Gromtor on 4 4, the two strikes hit
-- their victim. Safe to run twice.

UPDATE `smart_scripts` SET `link`=19 WHERE `entryorguid`=21685 AND `source_type`=0 AND `id`=10;
UPDATE `smart_scripts` SET `link`=11 WHERE `entryorguid`=21686 AND `source_type`=0 AND `id`=4;
UPDATE `smart_scripts` SET `link`=15 WHERE `entryorguid`=21687 AND `source_type`=0 AND `id`=4;
UPDATE `smart_scripts` SET `event_param1`=4, `event_param2`=4 WHERE `entryorguid`=21685 AND `source_type`=0 AND `id`=14;
UPDATE `smart_scripts` SET `target_type`=2 WHERE `entryorguid`=21686 AND `source_type`=0 AND `id`=6;
UPDATE `smart_scripts` SET `target_type`=2 WHERE `entryorguid`=21687 AND `source_type`=0 AND `id`=7;

DELETE FROM `smart_scripts` WHERE `source_type`=0 AND ((`entryorguid`=21685 AND `id`=19) OR (`entryorguid`=21686 AND `id`=11) OR (`entryorguid`=21687 AND `id`=15));
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(21685,0,19,0,61,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,19,21181,0,0,0,0,0,0,'Oronok Torn-heart - On Reached WP12 - Attack Cyrukh'),
(21686,0,11,0,61,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,19,21181,0,0,0,0,0,0,'Borak, Son of Oronok - On Reached WP18 - Attack Cyrukh'),
(21687,0,15,0,61,0,100,512,0,0,0,0,0,'',49,0,0,0,0,0,0,19,21181,0,0,0,0,0,0,'Gromtor, Son of Oronok - On Reached WP17 - Attack Cyrukh');

SELECT 'oronok' AS `check`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (21685,21686,21687) AND `action_type`=49 AND `target_param1`=21181) AS `attack_rows_5`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid`=21685 AND `id`=14 AND `event_param1`=4) AS `heal_on_4_1`;
