-- Exercise 1: Normalize a Blog Database (3NF)
--
-- Redundancy in the raw table: the author name repeats on every post.
-- Functional dependencies:
--   author (name)                -> identifies an author
--   (author, title)              -> word_count, views
-- Decomposition: authors (1) --- (N) posts

CREATE DATABASE IF NOT EXISTS lab_blog;
USE lab_blog;

DROP TABLE IF EXISTS posts;
DROP TABLE IF EXISTS authors;

CREATE TABLE authors (
    id   INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE posts (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    author_id  INT          NOT NULL,
    title      VARCHAR(200) NOT NULL,
    word_count INT          NOT NULL CHECK (word_count > 0),
    views      INT          NOT NULL DEFAULT 0 CHECK (views >= 0),
    CONSTRAINT fk_posts_author FOREIGN KEY (author_id) REFERENCES authors (id),
    CONSTRAINT uq_posts_author_title UNIQUE (author_id, title)
);

-- Step 3 (optional): sample data
INSERT INTO authors (id, name) VALUES
    (1, 'Maria Charlotte'),
    (2, 'Juan Perez'),
    (3, 'Gemma Alcocer');

INSERT INTO posts (author_id, title, word_count, views) VALUES
    (1, 'Best Paint Colors',            814,   14),
    (2, 'Small Space Decorating Tips', 1146,  221),
    (1, 'Hot Accessories',              986,  105),
    (1, 'Mixing Textures',              765,   22),
    (2, 'Kitchen Refresh',             1242,  307),
    (1, 'Homemade Art Hacks',          1002,  193),
    (3, 'Refinishing Wood Floors',     1571, 7542);
