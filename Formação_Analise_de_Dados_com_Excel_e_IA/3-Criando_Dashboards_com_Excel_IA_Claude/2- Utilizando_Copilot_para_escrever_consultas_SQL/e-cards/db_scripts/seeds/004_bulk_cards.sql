INSERT INTO tbl_cards (
    collection_id,
    stage_id,
    type_id,
    hp,
    name,
    info,
    attack,
    damage,
    weak_type_id,
    resist_type_id,
    retreat,
    cardNumberInCollection
)
VALUES

(1,1,3,50,'Psyduck',NULL,'Headache','10',4,NULL,1,72),
(1,2,3,80,'Golduck',NULL,'Hyper Beam','30',4,NULL,2,73),

(1,1,3,50,'Seel',NULL,'Headbutt','10',4,NULL,1,74),
(1,2,3,90,'Dewgong',NULL,'Aurora Beam','50',4,NULL,2,75),

(1,1,3,50,'Shellder',NULL,'Clamp','20',4,NULL,1,76),
(1,2,3,80,'Cloyster',NULL,'Spike Cannon','30x',4,NULL,2,77),

(1,1,3,40,'Horsea',NULL,'Smokescreen','10',4,NULL,0,78),
(1,2,3,70,'Seadra',NULL,'Water Gun','20+',4,NULL,1,79),

(1,1,3,50,'Krabby',NULL,'Call for Family','10',4,NULL,1,80),
(1,2,3,90,'Kingler',NULL,'Flail','10+',4,NULL,2,81),

(1,1,3,40,'Staryu Alt',NULL,'Swift','20',4,NULL,1,82),
(1,2,3,80,'Starmie Alt',NULL,'Recover','30',4,NULL,1,83),

(1,1,2,60,'Ponyta',NULL,'Flame Tail','20',3,NULL,1,84),
(1,2,2,90,'Rapidash',NULL,'Agility','30',3,NULL,1,85),

(1,1,2,60,'Magmar',NULL,'Smog','20',3,NULL,1,86),
(1,1,2,50,'Growlithe Alt',NULL,'Flare','20',3,NULL,1,87),

(1,1,4,50,'Voltorb',NULL,'Tackle','10',6,NULL,1,88),
(1,2,4,90,'Electrode',NULL,'Chain Lightning','20',6,NULL,1,89),

(1,1,4,60,'Electabuzz',NULL,'Thunder Punch','40',6,NULL,1,90),
(1,1,4,50,'Magnemite Alt',NULL,'Thunder Wave','10',6,NULL,1,91),

(1,1,5,40,'Mr. Mime',NULL,'Meditate','20+',5,NULL,1,92),
(1,1,5,60,'Jynx',NULL,'Doubleslap','10x',5,NULL,1,93),

(1,1,5,50,'Slowpoke',NULL,'Spacing Out','0',5,NULL,1,94),
(1,2,5,90,'Slowbro',NULL,'Strange Behavior','20',5,NULL,2,95),

(1,1,5,30,'Gastly Alt',NULL,'Lick','10',5,NULL,0,96),
(1,2,5,70,'Haunter Alt',NULL,'Dream Eater','50',5,NULL,1,97),

(1,1,6,50,'Sandshrew',NULL,'Slash','20',3,NULL,1,98),
(1,2,6,90,'Sandslash',NULL,'Fury Swipes','20x',3,NULL,2,99),

(1,1,6,60,'Onix',NULL,'Rock Throw','10',3,NULL,3,100),
(1,1,6,50,'Cubone',NULL,'Bone Club','20',3,NULL,1,101),

(1,2,6,80,'Marowak',NULL,'Bonemerang','30x',3,NULL,2,102),
(1,1,6,50,'Diglett Alt',NULL,'Scratch','10',3,NULL,0,103),

(1,1,10,50,'Spearow',NULL,'Peck','10',4,6,1,104),
(1,2,10,70,'Fearow',NULL,'Drill Peck','40',4,6,1,105),

(1,1,10,50,'Doduo',NULL,'Fury Attack','10x',4,6,0,106),
(1,2,10,80,'Dodrio',NULL,'Rage','10+',4,6,1,107),

(1,1,10,70,'Farfetchd',NULL,'Leek Slap','30',4,6,1,108),
(1,1,10,60,'Lickitung',NULL,'Tongue Wrap','10',6,5,2,109),

(1,1,10,90,'Chansey',NULL,'Scrunch','0',6,5,1,110),
(1,1,10,70,'Tauros Alt',NULL,'Horn Attack','20',6,5,1,111),

(1,1,10,120,'Snorlax Alt',NULL,'Body Slam','30',6,5,4,112),
(1,1,10,60,'Meowth Alt',NULL,'Cat Punch','20',6,5,0,113),

(1,2,10,80,'Persian Alt',NULL,'Slash','30',6,5,1,114),
(1,1,10,50,'Porygon',NULL,'Conversion','20',6,5,1,115),

(1,1,1,50,'Bellsprout',NULL,'Vine Whip','10',2,NULL,1,116),
(1,2,1,80,'Weepinbell',NULL,'Razor Leaf','30',2,NULL,1,117),

(1,3,1,100,'Victreebel',NULL,'Lure','40',2,NULL,2,118),
(1,1,1,50,'Exeggcute',NULL,'Leech Seed','20',2,NULL,1,119),

(1,2,1,90,'Exeggutor',NULL,'Big Eggsplosion','20x',2,NULL,2,120);