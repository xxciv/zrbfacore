-- World-wide: NPCs that greet with the generic "Greetings, <name>." instead of their own text (the Broken Corpse bug).
-- The dump left gossip_menu_id 0 on NPCs that TDB 8.3.7 gives a text-only gossip menu, which our world DB already has.
-- 73 templates: gossip and/or quest giver only (no vendor, trainer or other service whose option could be lost),
-- no C++ script, no SmartAI gossip handling, and a menu with no options in either DB. Only set where still 0.
-- entry | name | TDB menu | spawns | zones
--   2198 | Crier Goodman | 5782 | 1 | 1519
--   8767 | Sah'rhee | 1483 | 1 | 722
--   10878 | Herald Moonstalker | 5782 | 1 | 1657
--   10880 | Warcaller Gorlach | 5782 | 1 | 1637
--   12137 | Squibby Overspeck | 3842 | 1 | 33
--   13000 | Gnome Engineer | 21212 | 6 | 1
--   14392 | Overlord Natoj | 5752 | 1 | 1637
--   16806 | Ebonlocke | 8175 | 1 | 3457
--   16830 | Field Commander Romus | 7351 | 1 | 3483
--   16832 | Prospector Murantus | 7328 | 1 | 3483
--   16833 | Makuru | 7392 | 1 | 3483
--   16834 | Anchorite Obadei | 7390 | 1 | 3483
--   16856 | Caretaker Dilandrus | 7309 | 1 | 3483
--   17002 | Angela "The Claw" Kestrel | 8686 | 1 | 3483
--   18383 | Kurgatok | 7739 | 1 | 3519
--   18384 | Malukaz | 7750 | 1 | 3519
--   18447 | Tooki | 7697 | 1 | 3519
--   18565 | Theloria Shadecloak | 7751 | 1 | 3519
--   18705 | Mawg Grimshot | 7746 | 1 | 3519
--   19332 | Stone Guard Ambelan | 7958 | 1 | 3483
--   19467 | Anchorite Karja | 8112 | 1 | 3523
--   19690 | N. D. Meancamp | 8027 | 1 | 3523
--   19832 | Doctor Vomisa, Ph.T. | 8037 | 1 | 3523
--   20780 | Kaylaan | 8214 | 1 | 3523
--   21006 | Lieutenant Meridian | 8232 | 1 | 3519
--   21024 | Earthmender Torlok | 8238 | 1 | 3520
--   21277 | Vindicator Vuuleen | 8271 | 1 | 3522
--   21382 | Wyrmcult Zealot | 8446 | 9 | 3522
--   21383 | Wyrmcult Acolyte | 8446 | 4 | 3522
--   21637 | Wyrmcult Scout | 8446 | 11 | 3522
--   22211 | Battlemage Vyara | 8500 | 1 | 3520
--   22364 | Scout Navrin | 8559 | 1 | 3519
--   24937 | Magistrix Seyla | 9051 | 1 | 3483
--   25167 | General Tiras'alan | 9105 | 1 | 3703
--   25975 | Master Fire Eater | 9204 | 4 | 1519,1537,1657,3557
--   28142 | Crusader Lamoof | 9659 | 0 | NULL
--   29142 | Jelinek Sharpshear | 9781 | 1 | 1519
--   29143 | Bebri Coifcurl | 9781 | 1 | 1637
--   29145 | Pulik Swiftsnip | 9781 | 1 | 3523
--   32978 | Tharnariun Treetender | 10482 | 1 | 148
--   33957 | Prospector Loren | 10393 | 1 | 4273
--   34936 | Gwen Armstead | 11070 | 1 | 4755
--   36451 | Prince Liam Greymane | 10773 | 1 | 4714
--   39881 | Wavespeaker Valoren | 11647 | 1 | 5146
--   40643 | Admiral Dvorek | 11474 | 1 | 5144
--   41324 | Private Pollard | 11327 | 1 | 4815
--   43156 | Fraggar Thundermantle | 11715 | 1 | 47
--   43277 | Don Omar | 11817 | 1 | 1519
--   44247 | Wulf Hansreim | 11817 | 1 | 1519
--   44249 | Sarisse Jume | 11817 | 1 | 1519
--   44465 | Myriam Spellwaker | 10698 | 1 | 4755
--   46475 | Anchorite Traska | 12127 | 1 | 47
--   47700 | Menacing Emissary | 12311 | 1 | 5034
--   49939 | Kenral Nightwind | 12536 | 1 | 148
--   50497 | Huntsman Blake | 11817 | 1 | 1657
--   50498 | Loren the Fence | 12517 | 1 | 1657
--   50500 | Sergeant Cleese | 12513 | 1 | 1657
--   52015 | Captain Jake Sones | 12419 | 1 | 5389
--   59073 | Mayor Bramblestaff | 15116 | 1 | 5841
--   60714 | Bilgewater Blastmasters | 22756 | 0 | NULL
--   73691 | Chromie | 15958 | 1 | 5840
--   90749 | Sky Admiral Rogers | 18391 | 2 | 7541
--   92783 | Elothir | 18443 | 0 | NULL
--   93568 | Siouxsie the Banshee | 18780 | 1 | 7679
--   93960 | Commander Lorna Crowley | 18515 | 0 | NULL
--   99917 | Sevis Brightflame | 19017 | 1 | 7705
--   124312 | High Exarch Turalyon | 21730 | 9 | 0,8574,8701
--   129740 | Gonk | 21934 | 3 | 8499
--   129741 | Pa'ku | 21935 | 1 | 8499
--   134475 | Akunda | 23210 | 1 | 9570
--   136148 | Shadow Hunter Narez | 22469 | 1 | 8500
--   138869 | Centurion Kaga Warmstone | 22691 | 0 | NULL
--   142288 | Neva | 23140 | 0 | NULL
UPDATE `creature_template` SET `gossip_menu_id`=CASE `entry`
  WHEN 2198 THEN 5782
  WHEN 8767 THEN 1483
  WHEN 10878 THEN 5782
  WHEN 10880 THEN 5782
  WHEN 12137 THEN 3842
  WHEN 13000 THEN 21212
  WHEN 14392 THEN 5752
  WHEN 16806 THEN 8175
  WHEN 16830 THEN 7351
  WHEN 16832 THEN 7328
  WHEN 16833 THEN 7392
  WHEN 16834 THEN 7390
  WHEN 16856 THEN 7309
  WHEN 17002 THEN 8686
  WHEN 18383 THEN 7739
  WHEN 18384 THEN 7750
  WHEN 18447 THEN 7697
  WHEN 18565 THEN 7751
  WHEN 18705 THEN 7746
  WHEN 19332 THEN 7958
  WHEN 19467 THEN 8112
  WHEN 19690 THEN 8027
  WHEN 19832 THEN 8037
  WHEN 20780 THEN 8214
  WHEN 21006 THEN 8232
  WHEN 21024 THEN 8238
  WHEN 21277 THEN 8271
  WHEN 21382 THEN 8446
  WHEN 21383 THEN 8446
  WHEN 21637 THEN 8446
  WHEN 22211 THEN 8500
  WHEN 22364 THEN 8559
  WHEN 24937 THEN 9051
  WHEN 25167 THEN 9105
  WHEN 25975 THEN 9204
  WHEN 28142 THEN 9659
  WHEN 29142 THEN 9781
  WHEN 29143 THEN 9781
  WHEN 29145 THEN 9781
  WHEN 32978 THEN 10482
  WHEN 33957 THEN 10393
  WHEN 34936 THEN 11070
  WHEN 36451 THEN 10773
  WHEN 39881 THEN 11647
  WHEN 40643 THEN 11474
  WHEN 41324 THEN 11327
  WHEN 43156 THEN 11715
  WHEN 43277 THEN 11817
  WHEN 44247 THEN 11817
  WHEN 44249 THEN 11817
  WHEN 44465 THEN 10698
  WHEN 46475 THEN 12127
  WHEN 47700 THEN 12311
  WHEN 49939 THEN 12536
  WHEN 50497 THEN 11817
  WHEN 50498 THEN 12517
  WHEN 50500 THEN 12513
  WHEN 52015 THEN 12419
  WHEN 59073 THEN 15116
  WHEN 60714 THEN 22756
  WHEN 73691 THEN 15958
  WHEN 90749 THEN 18391
  WHEN 92783 THEN 18443
  WHEN 93568 THEN 18780
  WHEN 93960 THEN 18515
  WHEN 99917 THEN 19017
  WHEN 124312 THEN 21730
  WHEN 129740 THEN 21934
  WHEN 129741 THEN 21935
  WHEN 134475 THEN 23210
  WHEN 136148 THEN 22469
  WHEN 138869 THEN 22691
  WHEN 142288 THEN 23140
