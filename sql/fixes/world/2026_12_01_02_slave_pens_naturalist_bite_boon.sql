-- zrbfacore: Slave Pens, Naturalist Bite (17893) release and boon.
-- Found (Four, 2026-12-01): "On choosing the gossip option to let him out - you get credit for the quest, but he
-- doesn't leave or grant you a boon. Just stays in the cage." BFA's script only credits Lost in Action on gossip
-- hello; nothing handles "Alright, Bite, I'll let you out." (menu 7520 option 0). Pandaria uses a C++ script
-- (npc_naturalist_bite) that HavenCore does not have; AzerothCore opens the cage and casts Mark of Bite (34906)
-- on the player. Here: choosing the option opens the cage (182094), Bite casts Mark of Bite on you, stops
-- offering gossip and leaves (despawns 5 s later; back after his normal respawn).
DELETE FROM `smart_scripts` WHERE `entryorguid` = 17893 AND `source_type` = 0 AND `id` BETWEEN 2 AND 6;
INSERT INTO `smart_scripts` (`entryorguid`, `source_type`, `id`, `link`, `event_type`, `event_phase_mask`, `event_chance`, `event_flags`, `event_param1`, `event_param2`, `event_param3`, `event_param4`, `event_param5`, `event_param_string`, `action_type`, `action_param1`, `action_param2`, `action_param3`, `action_param4`, `action_param5`, `action_param6`, `target_type`, `target_param1`, `target_param2`, `target_param3`, `target_x`, `target_y`, `target_z`, `target_o`, `comment`) VALUES
(17893, 0, 2, 3, 62, 0, 100, 0, 7520, 0, 0, 0, 0, '', 11, 34906, 2, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Naturalist Bite - On Gossip Option 0 Selected - Cast Mark of Bite on invoker (zrbfacore)'),
(17893, 0, 3, 4, 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 72, 0, 0, 0, 0, 0, 0, 7, 0, 0, 0, 0, 0, 0, 0, 'Naturalist Bite - Linked - Close Gossip (zrbfacore)'),
(17893, 0, 4, 5, 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 9, 0, 0, 0, 0, 0, 0, 20, 182094, 10, 0, 0, 0, 0, 0, 'Naturalist Bite - Linked - Open Cage (zrbfacore)'),
(17893, 0, 5, 6, 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 81, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Naturalist Bite - Linked - Remove Gossip Flag (zrbfacore)'),
(17893, 0, 6, 0, 61, 0, 100, 0, 0, 0, 0, 0, 0, '', 41, 5000, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 'Naturalist Bite - Linked - Leave (despawn in 5 s) (zrbfacore)');

SELECT CONCAT('Bite release rows ', (SELECT COUNT(*) FROM `smart_scripts` WHERE `entryorguid` = 17893 AND `source_type` = 0 AND `id` BETWEEN 2 AND 6)) AS `check`;
