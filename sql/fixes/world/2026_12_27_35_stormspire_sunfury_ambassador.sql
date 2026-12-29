-- World fixes: The Stormspire (Netherstorm), 2026-12-27 (Wayfarer)
-- Ambassador Solannas 20163 and two Ambassador's Honor Guards 20199 (faction 1789, hostile to players) stood on the
-- Stormspire's top floor beside a second Nexus-Prince Haramad 19675 (314906, next to the real quest NPC Image of
-- Nexus-Prince Haramad 20084), and attacked players. TDB 8.3.7 and AzerothCore spawn none of the four, nothing summons
-- them, and no quest uses them: a leftover scene from an old build. All four removed. Safe to run twice.
DELETE FROM `creature` WHERE (`guid`=314903 AND `id`=20163) OR (`guid` IN (314904,314905) AND `id`=20199) OR (`guid`=314906 AND `id`=19675);
DELETE FROM `creature_addon` WHERE `guid` IN (314903,314904,314905,314906);
DELETE FROM `smart_scripts` WHERE `source_type`=0 AND `entryorguid` IN (-314903,-314904,-314905,-314906);

-- check: ambassador_party 0, haramad_image 1
SELECT (SELECT COUNT(*) FROM `creature` WHERE `id` IN (20163,20199,19675)) AS ambassador_party,
       (SELECT COUNT(*) FROM `creature` WHERE `id`=20084) AS haramad_image;
