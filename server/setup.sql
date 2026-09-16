-------------------------------------
-- RESET DATABASE --
-------------------------------------
DROP TABLE IF EXISTS
    GATHERED_FROM,
    GROWS_IN,
    USED_TO_MAKE,
    RECIPES,
    ENHANCES,
    HERB_NODES,
    HERB_REAGENTS,
    LOCATIONS,
    PRODUCTS,
    CHARACTER_STATS;

-------------------------------------
-- CREATE TABLES --
-------------------------------------
CREATE TABLE HERB_NODES (
    node_name TEXT PRIMARY KEY NOT NULL, --often same as herb_name but not always
    herb_skill_req INTEGER NOT NULL
);

CREATE TABLE HERB_REAGENTS (
    herb_name TEXT PRIMARY KEY NOT NULL
);

CREATE TABLE LOCATIONS (
    location_name TEXT PRIMARY KEY NOT NULL,
    min_level INTEGER NOT NULL,
    continent TEXT NOT NULL,
    faction TEXT NOT NULL -- if no faction, then value is 'Contested'
);

CREATE TABLE PRODUCTS (
    product_name TEXT PRIMARY KEY NOT NULL,
    vial TEXT NOT NULL, -- if no vial, then value is 'none'
    alch_skill_req INTEGER NOT NULL,
    effect TEXT NOT NULL,
    min_level INTEGER NOT NULL,
    other_reagents TEXT
);

CREATE TABLE CHARACTER_STATS (
    stat_name TEXT PRIMARY KEY NOT NULL
);

CREATE TABLE GATHERED_FROM (
    herb_reagent TEXT NOT NULL,
    herb_node TEXT NOT NULL,
    PRIMARY KEY (herb_node, herb_reagent),
    FOREIGN KEY (herb_reagent) REFERENCES HERB_REAGENTS(herb_name),
    FOREIGN KEY (herb_node) REFERENCES HERB_NODES(node_name)
);

CREATE TABLE GROWS_IN (
    herb_node TEXT NOT NULL,
    location_name TEXT NOT NULL,
    density INTEGER NOT NULL DEFAULT 0, --note that herbs found in dungeons don't have an documented "density" of nodes
    PRIMARY KEY (location_name, herb_node),
    FOREIGN KEY (location_name) REFERENCES LOCATIONS(location_name),
    FOREIGN KEY (herb_node) REFERENCES HERB_NODES(node_name)
);



CREATE TABLE USED_TO_MAKE (
    herb_reagent TEXT NOT NULL,
    product_name TEXT NOT NULL,
    quantity INTEGER NOT NULL,
    PRIMARY KEY (herb_reagent, product_name),
    FOREIGN KEY (herb_reagent) REFERENCES HERB_REAGENTS(herb_name),
    FOREIGN KEY (product_name) REFERENCES PRODUCTS(product_name)
);

CREATE TABLE RECIPES (
    location_name TEXT NOT NULL,
    product_name TEXT NOT NULL,
    restrictions TEXT, -- may not have any restrictions
    price_gold INTEGER NOT NULL DEFAULT 0,
    price_silver INTEGER NOT NULL DEFAULT 0,
    price_copper INTEGER NOT NULL DEFAULT 0,
    vendor TEXT NOT NULL, -- currently disregarding trainers
    PRIMARY KEY (location_name, product_name),
    FOREIGN KEY (location_name) REFERENCES LOCATIONS(location_name),
    FOREIGN KEY (product_name) REFERENCES PRODUCTS(product_name)
);

CREATE TABLE ENHANCES (
    stat_name TEXT NOT NULL,
    product_name TEXT NOT NULL,
    amount INTEGER NOT NULL,
    duration_minutes INTEGER NOT NULL,
    deathproof BOOLEAN NOT NULL DEFAULT FALSE,
    PRIMARY KEY (stat_name, product_name),
    FOREIGN KEY (stat_name) REFERENCES CHARACTER_STATS(stat_name),
    FOREIGN KEY (product_name) REFERENCES PRODUCTS(product_name)
);

