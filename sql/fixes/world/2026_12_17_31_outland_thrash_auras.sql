-- Gutripper (18257) hit several times a second. The dump gives four Outland beasts a permanent
-- Thrash aura (3417: on hit, chance to trigger 3391 = two extra attacks). TDB 8.3.7 has no aura on
-- any of them, so their melee comes in bursts of three swings.
--   Nagrand:      Gutripper 18257 (rare, Windroc Mastery), Greater Windroc 17129
--   Zangarmarsh:  Fen Strider 18134, Marticar 18680
-- Damage, health and Gut Rip are unchanged (same as TDB).
UPDATE `creature_template_addon` SET `auras`=NULL WHERE `entry` IN (17129,18134,18257,18680) AND `auras`='3417';
SELECT COUNT(*) AS `thrash_left` FROM `creature_template_addon` WHERE `entry` IN (17129,18134,18257,18680) AND `auras` LIKE '%3417%';
