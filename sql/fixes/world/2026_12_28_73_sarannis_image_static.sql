-- Finding the Keymaster (10256, Netherstorm): our dump had a permanent Image of Commander Sarannis 19938 (guid
-- 123583) at the foot of the Violet Tower. TDB and AzerothCore have no spawn: using Apex's Crystal Focus casts
-- Scrying Spell 34717, whose event 12857 gives the credit and summons the image up by Archmage Vargoth's Orb.
-- Static removed (the quest credit comes from the event script, not from it). Template as TDB: civilian, no AI
-- (ours had SmartAI with no rows).
DELETE FROM `creature_addon` WHERE `guid`=123583;
DELETE FROM `creature` WHERE `guid`=123583 AND `id`=19938;
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|2, `AIName`='' WHERE `entry`=19938;

SELECT 'sarannis_image' AS `check`,
 (SELECT COUNT(*) FROM `creature` WHERE `id`=19938) AS `static_images`,
 (SELECT COUNT(*) FROM `event_scripts` WHERE `id`=12857 AND `command` IN (8,10) AND `datalong`=19938) AS `scrying_event_rows`;
