-- Vendor options that did nothing (Spirit Sage Zran 19773 in Terokkar, reported by Four).
-- Their vendor-bag option ("Let's see what you have.") is a plain gossip option (OptionType 1) with
-- no follow-up page, so clicking it just closed the window (Player::OnGossipSelect). OptionType 3
-- (vendor) with OptionNpcFlag 128 opens the shop.
-- Swept game-wide: 57 vendor-bag options (icon 1) with no page or POI whose every NPC is a
-- vendor with items, has no C++ script and no SAI gossip-select handler. Skipped 13 options where
-- an NPC on the menu is not a plain vendor (repair-only menus, scripted NPCs).
DROP TEMPORARY TABLE IF EXISTS `zr_vendor_opts`;
CREATE TEMPORARY TABLE `zr_vendor_opts` (`MenuId` INT UNSIGNED, `OptionIndex` INT UNSIGNED, PRIMARY KEY (`MenuId`,`OptionIndex`));
INSERT INTO `zr_vendor_opts` (`MenuId`,`OptionIndex`) VALUES
(3181,0), -- Caretaker Alen: I wish to make a purchase.
(4085,0), -- Augustus the Touched: Yes, Augustus.  I would like to do business.
(4845,0), -- Nipsy: I wish to make a purchase, Nipsy.
(6381,0), -- Rin'wosho the Trader: Let us barter, Rin'wosho. Show me what goods are available!
(7046,0), -- Vi'el: Hey Vi'el, show me your wares!
(7431,0), -- Parkat Steelfur: Hello, Parkat. I wish to purchase something.
(8034,0), -- Spirit Sage Zran: Let's see what you have.
(9873,9), -- Timothy Jones: May I browse your ancient gem recipes?
(10903,0), -- Vinny Slapchop: Vinny, I just gotta get me a genuine Cataclysm souvenir!
(11097,0), -- Jedebia/Vol'guk: I wish to browse your wares.
(11361,0), -- Zorbin Fandazzle: Got anything interesting for sale, Zorbin?
(11460,0), -- "Plucky" Johnson: I hear that you sell Ancona chickens?
(11731,0), -- Sprinkle Noggenfogger: Make mine Noggenfogger!
(11778,0), -- Nyoma: Show me what you have for sale.
(11971,1), -- Xon'cha: I'm looking for a lost companion.
(11996,0), -- Alto Stonespire: I wish to browse your wares.
(12012,0), -- Hegrid Blazewing: Do you have any supplies?
(12015,0), -- D'lom the Collector: Do you have any supplies?
(12019,0), -- Narianna: I wish to browse your wares.
(12022,0), -- Fiona: Let me see what you have for sale, Fiona.
(12106,1), -- Bezzil: I'm looking for a lost companion.
(12260,0), -- Brivelthwerp: Ice cream, Brivelthwerp. I need ice cream!
(12268,0), -- Krom'gar Quartermaster: Show me your wares, quartermaster.
(12449,0), -- Derak Nightfall: I wish to buy from you, Derak.
(12591,0), -- Aaron "Sandy Toes" Williamson: I wish to browse your wares.
(12761,0), -- Snixx Quickfreeze: Let me see what you have for sale.
(14615,1), -- Brann Bronzebeard: Let me in on your other projects.
(15952,0), -- Meng Chi the Fist: Examine his goods.
(16916,7), -- Sergeant Crowler: What do we have in stock?
(17271,6), -- Sergeant Crowler: What do we have in stock?
(18068,0), -- Falara Nightsong: Let's see what you have.
(18324,0), -- Fate-Twister Seress/Fate-Twister Tiklal: I'd like to purchase Seals of Tempered Fate.
(18451,1), -- Gentle Rosh: I wish to browse your wares.
(19781,0), -- Brulf the Heavy: Show me your wares.
(20307,1), -- Margul: Show me your wares.
(20372,0), -- Keelay Moongrow: Let me see what you have for sale.
(20644,3), -- First Arcanist Thalyssra: I wish to trade.
(21001,1), -- Ximo the Callous: I wish to buy from you.
(21470,1), -- Sezahjin: I wish to buy from you.
(21651,0), -- Ranah: Can you repair equipment?
(21725,0), -- Zeriph: Can you repair equipment?
(21764,0), -- Bol'dar: Let's see those rocks!
(21765,0), -- Habdash: Let me see what hats you have.
(21796,1), -- Gluk-Gluk: Who do I have to grook to get a jeekin slerp around here?
(21941,0), -- Old Zamba: Can you repair equipment?
(22178,0), -- Batu: How may I help you?
(22512,0), -- Lea Martinel: How may I help you?
(22654,0), -- J'eebi: I would like to trade.
(22659,0), -- Isabel Marigan: I would like to trade.
(22672,0), -- Jakub Hotfelt: I wish to buy from you.
(22721,0), -- Samuel Williams: Do you have any extra supplies?
(22790,0), -- Blind Wunja: I wish to browse your wares.
(23167,0), -- Assurance Engineer Cole: Can you repair equipment?
(23171,0), -- Handyman Gareth: Can you repair equipment?
(23174,0), -- A'danu: I wish to buy from you.
(23252,0), -- Exzhal: Show me your wares.
(23275,1)  -- Jenoh: I wish to buy from you.
;
UPDATE `gossip_menu_option` o JOIN `zr_vendor_opts` z ON z.`MenuId`=o.`MenuId` AND z.`OptionIndex`=o.`OptionIndex`
SET o.`OptionType`=3, o.`OptionNpcFlag`=128 WHERE o.`OptionIcon`=1;
SELECT COUNT(*) AS `vendor_options` FROM `gossip_menu_option` o JOIN `zr_vendor_opts` z ON z.`MenuId`=o.`MenuId` AND z.`OptionIndex`=o.`OptionIndex` WHERE o.`OptionType`=3 AND o.`OptionNpcFlag`=128;
SELECT `OptionType`,`OptionNpcFlag` FROM `gossip_menu_option` WHERE `MenuId`=8034 AND `OptionIndex`=0;
DROP TEMPORARY TABLE `zr_vendor_opts`;
