CREATE SCHEMA IF NOT EXISTS rlutz;
SET search_path TO rlutz;


CREATE TABLE publisher (
                           name            VARCHAR(100) PRIMARY KEY,
                           address         VARCHAR(255),
                           phone           VARCHAR(20)
);

CREATE TABLE book (
                      book_id         INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                      title           VARCHAR(255) NOT NULL,
                      publisher_name  VARCHAR(100),

                      CONSTRAINT fk_book_publisher
                          FOREIGN KEY (publisher_name)
                              REFERENCES publisher(name)
                              ON UPDATE CASCADE
                              ON DELETE SET NULL
);

CREATE TABLE book_authors (
                              book_id      INTEGER NOT NULL,
                              author_name  VARCHAR(150) NOT NULL,

                              PRIMARY KEY (book_id, author_name),

                              CONSTRAINT fk_bookauthors_book
                                  FOREIGN KEY (book_id)
                                      REFERENCES book(book_id)
                                      ON UPDATE CASCADE
                                      ON DELETE CASCADE
);

CREATE TABLE library_branch (
                                branch_id    INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                                branch_name  VARCHAR(150) NOT NULL,
                                address      VARCHAR(255)
);

CREATE TABLE book_copies (
                             book_id       INTEGER NOT NULL,
                             branch_id     INTEGER NOT NULL,
                             no_of_copies  INTEGER NOT NULL CHECK (no_of_copies >= 0),

                             PRIMARY KEY (book_id, branch_id),

                             CONSTRAINT fk_copies_book
                                 FOREIGN KEY (book_id)
                                     REFERENCES book(book_id)
                                     ON UPDATE CASCADE
                                     ON DELETE CASCADE,

                             CONSTRAINT fk_copies_branch
                                 FOREIGN KEY (branch_id)
                                     REFERENCES library_branch(branch_id)
                                     ON UPDATE CASCADE
                                     ON DELETE CASCADE
);

CREATE TABLE borrower (
                          card_no   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                          name      VARCHAR(150) NOT NULL,
                          address   VARCHAR(255),
                          phone     VARCHAR(20)
);

CREATE TABLE book_loans (
                            book_id    INTEGER NOT NULL,
                            branch_id  INTEGER NOT NULL,
                            card_no    INTEGER NOT NULL,
                            date_out   DATE NOT NULL,
                            due_date   DATE NOT NULL,

                            PRIMARY KEY (book_id, branch_id, card_no, date_out),

                            CONSTRAINT fk_loans_book
                                FOREIGN KEY (book_id)
                                    REFERENCES book(book_id)
                                    ON UPDATE CASCADE
                                    ON DELETE CASCADE,

                            CONSTRAINT fk_loans_branch
                                FOREIGN KEY (branch_id)
                                    REFERENCES library_branch(branch_id)
                                    ON UPDATE CASCADE
                                    ON DELETE CASCADE,

                            CONSTRAINT fk_loans_borrower
                                FOREIGN KEY (card_no)
                                    REFERENCES borrower(card_no)
                                    ON UPDATE CASCADE
                                    ON DELETE CASCADE,

                            CONSTRAINT chk_due_after_out
                                CHECK (due_date >= date_out)
);

