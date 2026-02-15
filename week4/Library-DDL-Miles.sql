CREATE SCHEMA IF NOT EXISTS library;

CREATE TABLE IF NOT EXISTS library.publishers
(
    name    VARCHAR(50) NOT NULL,
    address VARCHAR(100),
    phone   VARCHAR(20),
    PRIMARY KEY (name)
);

CREATE TABLE IF NOT EXISTS library.library_branch
(
    branch_id   SERIAL,
    branch_name VARCHAR(100) NOT NULL,
    address     VARCHAR(100),
    PRIMARY KEY (branch_id)
);

CREATE TABLE IF NOT EXISTS library.borrower
(
    card_no SERIAL,
    name    VARCHAR(100) NOT NULL,
    address VARCHAR(100),
    phone   VARCHAR(20),
    PRIMARY KEY (card_no)
);

CREATE TABLE IF NOT EXISTS library.book
(
    book_id        SERIAL,
    title          VARCHAR(255) NOT NULL,
    publisher_name VARCHAR(50),
    PRIMARY KEY (book_id),
    FOREIGN KEY (publisher_name) REFERENCES library.publishers(name)
        ON DELETE SET NULL
        ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS library.book_authors
(
    book_id     INTEGER NOT NULL,
    author_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (book_id, author_name),
    FOREIGN KEY (book_id) REFERENCES library.book(book_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS library.book_copies
(
    book_id      INTEGER NOT NULL,
    branch_id    INTEGER NOT NULL,
    no_of_copies INTEGER NOT NULL DEFAULT 0,
    PRIMARY KEY (book_id, branch_id),
    FOREIGN KEY (book_id) REFERENCES library.book(book_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (branch_id) REFERENCES library.library_branch(branch_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

CREATE TABLE IF NOT EXISTS library.book_loans
(
    book_id   INTEGER NOT NULL,
    branch_id INTEGER NOT NULL,
    card_no   INTEGER NOT NULL,
    date_out  DATE NOT NULL,
    due_date  DATE NOT NULL,
    PRIMARY KEY (book_id, branch_id, card_no),
    FOREIGN KEY (book_id) REFERENCES library.book(book_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (branch_id) REFERENCES library.library_branch(branch_id)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (card_no) REFERENCES library.borrower(card_no)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);