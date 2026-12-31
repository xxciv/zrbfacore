-- The Cipher of Damnation (10588), Shadowmoon Valley: Cyrukh the Firelord already standing at the Altar of Damnation.
-- TDB 8.3.7 and AzerothCore agree: Cyrukh 21181, Borak 21686, Gromtor 21687 and the event copy of Oronok Torn-heart
-- 21685 have NO static spawns. Using the Cipher of Damnation casts 37236 -> event 13961 summons the ritual trigger 21310,
-- whose script (list 2131000, already in ours) has Gul'dan speak, summons Cyrukh and then Oronok and his sons (summon
-- group 21310/0). Our dump carried static copies of all four (event Oronok floating in the sky away from the altar),
-- so Cyrukh was up before the ritual and the script's nearest-entry targets could pick the statics. Removed.
-- The quest giver Oronok Torn-heart (21183) is a different entry and is untouched. Safe to run twice.

DELETE FROM `creature_addon` WHERE `guid` IN (315320,315321,315322,315269);
DELETE FROM `creature` WHERE (`guid`=315320 AND `id`=21181) OR (`guid`=315321 AND `id`=21687) OR (`guid`=315322 AND `id`=21686) OR (`guid`=315269 AND `id`=21685);

SELECT 'cipher' AS `check`,
 (SELECT COUNT(*) FROM `creature` WHERE `id` IN (21181,21685,21686,21687)) AS `static_event_npcs_0`,
 (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid`=2131000 AND `source_type`=9 AND `action_type`=12 AND `action_param1`=21181) AS `cyrukh_summon_1`,
 (SELECT COUNT(*) FROM `event_scripts` WHERE `id`=13961 AND `command`=10 AND `datalong`=21310) AS `ritual_event_1`;
