-- Adversarial Blood 11885 / Tokens of the Descendants 11074 (Skettis): the four Skettis bosses are called
-- at a Skull Pile with 10 Time-Lost Scrolls 32620 (reagent of the summon spells 40632/40640/40642/40644,
-- C++ go_skull_pile). Our loot rows had QuestRequired=1, but the scroll is neither a quest objective nor a
-- quest ItemDrop, so the core never drops it (Player::HasQuestForItem) and the bosses can't be summoned.
-- TDB 8.3.7 has QuestRequired=0. Rates kept (ours 56-57% on the Skettis arakkoa; TDB 45%).
UPDATE `creature_loot_template` SET `QuestRequired`=0 WHERE `Item`=32620 AND `QuestRequired`=1;
