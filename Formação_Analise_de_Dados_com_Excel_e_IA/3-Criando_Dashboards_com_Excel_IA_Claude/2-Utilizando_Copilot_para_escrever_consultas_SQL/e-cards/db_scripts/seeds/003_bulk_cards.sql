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

(1,1,1,50,'Caterpie',NULL,'Tackle','10',2,NULL,1,45),
(1,2,1,70,'Metapod',NULL,'Stiffen','0',2,NULL,2,54),
(1,3,1,120,'Butterfree',NULL,'Whirlwind','20',2,NULL,1,33),

(1,1,1,60,'Oddish',NULL,'Stun Spore','10',2,NULL,1,68),
(1,2,1,80,'Gloom',NULL,'Poisonpowder','20',2,NULL,1,37),
(1,3,1,100,'Vileplume',NULL,'Petal Dance','40x',2,NULL,2,18),

(1,1,2,50,'Vulpix',NULL,'Confuse Ray','10',3,NULL,1,71),
(1,2,2,80,'Ninetales',NULL,'Fire Blast','80',3,NULL,1,12),

(1,1,2,70,'Growlithe',NULL,'Flare','20',3,NULL,1,51),
(1,2,2,100,'Arcanine',NULL,'Take Down','80',3,NULL,3,23),

(1,1,3,50,'Poliwag',NULL,'Water Gun','20',4,NULL,1,59),
(1,2,3,80,'Poliwhirl',NULL,'Amnesia','30',4,NULL,1,38),
(1,3,3,90,'Poliwrath',NULL,'Whirlpool','40',4,NULL,3,13),

(1,1,3,60,'Staryu',NULL,'Slap','20',4,NULL,1,65),
(1,2,3,80,'Starmie',NULL,'Star Freeze','20',4,NULL,1,64),

(1,1,4,50,'Magnemite',NULL,'Thunder Wave','10',6,NULL,1,53),
(1,2,4,80,'Magneton',NULL,'Selfdestruct','80',6,NULL,2,9),

(1,1,5,50,'Drowzee',NULL,'Pound','10',5,NULL,1,49),
(1,2,5,90,'Hypno',NULL,'Prophecy','20',5,NULL,2,8),

(1,1,5,40,'Gastly',NULL,'Sleeping Gas','10',5,NULL,0,50),
(1,2,5,70,'Haunter',NULL,'Nightmare','10',5,NULL,1,29),
(1,3,5,80,'Gengar',NULL,'Dark Mind','30',5,NULL,1,5),

(1,1,6,50,'Diglett',NULL,'Dig','10',3,NULL,0,47),
(1,2,6,70,'Dugtrio',NULL,'Earthquake','70',3,NULL,2,19),

(1,1,10,50,'Meowth',NULL,'Pay Day','10',6,5,0,56),
(1,2,10,70,'Persian',NULL,'Pounce','30',6,5,1,39),

(1,1,10,60,'Eevee',NULL,'Tail Wag','10',6,5,1,48),
(1,1,10,70,'Tauros',NULL,'Rampage','20+',6,5,1,62),
(1,1,10,90,'Kangaskhan',NULL,'Comet Punch','20x',6,5,3,21),
(1,1,10,100,'Snorlax',NULL,'Body Slam','30',6,5,4,11);