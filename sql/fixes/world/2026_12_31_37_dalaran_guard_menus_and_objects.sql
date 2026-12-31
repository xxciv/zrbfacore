-- World fixes: Dalaran second pass + guard direction menus world-wide (Wayfarer), 2026-12-31.
-- Safe to run twice (absolute values by MenuId + OptionIndex; gameobjects DELETE then INSERT by guid).

-- 1. Gossip option labels pointing at the wrong text (world-wide, 150 options in 34 menus).
-- The client shows an option's BroadcastText, not its OptionText. In these menus the broadcast ids are shifted by one
-- against the option list (same in TDB 8.3.7), so the labels shown were off by one row: Sabriana Sorrowgaze's
-- profession list showed Cooking where Blacksmithing is (clicking it gave the smithy), Tailoring twice and no
-- Blacksmithing. Same pattern in the city guards' profession/class/service lists elsewhere, and on innkeepers whose
-- vendor option read 'Make this inn your home'. Each option gets the broadcast id whose text is its own label
-- (taken from options elsewhere that already show that label), or 0 where no such id exists (the server then
-- sends the option's own text).
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45378 WHERE `MenuId`=721 AND `OptionIndex`=2; -- Class Trainer (showed 'Guild Master & Vendor')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=44629 WHERE `MenuId`=721 AND `OptionIndex`=4; -- Inn (showed 'Mailbox')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45381 WHERE `MenuId`=721 AND `OptionIndex`=5; -- Mailbox (showed 'Auction House')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48028 WHERE `MenuId`=740 AND `OptionIndex`=3; -- Paladin (showed 'Priest')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45405 WHERE `MenuId`=740 AND `OptionIndex`=5; -- Priest (showed 'Warrior')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=44649 WHERE `MenuId`=751 AND `OptionIndex`=1; -- Archaeology (showed 'Blacksmithing')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51346 WHERE `MenuId`=751 AND `OptionIndex`=2; -- Blacksmithing (showed 'Cooking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45763 WHERE `MenuId`=751 AND `OptionIndex`=3; -- Cooking (showed 'Enchanting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52063 WHERE `MenuId`=751 AND `OptionIndex`=4; -- Enchanting (showed 'First Aid')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51347 WHERE `MenuId`=751 AND `OptionIndex`=5; -- Engineering (showed 'Fishing')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52066 WHERE `MenuId`=751 AND `OptionIndex`=6; -- First Aid (showed 'Herbalism')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45767 WHERE `MenuId`=751 AND `OptionIndex`=7; -- Fishing (showed 'Inscription')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45768 WHERE `MenuId`=751 AND `OptionIndex`=8; -- Herbalism (showed 'Leatherworking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48811 WHERE `MenuId`=751 AND `OptionIndex`=9; -- Inscription (showed 'Mining')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45758 WHERE `MenuId`=751 AND `OptionIndex`=10; -- Jewelcrafting (showed 'Skinning')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52071 WHERE `MenuId`=751 AND `OptionIndex`=11; -- Leatherworking (showed 'Tailoring')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45376 WHERE `MenuId`=2121 AND `OptionIndex`=9; -- Barber (showed 'Battlemaster')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45378 WHERE `MenuId`=2121 AND `OptionIndex`=10; -- Class Trainer (showed 'Barber')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45382 WHERE `MenuId`=2121 AND `OptionIndex`=11; -- Profession Trainer (showed 'Class Trainer')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45409 WHERE `MenuId`=2144 AND `OptionIndex`=0; -- Druid (showed 'Hunter')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=50546 WHERE `MenuId`=2144 AND `OptionIndex`=1; -- Hunter (showed 'Mage')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45404 WHERE `MenuId`=2144 AND `OptionIndex`=2; -- Mage (showed 'Paladin')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48028 WHERE `MenuId`=2144 AND `OptionIndex`=3; -- Paladin (showed 'Priest')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45405 WHERE `MenuId`=2144 AND `OptionIndex`=4; -- Priest (showed 'Rogue')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45406 WHERE `MenuId`=2144 AND `OptionIndex`=5; -- Rogue (showed 'Warlock')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45407 WHERE `MenuId`=2144 AND `OptionIndex`=6; -- Warlock (showed 'Warrior')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45408 WHERE `MenuId`=2144 AND `OptionIndex`=7; -- Warrior (showed 'Shaman')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51346 WHERE `MenuId`=2168 AND `OptionIndex`=2; -- Blacksmithing (showed 'Cooking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45763 WHERE `MenuId`=2168 AND `OptionIndex`=3; -- Cooking (showed 'Enchanting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52063 WHERE `MenuId`=2168 AND `OptionIndex`=4; -- Enchanting (showed 'Engineering')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51347 WHERE `MenuId`=2168 AND `OptionIndex`=5; -- Engineering (showed 'First Aid')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52066 WHERE `MenuId`=2168 AND `OptionIndex`=6; -- First Aid (showed 'Fishing')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45767 WHERE `MenuId`=2168 AND `OptionIndex`=7; -- Fishing (showed 'Herbalism')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45768 WHERE `MenuId`=2168 AND `OptionIndex`=8; -- Herbalism (showed 'Inscription')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48811 WHERE `MenuId`=2168 AND `OptionIndex`=9; -- Inscription (showed 'Leatherworking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45758 WHERE `MenuId`=2168 AND `OptionIndex`=10; -- Jewelcrafting (showed 'Mining')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52071 WHERE `MenuId`=2168 AND `OptionIndex`=11; -- Leatherworking (showed 'Skinning')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51348 WHERE `MenuId`=2168 AND `OptionIndex`=12; -- Mining (showed 'Tailoring')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=44649 WHERE `MenuId`=2351 AND `OptionIndex`=1; -- Archaeology (showed 'Cooking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51346 WHERE `MenuId`=2351 AND `OptionIndex`=2; -- Blacksmithing (showed 'Enchanting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45763 WHERE `MenuId`=2351 AND `OptionIndex`=3; -- Cooking (showed 'First Aid')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52063 WHERE `MenuId`=2351 AND `OptionIndex`=4; -- Enchanting (showed 'Fishing')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51347 WHERE `MenuId`=2351 AND `OptionIndex`=5; -- Engineering (showed 'Herbalism')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52066 WHERE `MenuId`=2351 AND `OptionIndex`=6; -- First Aid (showed 'Inscription')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45767 WHERE `MenuId`=2351 AND `OptionIndex`=7; -- Fishing (showed 'Leatherworking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45768 WHERE `MenuId`=2351 AND `OptionIndex`=8; -- Herbalism (showed 'Skinning')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48811 WHERE `MenuId`=2351 AND `OptionIndex`=9; -- Inscription (showed 'Tailoring')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45409 WHERE `MenuId`=3283 AND `OptionIndex`=0; -- Druid (showed 'Hunter')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=50546 WHERE `MenuId`=3283 AND `OptionIndex`=1; -- Hunter (showed 'Mage')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45404 WHERE `MenuId`=3283 AND `OptionIndex`=2; -- Mage (showed 'Priest')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45405 WHERE `MenuId`=3283 AND `OptionIndex`=3; -- Priest (showed 'Rogue')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45406 WHERE `MenuId`=3283 AND `OptionIndex`=4; -- Rogue (showed 'Shaman')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45410 WHERE `MenuId`=3283 AND `OptionIndex`=5; -- Shaman (showed 'Warlock')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45407 WHERE `MenuId`=3283 AND `OptionIndex`=6; -- Warlock (showed 'Warrior')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48028 WHERE `MenuId`=3329 AND `OptionIndex`=2; -- Paladin (showed 'Shaman')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45405 WHERE `MenuId`=3329 AND `OptionIndex`=3; -- Priest (showed 'Warrior')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=50546 WHERE `MenuId`=3354 AND `OptionIndex`=0; -- Hunter (showed 'Mage')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45404 WHERE `MenuId`=3354 AND `OptionIndex`=1; -- Mage (showed 'Paladin')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48028 WHERE `MenuId`=3354 AND `OptionIndex`=2; -- Paladin (showed 'Priest')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45405 WHERE `MenuId`=3354 AND `OptionIndex`=3; -- Priest (showed 'Rogue')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45406 WHERE `MenuId`=3354 AND `OptionIndex`=4; -- Rogue (showed 'Warlock')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45407 WHERE `MenuId`=3354 AND `OptionIndex`=5; -- Warlock (showed 'Warrior')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45410 WHERE `MenuId`=3545 AND `OptionIndex`=5; -- Shaman (showed 'Warlock')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45407 WHERE `MenuId`=3545 AND `OptionIndex`=6; -- Warlock (showed 'Warrior')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45404 WHERE `MenuId`=3564 AND `OptionIndex`=2; -- Mage (showed 'Priest')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45405 WHERE `MenuId`=3564 AND `OptionIndex`=3; -- Priest (showed 'Rogue')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45406 WHERE `MenuId`=3564 AND `OptionIndex`=4; -- Rogue (showed 'Warrior')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51346 WHERE `MenuId`=7667 AND `OptionIndex`=2; -- Blacksmithing (showed 'Cooking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45763 WHERE `MenuId`=7667 AND `OptionIndex`=3; -- Cooking (showed 'Enchanting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52063 WHERE `MenuId`=7667 AND `OptionIndex`=4; -- Enchanting (showed 'Engineering')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51347 WHERE `MenuId`=7667 AND `OptionIndex`=5; -- Engineering (showed 'First Aid')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52066 WHERE `MenuId`=7667 AND `OptionIndex`=6; -- First Aid (showed 'Fishing')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45767 WHERE `MenuId`=7667 AND `OptionIndex`=7; -- Fishing (showed 'Herbalism')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45768 WHERE `MenuId`=7667 AND `OptionIndex`=8; -- Herbalism (showed 'Inscription')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48811 WHERE `MenuId`=7667 AND `OptionIndex`=9; -- Inscription (showed 'Jewelcrafting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45758 WHERE `MenuId`=7667 AND `OptionIndex`=10; -- Jewelcrafting (showed 'Leatherworking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52071 WHERE `MenuId`=7667 AND `OptionIndex`=11; -- Leatherworking (showed 'Mining')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51348 WHERE `MenuId`=7667 AND `OptionIndex`=12; -- Mining (showed 'Skinning')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52076 WHERE `MenuId`=7667 AND `OptionIndex`=13; -- Skinning (showed 'Tailoring')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45378 WHERE `MenuId`=7777 AND `OptionIndex`=8; -- Class Trainer (showed 'Battlemasters')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45382 WHERE `MenuId`=7777 AND `OptionIndex`=9; -- Profession Trainer (showed 'Class Trainer')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=0 WHERE `MenuId`=7777 AND `OptionIndex`=10; -- Reforging (showed 'Profession Trainer')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=44649 WHERE `MenuId`=7788 AND `OptionIndex`=1; -- Archaeology (showed 'Blacksmithing')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51346 WHERE `MenuId`=7788 AND `OptionIndex`=2; -- Blacksmithing (showed 'Enchanting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52063 WHERE `MenuId`=7788 AND `OptionIndex`=3; -- Enchanting (showed 'Engineering')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51347 WHERE `MenuId`=7788 AND `OptionIndex`=4; -- Engineering (showed 'First Aid')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52066 WHERE `MenuId`=7788 AND `OptionIndex`=5; -- First Aid (showed 'Fishing')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45767 WHERE `MenuId`=7788 AND `OptionIndex`=6; -- Fishing (showed 'Herbalism')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45768 WHERE `MenuId`=7788 AND `OptionIndex`=7; -- Herbalism (showed 'Inscription')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48811 WHERE `MenuId`=7788 AND `OptionIndex`=8; -- Inscription (showed 'Jewelcrafting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45758 WHERE `MenuId`=7788 AND `OptionIndex`=9; -- Jewelcrafting (showed 'Leatherworking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52071 WHERE `MenuId`=7788 AND `OptionIndex`=10; -- Leatherworking (showed 'Mining')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51348 WHERE `MenuId`=7788 AND `OptionIndex`=11; -- Mining (showed 'Skinning')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52076 WHERE `MenuId`=7788 AND `OptionIndex`=12; -- Skinning (showed 'Tailoring')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52077 WHERE `MenuId`=7788 AND `OptionIndex`=13; -- Tailoring (showed 'Cooking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45378 WHERE `MenuId`=8282 AND `OptionIndex`=7; -- Class Trainer (showed 'Profession Trainer')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=19209 WHERE `MenuId`=8282 AND `OptionIndex`=9; -- Battlemaster (showed 'Alchemy Lab')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51346 WHERE `MenuId`=8326 AND `OptionIndex`=2; -- Blacksmithing (showed 'Cooking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45763 WHERE `MenuId`=8326 AND `OptionIndex`=3; -- Cooking (showed 'Enchanting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52063 WHERE `MenuId`=8326 AND `OptionIndex`=5; -- Enchanting (showed 'Jewelcrafting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51347 WHERE `MenuId`=8326 AND `OptionIndex`=7; -- Engineering (showed 'Skinning')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45378 WHERE `MenuId`=8357 AND `OptionIndex`=7; -- Class Trainer (showed 'Profession Trainer')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=2823 WHERE `MenuId`=9245 AND `OptionIndex`=1; -- Let me browse your goods. (showed 'Make this inn your home.')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=25568 WHERE `MenuId`=9299 AND `OptionIndex`=1; -- I wish to buy from you. (showed 'Make this inn your home.')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=2823 WHERE `MenuId`=9628 AND `OptionIndex`=1; -- Let me browse your goods. (showed 'Make this inn your home.')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=2823 WHERE `MenuId`=9733 AND `OptionIndex`=1; -- Let me browse your goods. (showed 'Make this inn your home.')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=2823 WHERE `MenuId`=9763 AND `OptionIndex`=1; -- Let me browse your goods. (showed 'Make this inn your home.')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=0 WHERE `MenuId`=9873 AND `OptionIndex`=1; -- May I browse your epic gem recipes? (showed 'May I browse your ancient gem recipes?')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=2870 WHERE `MenuId`=10043 AND `OptionIndex`=6; -- Guild Master & Vendor (showed 'Flight Master')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=44629 WHERE `MenuId`=10043 AND `OptionIndex`=7; -- Inn (showed 'Guild Master & Vendor')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45381 WHERE `MenuId`=10043 AND `OptionIndex`=9; -- Mailbox (showed 'Locksmith')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45383 WHERE `MenuId`=10043 AND `OptionIndex`=11; -- Stable Master (showed 'Points of Interest')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=32724 WHERE `MenuId`=10043 AND `OptionIndex`=13; -- Vendors (showed 'Trainers')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51346 WHERE `MenuId`=10078 AND `OptionIndex`=2; -- Blacksmithing (showed 'Cooking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45763 WHERE `MenuId`=10078 AND `OptionIndex`=3; -- Cooking (showed 'Enchanting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52063 WHERE `MenuId`=10078 AND `OptionIndex`=4; -- Enchanting (showed 'Engineering')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51347 WHERE `MenuId`=10078 AND `OptionIndex`=5; -- Engineering (showed 'First Aid')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52066 WHERE `MenuId`=10078 AND `OptionIndex`=6; -- First Aid (showed 'Fishing')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45767 WHERE `MenuId`=10078 AND `OptionIndex`=7; -- Fishing (showed 'Herbalism')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45768 WHERE `MenuId`=10078 AND `OptionIndex`=8; -- Herbalism (showed 'Inscription')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48811 WHERE `MenuId`=10078 AND `OptionIndex`=9; -- Inscription (showed 'Jewelcrafting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45758 WHERE `MenuId`=10078 AND `OptionIndex`=10; -- Jewelcrafting (showed 'Leatherworking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52071 WHERE `MenuId`=10078 AND `OptionIndex`=11; -- Leatherworking (showed 'Mining')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51348 WHERE `MenuId`=10078 AND `OptionIndex`=12; -- Mining (showed 'Skinning')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52076 WHERE `MenuId`=10078 AND `OptionIndex`=13; -- Skinning (showed 'Tailoring')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45378 WHERE `MenuId`=10082 AND `OptionIndex`=2; -- Class Trainer (showed 'Cold Weather Flying Trainer')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=32712 WHERE `MenuId`=10173 AND `OptionIndex`=4; -- General Goods (showed 'Fruit')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=2823 WHERE `MenuId`=10201 AND `OptionIndex`=1; -- Let me browse your goods. (showed 'Make this inn your home.')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=2823 WHERE `MenuId`=10202 AND `OptionIndex`=1; -- Let me browse your goods. (showed 'Make this inn your home.')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=44649 WHERE `MenuId`=10767 AND `OptionIndex`=1; -- Archaeology (showed 'Blacksmithing')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51346 WHERE `MenuId`=10767 AND `OptionIndex`=2; -- Blacksmithing (showed 'Cooking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45763 WHERE `MenuId`=10767 AND `OptionIndex`=3; -- Cooking (showed 'Enchanting')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52063 WHERE `MenuId`=10767 AND `OptionIndex`=4; -- Enchanting (showed 'Engineering')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51347 WHERE `MenuId`=10767 AND `OptionIndex`=5; -- Engineering (showed 'First Aid')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52066 WHERE `MenuId`=10767 AND `OptionIndex`=6; -- First Aid (showed 'Fishing')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45767 WHERE `MenuId`=10767 AND `OptionIndex`=7; -- Fishing (showed 'Herbalism')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45768 WHERE `MenuId`=10767 AND `OptionIndex`=8; -- Herbalism (showed 'Inscription')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48811 WHERE `MenuId`=10767 AND `OptionIndex`=9; -- Inscription (showed 'Leatherworking')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45758 WHERE `MenuId`=10767 AND `OptionIndex`=10; -- Jewelcrafting (showed 'Mining')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=52071 WHERE `MenuId`=10767 AND `OptionIndex`=11; -- Leatherworking (showed 'Skinning')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=51348 WHERE `MenuId`=10767 AND `OptionIndex`=12; -- Mining (showed 'Tailoring')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45409 WHERE `MenuId`=10768 AND `OptionIndex`=0; -- Druid (showed 'Mage')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=50546 WHERE `MenuId`=10768 AND `OptionIndex`=1; -- Hunter (showed 'Paladin')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45404 WHERE `MenuId`=10768 AND `OptionIndex`=2; -- Mage (showed 'Priest')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=48028 WHERE `MenuId`=10768 AND `OptionIndex`=3; -- Paladin (showed 'Rogue')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45405 WHERE `MenuId`=10768 AND `OptionIndex`=4; -- Priest (showed 'Warlock')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45406 WHERE `MenuId`=10768 AND `OptionIndex`=5; -- Rogue (showed 'Warrior')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45378 WHERE `MenuId`=10769 AND `OptionIndex`=5; -- Class Trainer (showed 'Guild Master & Vendor')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=45382 WHERE `MenuId`=10769 AND `OptionIndex`=8; -- Profession Trainer (showed 'Mailbox')
UPDATE `gossip_menu_option` SET `OptionBroadcastTextId`=0 WHERE `MenuId`=15284 AND `OptionIndex`=1; -- I want to fight a random opponent! (showed 'I want to fight a random enemy!')

-- 2. Dead duplicate options that only showed a second copy of a label and did nothing (TDB 8.3.7 hides them):
-- Dalaran guide 'Vendors' (second) and 'Class Trainer' (second); guard profession list 8403 Jewelcrafting,
-- Leatherworking and Skinning (second copies).
UPDATE `gossip_menu_option` SET `OptionType`=0,`OptionNpcFlag`=0 WHERE `MenuId`=8403 AND `OptionIndex`=9; -- Jewelcrafting
UPDATE `gossip_menu_option` SET `OptionType`=0,`OptionNpcFlag`=0 WHERE `MenuId`=8403 AND `OptionIndex`=10; -- Leatherworking
UPDATE `gossip_menu_option` SET `OptionType`=0,`OptionNpcFlag`=0 WHERE `MenuId`=8403 AND `OptionIndex`=12; -- Skinning
UPDATE `gossip_menu_option` SET `OptionType`=0,`OptionNpcFlag`=0 WHERE `MenuId`=10082 AND `OptionIndex`=2; -- Class Trainer
UPDATE `gossip_menu_option` SET `OptionType`=0,`OptionNpcFlag`=0 WHERE `MenuId`=10043 AND `OptionIndex`=14; -- Vendors

-- 3. Dalaran gameobjects TDB 8.3.7 has that we lacked (not holiday decorations): 17 (Underbelly Elixir 11,
-- Wild Mustard 3, Full Jug of Wine, Aged Dalaran Limburger, Dalaran Fountain Spell Focus). Guids 735400114-735400130.
DELETE FROM `gameobject` WHERE `guid` BETWEEN 735400114 AND 735400130;
INSERT INTO `gameobject` (`guid`,`id`,`map`,`zoneId`,`areaId`,`spawnDifficulties`,`phaseUseFlags`,`PhaseId`,`PhaseGroup`,`terrainSwapMap`,`position_x`,`position_y`,`position_z`,`orientation`,`rotation0`,`rotation1`,`rotation2`,`rotation3`,`spawntimesecs`,`animprogress`,`state`,`isActive`,`ScriptName`,`VerifiedBuild`) VALUES
(735400114,192823,571,4395,4395,'0',0,0,0,-1,5887.42,611.724,664.144,-1.97222,0,0,-0.833885,0.551938,300,100,1,0,'',0),
(735400115,192825,571,4395,4395,'0',0,0,0,-1,5878.12,598.71,651.196,-1.78023,0,0,-0.777144,0.629323,300,100,1,0,'',0),
(735400116,192827,571,4395,4395,'0',0,0,0,-1,5752.28,780.194,640.46,-1.43117,0,0,-0.656059,0.75471,300,100,1,0,'',0),
(735400117,192827,571,4395,4395,'0',0,0,0,-1,5756.24,758.174,642.047,1.88495,0,0,0.809015,0.587788,300,100,1,0,'',0),
(735400118,192827,571,4395,4564,'0',0,0,0,-1,5824.08,493.728,656.934,-1.55334,0,0,-0.700908,0.713252,300,100,1,0,'',0),
(735400119,193610,571,4395,4560,'0',0,0,0,-1,5773.35,700.713,600.861,-1.22173,0,0,-0.573576,0.819152,300,100,1,0,'',0),
(735400120,193610,571,4395,4560,'0',0,0,0,-1,5742.82,693.094,618.549,-0.610865,0,0,-0.300706,0.953717,120,0,1,0,'',0),
(735400121,193610,571,4395,4560,'0',0,0,0,-1,5720.55,676.02,612.315,-0.261798,0,0,-0.130525,0.991445,120,0,1,0,'',0),
(735400122,193610,571,4395,4560,'0',0,0,0,-1,5937.33,562.231,609.913,0.174532,0,0,0.0871553,0.996195,120,0,1,0,'',0),
(735400123,193610,571,4395,4560,'0',0,0,0,-1,5931.93,579.563,594.558,-1.15192,0,0,-0.54464,0.83867,120,0,1,0,'',0),
(735400124,193610,571,4395,4395,'0',0,0,0,-1,5861.59,654.403,615.658,-1.95477,0,0,-0.829038,0.559192,120,0,1,0,'',0),
(735400125,193610,571,4395,4395,'0',0,0,0,-1,5854.01,618.303,617.672,0.663223,0,0,0.325567,0.945519,120,0,1,0,'',0),
(735400126,193610,571,4395,4570,'0',0,0,0,-1,5818.08,617.019,609.158,1.8675,0,0,0.803856,0.594824,120,0,1,0,'',0),
(735400127,193610,571,4395,4570,'0',0,0,0,-1,5795.99,663.191,609.158,1.20428,0,0,0.566407,0.824125,120,0,1,0,'',0),
(735400128,193610,571,4395,4560,'0',0,0,0,-1,5785.33,724.838,599.445,-3.03684,0,0,-0.998629,0.0523524,120,0,1,0,'',0),
(735400129,193610,571,4395,4560,'0',0,0,0,-1,5745.1,706.951,620.286,-0.331611,0,0,-0.165047,0.986286,120,0,1,0,'',0),
(735400130,193387,571,4395,4568,'0',0,0,0,-1,5698.2,605.269,644.306,4.00012,0,0,0.909272,-0.416201,25,0,1,0,'',0);

-- check
SELECT COUNT(*) AS `labels_fixed` FROM `gossip_menu_option` WHERE (`MenuId`=2121 AND `OptionIndex`=9 AND `OptionBroadcastTextId`=45376) OR (`MenuId`=2121 AND `OptionIndex`=10 AND `OptionBroadcastTextId`=45378) OR (`MenuId`=2121 AND `OptionIndex`=11 AND `OptionBroadcastTextId`=45382) OR (`MenuId`=9299 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=25568) OR (`MenuId`=9733 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=2823) OR (`MenuId`=3564 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=45405) OR (`MenuId`=3564 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=45404) OR (`MenuId`=3564 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=45406) OR (`MenuId`=9245 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=2823) OR (`MenuId`=9628 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=2823) OR (`MenuId`=2144 AND `OptionIndex`=6 AND `OptionBroadcastTextId`=45407) OR (`MenuId`=2144 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=45408) OR (`MenuId`=2144 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=45405) OR (`MenuId`=2144 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=45406) OR (`MenuId`=2144 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=48028) OR (`MenuId`=2144 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=50546) OR (`MenuId`=2144 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=45404) OR (`MenuId`=2144 AND `OptionIndex`=0 AND `OptionBroadcastTextId`=45409) OR (`MenuId`=2168 AND `OptionIndex`=12 AND `OptionBroadcastTextId`=51348) OR (`MenuId`=2168 AND `OptionIndex`=11 AND `OptionBroadcastTextId`=52071) OR (`MenuId`=2168 AND `OptionIndex`=10 AND `OptionBroadcastTextId`=45758) OR (`MenuId`=2168 AND `OptionIndex`=9 AND `OptionBroadcastTextId`=48811) OR (`MenuId`=2168 AND `OptionIndex`=8 AND `OptionBroadcastTextId`=45768) OR (`MenuId`=2168 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=45767) OR (`MenuId`=2168 AND `OptionIndex`=6 AND `OptionBroadcastTextId`=52066) OR (`MenuId`=2168 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=51347) OR (`MenuId`=2168 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=45763) OR (`MenuId`=2168 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=52063) OR (`MenuId`=2168 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=51346) OR (`MenuId`=3545 AND `OptionIndex`=6 AND `OptionBroadcastTextId`=45407) OR (`MenuId`=3545 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=45410) OR (`MenuId`=2351 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=44649) OR (`MenuId`=2351 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=51346) OR (`MenuId`=2351 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=45763) OR (`MenuId`=2351 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=52063) OR (`MenuId`=2351 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=51347) OR (`MenuId`=2351 AND `OptionIndex`=6 AND `OptionBroadcastTextId`=52066) OR (`MenuId`=2351 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=45767) OR (`MenuId`=2351 AND `OptionIndex`=8 AND `OptionBroadcastTextId`=45768) OR (`MenuId`=2351 AND `OptionIndex`=9 AND `OptionBroadcastTextId`=48811) OR (`MenuId`=7777 AND `OptionIndex`=8 AND `OptionBroadcastTextId`=45378) OR (`MenuId`=7777 AND `OptionIndex`=9 AND `OptionBroadcastTextId`=45382) OR (`MenuId`=7777 AND `OptionIndex`=10 AND `OptionBroadcastTextId`=0) OR (`MenuId`=7788 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=44649) OR (`MenuId`=7788 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=51346) OR (`MenuId`=7788 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=52063) OR (`MenuId`=7788 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=51347) OR (`MenuId`=7788 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=52066) OR (`MenuId`=7788 AND `OptionIndex`=6 AND `OptionBroadcastTextId`=45767) OR (`MenuId`=7788 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=45768) OR (`MenuId`=7788 AND `OptionIndex`=8 AND `OptionBroadcastTextId`=48811) OR (`MenuId`=7788 AND `OptionIndex`=9 AND `OptionBroadcastTextId`=45758) OR (`MenuId`=7788 AND `OptionIndex`=10 AND `OptionBroadcastTextId`=52071) OR (`MenuId`=7788 AND `OptionIndex`=11 AND `OptionBroadcastTextId`=51348) OR (`MenuId`=7788 AND `OptionIndex`=12 AND `OptionBroadcastTextId`=52076) OR (`MenuId`=7788 AND `OptionIndex`=13 AND `OptionBroadcastTextId`=52077) OR (`MenuId`=3283 AND `OptionIndex`=0 AND `OptionBroadcastTextId`=45409) OR (`MenuId`=3283 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=50546) OR (`MenuId`=3283 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=45404) OR (`MenuId`=3283 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=45405) OR (`MenuId`=3283 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=45406) OR (`MenuId`=3283 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=45410) OR (`MenuId`=3283 AND `OptionIndex`=6 AND `OptionBroadcastTextId`=45407) OR (`MenuId`=721 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=45378) OR (`MenuId`=721 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=44629) OR (`MenuId`=721 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=45381) OR (`MenuId`=740 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=48028) OR (`MenuId`=740 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=45405) OR (`MenuId`=751 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=44649) OR (`MenuId`=751 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=51346) OR (`MenuId`=751 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=45763) OR (`MenuId`=751 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=52063) OR (`MenuId`=751 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=51347) OR (`MenuId`=751 AND `OptionIndex`=6 AND `OptionBroadcastTextId`=52066) OR (`MenuId`=751 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=45767) OR (`MenuId`=751 AND `OptionIndex`=8 AND `OptionBroadcastTextId`=45768) OR (`MenuId`=751 AND `OptionIndex`=9 AND `OptionBroadcastTextId`=48811) OR (`MenuId`=751 AND `OptionIndex`=10 AND `OptionBroadcastTextId`=45758) OR (`MenuId`=751 AND `OptionIndex`=11 AND `OptionBroadcastTextId`=52071) OR (`MenuId`=3329 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=48028) OR (`MenuId`=3329 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=45405) OR (`MenuId`=10769 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=45378) OR (`MenuId`=10769 AND `OptionIndex`=8 AND `OptionBroadcastTextId`=45382) OR (`MenuId`=10768 AND `OptionIndex`=0 AND `OptionBroadcastTextId`=45409) OR (`MenuId`=10768 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=50546) OR (`MenuId`=10768 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=45404) OR (`MenuId`=10768 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=48028) OR (`MenuId`=10768 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=45405) OR (`MenuId`=10768 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=45406) OR (`MenuId`=10767 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=44649) OR (`MenuId`=10767 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=51346) OR (`MenuId`=10767 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=45763) OR (`MenuId`=10767 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=52063) OR (`MenuId`=10767 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=51347) OR (`MenuId`=10767 AND `OptionIndex`=6 AND `OptionBroadcastTextId`=52066) OR (`MenuId`=10767 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=45767) OR (`MenuId`=10767 AND `OptionIndex`=8 AND `OptionBroadcastTextId`=45768) OR (`MenuId`=10767 AND `OptionIndex`=9 AND `OptionBroadcastTextId`=48811) OR (`MenuId`=10767 AND `OptionIndex`=10 AND `OptionBroadcastTextId`=45758) OR (`MenuId`=10767 AND `OptionIndex`=11 AND `OptionBroadcastTextId`=52071) OR (`MenuId`=10767 AND `OptionIndex`=12 AND `OptionBroadcastTextId`=51348) OR (`MenuId`=3354 AND `OptionIndex`=0 AND `OptionBroadcastTextId`=50546) OR (`MenuId`=3354 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=45404) OR (`MenuId`=3354 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=48028) OR (`MenuId`=3354 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=45405) OR (`MenuId`=3354 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=45406) OR (`MenuId`=3354 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=45407) OR (`MenuId`=7667 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=51346) OR (`MenuId`=7667 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=45763) OR (`MenuId`=7667 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=52063) OR (`MenuId`=7667 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=51347) OR (`MenuId`=7667 AND `OptionIndex`=6 AND `OptionBroadcastTextId`=52066) OR (`MenuId`=7667 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=45767) OR (`MenuId`=7667 AND `OptionIndex`=8 AND `OptionBroadcastTextId`=45768) OR (`MenuId`=7667 AND `OptionIndex`=9 AND `OptionBroadcastTextId`=48811) OR (`MenuId`=7667 AND `OptionIndex`=10 AND `OptionBroadcastTextId`=45758) OR (`MenuId`=7667 AND `OptionIndex`=11 AND `OptionBroadcastTextId`=52071) OR (`MenuId`=7667 AND `OptionIndex`=12 AND `OptionBroadcastTextId`=51348) OR (`MenuId`=7667 AND `OptionIndex`=13 AND `OptionBroadcastTextId`=52076) OR (`MenuId`=8282 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=45378) OR (`MenuId`=8282 AND `OptionIndex`=9 AND `OptionBroadcastTextId`=19209) OR (`MenuId`=8326 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=51346) OR (`MenuId`=8326 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=45763) OR (`MenuId`=8326 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=52063) OR (`MenuId`=8326 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=51347) OR (`MenuId`=8357 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=45378) OR (`MenuId`=10082 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=45378) OR (`MenuId`=10043 AND `OptionIndex`=13 AND `OptionBroadcastTextId`=32724) OR (`MenuId`=10043 AND `OptionIndex`=11 AND `OptionBroadcastTextId`=45383) OR (`MenuId`=10043 AND `OptionIndex`=9 AND `OptionBroadcastTextId`=45381) OR (`MenuId`=10043 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=44629) OR (`MenuId`=10043 AND `OptionIndex`=6 AND `OptionBroadcastTextId`=2870) OR (`MenuId`=10078 AND `OptionIndex`=2 AND `OptionBroadcastTextId`=51346) OR (`MenuId`=10078 AND `OptionIndex`=3 AND `OptionBroadcastTextId`=45763) OR (`MenuId`=10078 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=52063) OR (`MenuId`=10078 AND `OptionIndex`=5 AND `OptionBroadcastTextId`=51347) OR (`MenuId`=10078 AND `OptionIndex`=6 AND `OptionBroadcastTextId`=52066) OR (`MenuId`=10078 AND `OptionIndex`=7 AND `OptionBroadcastTextId`=45767) OR (`MenuId`=10078 AND `OptionIndex`=8 AND `OptionBroadcastTextId`=45768) OR (`MenuId`=10078 AND `OptionIndex`=9 AND `OptionBroadcastTextId`=48811) OR (`MenuId`=10078 AND `OptionIndex`=10 AND `OptionBroadcastTextId`=45758) OR (`MenuId`=10078 AND `OptionIndex`=11 AND `OptionBroadcastTextId`=52071) OR (`MenuId`=10078 AND `OptionIndex`=12 AND `OptionBroadcastTextId`=51348) OR (`MenuId`=10078 AND `OptionIndex`=13 AND `OptionBroadcastTextId`=52076) OR (`MenuId`=9763 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=2823) OR (`MenuId`=10201 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=2823) OR (`MenuId`=10202 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=2823) OR (`MenuId`=9873 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=0) OR (`MenuId`=10173 AND `OptionIndex`=4 AND `OptionBroadcastTextId`=32712) OR (`MenuId`=15284 AND `OptionIndex`=1 AND `OptionBroadcastTextId`=0);
SELECT COUNT(*) AS `dead_duplicates_shown` FROM `gossip_menu_option` WHERE ((`MenuId`=8403 AND `OptionIndex`=9) OR (`MenuId`=8403 AND `OptionIndex`=10) OR (`MenuId`=8403 AND `OptionIndex`=12) OR (`MenuId`=10082 AND `OptionIndex`=2) OR (`MenuId`=10043 AND `OptionIndex`=14)) AND `OptionType`<>0;
SELECT COUNT(*) AS `dalaran_objects_added` FROM `gameobject` WHERE `guid` BETWEEN 735400114 AND 735400130;
