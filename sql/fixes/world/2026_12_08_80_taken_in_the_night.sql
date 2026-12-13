-- Taken in the Night 10873 (Terokkar, Netherweb cocoons): reworked per Four (2026-12-12).
-- Found: 8 static Freed Sha'tar Warriors 22459 (guids 123668-123675) stood next to the cocoons, not
-- interactable (TDB has none; they are the summon the quest gives). The C++ mob_netherweb_victim only gives a
-- warrior 25% of the time and also spawns 1-3 hostile mobs on top (Death-Speakers, Dreadhawks, ...).
-- TDB's SmartAI is no better: 1 in 6 is a warrior, and its random call points at action lists that don't exist.
-- Four's design (custom, 2026-12-12): no warriors standing around; break a cocoon and it is usually a
-- Sha'tar Warrior (credit), with a slim chance of ONE hostile mob instead.
-- Changed: statics removed; Netherweb Victim 22355 moves from C++ to SmartAI. It can't drop below 1% HP;
-- at 2% it picks one of 20 action lists: 16 (80%) give the attacker credit, summon a Freed Sha'tar Warrior
-- for 15 s and the cocoon dies; 4 (5% each) summon one Auchenai Death-Speaker, Auchenai Doomsayer,
-- Skithian Dreadhawk or Bonelasher (despawns 60 s out of combat) and the cocoon dies.
DELETE FROM `creature_addon` WHERE `guid` BETWEEN 123668 AND 123675;
DELETE FROM `creature` WHERE `id`=22459;
UPDATE `creature_template` SET `ScriptName`='', `AIName`='SmartAI' WHERE `entry`=22355;
DELETE FROM `smart_scripts` WHERE `entryorguid`=22355 AND `source_type`=0;
DELETE FROM `smart_scripts` WHERE `entryorguid` BETWEEN 2235500 AND 2235519 AND `source_type`=9;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22355,0,0,1,11,0,100,0,0,0,0,0,21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - On Respawn - Disable Combat Movement'),
(22355,0,1,4,61,0,100,0,0,0,0,0,42,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - On Respawn - Set Invincibility 1%'),
(22355,0,4,0,61,0,100,0,0,0,0,0,18,2097152,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - On Respawn - Set Flag Disarmed (cocoon does not hit back)'),
(22355,0,2,0,4,0,100,0,0,0,0,0,64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Netherweb Victim - On Aggro - Store Attacker'),
(22355,0,3,0,2,0,100,1,0,2,0,0,88,2235500,2235519,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - At 2% HP - Random Script 2235500-2235519 (16 freed warrior, 4 hostile)'),
(2235500,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235500,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235500,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235501,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235501,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235501,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235502,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235502,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235502,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235503,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235503,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235503,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235504,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235504,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235504,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235505,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235505,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235505,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235506,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235506,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235506,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235507,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235507,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235507,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235508,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235508,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235508,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235509,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235509,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235509,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235510,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235510,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235510,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235511,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235511,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235511,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235512,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235512,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235512,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235513,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235513,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235513,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235514,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235514,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235514,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235515,9,0,0,0,0,100,0,0,0,0,0,33,22459,0,0,0,0,0,12,1,0,0,0,0,0,0,'Netherweb Victim - Freed - Kill Credit Freed Shatar Warrior (stored attacker)'),
(2235515,9,1,0,0,0,100,0,0,0,0,0,12,22459,3,15000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Summon Freed Shatar Warrior (15 s)'),
(2235515,9,2,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Freed - Die'),
(2235516,9,0,0,0,0,100,0,0,0,0,0,12,21242,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Hostile - Summon Auchenai Death-Speaker'),
(2235516,9,1,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Hostile - Die'),
(2235517,9,0,0,0,0,100,0,0,0,0,0,12,21285,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Hostile - Summon Auchenai Doomsayer'),
(2235517,9,1,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Hostile - Die'),
(2235518,9,0,0,0,0,100,0,0,0,0,0,12,18452,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Hostile - Summon Skithian Dreadhawk'),
(2235518,9,1,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Hostile - Die'),
(2235519,9,0,0,0,0,100,0,0,0,0,0,12,18470,4,60000,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Hostile - Summon Bonelasher'),
(2235519,9,1,0,0,0,100,0,0,0,0,0,37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Netherweb Victim - Hostile - Die');
SELECT COUNT(*) AS `static_warriors_left` FROM `creature` WHERE `id`=22459;
