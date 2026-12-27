-- Herald 2026-12-26: To Rule The Skies (11078). Obsidia (23282) dropped Obsidia's teeth item (32732) only 55% of
-- the time (dump); TDB 8.3.7 and the other three Ogri'la dragons (Rivendark, Furywing, Insidion) have 100%.
-- A single named quest source drops at 100% (Four's rule).
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=23282 AND `Item`=32732;
SELECT `Entry`,`Item`,`Chance`,`QuestRequired` FROM `creature_loot_template` WHERE `Item`=32732 ORDER BY `Entry`;
