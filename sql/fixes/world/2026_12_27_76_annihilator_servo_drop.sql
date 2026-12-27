-- Annihilator Servo 28787 (quest 10261, one needed): only a couple of Arcane Annihilators 18856 stand in the zone;
-- TDB 8.3.7 drops it 100% (ours 55%). Four, 2026-12-27: use TDB's 100%.
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=18856 AND `Item`=28787;

SELECT 'annihilator_servo' AS `check`, (SELECT `Chance` FROM `creature_loot_template` WHERE `Entry`=18856 AND `Item`=28787) AS `chance`;
