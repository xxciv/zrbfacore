-- Hellfire Ramparts (map 543): Hellfire Supplies usable whichever quest you are on, 2026-11-30.
--
-- Found (Four, 2026-11-30): after looting Hellfire Supplies from a stack, the box left there stays highlighted
-- but can't be used. There are two templates: 209347 (18 spawns) for the Horde quest Hitting Them Where It Hurts
-- 29593 and 209348 (3 spawns, each stacked on a 209347) for the Alliance one 29594. Both drop the same quest item
-- 72160 (loot 40281, quest-only). The server highlights a chest for anyone who needs an item from its loot, but
-- the client only lets you open a chest whose quest field (Data8) is one you have, so an Alliance player saw all 18
-- Horde boxes highlighted and could open none of them.
-- Changed: both templates drop the quest field; the loot stays quest-only, so the boxes still only matter (and only
-- sparkle) while you need Hellfire Supplies, on either side. The client caches the template: delete its Cache folder.
-- Undo: UPDATE `gameobject_template` SET `Data8` = 29593 WHERE `entry` = 209347; UPDATE `gameobject_template` SET `Data8` = 29594 WHERE `entry` = 209348;

UPDATE `gameobject_template` SET `Data8` = 0 WHERE `entry` IN (209347,209348) AND `type` = 3;

-- Check: expect supplies with a quest field 0, quest-only loot rows 1
SELECT CONCAT('Supplies with a quest field ', (SELECT COUNT(*) FROM `gameobject_template` WHERE `entry` IN (209347,209348) AND `Data8` <> 0),
    ', quest-only loot rows ', (SELECT COUNT(*) FROM `gameobject_loot_template` WHERE `Entry` = 40281 AND `Item` = 72160 AND `QuestRequired` = 1)) AS `check`;
