CREATE TABLE PUBLISHER (
                           Name VARCHAR(100) PRIMARY KEY,
                           Address VARCHAR(200) NOT NULL,
                           Phone VARCHAR(20) UNIQUE
);

CREATE TABLE BOOK (
                      Book_id INT PRIMARY KEY AUTO_INCREMENT,
                      Title VARCHAR(200) NOT NULL,
                      Publisher_name VARCHAR(100),
                      CONSTRAINT fk_book_publisher
                          FOREIGN KEY (Publisher_name)
                              REFERENCES PUBLISHER(Name)
                              ON DELETE SET NULL
                              ON UPDATE CASCADE
);

CREATE TABLE BOOK_AUTHORS (
                              Book_id INT,
                              Author_name VARCHAR(100),
                              PRIMARY KEY (Book_id, Author_name),
                              CONSTRAINT fk_bookauthors_book
                                  FOREIGN KEY (Book_id)
                                      REFERENCES BOOK(Book_id)
                                      ON DELETE CASCADE
                                      ON UPDATE CASCADE
);

CREATE TABLE LIBRARY_BRANCH (
                                Branch_id INT PRIMARY KEY AUTO_INCREMENT,
                                Branch_name VARCHAR(100) NOT NULL,
                                Address VARCHAR(200) NOT NULL
);

CREATE TABLE BOOK_COPIES (
                             Book_id INT,
                             Branch_id INT,
                             No_of_copies INT NOT NULL CHECK (No_of_copies >= 0),
                             PRIMARY KEY (Book_id, Branch_id),
                             CONSTRAINT fk_copies_book
                                 FOREIGN KEY (Book_id)
                                     REFERENCES BOOK(Book_id)
                                     ON DELETE CASCADE
                                     ON UPDATE CASCADE,
                             CONSTRAINT fk_copies_branch
                                 FOREIGN KEY (Branch_id)
                                     REFERENCES LIBRARY_BRANCH(Branch_id)
                                     ON DELETE CASCADE
                                     ON UPDATE CASCADE
);

CREATE TABLE BORROWER (
                          Card_no INT PRIMARY KEY AUTO_INCREMENT,
                          Name VARCHAR(100) NOT NULL,
                          Address VARCHAR(200) NOT NULL,
                          Phone VARCHAR(20) UNIQUE
);

CREATE TABLE BOOK_LOANS (
                            Book_id INT,
                            Branch_id INT,
                            Card_no INT,
                            Date_out DATE NOT NULL,
                            Due_date DATE NOT NULL,
                            PRIMARY KEY (Book_id, Branch_id, Card_no, Date_out),
                            CONSTRAINT fk_loans_book
                                FOREIGN KEY (Book_id)
                                    REFERENCES BOOK(Book_id)
                                    ON DELETE CASCADE
                                    ON UPDATE CASCADE,
                            CONSTRAINT fk_loans_branch
                                FOREIGN KEY (Branch_id)
                                    REFERENCES LIBRARY_BRANCH(Branch_id)
                                    ON DELETE CASCADE
                                    ON UPDATE CASCADE,
                            CONSTRAINT fk_loans_borrower
                                FOREIGN KEY (Card_no)
                                    REFERENCES BORROWER(Card_no)
                                    ON DELETE CASCADE
                                    ON UPDATE CASCADE
);
