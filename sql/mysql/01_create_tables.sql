-- 01_create_tables.sql : MySQL 8.0+
-- Creates the database and two tables. Run this first (Workbench: open the file, press the lightning icon).

DROP DATABASE IF EXISTS netflix_analysis;
CREATE DATABASE netflix_analysis CHARACTER SET utf8mb4;
USE netflix_analysis;

-- One row per genre
CREATE TABLE Genre_Details (
    GenreID  VARCHAR(5)  NOT NULL,
    Genre    VARCHAR(50) NOT NULL,
    PRIMARY KEY (GenreID)
);

-- One row per Netflix Original. TitleID is a counter MySQL fills in by itself.
CREATE TABLE Netflix_Originals (
    TitleID       INT           NOT NULL AUTO_INCREMENT,
    Title         VARCHAR(200)  NOT NULL,
    GenreID       VARCHAR(5)    NOT NULL,
    Runtime       INT           NOT NULL,        -- minutes
    IMDBScore     DECIMAL(3,1)  NOT NULL,        -- 0.0 to 10.0
    Language      VARCHAR(30)   NOT NULL,
    Premiere_Date DATE          NOT NULL,
    PRIMARY KEY (TitleID),
    UNIQUE KEY uq_title (Title),
    CONSTRAINT fk_genre FOREIGN KEY (GenreID) REFERENCES Genre_Details (GenreID),
    CONSTRAINT chk_score   CHECK (IMDBScore BETWEEN 0 AND 10),
    CONSTRAINT chk_runtime CHECK (Runtime > 0)
);
