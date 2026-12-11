-- Terokkar Forest: the Broken Corpse (18480, guid 65134) greeted players with the generic "Greetings, <name>."
-- It has npcflag 1 (gossip) as in TDB 8.3.7, but the dump left gossip_menu_id 0; TDB uses menu 7703
-- (npc_text 9401), which our world DB already has. Only set when it is still 0.
UPDATE `creature_template` SET `gossip_menu_id`=7703 WHERE `entry`=18480 AND `gossip_menu_id`=0;
SELECT `gossip_menu_id` FROM `creature_template` WHERE `entry`=18480;
