-- Shadow of the Betrayer (1195), "Akama's Promise" criteria (Four, 2026-12-31). Run against bfa_hotfixes.
--
-- Criteria 38706 asks for quest 11052, the removed copy of Akama's Promise (started from the Medallion of
-- Karabor item; no NPC or item offers it, here or in TDB). The live quest is 10708 from Akama, so turning it
-- in never counted and the achievement could not finish. The criteria now asks for 10708; every other field
-- is the client's own value.
--
-- hotfix_data: table hash 0x6FD42706 (1876174598) is Criteria.db2; hotfix id 96xxxxx (criteria).
-- Players who already turned in 10708 get the criteria at their next login.
-- Restart worldserver, delete the client Cache folder, log in. Safe to run more than once.
DELETE FROM `criteria` WHERE `ID`=38706;
INSERT INTO `criteria` (`ID`, `Type`, `Asset`, `ModifierTreeId`, `StartEvent`, `StartAsset`, `StartTimer`, `FailEvent`, `FailAsset`, `Flags`, `EligibilityWorldStateID`, `EligibilityWorldStateValue`, `VerifiedBuild`) VALUES
(38706, 27, 10708, 0, 0, 0, 0, 0, 0, 0, 0, 0, 35662);
DELETE FROM `hotfix_data` WHERE `TableHash`=1876174598 AND `RecordId`=38706;
INSERT INTO `hotfix_data` (`Id`, `TableHash`, `RecordId`, `Deleted`, `VerifiedBuild`) VALUES
(9638706, 1876174598, 38706, 0, 35662);

SELECT 'akamas_promise_criteria' AS `check`,
 (SELECT `Asset` FROM `criteria` WHERE `ID`=38706) AS `asset_10708`,
 (SELECT COUNT(*) FROM `hotfix_data` WHERE `TableHash`=1876174598 AND `RecordId`=38706) AS `hotfix_rows_1`;
