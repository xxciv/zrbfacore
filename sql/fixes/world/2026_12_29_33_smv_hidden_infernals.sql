-- Shadowmoon Valley: the dump flagged three visible creatures as invisible triggers (flags_extra 0x80); TDB 8.3.7 has 0.
-- A trigger shows the invisible model 11686 and can't be selected, but these still fight:
--   Newly Crafted Infernal 19759 (The Deathforge, 6 spawns) and Karabor Infernal 23044 burn players with Immolation unseen.
--   Mine Car 23289 (Netherwing Mines, 4 spawns) was invisible.
-- They also had InhabitType 4 (fly only), so once visible they floated in the air; TDB has 3 (ground + water).
-- Safe to run twice.
UPDATE `creature_template` SET `flags_extra`=`flags_extra`&~128,`InhabitType`=3 WHERE `entry` IN (19759,23044,23289);
SELECT COUNT(*) AS `hidden_triggers` FROM `creature_template` WHERE `entry` IN (19759,23044,23289) AND `flags_extra`&128;
SELECT COUNT(*) AS `ground_walkers` FROM `creature_template` WHERE `entry` IN (19759,23044,23289) AND `InhabitType`=3;
