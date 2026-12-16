-- World fixes: The Abominable Greench (Winter Veil, You're a Mean One... 7043) (2026-12-15)
-- Found: Stolen Treats (17662), the quest's item, dropped from the Greench (54499) at 1% and without the quest
-- flag. 8.3.7 moved the Greench from 13602 (now Racksum Greep) to 54499; the old 13602 row (95%, quest only)
-- stayed behind and the new one got a 1% scrap row. The Greench is the only source: 100%, quest only.
-- Tuning (Four, 2026-12-15): soloable world boss, harder than the Ring of Blood fights but beatable by one
-- player using everything. Ring of Blood bosses solo (group-quest scaling) come out at 4.0-6.4 health and
-- 2.6 damage (HealthModifier 10-16 x 0.40, DamageModifier 7.5 x 0.35). The Greench had 40 health (about
-- 6x the hardest of them) and 1 damage. Now 10 health (about 1.6x Warmaul Champion solo) and 3.25 damage
-- (about 1.25x). He keeps Cleave and Shrink Heart (stacking 2% health every 2 sec, cleared by moving).
-- Safe to run twice.

UPDATE `creature_loot_template` SET `Chance`=100, `QuestRequired`=1 WHERE `Entry`=54499 AND `Item`=17662;

UPDATE `creature_template` SET `HealthModifier`=10, `DamageModifier`=3.25 WHERE `entry`=54499;
