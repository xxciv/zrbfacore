-- What Came First, the Drake or the Egg? 10609 (Four, 2026-12-18, last follow-up to _78/_80): the same egg could be
-- opened again and again. Nether Drake Egg 184867 is a goober with consumable 0 (Data5, TDB the same), so the core
-- gives it GO_FLAG_NODESPAWN and it never goes away. Consumable 1: the egg vanishes once opened and comes back after
-- its spawn time (180 s).
UPDATE `gameobject_template` SET `Data5`=1 WHERE `entry`=184867 AND `type`=10;