-------------------------------------
-- INSERT DATA --
-------------------------------------
INSERT INTO HERB_NODES (node_name, herb_skill_req)
VALUES
('Arthas'' Tears', 220),
('Black Lotus', 300),
('Blindweed', 235),
('Briarthorn', 70),
('Bruiseweed', 100),
('Dreamfoil', 270),
('Earthroot', 15),
('Fadeleaf', 160),
('Firebloom', 205),
('Ghost Mushroom', 245),
('Golden Sansam', 260),
('Goldthorn', 170),
('Grave Moss', 120),
('Gromsblood', 250),
('Icecap', 290),
('Khadgar''s Whisker', 185),
('Kingsblood', 125),
('Liferoot', 150),
('Mageroyal', 50),
('Mountain Silversage', 280),
('Peacebloom', 1),
('Plaguebloom', 285),
('Purple Lotus', 210),
('Silverleaf', 1),
('Stranglekelp', 85),
('Sungrass', 230),
('Wild Steelbloom', 115),
('Wintersbite', 195);

INSERT INTO HERB_REAGENTS (herb_name)
VALUES 
('Arthas'' Tears'),
('Black Lotus'),
('Blindweed'),
('Briarthorn'),
('Bruiseweed'),
('Dreamfoil'),
('Earthroot'),
('Fadeleaf'),
('Firebloom'),
('Ghost Mushroom'),
('Golden Sansam'),
('Goldthorn'),
('Grave Moss'),
('Gromsblood'),
('Icecap'),
('Khadgar''s Whisker'),
('Kingsblood'),
('Liferoot'),
('Mageroyal'),
('Mountain Silversage'),
('Peacebloom'),
('Plaguebloom'),
('Purple Lotus'),
('Silverleaf'),
('Stranglekelp'),
('Sungrass'),
('Swiftthistle'),
('Wild Steelbloom'),
('Wildvine'),
('Wintersbite');

INSERT INTO LOCATIONS (location_name, min_level, continent, faction) -- open world zones only (for now); some min level reccs are currently inaccurate
VALUES
('Alterac Mountains', 27, 'Eastern Kingdoms', 'Contested'),
('Arathi Highlands', 30, 'Eastern Kingdoms', 'Contested'),
('Ashenvale', 19, 'Kalimdor', 'Contested'),
('Azshara', 45, 'Kalimdor', 'Contested'),
('Badlands', 36, 'Eastern Kingdoms', 'Contested'),
('Blasted Lands', 46, 'Eastern Kingdoms', 'Contested'),
('Burning Steppes', 50, 'Eastern Kingdoms', 'Contested'),
('Darkshore', 11, 'Kalimdor', 'Alliance'),
('Deadwind Pass', 50, 'Eastern Kingdoms', 'Contested'),
('Desolace', 30, 'Kalimdor', 'Contested'),
('Dun Morogh', 1, 'Eastern Kingdoms', 'Alliance'),
('Durotar', 1, 'Kalimdor', 'Horde'),
('Duskwood', 18, 'Eastern Kingdoms', 'Contested'),
('Dustwallow Marsh', 36, 'Kalimdor', 'Contested'),
('Eastern Plaguelands', 54, 'Eastern Kingdoms', 'Contested'),
('Elwynn Forest', 1, 'Eastern Kingdoms', 'Alliance'),
('Felwood', 47, 'Kalimdor', 'Contested'),
('Feralas', 41, 'Kalimdor', 'Contested'),
('Hillsbrad Foothills', 20, 'Eastern Kingdoms', 'Contested'),
('Loch Modan', 10, 'Eastern Kingdoms', 'Alliance'),
('Mulgore', 1, 'Kalimdor', 'Horde'),
('Redridge Mountains', 15, 'Eastern Kingdoms', 'Contested'),
('Searing Gorge', 43, 'Eastern Kingdoms', 'Contested'),
('Silithus', 55, 'Kalimdor', 'Contested'),
('Silverpine Forest', 10, 'Eastern Kingdoms', 'Horde'),
('Stonetalon Mountains', 15, 'Kalimdor', 'Contested'),
('Stranglethorn Vale', 30, 'Eastern Kingdoms', 'Contested'),
('Swamp of Sorrows', 36, 'Eastern Kingdoms', 'Contested'),
('Tanaris', 40, 'Kalimdor', 'Contested'),
('Teldrassil', 1, 'Kalimdor', 'Alliance'),
('Barrens, The', 10, 'Kalimdor', 'Horde'),
('Hinterlands, The', 45, 'Eastern Kingdoms', 'Contested'),
('Thousand Needles', 24, 'Kalimdor', 'Contested'),
('Trisfal Glades', 1, 'Eastern Kingdoms', 'Horde'),
('Un''Goro Crater', 48, 'Kalimdor', 'Contested'),
('Western Plaguelands', 46, 'Eastern Kingdoms', 'Contested'),
('Westfall', 9, 'Eastern Kingdoms', 'Alliance'),
('Wetlands', 20, 'Eastern Kingdoms', 'Contested'),
('Winterspring', 55, 'Kalimdor', 'Contested');

