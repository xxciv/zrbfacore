-- Teron Gorefiend (21867), the body you possess in Teron Gorefiend, I am...: health modifier 3 -> TDB 6.
-- If Teron dies the event fails, so his health matters. Karsius (21877) already matches TDB (2.5, 8169 health
-- at level 72). Safe to run twice.

UPDATE `creature_template` SET `HealthModifier`=6 WHERE `entry`=21867;

SELECT 'teron_health_tdb' AS `check`, (SELECT `HealthModifier` FROM `creature_template` WHERE `entry`=21867) AS `teron_health_mod_6`;
