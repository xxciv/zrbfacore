-- World fixes: Manaforge Ultris (Netherstorm), 2026-12-28 (Wayfarer)
-- Unending Voidwraiths 19568 are scenery: unselectable void creatures that drift between the Ultris pipes on short paths.
-- TDB 8.3.7 makes them flyers (InhabitType 4) and civilians (flags_extra 2); ours had InhabitType 3 (ground + water), so
-- gravity pulled them down between path points and they slid and dropped through the air (Four's video, guids 57520/57521).
-- Two of ours (57526, 57557) also wandered in mid-air next to another wraith; TDB has those two on paths elsewhere
-- (69987, 69988), so they move to TDB's spots and paths (already in our waypoint_data). Safe to run twice.
UPDATE `creature_template` SET `InhabitType`=4,`flags_extra`=`flags_extra`|2 WHERE `entry`=19568;
UPDATE `creature` SET `position_x`=3915.08,`position_y`=2111.54,`position_z`=274.422,`orientation`=1.72108,`spawndist`=0,`MovementType`=2 WHERE `guid`=57526 AND `id`=19568;
UPDATE `creature` SET `position_x`=3887.31,`position_y`=2258.43,`position_z`=214.298,`orientation`=1.7733,`spawndist`=0,`MovementType`=2 WHERE `guid`=57557 AND `id`=19568;
DELETE FROM `creature_addon` WHERE `guid` IN (57526,57557);
INSERT INTO `creature_addon` (`guid`,`path_id`,`mount`,`bytes1`,`bytes2`,`emote`,`aiAnimKit`,`movementAnimKit`,`meleeAnimKit`,`visibilityDistanceType`,`auras`) VALUES
(57526,699870,0,0,1,0,0,0,0,0,''),
(57557,699880,0,0,1,0,0,0,0,0,'');

-- check: voidwraith_inhabit 4, on_paths 11
SELECT (SELECT `InhabitType` FROM `creature_template` WHERE `entry`=19568) AS voidwraith_inhabit,
       (SELECT COUNT(*) FROM `creature` c JOIN `creature_addon` a ON a.`guid`=c.`guid` WHERE c.`id`=19568 AND c.`MovementType`=2 AND a.`path_id`<>0) AS on_paths;
