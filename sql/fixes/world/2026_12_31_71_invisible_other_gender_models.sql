-- Commander Hobb (23434, Sanctum of the Stars), Four 2026-12-31: only his axe showed, the body was invisible.
-- `.npc info` showed display 21342 instead of his own 21505. creature_model_info lists 21342 (an invisible
-- stalker model) as the "other gender" of 21505, in TDB 8.3.7 too, and the core swaps to the other-gender
-- display at random (50%) on every spawn. Game-wide, 11 displays link to an invisible model that way; this
-- clears those links, so the NPC always gets its own model. Affected spawned NPCs include Commander Hobb and
-- Thrall 19556 (19015 -> 17612); the rest are trigger/target bunnies and cannons, which lose nothing.
-- Safe to run twice.

UPDATE `creature_model_info` SET `DisplayID_Other_Gender`=0 WHERE
 (`DisplayID`=2582 AND `DisplayID_Other_Gender`=15880) OR
 (`DisplayID`=3232 AND `DisplayID_Other_Gender`=17200) OR
 (`DisplayID`=3680 AND `DisplayID_Other_Gender`=11686) OR
 (`DisplayID`=7907 AND `DisplayID_Other_Gender`=11686) OR
 (`DisplayID`=17519 AND `DisplayID_Other_Gender`=17612) OR
 (`DisplayID`=18190 AND `DisplayID_Other_Gender`=15880) OR
 (`DisplayID`=19015 AND `DisplayID_Other_Gender`=17612) OR
 (`DisplayID`=20927 AND `DisplayID_Other_Gender`=14501) OR
 (`DisplayID`=21505 AND `DisplayID_Other_Gender`=21342) OR
 (`DisplayID`=21584 AND `DisplayID_Other_Gender`=15880) OR
 (`DisplayID`=21693 AND `DisplayID_Other_Gender`=21072);

SELECT 'invisible_other_gender' AS `check`,
 (SELECT COUNT(*) FROM `creature_model_info` WHERE `DisplayID` IN (2582,3232,3680,7907,17519,18190,19015,20927,21505,21584,21693) AND `DisplayID_Other_Gender`<>0) AS `links_left_0`,
 (SELECT `DisplayID_Other_Gender` FROM `creature_model_info` WHERE `DisplayID`=21505) AS `hobb_other_gender_0`;
