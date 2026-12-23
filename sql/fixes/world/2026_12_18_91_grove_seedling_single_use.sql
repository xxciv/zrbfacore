-- Protecting Our Own 10457: objective = use Grove Seedling 184631 x5 (21 spawns, respawn 300 s).
-- Data5 (consumable) 0 -> GO_FLAG_NODESPAWN, so one seedling could be clicked 5 times for the whole
-- objective. Single use (Four 2026-12-18 directive: quest-use objects are single use).
UPDATE `gameobject_template` SET `Data5`=1 WHERE `entry`=184631 AND `type`=10;
