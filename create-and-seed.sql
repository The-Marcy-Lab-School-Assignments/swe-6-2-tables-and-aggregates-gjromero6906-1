-- create-and-seed.sql
-- Design and seed a table for ONE of the following scenarios:
--
--   A. A restaurant menu
--      Suggested columns: name, cuisine, price, vegetarian, calories, available
--
--   B. A music library
--      Suggested columns: title, artist, genre, year, duration_seconds, streams
--
--   C. A gym class schedule
--      Suggested columns: class_name, instructor, day_of_week, capacity, enrolled, difficulty
--
--   D. A movie collection
--      Suggested columns: title, director, genre, year, runtime_minutes, rating
--
--   E. A bookstore inventory
--      Suggested columns: title, author, genre, price, pages, in_stock
--
-- Requirements:
--   [ ] Creates a new database with an appropriate name
--   [ ] Connects to the database after creating it
--   [ ] Creates a new table with an appropriate name
--   [ ] The seed file can be executed multiple times without causing errors related to the database and/or table already existing
--   [ ] The table has a primary key column with unique, auto-generated, and sequential values
--   [ ] The table has at least 5 additional columns beyond the primary key
--   [ ] The table has at least 3 different data types used
--   [ ] The table has at least one `NOT NULL` constraint
--   [ ] The table has at least one `DEFAULT` value
--   [ ] The table has at least one `UNIQUE` constraint
--   [ ] The table has at least 8 rows of seed data inserted

-- ============================================================
-- Step 1: Create the database
-- ============================================================
\c postgres;

DROP DATABASE IF EXISTS movie_collection_db;

CREATE DATABASE movie_collection_db;

\c movie_collection_db;
-- ============================================================
-- Step 2: Create the table
-- ============================================================
DROP TABLE IF EXISTS movies;

CREATE TABLE movies (
    id SERIAL PRIMARY KEY, -- auto-generated unique id
    title TEXT NOT NULL UNIQUE, -- UNIQUE + NOT NULL
    director TEXT NOT NULL, -- NOT NULL
    genre TEXT,
    release_year INT,
    runtime_minutes INT,
    rating DECIMAL(2, 1) DEFAULT 0.0 -- DEFAULT value
);
-- ============================================================
-- Step 3: Insert seed data (at least 8 rows)
-- ============================================================

INSERT INTO
    movies (
        title,
        director,
        genre,
        release_year,
        runtime_minutes,
        rating
    )
VALUES (
        'Inception',
        'Christopher Nolan',
        'Sci-Fi',
        2010,
        148,
        8.8
    ),
    (
        'The Dark Knight',
        'Christopher Nolan',
        'Action',
        2008,
        152,
        9.0
    ),
    (
        'Interstellar',
        'Christopher Nolan',
        'Sci-Fi',
        2014,
        169,
        8.7
    ),
    (
        'Parasite',
        'Bong Joon-ho',
        'Thriller',
        2019,
        132,
        8.6
    ),
    (
        'The Matrix',
        'The Wachowskis',
        'Sci-Fi',
        1999,
        136,
        8.7
    ),
    (
        'Forrest Gump',
        'Robert Zemeckis',
        'Drama',
        1994,
        142,
        8.8
    ),
    (
        'The Godfather',
        'Francis Ford Coppola',
        'Crime',
        1972,
        175,
        9.2
    ),
    (
        'Titanic',
        'James Cameron',
        'Romance',
        1997,
        195,
        7.9
    );