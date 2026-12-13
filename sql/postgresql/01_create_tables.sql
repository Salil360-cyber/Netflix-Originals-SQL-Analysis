-- 01_create_tables.sql : PostgreSQL 12+ (tested on 16)
-- Creates the two tables. Run this FIRST, inside the database netflix_analysis
-- (create the database once in pgAdmin: right click Databases -> Create -> Database -> name: netflix_analysis).
-- You can run this file again any time: it drops the old tables and builds them fresh.

DROP TABLE IF EXISTS Netflix_Originals;
DROP TABLE IF EXISTS Genre_Details;

-- One row per genre
CREATE TABLE Genre_Details (
    GenreID  VARCHAR(5)  NOT NULL,
    Genre    VARCHAR(50) NOT NULL,
    PRIMARY KEY (GenreID)
);

-- One row per Netflix Original. TitleID is a counter PostgreSQL fills in by itself.
CREATE TABLE Netflix_Originals (
    TitleID       INT GENERATED ALWAYS AS IDENTITY,
    Title         VARCHAR(200)  NOT NULL,
    GenreID       VARCHAR(5)    NOT NULL,
    Runtime       INT           NOT NULL,        -- minutes
    IMDBScore     NUMERIC(3,1)  NOT NULL,        -- 0.0 to 10.0
    Language      VARCHAR(30)   NOT NULL,
    Premiere_Date DATE          NOT NULL,
    PRIMARY KEY (TitleID),
    CONSTRAINT uq_title UNIQUE (Title),
    CONSTRAINT fk_genre FOREIGN KEY (GenreID) REFERENCES Genre_Details (GenreID),
    CONSTRAINT chk_score   CHECK (IMDBScore BETWEEN 0 AND 10),
    CONSTRAINT chk_runtime CHECK (Runtime > 0)
);
