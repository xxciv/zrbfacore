-- Withered Flesh (10355, Zangarmarsh): needs 5 Withered Bog Lord samples
-- (29481, Withered Bog Lord 19402, 35 spawns) and 5 Parched Hydra samples
-- (29480, Parched Hydra 20324, 21 spawns). Both dropped at ~16% (TDB 8.3.7: 15%),
-- about 30 kills each. Four found it too sparse (2026-12-04); raised to 50%,
-- same as the Cursed Talisman change. Common-mob drops, so not 100%.
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=19402 AND `Item`=29481;
UPDATE `creature_loot_template` SET `Chance`=50 WHERE `Entry`=20324 AND `Item`=29480;
