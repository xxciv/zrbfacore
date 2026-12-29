-- Withered Corpse 20561: still attackable after _73 (the dead dynamic flag only changes the look). AzerothCore keeps them
-- unattackable with IMMUNE_TO_PC (0x100); TDB lacks it. The Protectorate Igniter (35372) is a dummy spell with a nearby-entry
-- target, so the immunity doesn't block The Flesh Lies... (AC runs it the same way). The 0-4 yd burst still fires.
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|256 WHERE `entry`=20561;
UPDATE `creature` SET `unit_flags`=`unit_flags`|256 WHERE `id`=20561 AND `unit_flags`<>0;

SELECT 'withered_corpse_immune' AS `check`, `unit_flags`, `unit_flags`&256 AS `immune_to_pc`, `dynamicflags` FROM `creature_template` WHERE `entry`=20561;
