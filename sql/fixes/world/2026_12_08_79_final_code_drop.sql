-- The Final Code 10446 / 10447 (Terokkar): The Final Code 29912 only drops from Sharth Voldoun 18554 (one spawn).
-- Ours 84%, TDB 8.3.7 100%. Four killed him without a drop (2026-12-12). Unique single-source drop -> 100%.
-- Note: it is a quest helper item (ItemDrop1) with MaxCount 1, so it also won't drop while one is already in
-- your bags or bank.
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=18554 AND `Item`=29912;
SELECT `Entry`,`Item`,`Chance`,`QuestRequired` FROM `creature_loot_template` WHERE `Entry`=18554 AND `Item`=29912;

-- Same rule for every other quest item with a single named source in Terokkar / Shattrath quests
-- (Four, 2026-12-12: "Why was this missed?" - the first pass only applied the 100% rule to objective items
-- under 50% and to the bosses it was already fixing; helper items and drops between 50% and 99% slipped by):
--  Crackin' Some Skulls 10009: Floon's Debt 25769 (Floon) 83%, Raliq's Debt 25767 98.5%, Coosh'coosh's Debt 25768 98.5%
--  Levixus the Soul Caller 10253: Levixus's head 28677 (Levixus) 51%
--  Torgos!: Trachela's Carcass 30618 (Trachela) 99.4%
--  The Second and Third Fragments 9832: Second / Third Fragment 24487 / 24488 (their guardians) 99%
UPDATE `creature_loot_template` SET `Chance`=100 WHERE (`Entry`,`Item`) IN
 ((18588,25769),(18585,25767),(18586,25768),(19847,28677),(21515,30618),(22891,24487),(22892,24488));
