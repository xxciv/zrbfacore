-- Ruthless Cunning 9927 / Armaments for Deception 9928 (Four, 2026-12-17): banners stood in Kil'sorrow
-- Fortress right after a restart. The dump has static spawns of the banners players plant for these quests
-- (sniffed leftovers; TDB 8.3.7 has none): 5 Warmaul Ogre Banners 182353 in Kil'sorrow Fortress and
-- 11 Kil'sorrow Banners 182354 in Warmaul Hold. The quest spells summon their own (1 minute). Removed.
DELETE FROM `gameobject` WHERE `id` IN (182353,182354) AND `guid` BETWEEN 184162 AND 184177;
DELETE FROM `gameobject_addon` WHERE `guid` BETWEEN 184162 AND 184177;