END WHERE `entry` IN (2198,8767,10878,10880,12137,13000,14392,16806,16830,16832,16833,16834,16856,17002,18383,18384,18447,18565,18705,19332,19467,19690,19832,20780,21006,21024,21277,21382,21383,21637,22211,22364,24937,25167,25975,28142,29142,29143,29145,32978,33957,34936,36451,39881,40643,41324,43156,43277,44247,44249,44465,46475,47700,49939,50497,50498,50500,52015,59073,60714,73691,90749,92783,93568,93960,99917,124312,129740,129741,134475,136148,138869,142288) AND `gossip_menu_id`=0;
SELECT COUNT(*) AS still_no_menu FROM `creature_template` WHERE `entry` IN (2198,8767,10878,10880,12137,13000,14392,16806,16830,16832,16833,16834,16856,17002,18383,18384,18447,18565,18705,19332,19467,19690,19832,20780,21006,21024,21277,21382,21383,21637,22211,22364,24937,25167,25975,28142,29142,29143,29145,32978,33957,34936,36451,39881,40643,41324,43156,43277,44247,44249,44465,46475,47700,49939,50497,50498,50500,52015,59073,60714,73691,90749,92783,93568,93960,99917,124312,129740,129741,134475,136148,138869,142288) AND `gossip_menu_id`=0;
