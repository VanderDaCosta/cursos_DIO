-- ==========================================
-- SEED: TYPES
-- ==========================================

INSERT INTO tbl_types (id, name) VALUES
(1, 'Grass'),
(2, 'Fire'),
(3, 'Water'),
(4, 'Lightning'),
(5, 'Psychic'),
(6, 'Fighting'),
(7, 'Darkness'),
(8, 'Metal'),
(9, 'Dragon'),
(10, 'Colorless'),
(11, 'Fairy');

-- ==========================================
-- SEED: STAGES
-- ==========================================

INSERT INTO tbl_stages (id, name) VALUES
(1, 'Basic'),
(2, 'Stage 1'),
(3, 'Stage 2'),
(4, 'Baby'),
(5, 'EX'),
(6, 'GX'),
(7, 'V'),
(8, 'VMAX'),
(9, 'VSTAR'),
(10, 'ex');

-- ==========================================
-- SEED: COLLECTIONS
-- ==========================================

INSERT INTO tbl_collections (
    id,
    collectionSetName,
    releaseDate,
    totalCardsInCollection
) VALUES
(
    1,
    'Base Set',
    '1999-01-09',
    102
),
(
    2,
    'Jungle',
    '1999-06-16',
    64
),
(
    3,
    'Fossil',
    '1999-10-10',
    62
);

-- ==========================================
-- SEED: CARDS (BASE SET)
-- ==========================================

INSERT INTO tbl_cards (
    id,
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

-- Venusaur
(
    1,
    1,
    3,
    1,
    100,
    'Venusaur',
    'Pokemon Power: Energy Trans',
    'Solarbeam',
    '60',
    2,
    NULL,
    2,
    15
),

-- Charizard
(
    2,
    1,
    3,
    2,
    120,
    'Charizard',
    'Pokemon Power: Energy Burn',
    'Fire Spin',
    '100',
    3,
    NULL,
    3,
    4
),

-- Blastoise
(
    3,
    1,
    3,
    3,
    100,
    'Blastoise',
    'Pokemon Power: Rain Dance',
    'Hydro Pump',
    '40+',
    4,
    NULL,
    3,
    2
),

-- Pikachu
(
    4,
    1,
    1,
    4,
    40,
    'Pikachu',
    NULL,
    'Thunder Jolt',
    '30',
    6,
    NULL,
    1,
    58
),

-- Raichu
(
    5,
    1,
    2,
    4,
    80,
    'Raichu',
    NULL,
    'Thunder',
    '60',
    6,
    NULL,
    1,
    14
),

-- Alakazam
(
    6,
    1,
    3,
    5,
    80,
    'Alakazam',
    'Pokemon Power: Damage Swap',
    'Confuse Ray',
    '30',
    5,
    NULL,
    3,
    1
),

-- Machamp
(
    7,
    1,
    2,
    6,
    100,
    'Machamp',
    NULL,
    'Seismic Toss',
    '60',
    5,
    NULL,
    3,
    8
),

-- Hitmonchan
(
    8,
    1,
    1,
    6,
    70,
    'Hitmonchan',
    NULL,
    'Special Punch',
    '40',
    5,
    NULL,
    2,
    7
),

-- Mewtwo
(
    9,
    1,
    1,
    5,
    60,
    'Mewtwo',
    NULL,
    'Psychic',
    '10+',
    5,
    NULL,
    3,
    10
),

-- Pidgey
(
    10,
    1,
    1,
    10,
    40,
    'Pidgey',
    NULL,
    'Whirlwind',
    '10',
    4,
    6,
    0,
    57
),

-- Pidgeotto
(
    11,
    1,
    2,
    10,
    60,
    'Pidgeotto',
    NULL,
    'Wing Attack',
    '20',
    4,
    6,
    1,
    22
),

-- Rattata
(
    12,
    1,
    1,
    10,
    30,
    'Rattata',
    NULL,
    'Bite',
    '20',
    6,
    5,
    0,
    61
),

-- Raticate
(
    13,
    1,
    2,
    10,
    60,
    'Raticate',
    NULL,
    'Super Fang',
    'Half HP',
    6,
    5,
    1,
    40
),

-- Squirtle
(
    14,
    1,
    1,
    3,
    40,
    'Squirtle',
    NULL,
    'Bubble',
    '10',
    4,
    NULL,
    1,
    63
),

-- Charmander
(
    15,
    1,
    1,
    2,
    50,
    'Charmander',
    NULL,
    'Ember',
    '30',
    3,
    NULL,
    1,
    46
),

-- Bulbasaur
(
    16,
    1,
    1,
    1,
    40,
    'Bulbasaur',
    NULL,
    'Leech Seed',
    '20',
    2,
    NULL,
    1,
    44
);