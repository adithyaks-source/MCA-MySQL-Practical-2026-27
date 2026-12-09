
-- ============================================
-- LIBRARY DATABASE
-- MySQL Practical
-- ============================================


-- STEP 1: Create the database
CREATE DATABASE IF NOT EXISTS library_db;


-- STEP 2: Select the database
USE library_db;


-- STEP 3: Create the BOOK table
CREATE TABLE book (
    -- Unique book ID generated automatically
    book_id INT PRIMARY KEY AUTO_INCREMENT,

    -- Stores the book title; cannot be empty
    title VARCHAR(100) NOT NULL,

    -- Stores ISBN; duplicate values are not allowed
    isbn VARCHAR(20) UNIQUE,

    -- Stores book price; price must be greater than zero
    price DECIMAL(10,2) CHECK (price > 0),

    -- Stores publication year; must be 1900 or later
    publication_year INT CHECK (publication_year >= 1900)
);


-- STEP 4: Create the MEMBER table
CREATE TABLE member (
    -- Unique member ID generated automatically
    member_id INT PRIMARY KEY AUTO_INCREMENT,

    -- Stores member name; cannot be empty
    member_name VARCHAR(100) NOT NULL,

    -- Stores email; duplicate emails are not allowed
    email VARCHAR(100) UNIQUE,

    -- Default membership type is Regular
    membership_type VARCHAR(30) DEFAULT 'Regular',

    -- Member age must be 18 or above
    age INT CHECK (age >= 18)
);


-- STEP 5: Display all tables
SHOW TABLES;


-- STEP 6: Display BOOK table structure
DESCRIBE book;


-- STEP 7: Display MEMBER table structure
DESCRIBE member;


-- STEP 8: Display all records from BOOK table
SELECT * FROM book;


-- STEP 9: Display all records from MEMBER table
SELECT * FROM member;


-- ============================================
-- END OF LIBRARY DATABASE
-- ============================================
