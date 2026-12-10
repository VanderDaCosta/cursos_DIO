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

(1,1,1,40,'Bulbasaur',NULL,'Leech Seed','20',2,NULL,1,44),
(1,2,1,60,'Ivysaur',NULL,'Vine Whip','30',2,NULL,1,30),
(1,3,1,100,'Venusaur','Pokemon Power: Energy Trans','Solarbeam','60',2,NULL,2,15),

(1,1,2,50,'Charmander',NULL,'Ember','30',3,NULL,1,46),
(1,2,2,80,'Charmeleon',NULL,'Flamethrower','50',3,NULL,2,24),
(1,3,2,120,'Charizard','Pokemon Power: Energy Burn','Fire Spin','100',3,NULL,3,4),

(1,1,3,40,'Squirtle',NULL,'Bubble','10',4,NULL,1,63),
(1,2,3,70,'Wartortle',NULL,'Water Gun','40',4,NULL,1,42),
(1,3,3,100,'Blastoise','Pokemon Power: Rain Dance','Hydro Pump','40+',4,NULL,3,2),

(1,1,4,40,'Pikachu',NULL,'Thunder Jolt','30',6,NULL,1,58),
(1,2,4,80,'Raichu',NULL,'Thunder','60',6,NULL,1,14),

(1,1,5,60,'Abra',NULL,'Psyshock','10',5,NULL,0,43),
(1,2,5,80,'Kadabra',NULL,'Super Psy','50',5,NULL,2,32),
(1,3,5,80,'Alakazam','Pokemon Power: Damage Swap','Confuse Ray','30',5,NULL,3,1),

(1,1,6,70,'Machop',NULL,'Low Kick','20',5,NULL,1,52),
(1,2,6,80,'Machoke',NULL,'Karate Chop','50',5,NULL,2,34),
(1,3,6,100,'Machamp',NULL,'Seismic Toss','60',5,NULL,3,8),

(1,1,10,40,'Pidgey',NULL,'Whirlwind','10',4,6,0,57),
(1,2,10,60,'Pidgeotto',NULL,'Wing Attack','20',4,6,1,22),
(1,1,10,30,'Rattata',NULL,'Bite','20',6,5,0,61);