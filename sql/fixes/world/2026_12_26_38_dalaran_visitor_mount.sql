-- Dalaran Visitor 32601 (blood elf): the dump's template addon gives her no mount and anim tier 2
-- (bytes1 0x02000000, the hover/swim pose), so she flew in lying flat in the air and kept that
-- pose on the ground after landing ("swimming through the air", Four 2026-12-26).
-- AzerothCore: mount 22471, bytes1 0, like the other five visitors who ride in.
UPDATE `creature_template_addon` SET `mount`=22471,`bytes1`=0 WHERE `entry`=32601;
SELECT `entry`,`mount`,`bytes1` FROM `creature_template_addon` WHERE `entry`=32601;
