-- Herald 2026-12-27: SmartAI scripts where two linked steps (event 61) share one id. The core runs only the
-- first of them (FindLinkedEvent: first row with that id, ordered by link); the others never ran.
-- Found with Wrangle Some Aether Rays! (credit row behind the second id-1 step). 86 scripts fixed here:
--  - a second step that repeats the first is dropped, and the step it led to is chained on;
--  - a different second step gets a new id and is chained after the end of the first step's chain;
--  - an "on aggro" step goes back on the aggro row that pointed at it (ranged-mob template mix-ups).
-- Left alone: 62 scripts where the skipped step only repeats something that already runs, and
-- Gurgthock 18471 (Ring of Blood, confirmed working; both steps start the same fight script).
-- Changes per script:
--   2206/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   2206/0: aggro row 0 relinked 1 -> 21
--   3282/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   3282/0: aggro row 0 relinked 2 -> 21
--   3377/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   3377/0: aggro row 0 relinked 1 -> 21
--   3382/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   3382/0: aggro row 0 relinked 1 -> 21
--   3384/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   3384/0: aggro row 0 relinked 1 -> 21
--   4654/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   4654/0: aggro row 0 relinked 1 -> 21
--   5251/0 id 2: Woodpaw Trapper - On Aggro - Stop Attack -> new id 24
--   5251/0: aggro row 1 relinked 2 -> 24
--   6190/0 id 2: Stop Melee Attack on Aggro -> new id 18
--   6190/0: aggro row 0 relinked 1 -> 18
--   10378/0 id 1: dropped repeat of winner (Omusa Thunderhorn - On Aggro - Summon En)
--   19456/0 id 3: Whitebark's Spirit - Between 0-30% Healt -> new id 10
--   20281/0 id 7: Drijya - WP 3 - emote state_work_mining -> new id 23
--   20281/0 id 11: Drijya - WP 9 - emote state_work_mining -> new id 24
--   20281/0 id 15: Drijya - WP 13 - emote state_work_mining -> new id 25
--   22267/0 id 1: Magic Sucker Device Buttress - On Just S -> new id 7
--   23678/0 id 2: Link - change faction -> new id 5
--   24399/0 id 1: dropped repeat of winner (Steel Gate Chief Archaeologist - On Link)
--   24669/0 id 1: Link - Set Unattackable -> new id 4
--   25342/0 id 3: Link - Forced Despawn after Torch -> new id 5
--   25343/0 id 3: Link - Forced Despawn after Torch -> new id 5
--   26179/0 id 3: Taunka'le Refugee - On gossip option sel -> new id 10
--   26184/0 id 3: Taunka'le Refugee - On gossip option sel -> new id 10
--   26482/0 id 1: Arctic Grizzly - Event Linked - Credit -> new id 3
--   27200/0 id 1: Offering Bunny - Linked - Cast kill cred -> new id 4
--   27959/0 id 9: dropped repeat of winner (Your Inner Turmoil - On Just Died - Morp)
--   28133/0 id 2: Link - Despawn -> new id 3
--   28141/0 id 2: Link - Despawn -> new id 3
--   28143/0 id 2: Link - Despawn -> new id 3
--   29384/0 id 1: GossipSelect - SetNPCFlag -> new id 5
--   30263/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   30263/0: aggro row 0 relinked 1 -> 21
--   32467/0 id 1: Skeletal Reaver - Linked with previous e -> new id 3
--   33071/0 id 2: Stop Melee Attack on Aggro -> new id 22
--   33071/0: aggro row 0 relinked 2 -> 22
--   34309/0 id 2: Stop Melee Attack on Aggro -> new id 22
--   34309/0: aggro row 0 relinked 1 -> 22
--   34706/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   34706/0: aggro row 0 relinked 2 -> 21
--   34835/0 id 4: Link - Set HP 100% -> new id 8
--   34876/0 id 4: Link - Set HP 100% -> new id 9
--   34877/0 id 4: Link - Set HP 100% -> new id 10
--   34878/0 id 4: Link - Set HP 100% -> new id 10
--   34969/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   34969/0: aggro row 0 relinked 1 -> 21
--   35333/0 id 2: Stop Melee Attack on Aggro -> new id 26
--   35333/0: aggro row 0 relinked 1 -> 26
--   36015/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   36015/0: aggro row 0 relinked 1 -> 21
--   36156/0 id 1: Summon Mutant Tentacle on Death -> new id 3
--   36660/0 id 2: Stop Melee Attack on Aggro -> new id 22
--   36660/0: aggro row 0 relinked 1 -> 22
--   38035/0 id 1: Chemical Wagon - Spell Hit - Cast Cosmet -> new id 3
--   40069/0 id 2: Horde Poacher - On Aggro - Stop Attackin -> new id 23
--   40069/0: aggro row 1 relinked 2 -> 23
--   45772/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   45772/0: aggro row 0 relinked 1 -> 21
--   46134/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   46134/0: aggro row 0 relinked 1 -> 21
--   47699/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   47699/0: aggro row 0 relinked 1 -> 21
--   47974/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   47974/0: aggro row 0 relinked 1 -> 21
--   48012/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   48012/0: aggro row 0 relinked 1 -> 21
--   48514/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   48514/0: aggro row 0 relinked 1 -> 21
--   49253/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   49253/0: aggro row 0 relinked 1 -> 21
--   49255/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   49255/0: aggro row 0 relinked 1 -> 21
--   204019/1 id 1: Makeshift Cage - On Gameobject State Cha -> new id 4
--   -271458/0 id 1001: Frightened Peon - On Spellhit '<Spell no -> new id 1004
--   2663/0 id 1: dropped repeat of winner (Link - Close Gossip)
--   35566/0 id 1:  Linked - Invoker: Cast spell 68630 to A -> new id 4
--   35906/0 id 1: Lord Godfrey - Remove Aura Worgen Bite -> new id 5
--   36231/0 id 1: Horrid Abomination - Say Random Text -> new id 5
--   36332/0 id 1: Link - Add to Personal Visibility for Ow -> new id 14
--   38611/0 id 1: Link - Spawn Tobias -> new id 5
--   38805/0 id 1: Link - Set Unattackable -> new id 14
--   41499/0 id 1: Lost Wardens - SAY -> new id 4
--   41989/0 id 1: Frightened Peon - On Spellhit '<Spell no -> new id 4
--   42598/0 id 2: link - say 0 -> new id 5
--   42736/0 id 5: Kill Target -> new id 8
--   42736/0: feeding step 6 linked to orphan credit row 7 (I Think She's Hungry)
--   44928/0 id 1: on gossip hello - kill credit 44928 -> new id 5
--   44928/0 id 2: Stagecoach Carriage - Cast Parachute -> new id 6
--   46402/0 id 2: Stop Melee Attack on Aggro -> new id 21
--   46402/0: aggro row 0 relinked 1 -> 21
--   46964/0 id 2: dropped repeat of winner (Say Text on Cast Pistol Barrage)
--   54763/0 id 1: Link - Kill Credit -> new id 5
--   55556/0 id 2: dropped repeat of winner (Shu - On Gossip Select - Invoker Cast Su)
--   56236/0 id 1: Link - Remove Quest Vehicle Aura from Ow -> new id 10
--   60741/0 id 5: Ji Firepaw - On Movement Inform - Move t -> new id 9
--   60900/0 id 5: Ji Firepaw - On WP Ended - Add Phase -> new id 7
--   60978/0 id 6: dropped repeat of winner (Link - Set Faction 35)
--   60979/0 id 6: dropped repeat of winner (Link - Set Faction 35)
--   60980/0 id 6: dropped repeat of winner (Link - Set Faction 35)
--   60994/0 id 6: dropped repeat of winner (Link - Set Faction 35)
--   60996/0 id 6: dropped repeat of winner (Link - Set Faction 35)
--   60997/0 id 4: dropped repeat of winner (Link - Set Faction 35)
--   61004/0 id 5: dropped repeat of winner (Link - Set Faction 35)
--   61006/0 id 5: dropped repeat of winner (Link - Set Faction 35)
--   61007/0 id 5: dropped repeat of winner (Link - Set Faction 35)
--   61012/0 id 7: dropped repeat of winner (Link - Set Faction 35)
--   61013/0 id 5: dropped repeat of winner (Link - Set Faction 35)
--   62081/0 id 1: Ji Firepaw - Just Spawned - Remove Phase -> new id 12
--   109940/0 id 1: dropped repeat of winner (Link - Summon NPC)
--   121230/0 id 11: link - killcredit -> new id 17
--   124988/0 id 1: dropped repeat of winner (link - action)
DELETE FROM `smart_scripts` WHERE `entryorguid`=2206 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2206,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,10277,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(2206,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(2206,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(2206,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(2206,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(2206,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(2206,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,10277,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(2206,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(2206,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(2206,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(2206,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(2206,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(2206,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(2206,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(2206,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(2206,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(2206,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(2206,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(2206,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(2206,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(2206,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(2206,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(2206,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3282 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3282,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(3282,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(3282,0,1,2,2,0,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(3282,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(3282,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(3282,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(3282,0,4,5,9,1,100,0,5,30,6800,9200,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(3282,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(3282,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(3282,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(3282,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(3282,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(3282,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(3282,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(3282,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(3282,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(3282,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(3282,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(3282,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(3282,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(3282,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(3282,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(3282,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3377 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3377,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(3377,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(3377,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(3377,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(3377,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(3377,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(3377,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(3377,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(3377,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(3377,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(3377,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(3377,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(3377,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(3377,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(3377,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(3377,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(3377,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(3377,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(3377,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(3377,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(3377,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(3377,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(3377,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3382 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3382,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(3382,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(3382,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(3382,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(3382,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(3382,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(3382,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(3382,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(3382,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(3382,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(3382,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(3382,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(3382,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(3382,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(3382,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(3382,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(3382,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(3382,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(3382,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(3382,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(3382,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(3382,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(3382,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=3384 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(3384,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(3384,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(3384,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(3384,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(3384,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(3384,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(3384,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(3384,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(3384,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(3384,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(3384,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(3384,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(3384,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(3384,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(3384,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(3384,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(3384,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(3384,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(3384,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(3384,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(3384,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(3384,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(3384,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=4654 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(4654,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(4654,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(4654,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(4654,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(4654,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(4654,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(4654,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(4654,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(4654,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(4654,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(4654,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(4654,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(4654,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(4654,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(4654,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(4654,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(4654,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(4654,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(4654,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(4654,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(4654,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(4654,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(4654,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=5251 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(5251,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(5251,0,0,1,4,0,100,513,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - On Aggro - Disable Combat Movement (No Repeat)'),
(5251,0,1,24,61,0,100,513,0,0,0,0,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Woodpaw Trapper - On Aggro - Cast \'Shoot\' (No Repeat)'),
(5251,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(5251,0,24,3,61,0,100,513,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - On Aggro - Stop Attacking (No Repeat)'),
(5251,0,3,0,61,0,100,513,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - On Aggro - Set Event Phase 1 (No Repeat)'),
(5251,0,3,5,9,0,100,0,5,30,18000,19000,0,'',11,80009,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Serpent Sting'),
(5251,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 5-30 Range - Cast \'Shoot\' (Phase 1)'),
(5251,0,5,0,61,1,100,0,5,30,2300,3900,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 5-30 Range - Set Sheath Ranged (Phase 1)'),
(5251,0,6,7,9,1,100,512,30,80,1000,1000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 30-80 Range - Enable Combat Movement (Phase 1)'),
(5251,0,7,0,61,1,100,512,30,80,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 30-80 Range - Start Attacking (Phase 1)'),
(5251,0,8,9,9,1,100,512,0,10,1000,1000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 0-10 Range - Enable Combat Movement (Phase 1)'),
(5251,0,9,10,61,1,100,512,0,10,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 0-10 Range - Set Sheath Melee (Phase 1)'),
(5251,0,10,0,61,1,100,512,0,10,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 0-10 Range - Start Attacking (Phase 1)'),
(5251,0,11,12,9,1,100,512,11,25,1000,1000,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 11-25 Range - Disable Combat Movement (Phase 1)'),
(5251,0,12,13,61,1,100,512,11,25,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 11-25 Range - Stop Attacking (Phase 1)'),
(5251,0,13,0,61,1,100,512,11,25,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 11-25 Range - Set Sheath Ranged (Phase 1)'),
(5251,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - On Evade - Set Sheath Melee (Phase 1) (No Repeat)'),
(5251,0,15,0,61,1,100,513,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - On Evade - Set Event Phase 0 (Phase 1) (No Repeat)'),
(5251,0,16,0,2,1,100,513,0,15,1000,1000,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'Woodpaw Trapper - Between 0-15% Health - Set Event Phase 2 (Phase 1) (No Repeat)'),
(5251,0,17,0,2,2,100,1,0,15,1000,1000,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - Between 0-15% Health - Flee For Assist (Phase 2) (No Repeat)'),
(5251,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - On Evade - Set Sheath Melee (Phase 2) (No Repeat)'),
(5251,0,19,0,61,2,100,513,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - On Evade - Set Event Phase 0 (Phase 2) (No Repeat)'),
(5251,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(5251,0,21,0,4,1,25,1,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text on Aggro'),
(5251,0,22,5,9,1,100,0,5,30,18000,19000,0,'',11,80009,0,0,0,0,0,2,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 5-30 Range - Cast \'Serpent Sting\' (Phase 1)'),
(5251,0,23,5,9,1,100,0,0,5,33000,35000,0,'',11,80018,1,0,0,0,0,1,0,0,0,0,0,0,0,'Woodpaw Trapper - Within 0-5 Range - Cast \'Frost Trap\' (Phase 1)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=6190 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(6190,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,69592,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Hurl Spear'),
(6190,0,0,18,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(6190,0,1,2,2,0,100,1,0,30,1000,1000,0,'',11,63227,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Enrage at 30% HP'),
(6190,0,2,0,61,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 30% HP'),
(6190,0,18,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(6190,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(6190,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,69592,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Hurl Spear'),
(6190,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(6190,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Hurl Spear Range'),
(6190,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Hurl Spear Range'),
(6190,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Hurl Spear Range'),
(6190,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Hurl Spear Range'),
(6190,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Hurl Spear Range'),
(6190,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(6190,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(6190,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(6190,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(6190,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(6190,0,16,17,2,1,100,1,0,30,0,0,0,'',11,63227,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Enrage at 30% HP'),
(6190,0,17,0,61,1,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 30% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=10378 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(10378,0,0,1,4,0,100,0,0,0,0,0,0,'',12,9297,5,30000,0,0,0,1,0,0,0,0,0,0,0,'Omusa Thunderhorn - On Aggro - Summon Enraged Wyvern'),
(10378,0,1,2,61,0,100,0,0,0,0,0,0,'',33,37759,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Objective Credit to Invoker'),
(10378,0,2,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Omusa Thunderhorn - On Aggro - Say Line 0');
DELETE FROM `smart_scripts` WHERE `entryorguid`=19456 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(19456,0,0,0,54,0,100,512,0,0,0,0,0,'',42,0,25,0,0,0,0,1,0,0,0,0,0,0,0,'Whitebark\'s Spirit - On Just Summoned - Set Invincibility Hp 25%'),
(19456,0,1,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Whitebark\'s Spirit - On Aggro - Say Line 0'),
(19456,0,1,2,2,0,100,0,3,20,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'If <20% hp - Set faction'),
(19456,0,2,0,25,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'+'),
(19456,0,2,3,2,0,100,512,24,26,120000,120000,0,'',102,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Whitebark\'s Spirit - Between 24-26% Health - Set Health Regeneration Off'),
(19456,0,3,10,61,0,100,0,0,0,0,0,0,'',41,30000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Despawn'),
(19456,0,10,4,61,0,100,512,0,0,0,0,0,'',101,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Whitebark\'s Spirit - Between 0-30% Health - Set Home Position (No Repeat)'),
(19456,0,4,5,61,0,100,512,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Whitebark\'s Spirit - Between 0-30% Health - Set Faction 35 (No Repeat)'),
(19456,0,5,6,61,0,100,512,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Whitebark\'s Spirit - Between 0-30% Health - Say Line 1 (No Repeat)'),
(19456,0,6,0,61,0,100,512,0,0,0,0,0,'',24,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Whitebark\'s Spirit - Between 0-30% Health - Evade (No Repeat)'),
(19456,0,7,0,0,0,100,0,2500,5500,12000,14500,0,'',11,31287,0,0,0,0,0,2,0,0,0,0,0,0,0,'Whitebark\'s Spirit - In Combat - Cast \'Entangling Roots\' (No Repeat)'),
(19456,0,8,0,0,0,100,0,7500,7500,9500,16000,0,'',11,11442,0,0,0,0,0,2,0,0,0,0,0,0,0,'Whitebark\'s Spirit - In Combat - Cast \'Withered Touch\''),
(19456,0,9,0,1,0,100,512,60000,60000,60000,60000,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Whitebark\'s Spirit - Out of Combat - Despawn Instant');
DELETE FROM `smart_scripts` WHERE `entryorguid`=20281 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(20281,0,0,0,19,0,100,0,10310,0,0,0,0,'',80,2028100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On Quest Accept - Action list'),
(20281,0,1,0,19,0,100,0,10310,0,0,0,0,'',1,1,7000,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - quest "Sabotage the Warp-Gate!" aceptada - decir texto 1'),
(20281,0,1,2,40,0,100,0,5,0,0,0,0,'',54,7000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - WP Pause'),
(20281,0,2,0,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,12,1,0,0,0,0,0,0,'Drijya - On WP Reached - Talk'),
(20281,0,2,3,52,0,100,0,1,20281,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - text 1 over- decir texto 2'),
(20281,0,3,4,40,0,100,0,6,0,0,0,0,'',54,40000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - WP Pause'),
(20281,0,4,0,61,0,100,0,0,0,0,0,0,'',80,2028101,2,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - Script9'),
(20281,0,5,0,55,0,100,0,2,0,0,0,0,'',1,3,2,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - pausa en WP 2 - decir texto 3'),
(20281,0,5,15,56,0,100,0,6,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Resume - Talk'),
(20281,0,6,7,40,0,100,0,9,0,0,0,0,'',54,40000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - WP Pause'),
(20281,0,7,23,61,0,100,0,0,0,0,0,0,'',80,2028102,2,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - Script9'),
(20281,0,23,8,61,0,100,0,0,0,0,0,0,'',17,233,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - WP 3 - emote state_work_mining'),
(20281,0,8,0,61,0,100,0,0,0,0,0,0,'',80,2028100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - WP 3 - summon Terror Imp script'),
(20281,0,8,15,56,0,100,0,9,0,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Resume - Talk'),
(20281,0,9,0,52,0,100,0,4,20281,0,0,0,'',17,30,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - text 4 over - emote state_none'),
(20281,0,9,10,40,0,100,0,12,0,0,0,0,'',54,40000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - WP Pause'),
(20281,0,10,11,61,0,100,0,0,0,0,0,0,'',45,1,4,0,0,0,0,19,20296,50,0,0,0,0,0,'Drijya - WP reached - Set data'),
(20281,0,11,24,61,0,100,0,0,0,0,0,0,'',17,28,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - WP reached - Set Emote State'),
(20281,0,24,12,61,0,100,0,0,0,0,0,0,'',17,233,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - WP 9 - emote state_work_mining'),
(20281,0,12,0,61,0,100,0,0,0,0,0,0,'',80,2028101,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - WP 9 - summon Legion Shocktrooper script'),
(20281,0,12,15,56,0,100,0,12,0,0,0,0,'',1,4,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Resume - Talk'),
(20281,0,13,0,52,0,100,0,5,20281,0,0,0,'',17,30,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - text 5 over - emote state_none'),
(20281,0,13,14,40,0,100,0,13,0,0,0,0,'',45,1,1,0,0,0,0,19,20296,100,0,0,0,0,0,'Drijya - On WP Reached - Set Data'),
(20281,0,14,0,61,0,100,0,0,0,0,0,0,'',1,5,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Resume - Talk'),
(20281,0,14,15,40,0,100,0,13,0,0,0,0,'',54,60000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - WP 13 reach - pausa 60 seg'),
(20281,0,15,25,61,0,100,0,0,0,0,0,0,'',17,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - Linked - Remove Emote State'),
(20281,0,25,16,61,0,100,0,0,0,0,0,0,'',17,233,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - WP 13 - emote state_work_mining'),
(20281,0,16,0,4,0,100,0,0,0,0,0,0,'',1,7,0,0,0,0,0,12,1,0,0,0,0,0,0,'Drijya - On Aggro - Talk'),
(20281,0,17,0,40,0,100,0,16,0,0,0,0,'',80,2028103,2,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - On WP Reached - Action list'),
(20281,0,18,19,40,0,100,0,14,0,0,0,0,'',54,27000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - WP 14 reach - pausa 27 seg'),
(20281,0,19,0,61,0,100,0,0,0,0,0,0,'',45,1,1,0,0,0,0,9,20296,0,100,0,0,0,0,'Drijya - WP 14 - Set Data Teleporter Explosion Trigger'),
(20281,0,20,21,40,0,100,0,17,0,0,0,0,'',15,10310,0,0,0,0,0,16,0,0,0,0,0,0,0,'Drijya - WP 17 reach - quest credit'),
(20281,0,21,22,61,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.174533,'Drijya - link con anterior - set home orientation'),
(20281,0,22,0,61,0,100,0,0,0,0,0,0,'',1,8,0,0,0,0,0,1,0,0,0,0,0,0,0,'Drijya - link con anterior- say text 8');
DELETE FROM `smart_scripts` WHERE `entryorguid`=22267 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(22267,0,0,1,11,0,100,0,0,0,0,0,0,'',11,38721,0,0,0,0,0,1,0,0,0,0,0,0,0,'Magic Sucker Device Buttress - On Respawn - Cast Magic Sucker Device Channel(dnd)'),
(22267,0,1,7,61,0,100,0,0,0,0,0,0,'',11,38672,0,0,0,0,0,1,0,0,0,0,0,0,0,'Magic Sucker Device Buttress - On Respawn - Cast Magic Sucker Device timer'),
(22267,0,7,2,61,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,19,22258,0,0,0,0,0,0,'Magic Sucker Device Buttress - On Just Summoned - Set Orientation'),
(22267,0,3,0,61,0,100,0,0,0,0,0,0,'',11,38721,0,0,0,0,0,19,22258,0,0,0,0,0,0,'Magic Sucker Device Buttress - On Just Summoned - Cast Magic Sucker Device Channel(dnd)'),
(22267,0,4,0,8,0,100,0,38691,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Magic Sucker Device Buttress - On Spellhit (Magic Sucker Device Despawner, Mob AE) - Despawn'),
(22267,0,5,3,1,0,100,0,0,0,3000,3000,0,'',11,38719,2,0,0,0,0,1,0,0,0,0,0,0,0,'Magic Sucker Device Buttress - IC - Cast Magic Sucker Device Buttress Appearance'),
(22267,0,6,3,0,0,100,0,0,0,3000,3000,0,'',11,38919,2,0,0,0,0,1,0,0,0,0,0,0,0,'Magic Sucker Device Buttress - OOC - Cast Magic Sucker Device Buttress Appearance');
DELETE FROM `smart_scripts` WHERE `entryorguid`=23678 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(23678,0,0,0,0,0,100,0,0,0,3400,4700,0,'',11,9739,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast bolt'),
(23678,0,0,1,8,0,100,1,43340,0,1000,1000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On spellhit - Text emote'),
(23678,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(23678,0,2,5,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(23678,0,5,3,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - change faction'),
(23678,0,3,4,61,0,100,0,0,0,0,0,0,'',46,10,0,0,0,0,0,1,0,0,0,0,0,0,0,'On timer - Move forward'),
(23678,0,4,0,61,0,100,0,0,0,0,0,0,'',41,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=24399 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(24399,0,0,1,62,0,100,0,8954,0,0,0,0,'',11,43533,1,0,0,0,0,7,0,0,0,0,0,0,0,'Steel Gate Chief Archaeologist - On gossip option select - cast spell'),
(24399,0,1,2,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Steel Gate Chief Archaeologist - On gossip option select - close gossip'),
(24399,0,2,0,61,0,100,0,0,0,0,0,0,'',11,43767,0,0,0,0,0,7,0,0,0,0,0,0,0,'Steel Gate Chief Archaeologist - On Link - Cast Invoker');
DELETE FROM `smart_scripts` WHERE `entryorguid`=24669 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(24669,0,0,1,8,0,100,512,44261,1,0,0,0,'',33,24669,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dormant Vrykul - Sleeping Giants quest credit'),
(24669,0,1,4,61,0,100,512,0,0,0,0,0,'',37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dormant Vrykul - Sleeping Giants despawn'),
(24669,0,4,2,61,0,100,0,0,0,0,0,0,'',18,770,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Unattackable'),
(24669,0,2,0,61,0,100,0,0,0,0,0,0,'',17,417,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Emote State'),
(24669,0,3,0,8,0,100,0,44261,0,0,0,0,'',80,2466900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spell Hit from Awakening Rod - Actionlist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25342 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25342,0,0,1,62,0,100,512,9155,0,0,0,0,'',56,34842,1,0,0,0,0,7,0,0,0,0,0,0,0,'Dead Caravan Guard - On Gossip Select - Add Item Warsong Outfit'),
(25342,0,1,0,61,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dead Caravan Guard - On Gossip Select - Forced Despawn'),
(25342,0,2,3,8,0,100,512,45474,0,0,0,0,'',33,25342,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dead Caravan Guard - On Spellhit - Give Quest Credit'),
(25342,0,3,5,61,0,100,512,0,0,0,0,0,'',41,500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dead Caravan Guard - On Spellhit - Despawn'),
(25342,0,5,4,61,0,100,0,0,0,0,0,0,'',41,2000,60,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Forced Despawn after Torch'),
(25342,0,4,0,61,0,100,0,0,0,0,0,0,'',11,104724,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - fire effect for Torch');
DELETE FROM `smart_scripts` WHERE `entryorguid`=25343 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(25343,0,0,1,62,0,100,512,9156,0,0,0,0,'',56,34842,1,0,0,0,0,7,0,0,0,0,0,0,0,'Dead Caravan Worker - On Gossip Select - Add Item Warsong Outfit'),
(25343,0,1,0,61,0,100,512,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dead Caravan Worker - On Gossip Select - Forced Despawn'),
(25343,0,2,3,8,0,100,512,45474,0,0,0,0,'',33,25342,0,0,0,0,0,7,0,0,0,0,0,0,0,'Dead Caravan Worker - On Spellhit - Give Quest Credit'),
(25343,0,3,5,61,0,100,512,0,0,0,0,0,'',41,500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Dead Caravan Worker - On Spellhit - Despawn'),
(25343,0,5,4,61,0,100,0,0,0,0,0,0,'',41,2000,60,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Forced Despawn after Torch'),
(25343,0,4,0,61,0,100,0,0,0,0,0,0,'',11,104724,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - fire effect for Torch');
DELETE FROM `smart_scripts` WHERE `entryorguid`=26179 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26179,0,0,1,62,0,100,0,9303,0,0,0,0,'',11,47029,0,0,0,0,0,7,0,0,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Spellcast Taunka Sworn In'),
(26179,0,0,2,62,0,100,1,26179,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Select Gossip - Say Text'),
(26179,0,1,0,62,0,100,0,26179,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'GossipSelect - SetNPCFlag'),
(26179,0,1,2,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Close gossip'),
(26179,0,2,3,61,0,100,512,0,0,0,0,0,'',33,26179,0,0,0,0,0,7,0,0,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Quest credit'),
(26179,0,3,10,61,0,100,0,0,0,0,0,0,'',41,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Despawn'),
(26179,0,10,4,61,0,100,512,0,0,0,0,0,'',83,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Remove npcflag gossip'),
(26179,0,4,5,61,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,20,188252,20,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Move to Recovered Horde Armaments'),
(26179,0,5,6,61,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,20,188253,20,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Move to Recovered Horde Armaments'),
(26179,0,6,0,61,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,20,188254,20,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Move to Recovered Horde Armaments'),
(26179,0,7,0,34,0,100,512,0,1,0,0,0,'',80,2617900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Taunka\'le Refugee - On movement inform - Run script'),
(26179,0,8,9,34,0,100,512,0,2,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Taunka\'le Refugee - On movement inform - Despawn'),
(26179,0,9,0,61,0,100,512,0,0,0,0,0,'',82,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Add npcflag gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=26184 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26184,0,0,1,62,0,100,0,9303,0,0,0,0,'',11,47029,0,0,0,0,0,7,0,0,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Spellcast Taunka Sworn In'),
(26184,0,0,2,62,0,100,1,26179,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Select Gossip - Say Text'),
(26184,0,1,0,62,0,100,0,26179,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'GossipSelect - SetNPCFlag'),
(26184,0,1,2,61,0,100,512,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Close gossip'),
(26184,0,2,3,61,0,100,512,0,0,0,0,0,'',33,26179,0,0,0,0,0,7,0,0,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Quest credit'),
(26184,0,3,10,61,0,100,0,0,0,0,0,0,'',41,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Despawn'),
(26184,0,10,4,61,0,100,512,0,0,0,0,0,'',83,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Remove npcflag gossip'),
(26184,0,4,5,61,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,20,188252,20,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Move to Recovered Horde Armaments'),
(26184,0,5,6,61,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,20,188253,20,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Move to Recovered Horde Armaments'),
(26184,0,6,0,61,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,20,188254,20,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Move to Recovered Horde Armaments'),
(26184,0,7,0,34,0,100,512,0,1,0,0,0,'',80,2617900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Taunka\'le Refugee - On movement inform - Run script'),
(26184,0,8,9,34,0,100,512,0,2,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Taunka\'le Refugee - On movement inform - Despawn'),
(26184,0,9,0,61,0,100,512,0,0,0,0,0,'',82,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Taunka\'le Refugee - On gossip option select - Add npcflag gossip');
DELETE FROM `smart_scripts` WHERE `entryorguid`=26482 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(26482,0,0,1,23,0,100,1,47628,1,1,1,0,'',11,47675,0,0,0,0,0,1,0,0,0,0,0,0,0,'Arctic Grizzly - On Aura - Cast Recently Inoculated'),
(26482,0,1,3,61,0,100,0,0,0,0,0,0,'',41,30000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Despawn'),
(26482,0,3,2,61,0,100,513,0,0,0,0,0,'',11,47665,0,0,0,0,0,18,40,0,0,0,0,0,0,'Arctic Grizzly - Event Linked - Credit'),
(26482,0,2,0,61,0,100,513,0,0,0,0,0,'',41,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Arctic Grizzly - Event Linked - Despawn Delay 5 Seconds');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27200 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27200,0,0,1,54,0,100,0,0,0,0,0,0,'',11,48059,0,0,0,0,0,1,0,0,0,0,0,0,0,'Offering Bunny - On just summoned - Cast spell that send event'),
(27200,0,1,4,61,0,100,0,0,0,0,0,0,'',11,48194,0,0,0,0,0,7,0,0,0,0,0,0,0,'link - give kill credit'),
(27200,0,4,2,61,0,100,0,0,0,0,0,0,'',11,48194,0,0,0,0,0,0,0,0,0,0,0,0,0,'Offering Bunny - Linked - Cast kill credit spell'),
(27200,0,2,0,61,0,100,0,0,0,0,0,0,'',12,27199,3,30000,0,0,0,8,0,0,0,4678.62,-4859.46,35.5633,3.12414,'Offering Bunny - Linked - Summon Jin\'Arrack [need to be put in the spell event, when all rest are added]'),
(27200,0,3,0,60,0,100,0,18000,18000,0,0,0,'',41,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'on timer - despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=27959 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(27959,0,0,1,54,0,100,512,0,0,0,0,0,'',11,41408,2,0,0,0,0,1,0,0,0,0,0,0,0,'Your Inner Turmoil - On Just Summoned - Cast \'Shadowform\''),
(27959,0,1,2,61,0,100,512,0,0,0,0,0,'',85,50218,2,0,0,0,0,1,0,0,0,0,0,0,0,'Your Inner Turmoil - On Just Summoned - Invoker Cast \'The Cleansing: Your Inner Turmoil\'s Mirror Image Aura\''),
(27959,0,2,3,61,0,100,512,0,0,0,0,0,'',85,41054,2,0,0,0,0,1,0,0,0,0,0,0,0,'Your Inner Turmoil - On Just Summoned - Invoker Cast \'Copy Weapon\''),
(27959,0,3,4,61,0,100,512,0,0,0,0,0,'',85,41055,2,0,0,0,0,1,0,0,0,0,0,0,0,'Your Inner Turmoil - On Just Summoned - Invoker Cast \'Copy Weapon\''),
(27959,0,4,5,61,0,100,512,0,0,0,0,0,'',85,45205,2,0,0,0,0,1,0,0,0,0,0,0,0,'Your Inner Turmoil - On Just Summoned - Invoker Cast \'Copy Offhand Weapon\''),
(27959,0,5,6,61,0,100,512,0,0,0,0,0,'',85,45206,2,0,0,0,0,1,0,0,0,0,0,0,0,'Your Inner Turmoil - On Just Summoned - Invoker Cast \'Copy Off-hand Weapon\''),
(27959,0,6,0,61,0,100,512,0,0,0,0,0,'',80,2795900,2,0,0,0,0,1,0,0,0,0,0,0,0,'Your Inner Turmoil - On Just Summoned - Run Script'),
(27959,0,7,0,2,0,100,1,0,50,1000,1000,0,'',1,2,2,0,0,0,0,1,0,0,0,0,0,0,0,'Your Inner Turmoil - Between 0-50% Health - Say Line 2'),
(27959,0,8,9,6,0,100,1,0,0,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'Your Inner Turmoil - On Just Died - Say Line 3 (No Repeat)'),
(27959,0,9,10,61,0,100,1,0,0,0,0,0,'',3,0,11686,0,0,0,0,1,0,0,0,0,0,0,0,'Your Inner Turmoil - On death - set model'),
(27959,0,10,0,61,0,100,0,0,0,0,0,0,'',75,50237,0,0,0,0,0,7,0,0,0,0,0,0,0,'Your Inner Turmoil - On Just Died - Add Aura \'Slow Fall\' (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28133 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28133,0,0,1,8,0,100,0,50662,0,0,0,0,'',11,50663,4,0,0,0,0,7,0,0,0,0,0,0,0,'Crusader Jonothan - On spell hit - cast Force Summon Crusader LeCraft'),
(28133,0,1,2,61,0,100,0,0,0,0,0,0,'',11,50666,4,0,0,0,0,7,0,0,0,0,0,0,0,'Crusader Jonothan - On spell hit - cast Jonothan Dying'),
(28133,0,2,3,61,0,100,512,0,0,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Crusader Jonothan - On spell hit - despawn'),
(28133,0,3,3,61,0,100,0,0,0,0,0,0,'',41,10000,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28141 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28141,0,0,1,8,0,100,0,50662,0,0,0,0,'',11,50673,4,0,0,0,0,7,0,0,0,0,0,0,0,'Crusader Lamoof - On spell hit - cast Force Summon Crusader Lamoof'),
(28141,0,1,2,61,0,100,0,0,0,0,0,0,'',11,50679,4,0,0,0,0,7,0,0,0,0,0,0,0,'Crusader Lamoof - On spell hit - cast Lamoof Dying'),
(28141,0,2,3,61,0,100,512,0,0,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Crusader Lamoof - On spell hit - despawn'),
(28141,0,3,3,61,0,100,0,0,0,0,0,0,'',41,10000,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=28143 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(28143,0,0,1,8,0,100,0,50662,0,0,0,0,'',11,50691,4,0,0,0,0,7,0,0,0,0,0,0,0,'Crusader Josephine - On spell hit - cast Force Summon Crusader Josephine'),
(28143,0,1,2,61,0,100,0,0,0,0,0,0,'',11,50693,4,0,0,0,0,7,0,0,0,0,0,0,0,'Crusader Josephine - On spell hit - cast Josephine Dying'),
(28143,0,2,3,61,0,100,512,0,0,0,0,0,'',41,1000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Crusader Josephine - On spell hit - despawn'),
(28143,0,3,3,61,0,100,0,0,0,0,0,0,'',41,10000,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=29384 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(29384,0,0,1,62,0,100,0,29384,0,0,0,0,'',33,51933,0,0,0,0,0,7,0,0,0,0,0,0,0,'Orgus - On Gossip - Kill Credit'),
(29384,0,1,5,61,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'on Spell Hit - Despawn'),
(29384,0,5,2,61,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'GossipSelect - SetNPCFlag'),
(29384,0,2,3,61,0,100,0,0,0,0,0,0,'',33,51933,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Kill Credit'),
(29384,0,3,4,61,0,100,0,0,0,0,0,0,'',46,10,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Move Forward'),
(29384,0,4,0,61,0,100,0,0,0,0,0,0,'',41,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=30263 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(30263,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(30263,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(30263,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(30263,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(30263,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(30263,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(30263,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(30263,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(30263,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(30263,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(30263,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(30263,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(30263,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(30263,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(30263,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(30263,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(30263,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(30263,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(30263,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(30263,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(30263,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(30263,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(30263,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=32467 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(32467,0,0,1,8,0,100,512,60428,0,0,0,0,'',33,32288,0,0,0,0,0,7,0,0,0,0,0,0,0,'Skeletal Reaver - On hit by spell Dissolve - Give kill credit to invoker'),
(32467,0,1,3,61,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Despawn'),
(32467,0,3,2,61,0,100,512,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Skeletal Reaver - Linked with previous event - Set unseen'),
(32467,0,2,0,61,0,100,512,0,0,0,0,0,'',41,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Skeletal Reaver - Linked with previous event - Set despawn in 1 ms');
DELETE FROM `smart_scripts` WHERE `entryorguid`=33071 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(33071,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,64041,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Throw'),
(33071,0,0,1,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(33071,0,0,22,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(33071,0,1,2,2,0,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(33071,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(33071,0,22,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(33071,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(33071,0,3,5,9,0,100,0,5,30,12000,17000,0,'',11,79444,2,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Impale'),
(33071,0,4,5,9,1,100,0,5,30,4600,7800,0,'',11,64041,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Throw'),
(33071,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(33071,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Throw Range'),
(33071,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Throw Range'),
(33071,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Throw Range'),
(33071,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Throw Range'),
(33071,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Throw Range'),
(33071,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(33071,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(33071,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(33071,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(33071,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(33071,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(33071,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(33071,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(33071,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(33071,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(33071,0,21,5,9,1,100,0,5,30,12000,17000,0,'',11,79444,2,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Impale');
DELETE FROM `smart_scripts` WHERE `entryorguid`=34309 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(34309,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,64041,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Throw'),
(34309,0,0,22,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(34309,0,1,2,2,0,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(34309,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(34309,0,22,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(34309,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(34309,0,3,5,9,0,100,0,5,30,12000,17000,0,'',11,79444,2,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Impale'),
(34309,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,64041,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Throw'),
(34309,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(34309,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Throw Range'),
(34309,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Throw Range'),
(34309,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Throw Range'),
(34309,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Throw Range'),
(34309,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Throw Range'),
(34309,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(34309,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(34309,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(34309,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(34309,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(34309,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(34309,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(34309,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(34309,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(34309,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(34309,0,21,5,9,1,100,0,5,30,12000,17000,0,'',11,79444,2,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Impale');
DELETE FROM `smart_scripts` WHERE `entryorguid`=34706 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(34706,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(34706,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(34706,0,1,2,2,0,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(34706,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(34706,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(34706,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(34706,0,4,5,9,1,100,0,5,30,6600,9400,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(34706,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(34706,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(34706,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(34706,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(34706,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(34706,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(34706,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(34706,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(34706,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(34706,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(34706,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(34706,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(34706,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(34706,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(34706,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(34706,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=34835 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(34835,0,0,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text on Aggro'),
(34835,0,1,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Aggro - Speech to Invoker'),
(34835,0,1,2,2,0,100,1,0,20,0,0,0,'',33,34835,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kill Credit for Quest at 20% HP'),
(34835,0,2,3,61,0,100,1,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Change Faction at 20% HP'),
(34835,0,3,4,61,0,100,1,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 20% HP'),
(34835,0,4,8,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Fight at 20% HP'),
(34835,0,8,5,61,0,100,0,0,0,0,0,0,'',224,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set HP 100%'),
(34835,0,5,0,1,0,100,1,5000,5000,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Change Faction on Spawn'),
(34835,0,5,6,61,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Invisible to Break Combat'),
(34835,0,6,0,25,0,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset Event OOC'),
(34835,0,7,0,21,0,100,0,0,0,0,0,0,'',47,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reach Home - Set Visible');
DELETE FROM `smart_scripts` WHERE `entryorguid`=34876 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(34876,0,0,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text on Aggro'),
(34876,0,1,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Aggro - Speech to Invoker'),
(34876,0,1,2,2,0,100,1,0,20,0,0,0,'',33,34876,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kill Credit for Quest at 20% HP'),
(34876,0,2,3,61,0,100,1,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Change Faction at 20% HP'),
(34876,0,3,4,61,0,100,1,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 20% HP'),
(34876,0,4,9,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Fight at 20% HP'),
(34876,0,9,5,61,0,100,0,0,0,0,0,0,'',224,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set HP 100%'),
(34876,0,5,0,1,0,100,1,5000,5000,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Change Faction on Spawn'),
(34876,0,5,6,61,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Invisible to Break Combat'),
(34876,0,6,0,25,0,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset Event OOC'),
(34876,0,7,0,64,0,100,0,0,0,0,0,0,'',10,1,3,5,6,0,0,1,0,0,0,0,0,0,0,'Play Emote on Gossip'),
(34876,0,8,0,0,0,100,0,2000,3000,7000,9000,0,'',11,75775,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Throw Gears');
DELETE FROM `smart_scripts` WHERE `entryorguid`=34877 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(34877,0,0,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text on Aggro'),
(34877,0,1,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Aggro - Speech to Invoker'),
(34877,0,1,2,2,0,100,1,0,20,0,0,0,'',33,34877,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kill Credit for Quest at 20% HP'),
(34877,0,2,3,61,0,100,1,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Change Faction at 20% HP'),
(34877,0,3,4,61,0,100,1,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 20% HP'),
(34877,0,4,10,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Fight at 20% HP'),
(34877,0,10,5,61,0,100,0,0,0,0,0,0,'',224,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set HP 100%'),
(34877,0,5,0,1,0,100,1,5000,5000,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Change Faction on Spawn'),
(34877,0,5,6,61,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Invisible to Break Combat'),
(34877,0,6,0,25,0,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset Event OOC'),
(34877,0,7,0,64,0,100,0,0,0,0,0,0,'',10,1,3,5,6,0,0,1,0,0,0,0,0,0,0,'Play Emote on Gossip'),
(34877,0,8,0,0,0,100,0,5000,7700,12300,16700,0,'',11,75986,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Knockback'),
(34877,0,9,0,1,0,100,1,500,1000,1000,1000,0,'',11,76136,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Acidic Sweat on Spawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=34878 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(34878,0,0,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text on Aggro'),
(34878,0,1,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Aggro - Speech to Invoker'),
(34878,0,1,2,2,0,100,1,0,20,0,0,0,'',33,34878,0,0,0,0,0,7,0,0,0,0,0,0,0,'Kill Credit for Quest at 20% HP'),
(34878,0,2,3,61,0,100,1,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Change Faction at 20% HP'),
(34878,0,3,4,61,0,100,1,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 20% HP'),
(34878,0,4,10,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Fight at 20% HP'),
(34878,0,10,5,61,0,100,0,0,0,0,0,0,'',224,100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set HP 100%'),
(34878,0,5,0,1,0,100,1,5000,5000,0,0,0,'',2,7,0,0,0,0,0,1,0,0,0,0,0,0,0,'Change Faction on Spawn'),
(34878,0,5,6,61,0,100,0,0,0,0,0,0,'',47,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Invisible to Break Combat'),
(34878,0,6,0,25,0,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset Event OOC'),
(34878,0,7,0,0,0,100,0,0,0,3400,4700,0,'',11,9672,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast bolt'),
(34878,0,8,0,0,0,100,0,9800,11000,17600,25400,0,'',11,75761,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Bubble Blast'),
(34878,0,9,0,0,0,100,0,500,1500,4000,5000,0,'',11,9672,0,0,0,0,0,2,0,0,0,0,0,0,0,'Combat - Cast Frostbolt');
DELETE FROM `smart_scripts` WHERE `entryorguid`=34969 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(34969,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,36500,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Throw'),
(34969,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(34969,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(34969,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(34969,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(34969,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(34969,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,36500,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Throw'),
(34969,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(34969,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Throw Range'),
(34969,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Throw Range'),
(34969,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Throw Range'),
(34969,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Throw Range'),
(34969,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Throw Range'),
(34969,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(34969,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(34969,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(34969,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(34969,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(34969,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(34969,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(34969,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(34969,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(34969,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=35333 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(35333,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,7978,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Throw'),
(35333,0,0,26,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(35333,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(35333,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(35333,0,26,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(35333,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(35333,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,7978,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Throw'),
(35333,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(35333,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Throw Range'),
(35333,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Throw Range'),
(35333,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Throw Range'),
(35333,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Throw Range'),
(35333,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Throw Range'),
(35333,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(35333,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(35333,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(35333,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(35333,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(35333,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(35333,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(35333,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(35333,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(35333,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(35333,0,21,22,8,0,100,0,76846,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Magnetic Pull Spell Hit - Store Target 1'),
(35333,0,22,0,61,0,100,0,0,0,0,0,0,'',11,108927,2,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Dummy Timer to Self'),
(35333,0,23,0,23,0,100,0,108927,1,100,800,0,'',11,46598,2,0,0,0,0,12,1,0,0,0,0,0,0,'Has Aura - Cast Mount to Target 1 (condition)'),
(35333,0,24,0,78,0,100,0,108927,0,1,0,0,'',117,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Aura Added for Timer - Disable Evade'),
(35333,0,25,0,8,0,100,0,186275,0,0,0,0,'',37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spell Hit Dummy AOE from Magnetic Toss - Die');
DELETE FROM `smart_scripts` WHERE `entryorguid`=36015 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(36015,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,74613,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(36015,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(36015,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(36015,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(36015,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(36015,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(36015,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,74613,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(36015,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(36015,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(36015,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(36015,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(36015,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(36015,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(36015,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(36015,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(36015,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(36015,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(36015,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(36015,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(36015,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(36015,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(36015,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(36015,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=36156 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(36156,0,0,1,6,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text on Death'),
(36156,0,1,3,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,18,20,0,0,0,0,0,0,'link - attack summoner'),
(36156,0,3,2,61,0,100,1,0,0,0,0,0,'',12,36157,1,0,0,0,0,1,0,0,0,0,0,0,0,'Summon Mutant Tentacle on Death'),
(36156,0,2,0,61,0,100,1,0,0,0,0,0,'',12,36157,1,0,0,0,0,1,0,0,0,0,0,0,0,'Summon Mutant Tentacle on Death');
DELETE FROM `smart_scripts` WHERE `entryorguid`=36660 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(36660,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(36660,0,0,22,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(36660,0,1,2,2,0,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(36660,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(36660,0,22,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(36660,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(36660,0,3,5,9,0,100,0,0,5,8000,12000,0,'',11,81001,1,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Side Kick'),
(36660,0,4,5,9,1,100,0,5,30,3300,4900,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(36660,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(36660,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(36660,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(36660,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(36660,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(36660,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(36660,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(36660,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(36660,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(36660,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(36660,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(36660,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(36660,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(36660,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(36660,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(36660,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(36660,0,21,5,9,1,100,0,0,5,8000,12000,0,'',11,81001,1,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Side Kick');
DELETE FROM `smart_scripts` WHERE `entryorguid`=38035 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(38035,0,0,1,8,0,100,512,71599,0,0,0,0,'',33,38035,0,0,0,0,0,7,0,0,0,0,0,0,0,'Chemical Wagon - Spell Hit - Credit'),
(38035,0,1,3,61,0,100,512,0,0,0,0,0,'',11,71597,2,0,0,0,0,0,0,0,0,0,0,0,0,'Chemical Wagon - Spell Hit - Cast Cosmetic - Low Poly Fire (with Sound)'),
(38035,0,3,2,61,0,100,0,0,0,0,0,0,'',11,71597,0,0,0,0,0,1,0,0,0,0,0,0,0,'Chemical Wagon - Spell Hit - Cast Cosmetic - Low Poly Fire (with Sound)'),
(38035,0,2,0,61,0,100,0,0,0,0,0,0,'',41,5000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=40069 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(40069,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,6660,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(40069,0,0,1,4,0,100,513,0,0,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - On Aggro - Disable Combat Movement (No Repeat)'),
(40069,0,1,23,61,0,100,513,0,0,0,0,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Horde Poacher - On Aggro - Cast \'Shoot\' (No Repeat)'),
(40069,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(40069,0,23,3,61,0,100,513,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - On Aggro - Stop Attacking (No Repeat)'),
(40069,0,3,0,61,0,100,513,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - On Aggro - Set Event Phase 1 (No Repeat)'),
(40069,0,3,5,9,0,100,0,5,30,15000,18000,0,'',11,78841,1,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Aimed Shot'),
(40069,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,6660,0,0,0,0,0,2,0,0,0,0,0,0,0,'Horde Poacher - Within 5-30 Range - Cast \'Shoot\' (Phase 1)'),
(40069,0,5,0,61,1,100,0,5,30,2300,3900,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - Within 5-30 Range - Set Sheath Ranged (Phase 1)'),
(40069,0,6,7,9,1,100,512,30,80,1000,1000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - Within 30-80 Range - Enable Combat Movement (Phase 1)'),
(40069,0,7,0,61,1,100,512,30,80,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - Within 30-80 Range - Start Attacking (Phase 1)'),
(40069,0,8,9,9,1,100,512,0,10,1000,1000,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - Within 0-10 Range - Enable Combat Movement (Phase 1)'),
(40069,0,9,10,61,1,100,512,0,10,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - Within 0-10 Range - Set Sheath Melee (Phase 1)'),
(40069,0,10,0,61,1,100,512,0,10,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - Within 0-10 Range - Start Attacking (Phase 1)'),
(40069,0,11,12,9,1,100,512,11,25,1000,1000,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - Within 11-25 Range - Disable Combat Movement (Phase 1)'),
(40069,0,12,13,61,1,100,512,11,25,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - Within 11-25 Range - Stop Attacking (Phase 1)'),
(40069,0,13,0,61,1,100,512,11,25,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - Within 11-25 Range - Set Sheath Ranged (Phase 1)'),
(40069,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - On Evade - Set Sheath Melee (Phase 1) (No Repeat)'),
(40069,0,15,0,61,1,100,513,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - On Evade - Set Event Phase 0 (Phase 1) (No Repeat)'),
(40069,0,16,0,2,1,100,513,0,15,1000,1000,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'Horde Poacher - Between 0-15% Health - Set Event Phase 2 (Phase 1) (No Repeat)'),
(40069,0,17,0,2,2,100,1,0,15,1000,1000,0,'',25,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - Between 0-15% Health - Flee For Assist (Phase 2) (No Repeat)'),
(40069,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - On Evade - Set Sheath Melee (Phase 2) (No Repeat)'),
(40069,0,19,0,61,2,100,513,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horde Poacher - On Evade - Set Event Phase 0 (Phase 2) (No Repeat)'),
(40069,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(40069,0,21,5,9,1,100,0,5,30,15000,18000,0,'',11,78841,1,0,0,0,0,2,0,0,0,0,0,0,0,'Horde Poacher - Within 5-30 Range - Cast \'Aimed Shot\' (Phase 1)'),
(40069,0,22,5,9,1,100,0,0,20,8000,9000,0,'',11,6533,1,0,0,0,0,2,0,0,0,0,0,0,0,'Horde Poacher - Within 0-20 Range - Cast \'Net\' (Phase 1)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=45772 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(45772,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,85232,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(45772,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(45772,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(45772,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(45772,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(45772,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(45772,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,85232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(45772,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(45772,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(45772,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(45772,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(45772,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(45772,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(45772,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(45772,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(45772,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(45772,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(45772,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(45772,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(45772,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(45772,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(45772,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(45772,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=46134 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(46134,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,85232,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(46134,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(46134,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(46134,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(46134,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(46134,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(46134,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,85232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(46134,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(46134,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(46134,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(46134,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(46134,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(46134,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(46134,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(46134,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(46134,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(46134,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(46134,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(46134,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(46134,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(46134,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(46134,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(46134,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=47699 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(47699,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,85232,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(47699,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(47699,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(47699,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(47699,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(47699,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(47699,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,85232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(47699,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(47699,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(47699,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(47699,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(47699,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(47699,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(47699,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(47699,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(47699,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(47699,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(47699,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(47699,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(47699,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(47699,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(47699,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(47699,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=47974 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(47974,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,89205,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(47974,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(47974,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(47974,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(47974,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(47974,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(47974,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,89205,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(47974,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(47974,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(47974,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(47974,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(47974,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(47974,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(47974,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(47974,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(47974,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(47974,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(47974,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(47974,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(47974,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(47974,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(47974,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(47974,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=48012 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(48012,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,87215,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(48012,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(48012,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(48012,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(48012,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(48012,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(48012,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,87215,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(48012,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(48012,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(48012,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(48012,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(48012,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(48012,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(48012,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(48012,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(48012,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(48012,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(48012,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(48012,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(48012,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(48012,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(48012,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(48012,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=48514 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(48514,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,85232,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(48514,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(48514,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(48514,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(48514,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(48514,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(48514,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,85232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(48514,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(48514,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(48514,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(48514,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(48514,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(48514,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(48514,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(48514,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(48514,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(48514,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(48514,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(48514,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(48514,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(48514,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(48514,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(48514,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=49253 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(49253,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,85232,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(49253,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(49253,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(49253,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(49253,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(49253,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(49253,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,85232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(49253,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(49253,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(49253,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(49253,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(49253,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(49253,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(49253,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(49253,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(49253,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(49253,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(49253,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(49253,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(49253,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(49253,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(49253,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(49253,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=49255 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(49255,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,85232,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(49255,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(49255,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(49255,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(49255,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(49255,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(49255,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,85232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(49255,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(49255,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(49255,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(49255,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(49255,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(49255,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(49255,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(49255,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(49255,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(49255,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(49255,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(49255,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(49255,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(49255,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(49255,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(49255,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=204019 AND `source_type`=1;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(204019,1,0,1,70,0,100,0,2,0,0,0,0,'',64,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'Makeshift Cage - On Gameobject State Changed - Store Targetlist'),
(204019,1,1,4,61,0,100,0,0,0,0,0,0,'',33,42645,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Kill Credit'),
(204019,1,4,2,61,0,100,0,2,0,0,0,0,'',100,1,0,0,0,0,0,19,42645,5,0,0,0,0,0,'Makeshift Cage - On Gameobject State Changed - Send Target 1'),
(204019,1,2,0,61,0,100,0,2,0,0,0,0,'',45,0,1,0,0,0,0,19,42645,5,0,0,0,0,0,'Makeshift Cage - On Gameobject State Changed - Set Data 0 1'),
(204019,1,3,1,70,0,100,0,2,0,0,0,0,'',33,42645,0,0,0,0,0,7,0,0,0,0,0,0,0,'Makeshift Cage - On Gameobject State Changed - Quest Credit \'\'');
DELETE FROM `smart_scripts` WHERE `entryorguid`=-271458 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(-271458,0,0,0,1,0,100,1,0,0,0,0,0,'',11,185340,0,0,0,0,0,1,0,0,0,0,0,0,0,'OOC - CS'),
(-271458,0,1000,1001,8,0,100,1,78269,0,0,0,0,'',11,78269,0,0,0,0,0,7,0,0,0,0,0,0,0,'Frightened Peon - On Spellhit \'<Spell not found!>\' - Quest Credit \'\' (No Repeat)'),
(-271458,0,1001,1004,61,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Passive'),
(-271458,0,1004,1002,61,0,100,1,78269,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frightened Peon - On Spellhit \'<Spell not found!>\' - Say Line 0 (No Repeat)'),
(-271458,0,1002,0,73,0,100,0,0,0,0,0,0,'',80,4198900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spell Click - Actionlist (condition)'),
(-271458,0,1002,1003,61,0,100,1,78269,0,0,0,0,'',41,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frightened Peon - On Spellhit \'<Spell not found!>\' - Despawn In 3000 ms (No Repeat)'),
(-271458,0,1003,0,61,0,100,1,78269,0,0,0,0,'',17,30,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frightened Peon - On Spellhit \'<Spell not found!>\' - Set Emote State 30 (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=2663 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(2663,0,0,1,62,0,100,0,11743,0,0,0,0,'',56,59148,1,0,0,0,0,7,0,0,0,0,0,0,0,'Create Hat'),
(2663,0,1,2,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Close Gossip'),
(2663,0,2,0,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Say Text');
DELETE FROM `smart_scripts` WHERE `entryorguid`=35566 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(35566,0,0,1,20,0,100,0,14222,0,0,0,0,'',85,98274,2,0,0,0,0,7,0,0,0,0,0,0,0,'When player rewards quest 14222 - Invoker: Cast spell 98274 to Action invoker // '),
(35566,0,1,4,61,0,100,0,0,0,0,0,0,'',75,76642,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Add Aura'),
(35566,0,4,2,61,0,100,0,0,0,0,0,0,'',85,68630,2,0,0,0,0,7,0,0,0,0,0,0,0,' Linked - Invoker: Cast spell 68630 to Action invoker // '),
(35566,0,2,0,61,0,100,0,0,0,0,0,0,'',85,72788,2,0,0,0,0,7,0,0,0,0,0,0,0,' Linked - Invoker: Cast spell 72788 to Action invoker // '),
(35566,0,3,0,8,0,100,0,68561,0,0,0,0,'',80,3556600,2,0,0,0,0,1,0,0,0,0,0,0,0,'On test spell hit - Actionlist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=35906 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(35906,0,0,1,20,0,100,0,14293,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lord Godfrey - On Quest Reward - Say Line 0'),
(35906,0,1,5,61,0,100,0,0,0,0,0,0,'',85,72872,0,0,0,0,0,7,0,0,0,0,0,0,0,'Add aura 72872'),
(35906,0,5,2,61,0,100,0,0,0,0,0,0,'',28,72870,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lord Godfrey - Remove Aura Worgen Bite'),
(35906,0,2,3,61,0,100,0,0,0,0,0,0,'',75,72872,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lord Godfrey - Add Aura Infected Bite'),
(35906,0,3,4,61,0,100,0,0,0,0,0,0,'',85,93555,2,0,0,0,0,7,0,0,0,0,0,0,0,'Lord Godfrey - Player Cast on Self Forcecast Cannon Camera'),
(35906,0,4,0,61,0,100,0,0,0,0,0,0,'',80,3591400,0,0,0,0,0,10,223899,0,0,0,0,0,0,'Lord Godfrey - Actionlist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=36231 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(36231,0,0,1,8,0,100,0,69094,0,0,0,0,'',11,68555,2,0,0,0,0,1,0,0,0,0,0,0,0,'Horrid Abomination - On Spellhit - Cast Keg Placed'),
(36231,0,1,5,61,0,100,0,0,0,0,0,0,'',8,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Aggressive'),
(36231,0,5,2,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horrid Abomination - Say Random Text'),
(36231,0,2,0,2,0,100,0,0,60,8000,20000,0,'',11,68864,0,0,0,0,0,1,0,0,0,0,0,0,0,'On HP - Cast Restitching'),
(36231,0,2,3,61,0,100,0,3000,15000,0,0,0,'',11,70259,2,0,0,0,0,1,0,0,0,0,0,0,0,'Horrid Abomination - Cast 447: Gasbot Explosion'),
(36231,0,3,0,8,0,100,1,69094,0,0,0,0,'',80,3623100,2,0,0,0,0,1,0,0,0,0,0,0,0,'On Spell Hit Quest Barrel - Actionlist'),
(36231,0,3,4,61,0,100,0,67063,0,0,0,0,'',33,36233,0,0,0,0,0,7,0,0,0,0,0,0,0,'Horrid Abomination - Quest Credit'),
(36231,0,4,0,61,0,100,0,0,0,0,0,0,'',37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Horrid Abomination - Die');
DELETE FROM `smart_scripts` WHERE `entryorguid`=36332 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(36332,0,0,1,54,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'King Genn Greymane - On Just Summoned - Set Walk'),
(36332,0,1,14,61,0,100,0,0,0,0,0,0,'',80,3633200,0,0,0,0,0,1,0,0,0,0,0,0,0,'King Genn Greymane - Actionlist'),
(36332,0,14,2,61,0,100,0,0,0,0,0,0,'',207,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Link - Add to Personal Visibility for Owner'),
(36332,0,2,3,20,0,100,1,0,0,0,0,0,'',28,68630,0,0,0,0,0,7,0,0,0,0,0,0,0,'King Genn Greymane - When Player Rewards Any Quest - Remove Aura Curse of the Worgen'),
(36332,0,3,0,61,0,100,0,0,0,0,0,0,'',11,68639,2,0,0,0,0,7,0,0,0,0,0,0,0,'King Genn Greymane - Cast Forcecast Worgen Intro Completion'),
(36332,0,4,0,8,0,100,0,68638,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'King Genn Greymane - On Spellhit - Despawn Instant'),
(36332,0,5,0,38,0,100,1,1,1,0,0,0,'',66,0,0,0,0,0,0,19,36330,10,0,0,0,0,0,'Data Set - Face Godfrey'),
(36332,0,6,0,38,0,100,1,1,2,0,0,0,'',66,0,0,0,0,0,0,19,36331,10,0,0,0,0,0,'Data Set - Face Krennan'),
(36332,0,7,8,20,0,100,0,14375,0,0,0,0,'',85,68638,0,0,0,0,0,7,0,0,0,0,0,0,0,'Quest Reward - Invoke Worgen Intro Complete'),
(36332,0,8,9,61,0,100,0,0,0,0,0,0,'',85,68639,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Invoke Worgen Intro Complete'),
(36332,0,9,10,61,0,100,0,0,0,0,0,0,'',11,68561,2,0,0,0,0,19,36330,0,0,0,0,0,0,'Link - Cast Dummy Trigger to Godfrey for Despawn'),
(36332,0,10,11,61,0,100,0,0,0,0,0,0,'',11,68561,2,0,0,0,0,19,36331,0,0,0,0,0,0,'Link - Cast Dummy Trigger to Krennan for Despawn'),
(36332,0,11,12,61,0,100,0,0,0,0,0,0,'',28,83988,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Remove Invis/Detection Aura from Invoker'),
(36332,0,12,0,61,0,100,0,0,0,0,0,0,'',41,200,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Set Despawn'),
(36332,0,13,8,20,0,100,0,68561,0,0,0,0,'',85,68638,0,0,0,0,0,7,0,0,0,0,0,0,0,'test - Invoke Worgen Intro Complete');
DELETE FROM `smart_scripts` WHERE `entryorguid`=38611 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(38611,0,0,1,19,0,100,0,24902,0,0,0,0,'',11,45472,2,0,0,0,0,7,0,0,0,0,0,0,0,'Lorna Crowley - On Quest Taken - Cast Parachute'),
(38611,0,1,5,61,0,100,0,0,0,0,0,0,'',62,654,0,0,0,0,0,7,0,0,0,-1531.72,1585.07,32.607,3.9584,'Lorna Crowley - Teleport Player'),
(38611,0,5,2,61,0,100,0,0,0,0,0,0,'',12,38507,4,600000,0,0,0,8,0,0,0,-1654.55,1604.16,23.2,4,'Link - Spawn Tobias'),
(38611,0,2,0,61,0,100,0,0,0,0,0,0,'',100,1,0,0,0,0,0,9,38507,13,15,0,0,0,0,'Link - Assign player to Tobias target 1'),
(38611,0,3,4,20,0,100,0,24904,0,0,0,0,'',28,69485,0,0,0,0,0,7,0,0,0,0,0,0,0,'Reward Battle of Gilneas - Drop phase aura'),
(38611,0,4,0,20,0,100,0,0,0,0,0,0,'',85,70696,6,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Setup next phase aura for Hunt for Sylvanas');
DELETE FROM `smart_scripts` WHERE `entryorguid`=38805 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(38805,0,0,1,8,0,100,0,72925,0,0,0,0,'',33,38805,0,0,0,0,0,7,0,0,0,0,0,0,0,'on Spell Hit - Give Credit'),
(38805,0,1,14,61,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'on Spell Hit - Despawn'),
(38805,0,14,2,61,0,100,0,0,0,0,0,0,'',18,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Unattackable'),
(38805,0,2,3,61,0,100,0,0,0,0,0,0,'',102,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Disable Health Regen'),
(38805,0,3,0,61,0,100,0,0,0,0,0,0,'',224,10,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set 10% HP'),
(38805,0,4,0,8,0,100,1,72925,0,0,0,0,'',80,3880500,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spell Hit bandage Item - Actionlist'),
(38805,0,5,0,8,0,100,0,68561,0,0,0,0,'',53,1,3880502,0,0,0,0,1,0,0,0,0,0,0,0,'Spell Hit Dummy Trigger - Start Farthest Waypoints (condition)'),
(38805,0,6,0,8,0,100,0,68561,0,0,0,0,'',53,1,3880501,0,0,0,0,1,0,0,0,0,0,0,0,'Spell Hit Dummy Trigger - Start Closer Waypoints (condition)'),
(38805,0,7,0,8,0,100,0,68561,0,0,0,0,'',53,1,3880500,0,0,0,0,1,0,0,0,0,0,0,0,'Spell Hit Dummy Trigger - Start Closest Waypoints (condition)'),
(38805,0,8,0,40,0,100,0,3,3880502,0,0,0,'',53,1,3880501,0,0,0,0,1,0,0,0,0,0,0,0,'Waypoint - Start Next Waypoints'),
(38805,0,9,0,40,0,100,0,4,3880501,0,0,0,'',53,1,3880500,0,0,0,0,1,0,0,0,0,0,0,0,'Waypoint - Start Next Waypoints'),
(38805,0,10,11,40,0,100,0,5,3880500,0,0,0,'',11,68561,2,0,0,0,0,19,38804,10,0,0,0,0,0,'Waypoint - Dummy Spell to Toliver for Regrowth'),
(38805,0,11,0,61,0,100,0,0,0,0,0,0,'',41,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Despawn'),
(38805,0,12,13,8,0,100,0,72932,0,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spell Hit Regrowth - Disable Run'),
(38805,0,13,0,61,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,-2125.24,-3619.62,65.46,0,'Link - Go to Position');
DELETE FROM `smart_scripts` WHERE `entryorguid`=41499 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(41499,0,0,1,62,0,100,0,11524,0,0,0,0,'',33,41510,0,0,0,0,0,7,0,0,0,0,0,0,0,'Orgus - On Gossip - Kill Credit'),
(41499,0,1,4,61,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'on Spell Hit - Despawn'),
(41499,0,4,2,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lost Wardens - SAY'),
(41499,0,2,3,61,0,100,0,0,0,0,0,0,'',33,41510,0,0,0,0,0,7,0,0,0,0,0,0,0,'Lost Wardens - Kill Credit'),
(41499,0,3,0,61,0,100,0,0,0,0,0,0,'',41,2000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Lost Wardens - despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=41989 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(41989,0,0,1,8,0,100,1,78269,0,0,0,0,'',11,78269,0,0,0,0,0,7,0,0,0,0,0,0,0,'Frightened Peon - On Spellhit \'<Spell not found!>\' - Quest Credit \'\' (No Repeat)'),
(41989,0,1,4,61,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Passive'),
(41989,0,4,2,61,0,100,1,78269,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frightened Peon - On Spellhit \'<Spell not found!>\' - Say Line 0 (No Repeat)'),
(41989,0,2,0,73,0,100,0,0,0,0,0,0,'',80,4198900,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spell Click - Actionlist (condition)'),
(41989,0,2,3,61,0,100,1,78269,0,0,0,0,'',41,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frightened Peon - On Spellhit \'<Spell not found!>\' - Despawn In 3000 ms (No Repeat)'),
(41989,0,3,0,61,0,100,1,78269,0,0,0,0,'',17,30,0,0,0,0,0,1,0,0,0,0,0,0,0,'Frightened Peon - On Spellhit \'<Spell not found!>\' - Set Emote State 30 (No Repeat)');
DELETE FROM `smart_scripts` WHERE `entryorguid`=42598 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(42598,0,0,0,60,0,100,0,1000,1000,5000,5000,0,'',29,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'on update - follow'),
(42598,0,0,1,8,0,100,0,79416,0,15000,17000,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'On Dummy Spell hit Talk'),
(42598,0,1,2,61,0,100,0,0,0,0,0,0,'',11,79424,2,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Cleanup Toxic Pool'),
(42598,0,2,5,61,0,100,0,0,0,0,0,0,'',11,79422,2,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Toxic Pool Credit to Master'),
(42598,0,5,3,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'link - say 0'),
(42598,0,3,4,61,0,100,0,0,0,0,0,0,'',11,79424,6,0,0,0,0,1,0,0,0,0,0,0,0,'link - cast cleansing'),
(42598,0,4,0,61,0,100,0,0,0,0,0,0,'',11,192420,6,0,0,0,0,1,0,0,0,0,0,0,0,'link - Cast Trigger AOE for invoker pool NPC');
DELETE FROM `smart_scripts` WHERE `entryorguid`=42736 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(42736,0,0,0,75,0,100,513,0,100018,30,1000,0,'',80,42736,2,0,0,0,0,1,0,0,0,0,0,0,0,''),
(42736,0,1,0,38,0,100,512,1,1,0,0,0,'',11,79661,0,0,0,0,0,21,25,0,0,0,0,0,0,''),
(42736,0,1,2,38,0,100,0,1,1,0,0,0,'',89,15,0,0,0,0,0,1,0,0,0,0,0,0,0,'test'),
(42736,0,2,0,38,0,100,512,2,2,0,0,0,'',11,79661,0,0,0,0,0,21,25,0,0,0,0,0,0,''),
(42736,0,2,3,61,0,100,0,0,0,0,0,0,'',11,79714,0,0,0,0,0,23,0,0,0,0,0,0,0,'Kill Target'),
(42736,0,3,0,38,0,100,512,3,3,0,0,0,'',11,79661,0,0,0,0,0,21,25,0,0,0,0,0,0,''),
(42736,0,4,5,1,0,100,0,2000,2000,8000,10000,0,'',11,79714,0,0,0,0,0,21,20,0,0,0,0,0,0,''),
(42736,0,5,8,61,0,100,0,0,0,0,0,0,'',11,82324,0,0,0,0,0,21,20,0,0,0,0,0,0,''),
(42736,0,8,6,61,0,100,0,0,0,0,0,0,'',11,82324,0,0,0,0,0,23,0,0,0,0,0,0,0,'Kill Target'),
(42736,0,6,7,61,0,100,0,0,0,0,0,0,'',51,0,0,0,0,0,0,11,43977,10,0,0,0,0,0,'Cast A Lashtail Hatchling: Create Fetish (H)'),
(42736,0,7,0,61,0,100,0,0,2,0,0,0,'',33,42742,0,0,0,0,0,23,0,0,0,0,0,0,0,'credit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=44928 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(44928,0,0,1,62,0,100,0,44928,0,0,0,0,'',28,69484,0,0,0,0,0,7,0,0,0,0,0,0,0,'Stagecoach Carriage - On Gossip Select - Remove Aura Phase - Quest Zone-Specific 11'),
(44928,0,1,5,61,0,100,0,0,0,0,0,0,'',85,114187,2,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Invoke Dummy Timer to Invoker (player)'),
(44928,0,5,2,61,0,100,0,0,0,0,0,0,'',33,44928,0,0,0,0,0,7,0,0,0,0,0,0,0,'on gossip hello - kill credit 44928'),
(44928,0,2,6,61,0,100,0,0,0,0,0,0,'',62,654,0,0,0,0,0,7,0,0,0,-2208.1,1809.32,17.428,3.11694,'Stagecoach Carriage - Teleport Player'),
(44928,0,6,3,61,0,100,0,0,0,0,0,0,'',11,45472,2,0,0,0,0,7,0,0,0,0,0,0,0,'Stagecoach Carriage - Cast Parachute'),
(44928,0,3,0,61,0,100,0,0,0,0,0,0,'',62,654,0,0,0,0,0,7,0,0,0,-2208.1,1809.32,17.428,3.11694,'Stagecoach Carriage - Teleport Player'),
(44928,0,4,0,1,0,100,1,100,100,0,0,0,'',86,68561,2,18,10,0,0,1,0,0,0,0,0,0,0,'OOC Once - Invoke Dummy Trigger to Self');
DELETE FROM `smart_scripts` WHERE `entryorguid`=46402 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(46402,0,0,0,0,0,100,0,0,0,2300,3900,0,'',11,85232,64,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(46402,0,0,21,4,0,100,1,0,0,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving on Aggro'),
(46402,0,1,2,2,0,100,1,0,15,1000,1000,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(46402,0,2,0,61,0,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP'),
(46402,0,21,3,61,0,100,1,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack on Aggro'),
(46402,0,3,0,61,0,100,1,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Phase 1 on Aggro'),
(46402,0,4,5,9,1,100,0,5,30,2300,3900,0,'',11,85232,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Shoot'),
(46402,0,5,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model'),
(46402,0,6,7,9,1,100,0,30,80,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(46402,0,7,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(46402,0,8,9,9,1,100,0,0,10,0,0,0,'',21,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Moving when not in Shoot Range'),
(46402,0,9,10,61,1,100,0,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model when not in Shoot Range'),
(46402,0,10,0,61,1,100,0,0,0,0,0,0,'',20,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Start Melee Attack when not in Shoot Range'),
(46402,0,11,12,9,1,100,0,11,25,0,0,0,'',21,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Moving at 25 Yards'),
(46402,0,12,13,61,1,100,0,0,0,0,0,0,'',20,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Stop Melee Attack at 25 Yards'),
(46402,0,13,0,61,1,100,0,0,0,0,0,0,'',40,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Ranged Weapon Model at 25 Yards'),
(46402,0,14,15,7,1,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(46402,0,15,0,61,1,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(46402,0,16,0,2,1,100,1,0,15,0,0,0,'',22,2,0,0,0,0,0,0,0,0,0,0,0,0,0,'At 15% HP - Set Phase 2'),
(46402,0,17,0,2,2,100,1,0,15,0,0,0,'',25,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Flee at 15% HP'),
(46402,0,18,19,7,2,100,1,0,0,0,0,0,'',40,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Set Melee Weapon Model on Evade'),
(46402,0,19,0,61,2,100,1,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Reset on Evade'),
(46402,0,20,0,2,2,100,1,0,15,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text at 15% HP');
DELETE FROM `smart_scripts` WHERE `entryorguid`=46964 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(46964,0,0,0,4,0,100,1,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text on Aggro'),
(46964,0,1,2,0,0,100,0,8000,9000,22000,25000,0,'',11,93520,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Pistol Barrage'),
(46964,0,2,11,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text on Cast Pistol Barrage'),
(46964,0,3,0,0,0,100,0,2000,3000,35000,42000,0,'',11,93707,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Summon Bloodthirsty Ghouls'),
(46964,0,4,0,0,0,100,0,12000,13000,15000,16000,0,'',11,93629,0,0,0,0,0,5,0,0,0,0,0,0,0,'Cast Cursed Bullets'),
(46964,0,5,0,0,0,100,4,12000,13000,15000,16000,0,'',11,93761,0,0,0,0,0,5,0,0,0,0,0,0,0,'Cast Cursed Bullets'),
(46964,0,6,0,0,0,100,0,16000,18000,27000,33000,0,'',11,93675,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Mortal Wound'),
(46964,0,7,0,0,0,100,4,16000,18000,27000,33000,0,'',11,93771,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Mortal Wound'),
(46964,0,8,0,6,0,100,1,0,0,0,0,0,'',1,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Say Text on Death'),
(46964,0,9,10,0,1,100,0,6000,6000,1000,10000,0,'',28,93566,0,0,0,0,0,1,0,0,0,0,0,0,0,'Type a script description here.'),
(46964,0,10,0,61,1,100,0,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Type a script description here.'),
(46964,0,11,0,61,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Type a script description here.');
DELETE FROM `smart_scripts` WHERE `entryorguid`=54763 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(54763,0,0,1,62,0,100,0,54763,0,0,0,0,'',11,102469,0,0,0,0,0,7,0,0,0,0,0,0,0,'Orgus - On Gossip - Kill Credit'),
(54763,0,1,5,61,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'on Spell Hit - Despawn'),
(54763,0,5,2,61,0,100,0,0,0,0,0,0,'',33,54872,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Kill Credit'),
(54763,0,2,3,61,0,100,0,0,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Close Gossip'),
(54763,0,3,4,61,0,100,0,0,0,0,0,0,'',81,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set NPC Flag'),
(54763,0,4,0,61,0,100,0,0,0,0,0,0,'',41,10000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=55556 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(55556,0,0,0,1,0,100,0,0,5000,8000,12000,0,'',11,118032,0,0,0,0,0,1,0,0,0,0,0,0,0,'Shu - Update OOC - Cast Water Spout'),
(55556,0,1,2,62,0,100,0,13140,0,0,0,0,'',72,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Shu - On Gossip Select - Close Gossip'),
(55556,0,2,3,61,0,100,0,0,0,0,0,0,'',85,104017,2,0,0,0,0,7,0,0,0,0,0,0,0,'Shu - On Gossip Select - Invoker Cast Summon Spirit of Water'),
(55556,0,3,0,61,0,100,0,0,0,0,0,0,'',85,104023,0,0,0,0,0,7,0,0,0,0,0,0,0,'Shu - On Gossip Option 0 Selected - Invoker Cast Credit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=56236 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(56236,0,0,1,54,0,100,0,0,0,0,0,0,'',11,46598,2,0,0,0,0,7,0,0,0,0,0,0,0,'Injured Sailor - Just Spawned - Cast Ride Vehicle Hardcoded'),
(56236,0,1,10,61,0,100,0,0,0,0,0,0,'',22,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - Just Spawned - Set Event Phase'),
(56236,0,10,2,61,0,100,0,0,0,0,0,0,'',28,105520,0,0,0,0,0,23,0,0,0,0,0,0,0,'Link - Remove Quest Vehicle Aura from Owner to Eject/Despawn'),
(56236,0,2,0,23,1,100,0,46598,0,1000,1000,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - Has Not Aura - Despawn'),
(56236,0,2,3,61,0,100,0,0,0,0,0,0,'',1,3,0,0,0,0,0,23,0,0,0,0,0,0,0,'Lose Quest Aura - Speech'),
(56236,0,3,0,61,0,100,0,0,0,0,0,0,'',69,0,0,0,0,0,0,8,0,0,0,233.99,3849.75,73.184,0,'Link - Walk to Position'),
(56236,0,3,4,31,0,100,0,117987,0,1000,1000,0,'',85,68741,2,0,0,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - On Spellhit Target - Invoker Cast Drowning Vehicle Exit Dummy'),
(56236,0,4,5,61,0,100,0,0,0,0,0,0,'',33,55999,0,0,0,0,0,7,0,0,0,0,0,0,0,'Injured Sailor - On Spellhit Target - Quest Credit'),
(56236,0,5,0,61,0,100,0,0,0,0,0,0,'',22,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - On Spellhit Target - Set Event Phase'),
(56236,0,6,7,8,0,100,0,68741,0,0,0,0,'',1,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Injured Sailor - On Spellhit - Talk'),
(56236,0,7,8,61,0,100,0,0,0,0,0,0,'',59,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - On Spellhit - Set Walk'),
(56236,0,8,0,61,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,8,0,0,0,236.047,3851.52,73.0825,0.401426,'Injured Sailor - On Spellhit - Move to Pos'),
(56236,0,9,0,34,0,100,0,8,1,0,0,0,'',80,5623600,2,0,0,0,0,1,0,0,0,0,0,0,0,'Injured Sailor - Movement Inform - Run Script');
DELETE FROM `smart_scripts` WHERE `entryorguid`=60741 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(60741,0,0,0,54,0,100,0,0,0,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,3.38594,'Ji Firepaw - Just Spawned - Set Orientation'),
(60741,0,1,2,38,0,100,0,1,1,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.15708,'Ji Firepaw - On Data Set - Set Orientation'),
(60741,0,2,0,61,0,100,0,0,0,0,0,0,'',80,6074100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - On Data Set - Run Script'),
(60741,0,3,0,34,0,100,0,8,2,0,0,0,'',97,10,15,0,0,0,0,1,0,0,0,230.404,3975.61,87.7406,0,'Ji Firepaw - On Movement Inform - Jump to Pos'),
(60741,0,3,4,38,0,100,0,1,2,0,0,0,'',66,0,0,0,0,0,0,20,215344,2,0,0,0,0,0,'Data Set from Aysa - Face Console'),
(60741,0,4,5,34,0,100,0,16,1004,0,0,0,'',11,117610,2,0,0,0,0,23,0,0,0,0,0,0,0,'Ji Firepaw - On Movement Inform - Cast Forcecast Cinematic Blackout'),
(60741,0,5,9,61,0,100,0,0,0,0,0,0,'',67,2,2000,2000,0,0,100,1,0,0,0,0,0,0,0,'Link - Set Timer'),
(60741,0,9,6,61,0,100,0,0,0,0,0,0,'',69,3,0,1,0,0,0,8,0,0,0,231.49,3946.6,61.091,0,'Ji Firepaw - On Movement Inform - Move to Pos'),
(60741,0,6,0,61,0,100,0,0,0,0,0,0,'',41,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - On Movement Inform - Despawn'),
(60741,0,7,0,59,0,100,0,2,0,0,0,0,'',53,1,60741,0,0,0,0,1,0,0,0,0,0,0,0,'Timer Trigger - Start Waypoints'),
(60741,0,8,0,40,0,100,0,1,0,0,0,0,'',80,6074100,0,0,0,0,0,1,0,0,0,0,0,0,0,'Timer Trigger - Actionlist for Exit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=60900 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(60900,0,0,0,54,0,100,0,0,0,0,0,0,'',80,6090000,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Just Spawned - Run Script'),
(60900,0,0,1,54,0,100,0,0,0,0,0,0,'',8,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'On Summon - Set Passive'),
(60900,0,1,0,61,0,100,0,0,0,0,0,0,'',62,860,0,0,0,0,0,1,0,0,0,424.717,3635.59,92.784,2.49844,'Link - Teleport to Existing Ji Position'),
(60900,0,1,2,40,0,100,0,2,60900,0,0,0,'',54,3000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - On WP Reached - Pause WP'),
(60900,0,2,0,61,0,100,0,0,0,0,0,0,'',97,15,15,0,0,0,0,1,0,0,0,424.019,3676.25,78.6968,0,'Ji Firepaw - On WP Reached - Jump to Pos'),
(60900,0,3,0,1,0,100,1,4000,6000,0,0,0,'',53,1,60900,0,0,0,0,1,0,0,0,0,0,0,0,'OOC Once - Start Waypoints'),
(60900,0,3,4,58,0,100,0,22,60900,0,0,0,'',66,0,0,0,0,0,0,8,0,0,0,0,0,0,0.401426,'Ji Firepaw - On WP Ended - Set Orientation'),
(60900,0,4,5,61,0,100,0,0,0,0,0,0,'',28,117973,0,0,0,0,0,23,0,0,0,0,0,0,0,'Ji Firepaw - On WP Ended - Remove Aura'),
(60900,0,5,7,61,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Die'),
(60900,0,7,6,61,0,100,0,0,0,0,0,0,'',44,1835,1,0,0,0,0,23,0,0,0,0,0,0,0,'Ji Firepaw - On WP Ended - Add Phase'),
(60900,0,6,0,61,0,100,0,0,0,0,0,0,'',41,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - On WP Ended - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=60978 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(60978,0,0,0,0,0,100,0,5000,8000,12000,15000,0,'',11,5164,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Knockdown'),
(60978,0,1,0,9,0,100,0,0,8,15000,25000,0,'',11,118503,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Whirlwind on Close'),
(60978,0,1,2,62,0,100,0,60978,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gossip Select - Say Text 0'),
(60978,0,2,0,61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Fact 14'),
(60978,0,3,4,2,0,100,0,1,10,0,0,0,'',33,60978,0,0,0,0,0,7,0,0,0,0,0,0,0,'Hp < 10% - Kill Credit'),
(60978,0,4,5,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Attack Start'),
(60978,0,5,6,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Say Text 1'),
(60978,0,6,7,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Faction 35'),
(60978,0,7,0,61,0,100,0,0,0,0,0,0,'',85,118520,0,0,0,0,0,16,0,0,0,0,0,0,0,'Link - Set Faction 35');
DELETE FROM `smart_scripts` WHERE `entryorguid`=60979 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(60979,0,0,0,0,0,100,0,5000,8000,12000,15000,0,'',11,118645,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Ken-Ken Rampage'),
(60979,0,1,2,62,0,100,0,60979,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gossip Select - Say Text 0'),
(60979,0,2,0,61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Fact 14'),
(60979,0,3,4,2,0,100,0,1,10,0,0,0,'',33,60979,0,0,0,0,0,21,25,0,0,0,0,0,0,'Hp < 10% - Kill Credit'),
(60979,0,4,5,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Attack Start'),
(60979,0,5,6,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Say Text 1'),
(60979,0,6,9,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Faction 35'),
(60979,0,7,2,38,0,100,0,1,1,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'TakeData - SeyText'),
(60979,0,8,0,62,0,100,0,60979,0,0,0,0,'',45,2,2,0,0,0,0,11,60980,10,0,0,0,0,0,'Gossip Select - SendData'),
(60979,0,9,0,61,0,100,0,0,0,0,0,0,'',85,118641,0,0,0,0,0,16,0,0,0,0,0,0,0,'Gossip Select - SendData');
DELETE FROM `smart_scripts` WHERE `entryorguid`=60980 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(60980,0,0,0,11,0,100,0,0,0,0,0,0,'',42,0,5,0,0,0,0,1,0,0,0,0,0,0,0,'Spawn - Set Invincibility Hp 5%'),
(60980,0,1,2,62,0,100,0,60980,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gossip Select - Say Text 0'),
(60980,0,2,0,61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Fact 14'),
(60980,0,3,4,2,0,100,0,1,10,0,0,0,'',33,60980,0,0,0,0,0,21,25,0,0,0,0,0,0,'Hp < 10% - Kill Credit'),
(60980,0,4,5,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Attack Start'),
(60980,0,5,6,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Say Text 1'),
(60980,0,6,9,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Faction 35'),
(60980,0,7,0,62,0,100,0,60980,0,0,0,0,'',45,1,1,0,0,0,0,11,60979,10,0,0,0,0,0,'Gossip Select - SendData'),
(60980,0,8,2,38,0,100,0,2,2,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'TakeData - SeyText'),
(60980,0,9,0,61,0,100,0,0,0,0,0,0,'',85,118911,0,0,0,0,0,16,0,0,0,0,0,0,0,'Link - Set Faction 35');
DELETE FROM `smart_scripts` WHERE `entryorguid`=60994 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(60994,0,0,0,0,0,100,0,5000,8000,12000,15000,0,'',11,118601,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Chi Torpedo'),
(60994,0,1,2,62,0,100,0,60994,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gossip Select - Say Text 0'),
(60994,0,2,0,61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Fact 14'),
(60994,0,3,4,2,0,100,0,1,10,0,0,0,'',33,60994,0,0,0,0,0,7,0,0,0,0,0,0,0,'Hp < 10% - Kill Credit'),
(60994,0,4,5,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Attack Start'),
(60994,0,5,6,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Say Text 1'),
(60994,0,6,7,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Faction 35'),
(60994,0,7,0,61,0,100,0,0,0,0,0,0,'',85,118603,0,0,0,0,0,16,0,0,0,0,0,0,0,'Link - Set Faction 35');
DELETE FROM `smart_scripts` WHERE `entryorguid`=60996 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(60996,0,0,0,0,0,100,0,5000,8000,12000,15000,0,'',11,118256,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Bitter Brew'),
(60996,0,1,0,0,0,100,0,8000,8000,20000,21000,0,'',11,125899,0,0,0,0,0,1,0,0,0,0,0,0,0,'Cast The Steamer'),
(60996,0,1,2,62,0,100,0,60996,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gossip Select - Say Text 0'),
(60996,0,2,0,61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Fact 14'),
(60996,0,3,4,2,0,100,0,1,10,0,0,0,'',33,60996,0,0,0,0,0,7,0,0,0,0,0,0,0,'Hp < 10% - Kill Credit'),
(60996,0,4,5,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Attack Start'),
(60996,0,5,6,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Say Text 1'),
(60996,0,6,7,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Faction 35'),
(60996,0,7,0,61,0,100,0,0,0,0,0,0,'',85,118588,0,0,0,0,0,16,0,0,0,0,0,0,0,'credit');
DELETE FROM `smart_scripts` WHERE `entryorguid`=60997 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(60997,0,0,0,0,0,100,0,5000,8000,12000,15000,0,'',11,118647,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Grapple Opponent'),
(60997,0,1,0,0,0,100,0,10000,10000,20000,20000,0,'',11,125943,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Sling Sweat'),
(60997,0,1,2,62,0,100,0,60997,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gossip Select - Say Text 0'),
(60997,0,2,3,2,0,100,0,1,10,0,0,0,'',33,60997,0,0,0,0,0,7,0,0,0,0,0,0,0,'Hp < 10% - Kill Credit'),
(60997,0,3,4,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Attack Start'),
(60997,0,4,5,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Faction 35'),
(60997,0,5,0,61,0,100,0,0,0,0,0,0,'',85,118928,0,0,0,0,0,16,0,0,0,0,0,0,0,'Link - Set Faction 35');
DELETE FROM `smart_scripts` WHERE `entryorguid`=61004 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(61004,0,0,0,14,0,100,0,3000,40,15000,18000,0,'',11,118634,0,0,0,0,0,7,0,0,0,0,0,0,0,'Cast Jungle Remedy on Friendlies'),
(61004,0,1,0,2,0,100,0,0,40,22000,25000,0,'',11,118631,2,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Healiss Oil at 40% HP'),
(61004,0,1,3,62,0,100,0,61004,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gossip Select - Say Text 0'),
(61004,0,2,4,2,0,100,0,1,10,0,0,0,'',33,61004,0,0,0,0,0,21,30,0,0,0,0,0,0,'Hp < 10% - Kill Credit'),
(61004,0,3,0,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,30,0,0,0,0,0,0,'Link - Attack Start'),
(61004,0,4,5,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Say Text 0'),
(61004,0,5,10,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Faction 35'),
(61004,0,6,3,38,0,100,0,4,4,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'TakeData - SeyText'),
(61004,0,7,3,38,0,100,0,5,5,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'TakeData - SeyText'),
(61004,0,8,0,62,0,100,0,61004,0,0,0,0,'',45,1,1,0,0,0,0,11,61006,50,0,0,0,0,0,'Gossip Select - SendData'),
(61004,0,9,0,62,0,100,0,61004,0,0,0,0,'',45,2,2,0,0,0,0,11,61007,50,0,0,0,0,0,'Gossip Select - SendData'),
(61004,0,10,0,61,0,100,0,0,0,0,0,0,'',85,119442,0,0,0,0,0,16,0,0,0,0,0,0,0,'Gossip Select - SendData');
DELETE FROM `smart_scripts` WHERE `entryorguid`=61006 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(61006,0,0,0,0,0,100,0,5000,8000,12000,15000,0,'',11,125971,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Ground Pummel'),
(61006,0,1,0,0,0,100,0,10000,10000,20000,22000,0,'',11,125954,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Full-Contact Intervene'),
(61006,0,1,3,62,0,100,0,61006,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gossip Select - Say Text 0'),
(61006,0,2,0,2,0,100,0,0,40,22000,25000,0,'',11,32731,2,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Flay at 40% HP'),
(61006,0,2,4,2,0,100,0,1,10,0,0,0,'',33,61006,0,0,0,0,0,21,30,0,0,0,0,0,0,'Hp < 10% - Kill Credit'),
(61006,0,3,0,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,30,0,0,0,0,0,0,'Link - Attack Start'),
(61006,0,4,5,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Say Text 0'),
(61006,0,5,10,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Faction 35'),
(61006,0,6,0,62,0,100,0,61006,0,0,0,0,'',45,3,3,0,0,0,0,11,61007,50,0,0,0,0,0,'Gossip Select - SendData'),
(61006,0,7,0,62,0,100,0,61006,0,0,0,0,'',45,4,4,0,0,0,0,11,61004,50,0,0,0,0,0,'Gossip Select - SendData'),
(61006,0,8,3,38,0,100,0,1,1,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'TakeData - SeyText'),
(61006,0,9,3,38,0,100,0,6,6,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'TakeData - SeyText'),
(61006,0,10,0,61,0,100,0,0,0,0,0,0,'',85,119440,0,0,0,0,0,16,0,0,0,0,0,0,0,'TakeData - SeyText');
DELETE FROM `smart_scripts` WHERE `entryorguid`=61007 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(61007,0,0,0,67,0,100,0,3900,6900,0,0,0,'',11,75360,0,0,0,0,0,2,0,0,0,0,0,0,0,'Casts Backstab'),
(61007,0,1,0,0,0,100,0,5000,8000,12000,15000,0,'',11,9591,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Acid Spit'),
(61007,0,1,3,62,0,100,0,61007,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gossip Select - Say Text 0'),
(61007,0,2,4,2,0,100,0,1,10,0,0,0,'',33,61007,0,0,0,0,0,21,30,0,0,0,0,0,0,'Hp < 10% - Kill Credit'),
(61007,0,3,0,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,21,30,0,0,0,0,0,0,'Link - Attack Start'),
(61007,0,4,5,61,0,100,0,0,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Say Text 0'),
(61007,0,5,10,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Faction 35'),
(61007,0,6,0,62,0,100,0,61007,0,0,0,0,'',45,5,5,0,0,0,0,11,61004,50,0,0,0,0,0,'Gossip Select - SendData'),
(61007,0,7,0,62,0,100,0,61007,0,0,0,0,'',45,6,6,0,0,0,0,11,61006,50,0,0,0,0,0,'Gossip Select - SendData'),
(61007,0,8,3,38,0,100,0,2,2,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'TakeData - SeyText'),
(61007,0,9,3,38,0,100,0,3,3,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'TakeData - SeyText'),
(61007,0,10,0,61,0,100,0,0,0,0,0,0,'',85,119439,0,0,0,0,0,16,0,0,0,0,0,0,0,'TakeData - SeyText');
DELETE FROM `smart_scripts` WHERE `entryorguid`=61012 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(61012,0,0,0,0,0,100,0,5000,8000,12000,15000,0,'',11,105497,0,0,0,0,0,2,0,0,0,0,0,0,0,'Cast Windfur Punch'),
(61012,0,1,0,2,0,100,0,0,40,22000,25000,0,'',11,113504,2,0,0,0,0,1,0,0,0,0,0,0,0,'Cast Wind Sword at 40% HP'),
(61012,0,1,2,62,0,100,0,61012,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gossip Select - Say Text 0'),
(61012,0,2,3,61,0,100,0,0,0,0,0,0,'',28,118697,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Unaura'),
(61012,0,3,5,61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Fact 14'),
(61012,0,4,6,2,0,100,0,1,10,0,0,0,'',33,61012,0,0,0,0,0,7,0,0,0,0,0,0,0,'Hp < 10% - Kill Credit'),
(61012,0,5,0,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Attack Start'),
(61012,0,6,7,61,0,100,0,0,0,0,0,0,'',1,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Say Text 1'),
(61012,0,7,8,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Faction 35'),
(61012,0,8,0,61,0,100,0,0,0,0,0,0,'',85,118978,0,0,0,0,0,16,0,0,0,0,0,0,0,'Link - Set Faction 35');
DELETE FROM `smart_scripts` WHERE `entryorguid`=61013 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(61013,0,0,0,11,0,100,0,0,0,0,0,0,'',42,0,5,0,0,0,0,1,0,0,0,0,0,0,0,'Spawn - Set Invincibility Hp 5%'),
(61013,0,1,2,62,0,100,0,61013,0,0,0,0,'',1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Gossip Select - Say Text 0'),
(61013,0,2,0,61,0,100,0,0,0,0,0,0,'',2,14,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Fact 14'),
(61013,0,3,4,2,0,100,0,1,10,0,0,0,'',33,61013,0,0,0,0,0,7,0,0,0,0,0,0,0,'Hp < 10% - Kill Credit'),
(61013,0,4,5,61,0,100,0,0,0,0,0,0,'',49,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Link - Attack Start'),
(61013,0,5,6,61,0,100,0,0,0,0,0,0,'',2,35,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Set Faction 35'),
(61013,0,6,0,61,0,100,0,0,0,0,0,0,'',85,118913,0,0,0,0,0,16,0,0,0,0,0,0,0,'Link - Set Faction 35');
DELETE FROM `smart_scripts` WHERE `entryorguid`=62081 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(62081,0,0,1,54,0,100,0,0,0,0,0,0,'',44,1164,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Just Spawned - Remove Phase'),
(62081,0,1,12,61,0,100,0,0,0,0,0,0,'',219,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Disable Pathing'),
(62081,0,12,2,61,0,100,0,0,0,0,0,0,'',44,1165,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - Just Spawned - Remove Phase'),
(62081,0,2,0,61,0,100,0,0,0,0,0,0,'',29,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ji Firepaw - Just Spawned - Follow'),
(62081,0,3,0,1,0,100,0,3000,3000,3000,3000,0,'',86,68561,2,19,3296,15,0,1,0,0,0,0,0,0,0,'OOC - Invoke Orgrimmar Grunt Dummy to Self'),
(62081,0,3,4,38,0,100,0,1,1,0,0,0,'',1,0,0,0,0,0,0,23,0,0,0,0,0,0,0,'Ji Firepaw - On Data Set - Talk'),
(62081,0,4,0,1,0,100,0,3000,3000,3000,3000,0,'',86,56685,2,23,0,0,0,1,0,0,0,0,0,0,0,'OOC - Invoke Owner Dummy to Self'),
(62081,0,4,5,61,0,100,0,0,0,0,0,0,'',59,1,0,0,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - On Data Set - Set Run'),
(62081,0,5,0,61,0,100,0,0,0,0,0,0,'',69,1,0,0,0,0,0,8,0,0,0,1598.49,-4372.02,21.2126,0,'Ji Firepaw - On Data Set - Move to Pos'),
(62081,0,6,0,34,0,100,0,8,1,0,0,0,'',80,6208100,2,0,0,0,0,1,0,0,0,0,0,0,0,'Ji Firepaw - On Movement Inform - Run Script'),
(62081,0,6,7,8,0,100,0,56685,0,0,0,0,'',44,2,0,0,0,0,0,1,0,0,0,0,0,0,0,'Spell Hit Dummy - PhaseMask for invis (condition)'),
(62081,0,7,0,61,0,100,0,0,0,0,0,0,'',37,0,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Die'),
(62081,0,7,8,38,0,100,0,2,2,0,0,0,'',66,0,0,0,0,0,0,11,62081,40,0,0,0,0,0,'Ji Firepaw - On Data Set - Set Orientation'),
(62081,0,8,0,61,0,100,0,0,0,0,0,0,'',1,2,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ji Firepaw - On Data Set - Talk'),
(62081,0,9,0,8,0,100,1,56718,0,0,0,0,'',53,1,62081,0,0,0,0,1,0,0,0,0,0,0,0,'Spell Hit Dummy from Garrosh - Waypoints'),
(62081,0,9,10,38,0,100,0,3,3,0,0,0,'',66,0,0,0,0,0,0,11,62081,40,0,0,0,0,0,'Ji Firepaw - On Data Set - Set Orientation'),
(62081,0,10,0,61,0,100,0,0,0,0,0,0,'',1,3,0,0,0,0,0,7,0,0,0,0,0,0,0,'Ji Firepaw - On Data Set - Talk'),
(62081,0,11,0,40,0,100,0,2,0,0,0,0,'',80,6208101,0,0,0,0,0,1,0,0,0,0,0,0,0,'Waypoint - Actionlist');
DELETE FROM `smart_scripts` WHERE `entryorguid`=109940 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(109940,0,0,1,38,0,100,1,1,1,0,0,0,'',11,222234,0,0,0,0,0,1,0,0,0,0,0,0,0,'UD - CS'),
(109940,0,1,2,61,0,100,1,1,1,0,0,0,'',12,111593,6,1500,0,0,0,8,0,0,0,-3901.38,-11682.5,-302.859,1.20484,'Link - SC'),
(109940,0,2,0,61,0,100,0,0,0,0,0,0,'',41,6000,0,0,0,0,0,1,0,0,0,0,0,0,0,'Link - Despawn');
DELETE FROM `smart_scripts` WHERE `entryorguid`=121230 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(121230,0,0,0,54,0,100,0,0,0,0,0,0,'',80,12123000,0,0,0,0,0,1,0,0,0,0,0,0,0,'JS -action'),
(121230,0,1,0,62,0,100,0,21144,0,0,0,0,'',85,244673,0,0,0,0,0,7,0,0,0,0,0,0,0,'gossip - spellcast'),
(121230,0,2,0,62,0,100,0,21144,0,0,0,0,'',33,121230,0,0,0,0,0,7,0,0,0,0,0,0,0,'gossip - spellcast'),
(121230,0,3,0,19,0,100,0,40761,0,0,0,0,'',1,1,0,0,0,0,0,7,0,0,0,0,0,0,0,'QA -  say'),
(121230,0,4,0,19,0,100,0,47180,0,0,0,0,'',206,5136,0,0,0,0,0,7,0,0,0,0,0,0,0,'QR - conver'),
(121230,0,5,0,20,0,100,0,47180,0,0,0,0,'',206,5756,0,0,0,0,0,7,0,0,0,0,0,0,0,'QR - conver'),
(121230,0,6,0,20,0,100,0,47183,0,0,0,0,'',45,0,1,0,0,0,0,11,121559,15,0,0,0,0,0,'QR - SD'),
(121230,0,6,7,20,0,100,0,47184,0,0,0,0,'',28,242833,0,0,0,0,0,7,0,0,0,0,0,0,0,'QR - unaura'),
(121230,0,7,0,61,0,100,0,0,0,0,0,0,'',206,5001,0,0,0,0,0,7,0,0,0,0,0,0,0,'QR - unaura'),
(121230,0,7,8,20,0,100,0,47184,0,0,0,0,'',28,242833,0,0,0,0,0,7,0,0,0,0,0,0,0,'QR - unaura'),
(121230,0,8,0,61,0,100,0,0,0,0,0,0,'',206,5001,0,0,0,0,0,7,0,0,0,0,0,0,0,'QR - unaura'),
(121230,0,9,0,19,0,100,0,47203,0,0,0,0,'',1,2,0,0,0,0,0,7,0,0,0,0,0,0,0,'QA - Say'),
(121230,0,9,10,10,0,100,0,1,15,0,0,0,'',33,123051,0,0,0,0,0,7,0,0,0,0,0,0,0,'link - killcredit'),
(121230,0,10,11,10,0,100,0,1,15,0,0,0,'',33,123051,0,0,0,0,0,7,0,0,0,0,0,0,0,'link - killcredit'),
(121230,0,11,17,61,0,100,0,0,0,0,0,0,'',206,5007,0,0,0,0,0,21,25,0,0,0,0,0,0,'JS - Conver'),
(121230,0,17,12,61,0,100,1,0,0,0,0,0,'',12,121597,3,20000,0,0,0,8,0,0,0,5482.99,10339.5,-100.462,2.37729,'link - killcredit'),
(121230,0,12,0,61,0,100,0,0,0,0,0,0,'',206,5007,0,0,0,0,0,21,25,0,0,0,0,0,0,'JS - Conver'),
(121230,0,12,13,38,0,100,0,0,1,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'SD - say'),
(121230,0,13,0,61,0,100,0,0,0,0,0,0,'',45,0,1,0,0,0,0,11,121597,10,0,0,0,0,0,'SD - say'),
(121230,0,13,14,38,0,100,0,0,1,0,0,0,'',1,3,0,0,0,0,0,1,0,0,0,0,0,0,0,'SD - say'),
(121230,0,14,0,61,0,100,0,0,0,0,0,0,'',45,0,1,0,0,0,0,11,121597,10,0,0,0,0,0,'SD - say'),
(121230,0,15,0,19,0,100,0,47217,0,0,0,0,'',206,5053,0,0,0,0,0,7,0,0,0,0,0,0,0,'QR - conver'),
(121230,0,16,0,20,0,100,0,47219,0,0,0,0,'',206,5197,0,0,0,0,0,7,0,0,0,0,0,0,0,'QA - Conver');
DELETE FROM `smart_scripts` WHERE `entryorguid`=124988 AND `source_type`=0;
INSERT INTO `smart_scripts` (`entryorguid`,`source_type`,`id`,`link`,`event_type`,`event_phase_mask`,`event_chance`,`event_flags`,`event_param1`,`event_param2`,`event_param3`,`event_param4`,`event_param5`,`event_param_string`,`action_type`,`action_param1`,`action_param2`,`action_param3`,`action_param4`,`action_param5`,`action_param6`,`target_type`,`target_param1`,`target_param2`,`target_param3`,`target_x`,`target_y`,`target_z`,`target_o`,`comment`) VALUES
(124988,0,0,0,61,0,100,0,0,0,0,0,0,'',86,46598,0,7,0,0,0,1,0,0,0,0,0,0,0,'JS - Spell'),
(124988,0,0,1,54,0,100,0,0,0,0,0,0,'',33,124987,0,0,0,0,0,7,0,0,0,0,0,0,0,'JS - WP'),
(124988,0,1,3,61,0,100,0,0,0,0,0,0,'',80,12498800,2,0,0,0,0,1,0,0,0,0,0,0,0,'link - action'),
(124988,0,2,0,8,0,100,0,254720,0,0,0,0,'',51,0,0,18,5,0,0,1,0,0,0,0,0,0,0,'JS - Spell'),
(124988,0,3,0,61,0,100,0,0,0,0,0,0,'',207,0,0,0,0,0,0,7,0,0,0,0,0,0,0,'link - PV'),
(124988,0,4,0,28,0,100,0,0,0,0,0,0,'',41,100,0,0,0,0,0,9,1,30,0,0,0,0,0,'link - PV');
SELECT 'duplicate_link_steps_left' AS `check`, COUNT(*) AS n FROM (SELECT `entryorguid`,`source_type`,`id` FROM `smart_scripts` WHERE `event_type`=61 AND `entryorguid` IN (23343,36231,44928,54763,60978,42736) GROUP BY `entryorguid`,`source_type`,`id` HAVING COUNT(*)>1) x;
