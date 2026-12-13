-- Fumping 10929 / The Big Bone Worm 10930: both Fumpers summon now (fumping-summons.patch and
-- big-bone-worm-fumping.patch, confirmed in game by Four 2026-12-12), so the permanent spawns the
-- dump kept from sniffs of summoned creatures go, as in TDB 8.3.7 (no static 22038 or 22482).
-- Hai'shulud 22038 guid 372360 and Mature Bone Sifter 22482 guids 20488829-20488838.
-- No addon, SAI, pool or event rows on these guids.
DELETE FROM `creature_addon` WHERE `guid` IN (372360) OR `guid` BETWEEN 20488829 AND 20488838;
DELETE FROM `creature` WHERE (`guid`=372360 AND `id`=22038) OR (`guid` BETWEEN 20488829 AND 20488838 AND `id`=22482);
