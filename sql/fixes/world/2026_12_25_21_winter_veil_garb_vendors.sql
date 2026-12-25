-- Feast of Winter Veil, custom (Four, 2026-12-25): 'Tis the Season needs the Winter Garb set bonus (55000, item set 761,
-- 3 pieces). Hat + Clothes + Boots is the only wearable trio, and the Clothes and Boots are Tailoring-only (250).
-- With no tailor and no player auction house on a solo server, every Smokywood Pastures vendor also sells them
-- at their item price (36c / 37c / 12c). The vendors only stand during Winter Veil. Hats still drop from dungeon bosses.
DELETE FROM `npc_vendor` WHERE `entry` IN (13420,13429,13432,13433,13435,23010,23012,23064,96304) AND `item` IN (151790,151791,151792);
INSERT INTO `npc_vendor` (`entry`, `slot`, `item`, `maxcount`, `incrtime`, `ExtendedCost`, `OverrideGoldCost`, `type`, `BonusListIDs`, `PlayerConditionID`, `IgnoreFiltering`, `VerifiedBuild`) VALUES
(13420,20,151790,0,0,0,-1,1,NULL,0,0,0),
(13420,21,151792,0,0,0,-1,1,NULL,0,0,0),
(13420,22,151791,0,0,0,-1,1,NULL,0,0,0),
(13429,20,151790,0,0,0,-1,1,NULL,0,0,0),
(13429,21,151792,0,0,0,-1,1,NULL,0,0,0),
(13429,22,151791,0,0,0,-1,1,NULL,0,0,0),
(13432,20,151790,0,0,0,-1,1,NULL,0,0,0),
(13432,21,151792,0,0,0,-1,1,NULL,0,0,0),
(13432,22,151791,0,0,0,-1,1,NULL,0,0,0),
(13433,20,151790,0,0,0,-1,1,NULL,0,0,0),
(13433,21,151792,0,0,0,-1,1,NULL,0,0,0),
(13433,22,151791,0,0,0,-1,1,NULL,0,0,0),
(13435,20,151790,0,0,0,-1,1,NULL,0,0,0),
(13435,21,151792,0,0,0,-1,1,NULL,0,0,0),
(13435,22,151791,0,0,0,-1,1,NULL,0,0,0),
(23010,20,151790,0,0,0,-1,1,NULL,0,0,0),
(23010,21,151792,0,0,0,-1,1,NULL,0,0,0),
(23010,22,151791,0,0,0,-1,1,NULL,0,0,0),
(23012,20,151790,0,0,0,-1,1,NULL,0,0,0),
(23012,21,151792,0,0,0,-1,1,NULL,0,0,0),
(23012,22,151791,0,0,0,-1,1,NULL,0,0,0),
(23064,20,151790,0,0,0,-1,1,NULL,0,0,0),
(23064,21,151792,0,0,0,-1,1,NULL,0,0,0),
(23064,22,151791,0,0,0,-1,1,NULL,0,0,0),
(96304,20,151790,0,0,0,-1,1,NULL,0,0,0),
(96304,21,151792,0,0,0,-1,1,NULL,0,0,0),
(96304,22,151791,0,0,0,-1,1,NULL,0,0,0);
