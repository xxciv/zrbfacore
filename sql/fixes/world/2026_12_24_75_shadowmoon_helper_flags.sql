-- Shadowmoon Valley: directive checks added 2026-12-24 after Ogri'la (helper bunny flags, empty AI, layout, C++ text,
-- hard-hitting normal-rank quest targets). Values copied from TDB 8.3.7.
-- Enraged Earthen / Watery / Airy Souls: the Enraged Spirits' script (npc_enraged_spirit) summons them on death and
-- walks them to a Totem of Spirits. TDB has no static ones; the dump left one of each standing, hostile and
-- attackable, at random spots. Removed; templates get TDB's trigger flags (the summons are moved by the spirit's script).
DELETE FROM `creature_addon` WHERE `guid` IN (315255,315266,315279);
DELETE FROM `creature` WHERE `guid` IN (315255,315266,315279) AND `id` IN (21073,21109,21116);
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `unit_flags`=768 WHERE `entry`=21073;
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `unit_flags`=0, `AIName`='' WHERE `entry`=21109;
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `unit_flags`=768, `AIName`='' WHERE `entry`=21116;
-- Invisible helpers and credit markers missing TDB's trigger (128) / civilian (2) flags; empty SmartAI dropped where
-- TDB has none and we have no rows.
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130 WHERE `entry`=21512;  -- Invis Legion Hold Glyph (keeps its script)
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `AIName`='' WHERE `entry` IN (21210,21807,21924,22139,22417,23443,23454);
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|130, `unit_flags`=33555200, `AIName`='' WHERE `entry` IN (21939,21940);  -- Illidari Blade Target / Bane Caster
UPDATE `creature_template` SET `flags_extra`=`flags_extra`|128, `AIName`='' WHERE `entry`=21872;  -- The Voice of Gorefiend
-- Static NPCs TDB keeps immune to players (ours could be pulled or attacked):
UPDATE `creature_template` SET `unit_flags`=768 WHERE `entry`=21768;  -- Vagath (Legion Hold, elite, hostile)
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|256, `flags_extra`=`flags_extra`|2 WHERE `entry`=21949;  -- Fel Reaver Sentinel x7 (Legion Hold)
UPDATE `creature_template` SET `unit_flags`=`unit_flags`|256 WHERE `entry` IN (21657,22112,18528);  -- Neltharaku, Karynaku, Xi'ri
SELECT `entry`, `name`, `faction`, `unit_flags`, `flags_extra`, `AIName` FROM `creature_template` WHERE `entry` IN (21073,21109,21116,21512,21210,21807,21924,22139,22417,23443,23454,21939,21940,21872,21768,21949,21657,22112,18528);
SELECT COUNT(*) AS static_enraged_souls FROM `creature` WHERE `id` IN (21073,21109,21116);
