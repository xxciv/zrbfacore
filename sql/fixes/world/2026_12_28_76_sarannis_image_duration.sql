-- Finding the Keymaster (10256): the scrying event 12857 summons the Image of Commander Sarannis for 3,000,000 ms
-- (TDB = 50 minutes), so every use of Apex's Crystal Focus left another copy hovering over the orb. Her two emotes
-- finish in 5 s; she now fades after 1 minute.
UPDATE `event_scripts` SET `datalong2`=60000 WHERE `id`=12857 AND `command`=10 AND `datalong`=19938;

SELECT 'sarannis_duration' AS `check`, `datalong2` AS `despawn_ms` FROM `event_scripts` WHERE `id`=12857 AND `command`=10 AND `datalong`=19938;
