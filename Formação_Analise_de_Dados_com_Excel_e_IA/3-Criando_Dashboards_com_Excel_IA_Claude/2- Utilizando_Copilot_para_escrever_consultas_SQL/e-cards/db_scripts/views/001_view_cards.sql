CREATE OR REPLACE VIEW vw_cards_complete AS
SELECT
    c.id,
    c.name,
    c.hp,

    s.name AS stage,

    t.name AS pokemon_type,

    c.info,
    c.attack,
    c.damage,

    wt.name AS weakness,

    rt.name AS resistance,

    c.retreat,

    c.cardNumberInCollection,

    col.id AS collection_id,
    col.collectionSetName,
    col.releaseDate,
    col.totalCardsInCollection

FROM tbl_cards c

INNER JOIN tbl_collections col
    ON col.id = c.collection_id

INNER JOIN tbl_stages s
    ON s.id = c.stage_id

INNER JOIN tbl_types t
    ON t.id = c.type_id

LEFT JOIN tbl_types wt
    ON wt.id = c.weak_type_id

LEFT JOIN tbl_types rt
    ON rt.id = c.resist_type_id;