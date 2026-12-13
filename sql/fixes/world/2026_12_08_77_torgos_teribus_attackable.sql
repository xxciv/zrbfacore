-- Torgos! 10035 / 10036 and Evil Draws Near 10923 (Teribus the Cursed, Terokkar): the summoned bosses can't be attacked
-- (Four, 2026-12-11: Torgos came in from Trachela's Carcass but stayed unattackable, hovering).
-- Both templates carry unit_flags 0x100 (immune to players), in our dump and in TDB 8.3.7 alike, and no
-- script ever clears it (TDB does that for Vakkiz with SAI action 19; nothing similar exists for these
-- two). They are only ever summoned for their quest, so the flag is cleared on the template.
-- Torgos also gets TDB's InhabitType 3 (ground + water) instead of our 5 (ground + air), so he lands
-- instead of hovering out of reach.
UPDATE `creature_template` SET `unit_flags`=`unit_flags`&~256 WHERE `entry` IN (18707,22441);
UPDATE `creature_template` SET `InhabitType`=3 WHERE `entry`=18707;
SELECT `entry`,`name`,`faction`,`unit_flags`,`InhabitType` FROM `creature_template` WHERE `entry` IN (18707,22441);
