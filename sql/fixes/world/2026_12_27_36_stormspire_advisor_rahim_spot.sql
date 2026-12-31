-- World fixes: The Stormspire, 2026-12-27 (Wayfarer)
-- Protectorate Advisor Rahim 22899 (guid 126533, quest giver) stood on furniture (z 356.26). Four moved him forward
-- in game; this records his new spot so a database reload keeps it. Safe to run twice.
UPDATE `creature` SET `position_x`=4099.770508,`position_y`=2943.552979,`position_z`=354.522064 WHERE `guid`=126533 AND `id`=22899;

-- check: rahim_z 354.52
SELECT ROUND(`position_z`,2) AS rahim_z FROM `creature` WHERE `guid`=126533;
