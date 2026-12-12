-- The Final Code 10446 / 10447 (Terokkar): The Final Code 29912 only drops from Sharth Voldoun 18554 (one spawn).
-- Ours 84%, TDB 8.3.7 100%. Four killed him without a drop (2026-12-12). Unique single-source drop -> 100%.
-- Note: it is a quest helper item (ItemDrop1) with MaxCount 1, so it also won't drop while one is already in
-- your bags or bank.
UPDATE `creature_loot_template` SET `Chance`=100 WHERE `Entry`=18554 AND `Item`=29912;
SELECT `Entry`,`Item`,`Chance`,`QuestRequired` FROM `creature_loot_template` WHERE `Entry`=18554 AND `Item`=29912;
