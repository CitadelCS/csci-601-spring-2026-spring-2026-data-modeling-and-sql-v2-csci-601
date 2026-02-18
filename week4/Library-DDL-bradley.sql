CREATE SCHEMA IF NOT EXISTS library;

CREATE TABLE IF NOT EXISTS library.book (
   book_id        serial PRIMARY KEY,
   title          VARCHAR(50) NOT NULL,
   publisher_name VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS library.book_author (
   book_id        serial PRIMARY KEY,
   author_name    VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS library.publisher (
   name     VARCHAR(50) PRIMARY KEY,
   address  VARCHAR(50) NOT NULL,
   phone    VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS library.book_copies (
   book_id        serial PRIMARY KEY,
   branch_id      serial NOT NULL,
   no_of_copies   INT NOT NULL
);

CREATE TABLE IF NOT EXISTS library.book_loans (
   book_id        serial PRIMARY KEY,
   branch_id      serial NOT NULL,
   card_no        serial NOT NULL,
   date_out       TIMESTAMP NOT NULL,
   due_date       TIMESTAMP NOT NULL
);

CREATE TABLE IF NOT EXISTS library.library_branch (
   branch_id      serial PRIMARY KEY,
   branch_name    VARCHAR(50) NOT NULL,
   address        VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS library.borrower (
   card_no        serial PRIMARY KEY,
   name           VARCHAR(50) NOT NULL,
   address        VARCHAR(50) NOT NULL,
   phone          VARCHAR(50) NOT NULL
);

