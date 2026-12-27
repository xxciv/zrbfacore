-- World fixes: Smokywood Pastures wagons back in Winter Veil (2026-12-15)
-- Found (Four, 2026-12-15, video): the Smokywood Pastures stand in Ironforge had no wagon; presents and lights
-- that sit on its roof floated in the air. The three Gypsy Wagons (178666) at the Smokywood Pastures stands in
-- Stormwind (200454), Ironforge (200763) and Orgrimmar (202533) were on Winter Veil (2) and Pilgrim's Bounty
-- (26) in the dump. 2026_11_18_46 took them off both and put them on Brewfest (24) (8.3.7 has no wagons there,
-- so they went with the Brewfest-named leftovers on 26). Each has Winter Veil presents and lights on top
-- (2-4 yards up), so they belong to Winter Veil only.
-- Safe to run twice.

DELETE FROM `game_event_gameobject` WHERE `guid` IN (200454,200763,202533);
INSERT INTO `game_event_gameobject` (`eventEntry`,`guid`) VALUES (2,200454),(2,200763),(2,202533);
