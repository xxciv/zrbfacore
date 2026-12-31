-- Teleport This! (10857, Netherstorm): mind-controlled Cyber-Rage Forgelords 16943 had no Detonate Teleporter
-- 38920 on their bar (ours spell1-8: 36255 8599, TDB 36255 36255 8599 38920). Only the 3 Ironspine Forgelords
-- 20928 had it. TDB's spell list copied; the teleporter bunnies' spellhit credit is unchanged.
UPDATE `creature_template` SET `spell1`=36255, `spell2`=36255, `spell3`=8599, `spell4`=38920, `spell5`=0, `spell6`=0, `spell7`=0, `spell8`=0 WHERE `entry`=16943;

SELECT 'teleport_this' AS `check`, (SELECT COUNT(*) FROM `creature_template` WHERE `entry` IN (16943,20928) AND 38920 IN (`spell1`,`spell2`,`spell3`,`spell4`,`spell5`,`spell6`,`spell7`,`spell8`)) AS `forgelords_with_detonate`;
