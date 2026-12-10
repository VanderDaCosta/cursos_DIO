-- ==========================================
-- Collections
-- ==========================================
CREATE TABLE tbl_collections (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    collectionSetName VARCHAR(100) NOT NULL,
    releaseDate DATE NOT NULL,
    totalCardsInCollection SMALLINT UNSIGNED NOT NULL
);

-- ==========================================
-- Pokemon Types
-- ==========================================
CREATE TABLE tbl_types (
    id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    name VARCHAR(15) NOT NULL UNIQUE
);

-- ==========================================
-- Pokemon Stages
-- ==========================================
CREATE TABLE tbl_stages (
    id TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    name VARCHAR(20) NOT NULL UNIQUE
);

-- ==========================================
-- Cards
-- ==========================================
CREATE TABLE tbl_cards (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

    collection_id INT UNSIGNED NOT NULL,
    stage_id TINYINT UNSIGNED NOT NULL,
    type_id TINYINT UNSIGNED NOT NULL,

    hp SMALLINT UNSIGNED,
    name VARCHAR(80) NOT NULL,

    info TEXT,
    attack TEXT,

    damage VARCHAR(20),

    weak_type_id TINYINT UNSIGNED NULL,
    resist_type_id TINYINT UNSIGNED NULL,

    retreat TINYINT UNSIGNED,
    cardNumberInCollection SMALLINT UNSIGNED NOT NULL,

    CONSTRAINT fk_cards_collection
        FOREIGN KEY (collection_id)
        REFERENCES tbl_collections(id),

    CONSTRAINT fk_cards_stage
        FOREIGN KEY (stage_id)
        REFERENCES tbl_stages(id),

    CONSTRAINT fk_cards_type
        FOREIGN KEY (type_id)
        REFERENCES tbl_types(id),

    CONSTRAINT fk_cards_weak
        FOREIGN KEY (weak_type_id)
        REFERENCES tbl_types(id),

    CONSTRAINT fk_cards_resist
        FOREIGN KEY (resist_type_id)
        REFERENCES tbl_types(id),

    INDEX idx_card_name (name),
    INDEX idx_collection (collection_id)
);