INSERT INTO PRODUCTS (product_name, vial, alch_skill_req, effect, min_level, other_reagents)
VALUES
('Major Mana Potion', 'Crystal', 295, 'Restores 1350 to 2250 mana. (2 Min Cooldown)', 49, ''),
('Shadow Oil', 'Leaded', 165, 'When applied to a melee weapon it gives a 15% chance of casting Shadowbolt III at the opponent when it hits.  Lasts 30 minutes.', 24, ''),
('Mana Potion', 'Leaded', 160, 'Use: Restores 455 to 585 mana. (2 Min Cooldown)', 22, ''),
('Lesser Healing Potion', 'none', 55,  'Use: Restores 140 to 180 health. (2 Min Cooldown)', 3, 'Minor Healing Potion'),
('Invisibility Potion', 'Crystal', 235, 'Use: Gives the imbiber invisibility for 18 sec. (10 Min Cooldown)', 37, '');

INSERT INTO CHARACTER_STATS (stat_name)
VALUES
('Mana');

INSERT INTO GATHERED_FROM (herb_reagent, herb_node) -- in the future, can also store "drop chance" data here
VALUES
('Arthas'' Tears', 'Arthas'' Tears'),
('Black Lotus', 'Black Lotus'),
('Blindweed', 'Blindweed'),
('Briarthorn', 'Briarthorn'),
('Bruiseweed', 'Bruiseweed'),
('Dreamfoil', 'Dreamfoil'),
('Earthroot', 'Earthroot'),
('Fadeleaf', 'Fadeleaf'),
('Firebloom', 'Firebloom'),
('Ghost Mushroom', 'Ghost Mushroom'),
('Golden Sansam', 'Golden Sansam'),
('Goldthorn', 'Goldthorn'),
('Grave Moss', 'Grave Moss'),
('Gromsblood', 'Gromsblood'),
('Icecap','Icecap'),
('Khadgar''s Whisker', 'Khadgar''s Whisker'),
('Kingsblood', 'Kingsblood'),
('Liferoot', 'Liferoot'),
('Mageroyal', 'Mageroyal'),
('Mountain Silversage', 'Mountain Silversage'),
('Peacebloom', 'Peacebloom'),
('Plaguebloom', 'Plaguebloom'),
('Purple Lotus', 'Purple Lotus'),
('Swiftthistle', 'Briarthorn'),
('Swiftthistle', 'Mageroyal'),
('Wild Steelbloom', 'Wild Steelbloom'),
('Wildvine', 'Purple Lotus'),
('Wintersbite', 'Wintersbite');

INSERT INTO GROWS_IN (herb_node, location_name, density) -- OPEN WORLD NODE DATA (no dungeons)
VALUES
('Arthas'' Tears', 'Felwood', 35),
('Arthas'' Tears', 'Eastern Plaguelands', 65),
('Arthas'' Tears', 'Western Plaguelands', 52),
('Black Lotus', 'Burning Steppes', 56),
('Black Lotus', 'Silithus', 51),
('Black Lotus', 'Winterspring', 43),
('Black Lotus', 'Eastern Plaguelands', 41),
('Blindweed', 'Swamp of Sorrows', 208),
('Blindweed', 'Un''Goro Crater', 22),
('Briarthorn', 'Redridge Mountains', 107),
('Briarthorn', 'Duskwood', 105),
('Briarthorn', 'Silverpine Forest', 98), 
('Briarthorn', 'Westfall', 94), 
('Briarthorn', 'Hillsbrad Foothills', 87), 
('Briarthorn', 'Wetlands', 83), 
('Briarthorn', 'Ashenvale', 81), 
('Briarthorn', 'Loch Modan', 73), 
('Briarthorn', 'Darkshore', 57), 
('Briarthorn', 'Stonetalon Mountains', 55), 
('Bruiseweed', 'Stonetalon Mountains', 104),
('Bruiseweed', 'Redridge Mountains', 95),
('Bruiseweed', 'Duskwood', 84),
('Bruiseweed', 'Ashenvale', 82),
('Bruiseweed', 'Hillsbrad Foothills', 80),
('Bruiseweed', 'Wetlands', 73),
('Bruiseweed', 'Thousand Needles', 53),
('Bruiseweed', 'Desolace', 42),
('Bruiseweed', 'Loch Modan', 35),
('Bruiseweed', 'Silverpine Forest', 35),
('Bruiseweed', 'Darkshore', 25),
('Bruiseweed', 'Alterac Mountains', 24),
('Bruiseweed', 'Arathi Highlands', 16),
('Dreamfoil', 'Azshara', 98),
('Dreamfoil', 'Eastern Plaguelands', 76),
('Dreamfoil', 'Un''Goro Crater', 68),
('Dreamfoil', 'Burning Steppes', 43),
('Dreamfoil', 'Western Plaguelands', 39),
('Dreamfoil', 'Silithus', 38);

INSERT INTO USED_TO_MAKE (product_name, herb_reagent, quantity)
VALUES
('Major Mana Potion', 'Dreamfoil', 3),
('Major Mana Potion', 'Icecap', 2),
('Shadow Oil','Fadeleaf', 4),
('Shadow Oil', 'Grave Moss', 4),
('Mana Potion','Stranglekelp', 1),
('Mana Potion', 'Kingsblood', 1),
('Lesser Healing Potion', 'Briarthorn', 1),
('Invisibility Potion', 'Ghost Mushroom', 1),
('Invisibility Potion', 'Sungrass', 1);

INSERT INTO RECIPES (location_name, product_name, restrictions, price_gold, price_silver, price_copper, vendor)
VALUES
('Western Plaguelands', 'Major Mana Potion', '', 3, 0, 0, 'Magnus Frostwake'),
('Desolace', 'Shadow Oil', '', 0, 15, 0, 'Vendor-Tron 1000'),
('Duskwood', 'Shadow Oil', '', 0, 15, 0, 'Bliztik'),
('Thousand Needles', 'Shadow Oil', 'Horde only', 0,  13, 33, 'Montarr'),
('Desolace', 'Mana Potion', '', 0, 4, 80, 'Vendor-Tron 1000'),
('Alterac Mountains', 'Mana Potion', '', 0, 5, 5, 'Bro''kin'),
('Hillsbrad Foothills', 'Mana Potion', 'Alliance only', 0, 5, 5, 'Nandar Branson'),
('Barrens, The', 'Lesser Healing Potion', '', 0, 1, 0, 'Lizzarik');


INSERT INTO ENHANCES (stat_name, product_name, amount, duration_minutes, deathproof)
VALUES 
('Mana', 'Major Mana Potion', 1350, 0, FALSE);


-- EXCLUDED (FOR NOW) --
-- Bloodvine (not used in alchemy)
-- Herbs drop chances below 90% not stored here (may change this in a future implementation)
-- Alchemy products that don't use a vial
-- recipes that drop from mobs or chest
-- herbs that drop from mobs or from chest
-- locations that are not in open world


-- UNUSED TABLE SCHEMA BELOW --
-- INSERT INTO GROWS_IN (herb_node, location_name) -- DUNGEON NODE DATA (NOTE: there is no definite "density" for nodes inside dungeons)
-- VALUES
-- ('Arthas'' Tears', 'Razorfen Downs'),
-- ('Arthas'' Tears', 'Stratholme'),
-- ('Blindweed', 'Alterac Valley'),
-- ('Blindweed', 'Maraudon'),
-- ('Briarthorn', 'Razorefen Kraul'), 
-- ('Bruiseweed', 'Blackfathom Deeps'),
-- ('Bruiseweed', 'Wailing Caverns');